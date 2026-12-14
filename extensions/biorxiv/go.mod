module cloudeng.io/glean/extensions/biorxiv

go 1.27.4

require (
	cloudeng.io/cmdutil v0.0.0-20261213005701-54057fd3561a
	cloudeng.io/file v0.0.0-20261213005701-54057fd3561a
	cloudeng.io/glean/crawlindex v0.0.0-20261210192043-5497e9eadebe
	cloudeng.io/glean/gleancli v0.0.0-20261210192043-5497e9eadebe
	cloudeng.io/glean/gleansdk v0.0.0-20261210192043-5497e9eadebe
	cloudeng.io/webapi/clients/biorxiv v0.0.0-20261207154434-839a8a2d9bd3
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
	cloudeng.io/webapi/operations v0.0.0-20261207154434-839a8a2d9bd3 // indirect
	golang.org/x/net v0.65.0 // indirect
	golang.org/x/oauth2 v0.38.0 // indirect
	golang.org/x/sync v0.25.0 // indirect
	golang.org/x/sys v0.51.0 // indirect
	gopkg.in/yaml.v3 v3.0.1 // indirect
)

replace cloudeng.io/glean/gleansdk => ../../gleansdk

replace cloudeng.io/glean/crawlindex => ../../crawlindex

replace cloudeng.io/glean/gleancli => ../../gleancli
