# ZOO-CR-001 — Per-animal Church–Rosser assessment

**Assessment pass:** 2026-12-18  
**Registry scope:** all 46 constructors in `Registry.lean`  
**Evidence basis:** current Lean module descriptions and `COVERAGE.md`. This is a model-scope triage, not a source-to-model equivalence audit.

## Status vocabulary

- **FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL** — the formalized object is a function, predicate, score, filter, or verdict over supplied inputs. No rewrite steps are represented. This does not claim that the upstream software has no internal transitions.
- **TRANSITION-CANDIDATE / RELATION-REQUIRED** — the modeled domain suggests history, update, queue, recovery, handoff, or trace transitions. The current Lean abstraction does not yet define a sufficiently faithful one-step relation, so no CR conclusion is possible.
- **UNRESOLVED-SCOPE** — current formalized kernel is too partial or its transition-bearing upstream behavior is excluded; review source before deciding N/A versus a concrete transition model.

No row is marked CR-proved. No row is marked globally non-confluent. N/A applies only to the current formal abstraction, not necessarily to the upstream implementation.

## Per-animal attempt

| # | Animal | Current formalized scope | CR assessment / attempt |
|---:|---|---|---|
| 1 | TORTOISE | Ordered split; temporal separation; Brier gain | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — split and score are functions; no rewrite semantics. |
| 2 | OWL | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — deterministic aggregation kernel; feature/model stages excluded. |
| 3 | OCTOPUS | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — same boundary as OWL. |
| 4 | GECKO | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 5 | HIVE | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 6 | EAGLE | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 7 | CRAB | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 8 | SHEPHERD | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 9 | PULSE | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 10 | CAT | Ablation penalty; sign classifier | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — arithmetic/classification kernel. |
| 11 | FOX | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 12 | SPIDER | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 13 | RAVEN | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 14 | DOLPHIN | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 15 | ANT | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 16 | MOTH | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 17 | SHARK | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 18 | PENGUIN | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 19 | BAT | Verdict kernel with placebo precedence; fitting excluded | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — verdict function only. |
| 20 | HEDGEHOG | Generalization verdict; environment separation obligation | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — verdict/contract only; training excluded. |
| 21 | CROCODILE | Difference-in-differences kernel; identification contract | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — estimator and assumptions, not rewrite steps. |
| 22 | DRAGON | Rank aggregation of supplied columns | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL. |
| 23 | TURTLE | Summary verdict; veto precedence | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — finite decision function. |
| 24 | MAGPIE | Groundedness; history-dependent alarm | TRANSITION-CANDIDATE / RELATION-REQUIRED — define append/update semantics for history and alarm state; test whether event ordering changes joinability. |
| 25 | WOLF | Channel contribution, weight, EMA, alarm contract | TRANSITION-CANDIDATE / RELATION-REQUIRED — define state update and whether independent channel updates commute; EMA order may create genuine non-joinable forks. |
| 26 | ELEPHANT | Active-event filter; fuel-bounded lineage abstraction | TRANSITION-CANDIDATE / RELATION-REQUIRED — define event insertion, supersession, correction and status-update steps; do not confuse list traversal with update semantics. |
| 27 | CHAMELEON | Noise-adjusted excess over supplied centroid distances | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — numeric kernel. |
| 28 | JELLYFISH | Dynamic edge weight, flow, next health and harm | TRANSITION-CANDIDATE / RELATION-REQUIRED — define graph-state update and concurrent edge-update semantics; supplied graph aggregation is not itself a CR proof. |
| 29 | BEAVER | Acceptance contract with rollback flags | TRANSITION-CANDIDATE / RELATION-REQUIRED — define repair/commit/rollback state transitions. Existing Boolean rollback flag does not model rollback execution. |
| 30 | MANTIS | Calibrated z-score aggregation and state decision | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — supplied baseline and finite decision kernel; fitting excluded. |
| 31 | BISON | Single-component queue transition | TRANSITION-CANDIDATE / RELATION-REQUIRED — queue state is explicit; define competing enqueue/dequeue/retry steps and critical pairs. |
| 32 | WEASEL | Bounded finding filter | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — bounded filter; target search/enumeration excluded. |
| 33 | SALMON | Unresolved-mass kernel; fuel-bounded trace abstraction | TRANSITION-CANDIDATE / RELATION-REQUIRED — reconstruct weighted trace-step semantics; current fuel abstraction is not source-equivalent traversal. |
| 34 | ORCA | Handoff checks; aggregate coordination formula | TRANSITION-CANDIDATE / RELATION-REQUIRED — define multi-party handoff states, acceptance/rejection, retries and concurrent handoffs. |
| 35 | MOLE | Observability gap; coverage-gated hidden-failure flag | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — indicator/decision kernel; telemetry lifecycle not modeled. |
| 36 | LYNX | Novelty, yield and emergence contract | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — supplied reference distances and score/contract. |
| 37 | HORSE | Trust/workload/joint-effectiveness kernels; handoff contract | TRANSITION-CANDIDATE / RELATION-REQUIRED — define workload/trust state and handoff lifecycle; formula alone is not a transition system. |
| 38 | TERMITE | Agent update and synchronous mapping | TRANSITION-CANDIDATE / RELATION-REQUIRED — define per-agent and global mapping steps; assess whether independent agent updates commute. |
| 39 | PHOENIX | Recovery completeness; hold-window predicate | TRANSITION-CANDIDATE / RELATION-REQUIRED — define checkpoint, recovery and hold-window progression; current predicate alone has no reduction relation. |
| 40 | COBRA | Persistent/proxy divergence and risk kernels | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — supplied deltas and risk formula. |
| 41 | WHALE | Cumulative deviation, history gap and stability formula | TRANSITION-CANDIDATE / RELATION-REQUIRED — define history append/update and stability-monitor steps; check order sensitivity. |
| 42 | FALCON | Latency/missed/reaction-margin kernel; streaming monitor excluded | UNRESOLVED-SCOPE — current kernel is functional, but explicitly excluded streaming monitor may have a meaningful transition semantics. |
| 43 | RHINO | Retention, amplification and graceful-failure kernels | TRANSITION-CANDIDATE / RELATION-REQUIRED — define retention/degradation/fallback transitions; supplied invariants are not enough. |
| 44 | BONOBO | Gain, exploitation and cooperation score | FUNCTIONAL / CR-NOT-APPLICABLE-TO-CURRENT-MODEL — score kernel over supplied dispersion. |
| 45 | AXOLOTL | Recovery, efficiency and resilience; transformation/invariants supplied | TRANSITION-CANDIDATE / RELATION-REQUIRED — define transformation and recovery steps; prove preservation and analyze critical pairs. |
| 46 | BUTTERFLY | Layer update, amplification and bounded trajectory | TRANSITION-CANDIDATE / RELATION-REQUIRED — define layer-state update and trajectory steps; graph comparison is excluded. |

