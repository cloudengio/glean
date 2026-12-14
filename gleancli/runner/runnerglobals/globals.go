// Copyright 2024 cloudeng llc. All rights reserved.
// Use of this source code is governed by the Apache-2.0
// license that can be found in the LICENSE file.

package runnerglobals

import (
	"fmt"
	"io"
	"os"
	"path/filepath"
	"strings"

	"cloudeng.io/cmdutil/cmdrunner"
)

type Flags struct {
	WorkingDir           string `subcmd:"working-dir,.,'working directory'"`
	DatasourceConfigFile string `subcmd:"datasource-configs,connectors.yaml,'datasource configuration file'"`
	Executable           string `subcmd:"executable,gleancli,'comma separated list of commands to run for gleancli, eg. go run .'"`
	DryRun               bool   `subcmd:"dry-run,false,'do not actually run the commands'"`
	Verbose              bool   `subcmd:"verbose,false,'print verbose output'"`
}

// CmdRunnerOptions returns the cmdrunner options implied by the flags. With
// --dry-run the commands are printed, preceded by their working directory
// if it is not the current one, rather than run.
func (f *Flags) CmdRunnerOptions() []cmdrunner.Option {
	var exec cmdrunner.Executor = cmdrunner.NewProcessRunner()
	if f.DryRun {
		exec = cmdrunner.NewDryRunExecutor(announce(os.Stdout))
	}
	return []cmdrunner.Option{
		cmdrunner.WithExecutor(exec),
		cmdrunner.WithPrefix(strings.Split(f.Executable, ",")...),
		cmdrunner.WithDir(f.WorkingDir),
		cmdrunner.WithVerbose(f.Verbose),
		cmdrunner.WithOutput(os.Stdout),
		cmdrunner.WithStdout(os.Stdout),
		cmdrunner.WithStderr(os.Stderr),
	}
}

// announce returns a function that prints a command to w, preceded by
// "[dir]: " if its working directory is not the current directory.
func announce(w io.Writer) func(cmdrunner.Spec) {
	return func(spec cmdrunner.Spec) {
		if dir, ok := otherDir(spec.Dir); ok {
			fmt.Fprintf(w, "[%v]: ", dir)
		}
		fmt.Fprintln(w, spec.CommandLine())
	}
}

// otherDir returns dir and true if it differs from the current directory.
func otherDir(dir string) (string, bool) {
	if dir == "" {
		return "", false
	}
	abs, err := filepath.Abs(dir)
	if err != nil {
		return dir, true
	}
	cwd, err := os.Getwd()
	if err != nil {
		return dir, true
	}
	return dir, filepath.Clean(abs) != filepath.Clean(cwd)
}
