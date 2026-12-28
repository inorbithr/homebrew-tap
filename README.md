<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/hero-dark.png">
    <img alt="homebrew-tap: brew install inorbithr/tap/iohr, the InOrbit command line for macOS and Linux" src=".github/assets/hero-light.png" width="100%">
  </picture>
</p>

# InOrbit Homebrew tap

The Homebrew tap for InOrbit's two command lines, on macOS and Linux:

| Formula | What it is | Install |
| --- | --- | --- |
| [`iohr`](Formula/iohr.rb) | The InOrbit command line. Source: [inorbithr/sdk](https://github.com/inorbithr/sdk/tree/main/cli) | `brew install inorbithr/tap/iohr` |
| [`ahto`](Formula/ahto.rb) | Code and history for your coding agent: it crawls git repositories into a local lake and answers over MCP or SQL. Apache 2.0, no account, no cloud. Source: [inorbithr/ahto](https://github.com/inorbithr/ahto), site: [ahto.dev](https://ahto.dev) | `brew install inorbithr/tap/ahto` |

```sh
brew trust inorbithr/tap     # once per machine: Homebrew refuses a tap it was not told to trust
```

## iohr

```sh
brew install inorbithr/tap/iohr
iohr login
```

The formula installs the prebuilt, attested archive for your platform from the
[`inorbithr/sdk` releases](https://github.com/inorbithr/sdk/releases) and checks its
SHA-256; nothing is compiled. To check where an archive came from:

```sh
gh attestation verify "$(brew --cache iohr)" --repo inorbithr/sdk
```

`Formula/iohr.rb` is written by the SDK repository's release workflow
(`tools/cli-formula.sh`) and arrives here as a pull request for each release; it is not
edited by hand. `iohr` is a pre-release until 1.0.

Other ways to install (APT, winget, the shell and PowerShell installers) and the source:
[inorbithr/sdk](https://github.com/inorbithr/sdk/tree/main/cli) and
[docs.inorbit.hr](https://docs.inorbit.hr). Security reports:
[SECURITY.md](https://github.com/inorbithr/sdk/blob/main/SECURITY.md).

## ahto

```sh
brew install inorbithr/tap/ahto
ahto --version
```

The formula installs the prebuilt archive for your platform (macOS and Linux, amd64 and
arm64) from the [`inorbithr/ahto` releases](https://github.com/inorbithr/ahto/releases) and
checks its SHA-256; nothing is compiled. `Formula/ahto.rb` is written by the ahto
repository's release workflow (`scripts/tap.sh`) and arrives here as a pull request for
each release; it is not edited by hand. First steps and the other ways to install:
[getting started](https://github.com/inorbithr/ahto/blob/main/docs/getting-started.md).
Security reports: [inorbithr/ahto](https://github.com/inorbithr/ahto/security).

## Dependencies

The workflow's actions stay on their latest releases, pinned by commit SHA. Dependabot
checks them daily with a 7-day cooldown; patch and minor updates merge themselves once
`ci-ok` passes (`.github/workflows/dependabot-automerge.yml`), majors wait for a
maintainer.
