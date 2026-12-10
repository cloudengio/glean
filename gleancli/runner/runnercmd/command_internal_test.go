// Copyright 2026 cloudeng llc. All rights reserved.
// Use of this source code is governed by the Apache-2.0
// license that can be found in the LICENSE file.

package runnercmd

import (
	"bytes"
	"strings"
	"testing"
)

func TestFormatCommandsExpandsTemplates(t *testing.T) {
	c := &T{
		CrawlCommands: map[string][]string{"ds1": {"crawl", "{{AuthFile \"a\"}}", "cost $$5"}},
		AuthFiles:     map[string]string{"a": "/keys/a"},
	}
	var out bytes.Buffer
	if err := c.formatCommands(&out, c.CrawlCommands); err != nil {
		t.Fatal(err)
	}
	if got, want := strings.TrimSpace(out.String()), "ds1: [crawl /keys/a cost $5]"; got != want {
		t.Errorf("got %q, want %q", got, want)
	}
}
