# RATTLE-001 — Threat model and trusted-base matrix

This matrix is a documentary extraction from Anthropic's published Rattle and AnTT documentation. It is not an independent security assessment.

| Component / boundary | Anthropic-documented position | Audit question | Initial disposition |
|---|---|---|---|
| Rattle source frontend | Source-to-MIR translation is trusted; source surface semantics are not fully defined | Can source-level behavior diverge from verified MIR? | UNRESOLVED |
| MIR semantics | Formal semantics are defined for MIR | Are semantics complete, consistent, and aligned with intended execution? | UNRESOLVED |
| Contract parsing/interpretation | Contract reader and statement definitions are trusted | Can a misleading or misread contract verify the wrong property? | UNRESOLVED |
| Program logic | Definitions and theorem statements are trusted | Do specifications express the advertised property? | UNRESOLVED |
| AnTT kernel | Fast kernel trusted; slow kernel and Aeneas-related proof claims documented | Independently inspect kernel rules and theorem coverage | UNRESOLVED |
| AnTT elaborator | Trusted to translate user text into intended statements | Can elaboration, implicit resolution or plugins change meaning? | UNRESOLVED |
| AnTT caches | Prior cache contents trusted; stale-cache issues documented | Can stale or cross-build artifacts produce accepted false claims? | UNRESOLVED |
| Serializer/interface | Trusted components pass terms to checker | Can serialized terms or interface artifacts bypass intended checks? | UNRESOLVED |
| Compiler driver | Trusted to invoke AnTT, consume answers and write executable | Does the driver bind proof result to exact source/build artifacts? | UNRESOLVED |
| Backend | Preservation proofs documented | Reproduce one theorem chain and identify all assumptions | UNRESOLVED |
| Bootstrap executable | Running executable is not itself fully verified; bootstrap and linked libraries trusted | Can bootstrap diverge from verified backend source? | UNRESOLVED |
| Build system/cache | Bazel, build rules, caches and SHA-256 trusted | Can hostile build inputs or forged/stale cache state undermine evidence? | UNRESOLVED |
| Standard library | Contracts trusted; relied upon for memory/resource guarantees | Are library contracts sound, complete and linked to verified code? | UNRESOLVED |
| Foreign functions | Declared contracts become axioms | Are axioms visible, complete, and correctly propagated? | UNRESOLVED |
| x86/Linux model | Model correspondence tested, not proved; environmental assumptions remain | What is modeled, tested, assumed, or excluded? | UNRESOLVED |
| Runtime environment | Processor/kernel behavior and process conditions assumed | Which environmental deviations invalidate the theorem? | UNRESOLVED |
| Resource bounds | Stack/heap/thread exhaustion can still cause abort or prevent progress | Are termination and safety claims robust to resource exhaustion? | UNRESOLVED |
| Timing/side channels | No general guarantees documented | Explicitly exclude from assurance scope unless separately modeled | DOCUMENTED LIMITATION |

## Threat scenarios to test

- Source-to-MIR semantic mismatch that still produces a valid MIR proof.
- Contract parser/elaborator interpretation differing from the author's apparent intent.
- Stale cache reused after a dependency, axiom, or declaration changes.
- Foreign function with a false or overbroad contract axiom.
- Proof artifact not bound to the exact source, compiler, dependencies and build configuration.
- Resource exhaustion satisfying a weak postcondition or defeating progress.
- Model/environment mismatch between x86/Linux semantics and deployed execution.
- Agent-generated specifications that are internally provable but fail to capture the user's intended requirement.

## Required evidence for closure

For each scenario, retain pinned commit, exact reproduction steps, environment, expected/actual result, logs, minimized test case where applicable, and a precise disposition. Do not use a documentation-only statement as a test result.