## Aggregate triage

- 46/46 animals have an explicit assessment entry in this pass.
- 26 are classified as functional/current-model CR-not-applicable.
- 18 are transition candidates requiring a source-grounded relation.
- 1 is unresolved scope (FALCON).
- 0 are CR-proved.
- 0 are established non-confluent.

These are classifications of the *current formalization boundary*, not claims about the full upstream programs.

## Attempt order

1. **BISON** — explicit queue transition is the smallest direct operational candidate.
2. **ELEPHANT** — event history and supersession have a natural state representation.
3. **TERMITE** — synchronous agent mapping enables a precise concurrency/commutation question.
4. **WOLF / JELLYFISH** — update order and graph-state interactions.
5. **BEAVER / PHOENIX / AXOLOTL / RHINO** — recovery and rollback semantics.
6. **MAGPIE / SALMON / WHALE / FALCON** — history and streaming behavior.
7. **ORCA / HORSE** — handoff protocols and multi-party scheduling.

For each candidate, construct a state machine from the exact upstream source, enumerate critical pairs, and then prove local confluence or preserve a concrete counterexample. Only add termination and invoke Newman's lemma when the same transition relation is well-founded. Do not infer CR from determinism alone: deterministic transition systems can still have multiple possible rewrite paths if the relation admits multiple enabled steps.

## Next validation gate

This assessment does not alter the existing Zoo's build status or axiom audit. Before merge:
- build the new CR module with the pinned toolchain;
- add the 46-row assessment to review;
- create and test at least one concrete animal transition model;
- prove a nontrivial local/global confluence result or produce a counterexample;
- record exact commit and CI output.
