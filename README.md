# QuaZe

QuaZe is a Jac-native macOS meeting-prep agent. It turns a prompt into an
editable seven-block graph, validates the plan, retrieves tomorrow's meeting
context from a dedicated Calendar and Obsidian demo vault, pauses for approval,
and saves one cited `Tomorrow Brief.md` with a visible execution trace.

## Current Status

The full-stack project and shared Jac contracts are established. Runtime,
connector, approval, UI, and scenario work are implemented on isolated agent
branches and integrated only after review.

No personal Calendar or vault data is used. Fixture results, deterministic
fallbacks, live Calendar access, live MCP access, and unavailable integrations
must remain visibly distinct.

## Requirements

- macOS
- Jac `0.34.7`
- Bun or Node for the Jac client toolchain
- Obsidian for the final live demo

## Setup

```bash
jac install
jac check .
jac test
jac run
```

Open the local URL printed by `jac run`.

Build the production web client with:

```bash
jac build --client web
```

## Safe Demo Data

QuaZe uses only a dedicated demo calendar named `QuaZe Demo` and a dedicated
Markdown vault under `fixtures/demo-vault`.

The synthetic fixture contains:

- `Apex design review`
- `Maya onboarding`
- a matching Apex project note
- a matching Maya people note
- one irrelevant note used to prove retrieval precision

The generated `fixtures/demo-vault/Tomorrow Brief.md` is ignored by Git.

## Architecture

- `contracts.sv.jac` — typed view contracts and persistent graph schema
- `workflow.sv.jac` — deterministic seven-block workflow
- `endpoints.sv.jac` — public Jac walker boundary
- `frontend.cl.jac` — Jac client entry
- `main.jac` — full-stack entry point

The public walkers are `compile_prompt`, `validate_workflow`,
`reorder_blocks`, `start_run`, `approve_run`, and `get_run`.

## Safety

- Calendar is read-only and bounded to the dedicated demo calendar.
- Vault paths must remain inside the dedicated demo vault.
- Save is gated by a real persisted approval state.
- Workflow input cannot execute arbitrary shell commands.
- Hosted model credentials are environment-only and optional.

See [PRD.md](PRD.md) for acceptance criteria and
[AGENT_HANDOFF.md](AGENT_HANDOFF.md) for parallel ownership.
