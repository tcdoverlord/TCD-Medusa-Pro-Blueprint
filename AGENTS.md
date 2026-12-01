# Instructions for developers and AI assistants

- Read README, STATUS, DECISIONS and the relevant numbered runbook before proposing changes.
- Preserve the complete 14-component target in docs/01-architecture.md. If a requested change affects the target, ask the owner to approve the decision, record alternatives and update documentation.
- Use actual source files, manifest versions and commit SHAs. Do not invent paths, versions, commands, credentials, working features or test outcomes.
- Default to Windows PowerShell 5.1 and Docker Desktop for host-side commands. Use explicit paths, correct quoting, check native exit codes and avoid requiring administrator privileges unless necessary.
- Use a clean separate development checkout and local-only test data. Never copy a production .env or connect to production infrastructure from local tooling.
- Keep secrets out of Git, logs, screenshots and examples. Sanitize evidence. Do not disable TLS, loosen authentication or publish private endpoints to make tests pass.
- Never use destructive reset, volume removal, migration rollback or deployment commands against a live environment without explicit approval, a backup and tested recovery plan.
- Small reversible changes; one logical phase per branch/commit. Run tests and verify health before declaring completion. If evidence is missing, mark the result NOT VERIFIED.
- The blueprint repo is documentation. Do not put application binaries, production config, or store data here. Update it after verified decisions and checkpoints.
- New session handoff: read STATUS and DECISIONS; ask for or retrieve current implementation repo commit and latest sanitized evidence; pick the first incomplete gate; state the next test and expected output.
