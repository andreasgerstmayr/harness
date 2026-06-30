# Harness

Containerized Claude Code environment.

## Why?

Running Claude Code inside a container instead of directly on your laptop provides several advantages:

- **Reproducible** — same compilers, tools, and versions for every team member
- **Ready to go** — MCP servers, permissions, and integrations are pre-configured and version-controlled
- **Isolated** — `--dangerously-skip-permissions` runs inside a container, not on your bare host
- **Portable** — switch laptops or onboard a colleague by pulling the image
- **Customizable** — skills, hooks, and CLAUDE.md files are baked in and tailored to the project

## Features

- 🛠️ Pre-installed development toolchain: Go, Python, Node.js
- ☸️ Kubernetes/OpenShift access via `kubectl` and `~/.kube` config mounted from the host
- 🌐 Browser automation through Playwright MCP (Chromium via CDP on `localhost:9222`)
- 🎫 Atlassian MCP integration for Jira and Confluence
- 🐙 GitHub CLI for PRs, issues, and repo management
- ☁️ Google Cloud config mounted from host for Vertex AI authentication

## Usage

```bash
./start
```

Launches a Podman container with Claude Code, using Vertex AI as the backend.

- `work/` — shared workspace, mounted into the container as the working directory
- `state/` — persisted Claude Code state and tooling caches

## Host Access

| Resource | Flag / Path | Reason | Risk |
|---|---|---|---|
| Kube config | `~/.kube` (ro) | Access to Kubernetes/OpenShift clusters | Credentials allow full cluster access |
| GCloud config | `~/.config/gcloud` (ro) | Vertex AI authentication | Tokens grant access to all GCP APIs the account can reach |
| Host network | `--network=host` | Playwright CDP | Can reach any host/network service |
| Proc filesystem | `unmask=/proc/*` | Required by nested tooling | Exposes host process info and environment variables |
| Nested containers | SELinux `container_engine_t` | Podman-in-Podman for builds | Could be used for further privilege escalation |

## Acknowledgements

Based on [claude-container](https://github.com/zaneb/claude-container) by Zane Bitter.
