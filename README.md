# CmdJet Homebrew tap

Install the [CmdJet MCP server](https://github.com/luckysolanki902/cmdjet) on macOS or glibc Linux, x64 or ARM64.

```sh
brew install luckysolanki902/tap/cmdjet
cmdjet --version
cmdjet --compact --root "$PWD" --doctor
```

The formula uses the standalone runtime. No separate Python installation is required. Review the [execution policy](https://github.com/luckysolanki902/cmdjet/blob/main/SECURITY.md) before connecting an agent.
