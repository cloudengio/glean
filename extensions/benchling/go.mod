module cloudeng.io/glean/extensions/benchling

go 1.27.4

require (
	cloudeng.io/cmdutil v0.0.0-20261213005701-54057fd3561a
	cloudeng.io/file v0.0.0-20261213005701-54057fd3561a
	cloudeng.io/glean/crawlindex v0.0.0-20261210192043-5497e9eadebe
	cloudeng.io/glean/gleancli v0.0.0-20261210192043-5497e9eadebe
	cloudeng.io/glean/gleansdk v0.0.0-20261210192043-5497e9eadebe
	cloudeng.io/webapi/clients/benchling v0.0.0-20261207154434-839a8a2d9bd3
	cloudeng.io/webapi/operations v0.0.0-20261207154434-839a8a2d9bd3
)

require (
	cloudeng.io/algo v0.0.0-20261213005701-54057fd3561a // indirect
	cloudeng.io/errors v0.0.14-0.20261211200254-402a023bdfa8 // indirect
	cloudeng.io/logging v0.0.0-20261213005701-54057fd3561a // indirect
	cloudeng.io/net v0.0.0-20261213005701-54057fd3561a // indirect
	cloudeng.io/os v0.0.0-20261213005701-54057fd3561a // indirect
	cloudeng.io/path v0.0.10-0.20261211200254-402a023bdfa8 // indirect
	cloudeng.io/sync v0.0.14-0.20261211200254-402a023bdfa8 // indirect
	cloudeng.io/sys v0.0.0-20261213005701-54057fd3561a // indirect
	cloudeng.io/text v0.0.16-0.20261211200254-402a023bdfa8 // indirect
	cloudeng.io/types v0.0.0-20261213005701-54057fd3561a // indirect
	github.com/apapsch/go-jsonmerge/v2 v2.0.0 // indirect
	github.com/google/uuid v1.6.0 // indirect
	github.com/labstack/echo/v5 v5.5.0 // indirect
	github.com/oapi-codegen/runtime v1.10.0 // indirect
	golang.org/x/net v0.65.0 // indirect
	golang.org/x/oauth2 v0.38.0 // indirect
	golang.org/x/sync v0.25.0 // indirect
	golang.org/x/sys v0.51.0 // indirect
	golang.org/x/time v0.16.0 // indirect
	gopkg.in/yaml.v3 v3.0.1 // indirect
)

replace cloudeng.io/glean/crawlindex => ../../crawlindex

replace cloudeng.io/glean/gleancli => ../../gleancli

replace cloudeng.io/glean/gleansdk => ../../gleansdk
