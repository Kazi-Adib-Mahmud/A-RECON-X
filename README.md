<div align="center">

# A RECON X

### Advanced Reconnaissance Framework

**EVERYTHING CAN BE A TOOL.**

[![Go](https://img.shields.io/badge/Go-1.22%2B-00ADD8?logo=go)](https://go.dev/)
[![Platform](https://img.shields.io/badge/platform-Termux%20%7C%20Linux%20%7C%20Windows%20%7C%20macOS-2ea44f)](#supported-platforms)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Status](https://img.shields.io/badge/status-early%20development-orange)](#roadmap)

A modular, cross-platform reconnaissance toolkit for **authorized** web asset and content discovery, built with Go.

</div>

---

## Overview

A RECON X aims to bring practical reconnaissance workflows into one extensible tool: web content discovery, crawling, DNS intelligence, technology fingerprinting, API discovery, security configuration review, and clear reporting.

The project is under active development. The first build focuses on a safe, rate-limited HTTP path discovery engine with an embedded starter dictionary and JSON output.

## Current capabilities

- Built-in path dictionary embedded in the binary — no separate wordlist download required for the starter scan.
- Concurrent HTTP requests with a conservative global request-rate cap.
- Same-host redirect restriction.
- Basic response metadata collection: status, content length, content type, redirect location, and response time.
- JSON report export.
- Explicit authorization confirmation before scanning.
- Cross-platform Go source.

> A non-404 response is only a candidate, not proof that a path exists. Soft-404 responses and application routing can produce false positives. Always validate results.

## Roadmap

| Module | Planned capability | Status |
|---|---|---|
| Web discovery | Directory and file path enumeration | Initial build |
| Crawler | Internal links, sitemap and robots analysis | Planned |
| DNS intelligence | DNS records and authorized subdomain inventory | Planned |
| Fingerprinting | CMS, framework and server identification | Planned |
| API discovery | OpenAPI/Swagger and API route discovery | Planned |
| Security review | Headers, TLS and cookie configuration checks | Planned |
| Dashboard | Local web UI and live scan status | Planned |
| Reporting | HTML, JSON, CSV and comparison reports | JSON initial |
| Plugins | Extensible module interface | Planned |

## Requirements

- Go 1.22 or newer
- Network access to the authorized target
- Permission to test the target

## Build from source

```bash
git clone https://github.com/YOUR_USERNAME/a-recon-x.git
cd a-recon-x
go build -o areconx ./cmd/areconx
```

On Windows:

```powershell
go build -o areconx.exe ./cmd/areconx
```

## Usage

You must explicitly confirm authorization:

```bash
./areconx -u https://your-authorized-domain.example --authorized
```

Optional settings:

```bash
./areconx \
  -u https://your-authorized-domain.example \
  --authorized \
  -workers 5 \
  -rate 3 \
  -timeout 10 \
  -o results.json
```

### Options

| Flag | Default | Description |
|---|---:|---|
| `-u` | — | Target URL |
| `--authorized` | false | Confirms ownership or explicit permission |
| `-workers` | 5 | Concurrent workers; allowed range 1–20 |
| `-rate` | 3 | Aggregate request cap per second; allowed range 1–10 |
| `-timeout` | 10 | HTTP timeout in seconds |
| `-o` | `areconx-results.json` | JSON report path |

## Built-in wordlist

The starter dictionary is stored in `internal/scanner/data/common.txt` and embedded into the executable at build time. This means the first build does not need an external wordlist file.

The dictionary is a curated starting point, not an exhaustive catalogue. No wordlist can guarantee 100% discovery: unknown names, authenticated resources, virtual routes, server-side access controls, and unlinked content may not be discoverable by unauthenticated path guessing.

Optional custom dictionaries and downloadable, versioned wordlist packs may be added in future releases. Only use dictionaries you are permitted to use.

## Safety model

A RECON X is intended for systems you own or have explicit written authorization to assess.

- Do not scan third-party systems without permission.
- Start with low request rates and respect service limits.
- Stop if the service becomes unstable or the owner asks you to stop.
- The initial build does not attempt authentication bypass, exploitation, destructive testing, or evasion.
- Redirects to a different host are not followed.
- Findings require manual validation.

## Project structure

```text
cmd/areconx/              CLI entry point
internal/scanner/         HTTP discovery engine
internal/scanner/data/    Embedded built-in dictionary
internal/safety/          Safety controls (expanding)
wordlists/                Optional external dictionaries
docs/                     Design and usage documentation
tests/                    Test suite
.github/workflows/        CI automation
```

## Contributing

Contributions are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md), keep changes focused, add tests, and preserve safe defaults.

## Security

Please see [SECURITY.md](SECURITY.md) for responsible vulnerability reporting.

## License

Released under the MIT License. See [LICENSE](LICENSE).

---

<div align="center">

**A RECON X — EVERYTHING CAN BE A TOOL.**

Built for learning, responsible research, and authorized security testing.

</div>
