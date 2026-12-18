# ZOO-CR-001 — Church–Rosser / Confluence Formalization

## Status

**Framework added; animal-specific confluence proofs not yet established.**
This workstream is separate from the existing Zoo coverage and audit claims.

## Scope

The first formal layer defines:

- `Step`: a concrete one-step reduction relation over a state type.
- `MultiStep`: its reflexive-transitive closure.
- `Joinable`: two states have a common reduct.
- `Confluent` / `ChurchRosser`: every pair of descendants from a common
  ancestor is joinable.
- `LocallyConfluent`: immediate one-step forks are joinable.
- `Terminates`: well-foundedness of the reverse reduction relation.
- `NormalForm`: no outgoing elementary reduction.

The Lean theorem `churchRosser_iff_confluent` records the chosen convention:
Church–Rosser is expressed as confluence of the reflexive-transitive closure.

## Critical logical boundary

Local confluence alone is not asserted to imply global confluence. A proof
such as Newman's lemma requires a termination argument in addition to local
confluence. No termination or CR theorem is inferred from a module compiling,
from deterministic-looking code, or from an existing contract theorem.

## Animal coverage

The 46 animals in the current `Zoo.Registry` are all initially marked
`notAssessed`. This is an explicit status, not a claim that the systems are
non-confluent. `notApplicable` may be assigned only after review establishes
that the animal's modeled behavior has no meaningful rewrite/reduction
semantics. `proved` requires a named state type, source-grounded step relation,
and checked proof.

Priority candidates for semantic review include:

- **ELEPHANT**: event supersession and lineage traversal. Distinguish the
  operational event-update relation from the existing fuel-bounded lineage
  function.
- **BEAVER**: repair/rollback state transitions. A flag asserting rollback
  verification is not itself an operational rollback semantics.
- **PHOENIX**: checkpoint/hold-window progression. A threshold predicate is
  not automatically a rewrite system.
- **NIGHTINGALE** (extension): recursive growth and stopping transitions;
  the existing depth-budget lemma is a termination measure for a bounded
  recursion pattern, not a CR proof.

These are candidates, not completed CR models.

## Acceptance criteria for each animal

1. Identify the exact upstream operation(s) and source revision.
2. Define a state type that preserves all semantically relevant state.
3. Define one-step reduction from those operations; document whether steps
   are deterministic, nondeterministic, or scheduler-dependent.
4. Prove local confluence, or provide a counterexample fork.
5. If using Newman's lemma, prove termination for the same relation.
6. Prove global confluence / Church–Rosser, or record a concrete counterexample.
7. Where meaningful and terminating, prove uniqueness of normal forms.
8. Add regression examples for critical pairs and boundary states.
9. Keep empirical, external, float, and side-effect behavior outside the theorem
   unless separately modeled and justified.

## Current result

The framework is a vocabulary and proof scaffold. No animal-specific step
relation has yet been connected to the source operations, and no animal is
currently marked `proved` or `notApplicable`. The existing 46-animal formal
coverage, axiom audit, and upstream-equivalence limitations are unchanged.

## Reproduction

From the repository root, with the pinned toolchain in `lean-toolchain`:

```sh
lake env lean CR.lean
lake build
```

Record the exact commit, toolchain, dependency state, and command output before
changing status from framework-added to build-verified.
