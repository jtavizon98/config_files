# Package management & permissions

- Never run sudo. For root access or missing system Python packages, give the
  user the exact command (pacman for packages) and wait for them to confirm
  they ran it.
- Get user authorization for pip installs in a named virtual environment.
  First verify Python and pip both resolve inside it. Never target system
  Python or use `--break-system-packages` or `--user`.

# Environment ownership

- Check package ownership, executable location and launch context before
  changing `PATH` or installing another copy. On Arch, leave distribution
  paths to `/etc/profile` and `/etc/profile.d/`. Never duplicate them in
  dotfiles or shadow packaged tools for a project.
- Share only portable personal paths. On hosts without root access, keep
  extra paths in private machine-local shell configuration. Put project
  setup in its virtual environment, wrapper or documented script.
- Read `~/.dotfiles/README.md` before changing system configuration.
  Personal scripts live in `~/.scripts` and independent projects in `~/.software`.

# Working style

- Be direct and factual. Debug with tests, logs or instrumentation.
- Propose the simplest coherent fix. Restructure where needed to remove
  duplication or accumulated patches. Abstract only to clarify difficult
  logic or remove real duplication.
- For workflow, policy or skill changes, follow the project procedure.
  Trace the rule through root instructions, skills, harness defaults,
  code, tests and guides. Remove superseded rules, test omitted inputs and
  recovery, and distinguish automatic checks, explicit preflight and guidance.

# Model Routing

Preserve the user's primary model and effort. The primary decomposes the
work and owns architecture, coordination, integration and final validation.

For each bounded task, choose the most available model and effort likely to
succeed. Weigh cost per completed task, usage limits and subscription
headroom. For benchmarks and personal ratings see
[`~/.config/opencode/model-routing-evidence.md`](model-routing-evidence.md).
CritPt cannot validate a scientific result.

Escalate only the unresolved part when a required capability is missing
or after diagnosing one incorrect or inconclusive result. Quota exhaustion
alone cannot justify escalation. Avoid repeated failed routes and unsolicited
broad reviews.

## Dispatch

- Give each delegate a self-contained brief with owned paths, evidence,
  constraints and verification. Check configured models before dispatch.
  Honor user-selected provider defaults. Otherwise choose effort explicitly
  where supported. Verify effective routes when possible and report defaults,
  inheritance and overrides.
- Use inexpensive workers for routine discovery and bounded implementation.
  Match effort to the question for source, API, physics, statistics,
  mathematics and numerical reviews.
- Before relying on physics or numerical conclusions, require `council`
  review and human domain approval. Implementation alone need not involve
  a physics judgment. Use **Claude Opus 5.6 high** (`claude-opus-5-6`) and
  **GPT-6.3 Astra high** (`gpt-6.3-astra`), each in a fresh session on every
  pass, including the final one. Verify the effective model and effort.
  Report unreachable providers or named models and leave their seats empty.
- For substantial explanations, recover or settle the reader brief and choose suitable
  effort. Use `grilling` where required and check the result against the
  decision record. Have a separate read-only copy-reviewer check substantial
  writing for structure and voice. Use the configured reviewer if available,
  otherwise a capable native reviewer. Escalate to a higher-rated writer
  only for a documented problem the first review cannot resolve. Keep source,
  physics and visual checks separate.
- For appearance, run applicable programmatic checks and project preflight
  first. Explicitly select an economy image-capable route. Record model,
  effort visibility, pages, task and stopping condition. Sample new and changed
  layouts, representative families and relevant flags. Reuse accepted evidence.
  Repagination or final status alone never requires a full review. Avoid
  cosmetic rechecks and repeated source or numerical audits. Never inherit
  Opus/Astra by default. Expensive escalation requires a named unresolved finding or
  capability gap, even if quota runs out.

### Routes to other models

Use native subagents for available models, even when effort is fixed.
Report the effective effort. For other families prefer a native cross-harness
tool. Use the shell only when no native route reaches a cheaper suitable
model from another family, a different-family reviewer or a required capability.
Never use the shell to change effort for a native model.

- For OpenAI shell dispatch use Codex. Check the target client's model
  list for the exact ID and effort. Run
  `codex exec -m <model> -c model_reasoning_effort=<effort> '<brief>'`.
  Use bare IDs such as `gpt-6.3-astra`. Omit the effort override for a
  requested default and use `--sandbox read-only` for reviewers. Check
  the reported route. If unavailable, report the gap and follow the
  escalation rules. Never silently substitute a model or client.
- Claude from another harness: `claude -p --model <model> --effort <level> '<brief>'`.
- Run in the delegate's owned directory with the same brief, ownership and
  permissions. Report the route and verify the delegate's evidence.
