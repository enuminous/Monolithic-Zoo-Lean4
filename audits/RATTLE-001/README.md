# MONOLITHIC–RATTLE-001
## Independent evaluation of Anthropic's Rattle and AnTT

**Disposition:** IN PROGRESS — documentary preflight only  
**Audit branch:** `audit/rattle-001`  
**Target:** [anthropics/rattle](https://github.com/anthropics/rattle)  
**Target default branch:** `main`  
**Auditor:** Monolithic LLC (proposed bounded technical audit)  
**Date opened:** 2026-12-18

### Scope

Evaluate the claims, trusted base, proof boundaries, build reproducibility, and agent-assisted verification risks of Rattle and AnTT. This dossier distinguishes source-documented claims from independently reproduced observations.

### Current disposition

No executable reproduction has been performed. No source-level correctness claim has been independently validated. All technical properties remain **UNRESOLVED** pending pinned checkout, environment capture, build and test reproduction.

### Work packages

1. [Claim and scope register](CLAIMS.md)
2. [Threat-model and trusted-base matrix](THREAT_MODEL.md)
3. [Reproduction protocol](REPRODUCTION.md)
4. [Findings ledger](FINDINGS.md)

### Evidence rules

- **PASS:** independently reproduced against a pinned revision with retained commands, outputs, environment and artifacts.
- **FAIL:** a reproducible counterexample or material contradiction to the stated criterion.
- **UNRESOLVED:** insufficient evidence, inaccessible environment, ambiguous specification, or incomplete reproduction.
- **N/A:** criterion demonstrably outside the declared scope, with rationale.
- Documentation statements are attributed to Anthropic and are not treated as independent verification.
- A proof establishes only its formal proposition under its assumptions and trusted base.
- No security or production-readiness certification is implied.

### Initial source set

- [Rattle README](https://github.com/anthropics/rattle/blob/main/README.md)
- [Rattle implementation README](https://github.com/anthropics/rattle/blob/main/rattle/README.md)
- [Rattle threat model](https://github.com/anthropics/rattle/blob/main/rattle/docs/THREAT_MODEL.md)
- [AnTT README](https://github.com/anthropics/rattle/blob/main/antt/README.md)
- [AnTT trusted-base overview](https://github.com/anthropics/rattle/blob/main/antt/docs/overview.md)

### Non-goals

This audit does not assert that Rattle is a Rust replacement, does not benchmark performance without controlled reproduction, does not certify the compiler or proof assistant, and does not infer ethical or agent-governance properties from program proofs.
