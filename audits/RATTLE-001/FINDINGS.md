# RATTLE-001 — Findings ledger

**Status:** Initial documentary review. No code reproduction completed.

| Finding | Observation | Evidence class | Severity / implication | Disposition |
|---|---|---|---|---|
| R001-F01 | Source-to-MIR frontend is a trusted boundary; source surface semantics are not fully defined | Anthropic README | Critical to interpreting end-to-end claims | DOCUMENTED; test pending |
| R001-F02 | AnTT kernel, elaborator, caches, serializer and interfaces contribute to trusted base | Anthropic AnTT README | Critical proof-system assurance boundary | DOCUMENTED; test pending |
| R001-F03 | Threat model records stale-cache acceptance of false statements in prior cases | Anthropic threat model | High; cache hygiene and invalidation are central | DOCUMENTED; test pending |
| R001-F04 | Foreign function contracts become axioms; false axiom voids guarantees | Anthropic threat model | High; FFI is a direct assumption injection boundary | DOCUMENTED; test pending |
| R001-F05 | x86/Linux model correspondence is tested, not proved; environmental assumptions remain | Anthropic threat model | High; theorem-to-hardware interpretation boundary | DOCUMENTED; test pending |
| R001-F06 | Resource exhaustion can cause abort or prevent progress; timing and side channels are not guaranteed | Anthropic README/threat model | Scope limitation; avoid broad safety/termination claims | DOCUMENTED |
| R001-F07 | Research-preview warning; not security audited, not maintained, not for deployment or untrusted code | Anthropic README | Adoption restriction | DOCUMENTED |

## Initial assessment

Rattle's strongest technical proposition is not simply memory safety. It is a verified compilation architecture in which contracts over MIR are connected to executable behavior through backend preservation theorems. The main assurance challenge is whether every translation, proof, cache, build and environmental boundary is correctly bound to the proposition the user believes was checked.

AnTT's scale and design for agent-authored verification are strategically significant but need a separate proof-assistant audit. Reported theorem counts and check times are not independent evidence of soundness.

No finding above is an independently reproduced defect in the current revision. The entries identify documented trust assumptions, limitations and audit hypotheses.
