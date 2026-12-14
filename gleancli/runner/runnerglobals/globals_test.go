// Copyright 2026 cloudeng llc. All rights reserved.
// Use of this source code is governed by the Apache-2.0
// license that can be found in the LICENSE file.

package runnerglobals

import (
	"bytes"
	"os"
	"path/filepath"
	"testing"

	"cloudeng.io/cmdutil/cmdrunner"
)

func TestAnnounce(t *testing.T) {
	cwd, err := os.Getwd()
	if err != nil {
		t.Fatal(err)
	}
	for _, tc := range []struct{ dir, want string }{
		{"", "go run . crawl\n"},
		{".", "go run . crawl\n"},
		{cwd, "go run . crawl\n"},
		{filepath.Join(cwd, "sub", ".."), "go run . crawl\n"},
		{"/elsewhere", "[/elsewhere]: go run . crawl\n"},
		{"sub", "[sub]: go run . crawl\n"},
	} {
		var out bytes.Buffer
		announce(&out)(cmdrunner.Spec{Name: "go", Args: []string{"run", ".", "crawl"}, Dir: tc.dir})
		if got := out.String(); got != tc.want {
			t.Errorf("dir %q: got %q, want %q", tc.dir, got, tc.want)
		}
	}
}
