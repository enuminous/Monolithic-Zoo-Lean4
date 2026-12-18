# RATTLE-001 — Claim and scope register

Each claim is initially recorded as **DOCUMENTED / NOT INDEPENDENTLY VERIFIED**.

| ID | Anthropic-documented claim | Verification target | Initial status |
|---|---|---|---|
| CL-001 | Rattle is Rust-like and dependently typed, with contracts in AnTT | Language guide, parser/typechecker, contract semantics | UNRESOLVED |
| CL-002 | Function contracts generate proof obligations over MIR | Trace a sample source function through MIR and obligations | UNRESOLVED |
| CL-003 | MIR has defined formal semantics | Inspect semantic definitions and theorem statements | UNRESOLVED |
| CL-004 | Verified backends preserve MIR semantics to x86-64 Linux executables | Inspect theorem dependencies; reproduce one end-to-end example | UNRESOLVED |
| CL-005 | Source-to-MIR frontend is trusted and not fully verified | Identify translation boundary and test for semantic mismatch | DOCUMENTED; reproduction pending |
| CL-006 | AnTT uses predicative Cartesian cubical type theory and a small kernel | Inspect kernel rules, elaboration boundary and trusted components | UNRESOLVED |
| CL-007 | AnTT checks a translation of more than 230,000 Mathlib theorems | Reproduce from clean checkout/cache; record commit, resources, count | UNRESOLVED |
| CL-008 | AnTT supports parallel, declaration-level cached checking | Inspect cache invalidation and dependency behavior | UNRESOLVED |
| CL-009 | Rattle targets fast compilation and competitive optimized binaries | Controlled benchmark against pinned Rust baseline | UNRESOLVED |
| CL-010 | Verified programs avoid undefined behavior under stated assumptions | Validate exact theorem, assumptions, semantics and trusted base | UNRESOLVED |
| CL-011 | FFI contracts become axioms | Enumerate, inspect, and test axiom reporting and propagation | DOCUMENTED; reproduction pending |
| CL-012 | Resource exhaustion, timing, side channels and environmental behavior are not fully guaranteed | Map claims to explicit exclusions and counterexamples | DOCUMENTED; reproduction pending |

## Claim interpretation rules

1. “Verified” must be qualified by the exact proposition, source/intermediate representation, target, assumptions and trusted base.
2. “End-to-end” must not obscure the trusted source frontend, driver, build, executable bootstrap, or hardware/OS model.
3. Performance claims require a controlled benchmark; source documentation alone is not performance evidence.
4. Large theorem counts require reproducible artifact identity and independent checking, not merely a reported count.
5. AnTT's proof checker, elaborator, cache and serialization boundary must be separately analyzed.
