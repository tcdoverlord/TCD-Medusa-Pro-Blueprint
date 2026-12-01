# Architecture decision log

| ID | Status | Decision | Rationale |
|---|---|---|---|
| ADR-001 | Agreed scope | Preserve the 14 components in docs/01 | Owner confirmed professional architecture screenshot |
| ADR-002 | Agreed direction | Existing store first, local verification before Railway | Avoid discarding working source and harming live store |
| ADR-003 | Proposed | Separate backend and worker from same versioned artifact | Production parity, deterministic background jobs |
| ADR-004 | Proposed | Private bucket with restricted catalog media proxy | Private origin and controlled public image delivery |
| ADR-005 | Pending | Exact Meilisearch adapter and version | Older guide deprecated in v2.21.1; compatibility proof needed |
| ADR-006 | Proposed | Six external integrations without placeholder containers | Lower operational complexity; retain all capabilities |
| ADR-007 | Pending | Exact Shippo provider and GA4 implementation | Compatibility, owner preference and privacy checks |
| ADR-008 | Pending | Exact runtime, package, image versions and repo roots | Determine from G01 inventory |

New ADR: date, status (proposed/accepted/rejected/superseded), context, alternatives, selected option, consequences, validation, owner approval and related commit. Do not silently alter scope.
