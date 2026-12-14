module cloudeng.io/glean/crawlindex

go 1.27.0

require (
	cloudeng.io/algo v0.0.0-20261213005701-54057fd3561a
	cloudeng.io/aws v0.0.0-20261213174708-6377a556e96f
	cloudeng.io/cmdutil v0.0.0-20261213005701-54057fd3561a
	cloudeng.io/errors v0.0.14-0.20261211200254-402a023bdfa8
	cloudeng.io/file v0.0.0-20261213005701-54057fd3561a
	cloudeng.io/glean/gleanclientsdk v0.0.0-20261210192043-5497e9eadebe
	cloudeng.io/glean/gleansdk v0.0.0-20261210192043-5497e9eadebe
	cloudeng.io/logging v0.0.0-20261213005701-54057fd3561a
	cloudeng.io/sync v0.0.14-0.20261211200254-402a023bdfa8
	cloudeng.io/text v0.0.16-0.20261211200254-402a023bdfa8
	cloudeng.io/webapi/operations v0.0.0-20261207154434-839a8a2d9bd3
	gopkg.in/yaml.v3 v3.0.1
)

require (
	cloudeng.io/net v0.0.0-20261213005701-54057fd3561a // indirect
	cloudeng.io/os v0.0.0-20261213005701-54057fd3561a // indirect
	cloudeng.io/path v0.0.10-0.20261211200254-402a023bdfa8 // indirect
	cloudeng.io/sys v0.0.0-20261213005701-54057fd3561a // indirect
	github.com/aws/aws-sdk-go-v2 v1.49.1 // indirect
	github.com/aws/aws-sdk-go-v2/config v1.33.30 // indirect
	github.com/aws/aws-sdk-go-v2/credentials v1.21.11 // indirect
	github.com/aws/aws-sdk-go-v2/feature/ec2/imds v1.20.13 // indirect
	github.com/aws/aws-sdk-go-v2/internal/configsources v1.5.16 // indirect
	github.com/aws/aws-sdk-go-v2/internal/endpoints/v2 v2.8.16 // indirect
	github.com/aws/aws-sdk-go-v2/internal/v4a v1.5.16 // indirect
	github.com/aws/aws-sdk-go-v2/service/internal/accept-encoding v1.13.28 // indirect
	github.com/aws/aws-sdk-go-v2/service/internal/presigned-url v1.14.16 // indirect
	github.com/aws/aws-sdk-go-v2/service/signin v1.15.0 // indirect
	github.com/aws/aws-sdk-go-v2/service/sso v1.40.0 // indirect
	github.com/aws/aws-sdk-go-v2/service/ssooidc v1.45.0 // indirect
	github.com/aws/aws-sdk-go-v2/service/sts v1.56.1 // indirect
	github.com/aws/smithy-go v1.30.0 // indirect
	golang.org/x/net v0.65.0 // indirect
	golang.org/x/oauth2 v0.38.0 // indirect
	golang.org/x/sync v0.25.0 // indirect
	golang.org/x/sys v0.51.0 // indirect
)

replace cloudeng.io/glean/gleanclientsdk => ../gleanclientsdk

replace cloudeng.io/glean/gleansdk => ../gleansdk
