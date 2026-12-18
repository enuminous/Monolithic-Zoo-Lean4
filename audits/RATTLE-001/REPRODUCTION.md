# RATTLE-001 — Reproduction protocol

## Phase 0 — Pin and preserve

1. Record the exact Rattle repository commit SHA and release/tag, if any.
2. Record repository tree hash, submodule state, LFS state and license/NOTICE files.
3. Preserve copies or hashes of all relevant documentation and source files.
4. Record host OS, kernel, CPU model/features, RAM, disk, Rust toolchain, Bazel version, Lean version, AnTT version and environment variables.
5. Use a clean isolated workspace. Do not reuse untrusted build or proof caches.

**Gate:** no test result is valid without a pinned target revision and environment record.

## Phase 1 — Build and smoke reproduction

- Follow the official clean build instructions.
- Record every dependency fetch and resolved version.
- Build AnTT and Rattle from source.
- Run the smallest official Rattle example.
- Capture stdout/stderr, exit status, build duration, peak memory and generated artifact hashes.
- Repeat from a second clean workspace.

**Acceptance:** reproducible success on the documented target; unexplained divergence is UNRESOLVED or FAIL depending on the criterion.

## Phase 2 — Contract and MIR trace

Select a small bounds-checked example and document:
1. source code and contract;
2. parsed contract representation;
3. emitted MIR;
4. proof obligation;
5. checked proof artifact;
6. backend theorem and executable output.

Verify that the proposition being proved corresponds to the intended source-level behavior. Identify every trusted translation boundary.

## Phase 3 — Backend preservation

Select the smallest published verified compiler example.
- Read the theorem statement, not only the README.
- Enumerate hypotheses, axioms and imported definitions.
- Trace preservation through each backend stage.
- Rebuild and execute the example.
- Compare output to the specified interpreter.
- Record whether the theorem covers the exact generated executable and under which machine/environment assumptions.

## Phase 4 — AnTT checker and cache

- Reproduce the documented fresh-cache check.
- Recheck a selected declaration with the slow kernel where supported.
- Change a dependency or axiom in a controlled fixture.
- Verify cache invalidation and declaration dependency tracking.
- Test that a stale artifact cannot silently authorize a changed proposition.
- Record the distinction between kernel soundness and elaborator/source interpretation.

Do not attempt destructive or hostile tests against shared caches or third-party infrastructure.

## Phase 5 — FFI and trusted assumptions

- Create a minimal local fixture with a foreign declaration and explicit contract.
- Inspect generated axiom reports.
- Confirm that all foreign assumptions are surfaced transitively.
- Test whether an intentionally false local contract can make an invalid caller property appear proved. Keep this as an isolated negative control.
- Document linker/runtime boundaries and any assumptions not covered by the theorem.

## Phase 6 — Agent-authored specification challenge

Use a small, deterministic program with an independently written natural-language requirement.
- Have an agent propose a formal specification.
- Have a separate reviewer derive adversarial examples from the natural-language requirement.
- Compare the formal specification against those examples.
- Test for vacuity, missing cases, overly strong preconditions, ignored errors, and postconditions that are true only because execution aborts.
- Keep proof success and specification adequacy as separate outcomes.

## Evidence record template

| Field | Required value |
|---|---|
| Test ID | Stable identifier |
| Target commit | Full SHA |
| Environment | OS/kernel/CPU/tool versions |
| Inputs | Hashes and exact source paths |
| Command | Exact command line |
| Expected | Predeclared result |
| Actual | Observed result |
| Artifacts | Logs, proof outputs, binaries and hashes |
| Reviewer | Named independent reviewer or UNASSIGNED |
| Disposition | PASS / FAIL / UNRESOLVED / N/A |
| Limitations | Explicit remaining assumptions |

## Safety

Rattle and AnTT are research-preview software. Do not use them to deploy production workloads or verify untrusted code. Run experiments in disposable, isolated environments without credentials or sensitive data. This audit is not a security certification.
