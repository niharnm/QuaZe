# QuaZe Build and Demo Guide

## 1. Install and Verify

```bash
jac --version
jac install
jac check .
jac test
jac build --client web
```

The repository is pinned to Jac `0.34.7`.

## 2. Run Safely in Fixture Mode

```bash
jac run
```

Fixture mode uses only repository data under `fixtures/`. Confirm the UI labels
the compiler and connectors as deterministic/fixture-backed.

Run the golden flow:

1. Compile the default meeting-prep prompt.
2. Confirm all seven blocks are present.
3. Move Approval away from Save Brief and confirm validation fails.
4. Restore the order and validate.
5. Start the run.
6. Confirm it pauses at Approval and no output file exists.
7. Approve.
8. Confirm the same run resumes and creates one `Tomorrow Brief.md`.
9. Approve or retry again and confirm no duplicate artifact is created.
10. Confirm both relevant notes are cited and the irrelevant note is absent.

## 3. Prepare Live Demo Sources

Use only dedicated demo data.

### Calendar

Create a macOS Calendar named `QuaZe Demo` with:

- `Apex design review`
- `Maya onboarding`

Do not point QuaZe at a personal calendar. Calendar access is read-only.

### Obsidian

Install Obsidian and open `fixtures/demo-vault` as its own vault. The MCP
filesystem server must be started with that directory as its only allowed root.
Do not expose a home directory or personal vault.

### Hosted Prompt Compilation

Hosted compilation is optional. Configure its model and credential only through
environment variables supported by the runtime. Do not add credentials to
`jac.toml`, source files, shell scripts, screenshots, or commits.

## 4. Verify Live Evidence

Repeat the golden flow and confirm:

- Calendar evidence names the dedicated calendar and bounded time range.
- Vault evidence identifies the dedicated vault and MCP transport.
- Approval creates a persisted event before Save Brief runs.
- Resume uses the same run ID and does not repeat completed steps.
- The saved path and content hash match the artifact shown in the UI.
- Open Result opens the saved file in Obsidian.

Fixture success does not prove live Calendar, MCP, macOS permission, or Obsidian
behavior.

## 5. Demo Freeze

Run the complete flow three consecutive times. Then:

```bash
jac check .
jac test
jac build --client web
git status --short
```

Record the full golden flow as a fallback video. Verify repository and
submission links while logged out before claiming they are public.
