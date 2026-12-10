// Copyright 2026 cloudeng llc. All rights reserved.
// Use of this source code is governed by the Apache-2.0
// license that can be found in the LICENSE file.

package runnercmd_test

import (
	"errors"
	"strings"
	"testing"

	"cloudeng.io/cmdutil/cmdrunner"
	"cloudeng.io/cmdutil/cmdrunner/cmdrunnertest"
	"cloudeng.io/glean/gleancli/runner/runnercmd"
	"cloudeng.io/glean/gleancli/runner/runnerglobals"
)

func TestRunCommands(t *testing.T) {
	fake := cmdrunnertest.NewFake(t).
		Expect("gleancli crawl --config cfg.yaml --auth /keys/a --name ds1", "", nil).
		Expect("gleancli index ds1", "", errors.New("boom"))
	c := &runnercmd.T{
		CrawlCommands:        map[string][]string{"ds1": {"crawl", "--config", "{{.DatasourceConfigFile}}", "--auth", `{{AuthFile "a"}}`, "--name", "{{.DatasourceName}}"}},
		IndexCommands:        map[string][]string{"ds1": {"index", "{{.DatasourceName}}"}, "empty": {}},
		AuthFiles:            map[string]string{"a": "/keys/a"},
		DatasourceConfigFile: "cfg.yaml",
		GlobalExecOpts: []cmdrunner.Option{
			cmdrunner.WithExecutor(fake),
			cmdrunner.WithPrefix("gleancli"),
		},
	}
	ctx := t.Context()
	if err := c.RunCommands(ctx, "ds1", struct{}{}, c.CrawlCommands); err != nil {
		t.Fatal(err)
	}
	if err := c.RunCommands(ctx, "ds1", struct{}{}, c.IndexCommands); err == nil || !strings.Contains(err.Error(), "boom") {
		t.Errorf("got %v, want the command's error", err)
	}
	if err := c.RunCommands(ctx, "missing", struct{}{}, c.CrawlCommands); err == nil {
		t.Error("expected an error for an unknown datasource")
	}
	if err := c.RunCommands(ctx, "empty", struct{}{}, c.IndexCommands); err == nil {
		t.Error("expected an error for an empty command")
	}
	fake.AssertNoUnexpected()
}

func TestGlobalFlags(t *testing.T) {
	f := runnerglobals.Flags{Executable: "go,run,.", WorkingDir: "/w", DryRun: true}
	c := cmdrunner.New(f.CmdRunnerOptions()...).Run(t.Context(), "crawl", "ds")
	if err := c.Err(); err != nil {
		t.Fatal(err)
	}
	if got := c.Last().CommandLine(); got != "go run . crawl ds" {
		t.Errorf("got %q", got)
	}
	if got := c.Last().Spec.Dir; got != "/w" {
		t.Errorf("dir %q", got)
	}
}
