---
# qou-elww
$schema: bean/1.0.0
title: "One Lean theorem per page: CKM positivity bit, lepton connector, Clausen pentagon, braid trace never zero, one-body binding series, topological mass"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T20:00:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21388

Pages: appendix-standard-model/ckm-coupling-line-positivity-bit, particles-defined/lepton-connector-monodromy, appendix-formalisation-notes/cl2-pentagon-unit-circle, mass-endomorphism/braid-trace-never-zero, mass-habiro-plancherel/binding-series-one-body-order, mass-endomorphism/topological-mass.

## Done when
- [ ] Each page has one Lean theorem that states all of its items.
- [ ] Second reading (signed 2026-12-28 at 899b6db599f2); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at e391620a377e, each page and its proof against its theorem. All six theorems compile here and use only `propext`,
`Classical.choice`, `Quot.sound`.

Agree, no open clause: `lepton-connector-monodromy`, `cl2-pentagon-unit-circle`, `braid-trace-never-zero` and
`binding-series-one-body-order`. In the first, the statements on hyperbolic volume after the seven items are cited, and the page says so;
only the last inequality between the masses is in Lean, with the volumes as hypotheses. The new sentences on the last two are right.

Two clauses:

1. `topological-mass`. The page and its theorem agree. The new `lean.ref` is on the wrong proof block: `topological-mass-proof.ts` is
   `prf:topological-mass`, the proof of `prop:topological-mass-archimedean-bound` (holonomy, triangle inequality), and
   `topological_mass_every_item` does not prove that. The proof of this page is `prf:topological-mass-splitting` in
   `topological-mass-splitting-proof.ts`, which has no `lean.ref`. Move the reference there, and give the first block its own theorem,
   `QOU.LiftingDescent.ArchimedeanBound.topological_mass_archimedean_bound`, or none.
2. `ckm-coupling-line-positivity-bit`, item 2. "For zeta = exp(2 pi i/5) it is the line on which g acts by zeta itself" holds for the
   orientation with positive imaginary part only; for the other one it is the line of `zeta^(-1)`. The proof says this and the item does
   not. Lean has the sign `o` but not its meaning. Add the condition to the item, and `0 < Im zeta`, `Im zeta^(-1) < 0` to the theorem:
   `/mnt/project-files/second-readings/ckm-orientation-sign.lean` compiles.

Small, no signature waits on it: in part 2 of `braid-trace-never-zero` the page says "nontrivial ring" and Lean has a commutative one.
Write "nontrivial commutative ring".

Settled at 899b6db599f2, no open clause. I read the difference from e391620a377e. The two proof blocks of the topological mass name
the right theorems. Item 2 of `ckm-coupling-line-positivity-bit` names the orientation, and the theorem has the signs of the imaginary
parts and the action by `zeta^(-1)` for the other orientation. It compiles here on the standard axioms only. The word "commutative" is
added in `braid-trace-never-zero`.
