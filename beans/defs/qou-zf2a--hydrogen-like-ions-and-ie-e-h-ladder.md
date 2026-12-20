---
# qou-zf2a
$schema: bean/1.0.0
title: Hydrogen-like ions and IE/E_h ladder
status: completed
type: task
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-19T04:08:01Z
parent: qou-zfe2
---

Predictable now, conditional: IE(Z, hydrogen-like) / E_h = Z^2/2 (gross), from the same balance with kappa proportional
to Z (state the input). Compare NIST ASD He+, Li2+, ... ionization energies. Residual: reduced mass (from QOU nuclear masses)
and fine structure.

Preregistration rule: see milestone qou-zfm0.


## Result 2026-12-19 (zfm0 drain)
Preregistered and run. RESULT: computations/benchmarks/RESULT_hydrogenlike_ie_zf2a.md (branch claude/project-thread-847z3v). O1 10/10, O2 10/10 (Form C scale), O3 signs positive and increasing: all pass. r(Z=10) = 1.73e-3 against a bar of 1.88e-3. The Z scaling (kappa proportional to Z) is a stated Selected input, not derived. Closed: preregistered, run, recorded.

## Z scaling derived 2026-12-19 (branch claude/project-thread-847z3v)
kappa(Z) = Z kappa(1) follows from linearity of the Green-function cross term and strand charge additivity (coulomb-charge), for a point nucleus. No new input beyond the Z=1 route. Note: docs/audits/2026-12-19-zf2a-z-scaling-from-charge-additivity.md. Adding a sentence to prop:rydberg-scale-balance waits on the owner.

## Lean 2026-12-19
Lean file QOU/Observations/RydbergNuclearCharge.lean written and checked (lean-direct -DautoImplicit=false exit 0, no sorry, axioms propext/Classical.choice/Quot.sound only): division-free strand charges 3Q, nucleus 3Q = 3Z, cross term linear in the nuclear source (kappa_nucleus: point nucleus gives Z times), min_scale (Z^2). Not committed: math PR waits on the owner card. Copy at /mnt/project-files/zfm0/RydbergNuclearCharge.lean.
