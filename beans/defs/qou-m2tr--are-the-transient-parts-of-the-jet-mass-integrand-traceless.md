---
# qou-m2tr
$schema: bean/1.0.0
title: 'Are the transient parts of the jet mass integrand traceless? (conj:descended-level-zero)'
status: in-progress
type: task
created_at: 2026-12-04T23:45:00Z
updated_at: 2026-12-23T00:49:00Z
parent: qou-mfx2
targets:
    - 'def:mass-identity'
    - 'lem:descent'
    - 'prop:descended-counted-once'
    - 'prop:descended-level-zero'
---

After qou-3d49 (PR #11621, Carl's card 2026-12-04 23:31Z "Telescoping + named conj"), conj:descended-level-zero states exactly: tr((1−τ̂_n) α^(n+1)) = 0 for every n. Task: compute the transient traces of the actual jet integrand α^(n) (needs the jet-level integrands of def:mass-identity), prove or refute. Also open: lem:descent step 2 (connection restriction) for noncommutative A, which prop:descended-counted-once uses.

## 2026-12-07 — in review: draft PR #12881 (issue #12880), branch claude/project-thread-8p0ex6 (https://claude.ai/code/session_01Qmmkt68amx48GFd2QTgNiV)
See docs/audits/2026-12-07-mtower-m2tr-transient-traces.md. Finite type proved (Lean DescendedLevelZeroFiniteType: conj ⇔ stationary tower). Regularised Peter–Weyl: unknot, unlink, Hopf pass under scheme S; knotted components (trefoil, figure-eight, nucleons) have Gaussian summands, so scheme S gives no value. Open: a false-theta regularisation (owner's call); lem:descent step 2 for noncommutative A.

## 2026-12-07 part 2 (owner pick "Research false-theta sums"), commit f050bdab9 on #12881

Lawrence–Zagier radial limit does not apply (symmetric two-sided sum). Perturbative zeta scheme Z gives 0 for trefoil and figure-eight at every order up to h^8 (even polynomials in N divisible by N², trivial zeros) and for the trefoil level-1 cable at h^0, h^2. Dichotomy: finite tower ⇒ conj iff stationary; regularised Peter–Weyl ⇒ conj holds vacuously (all traces 0). Open: a third kind of tower (infinite, base trace ≠ 0); the MMR expansion still needs ingesting.

## 2026-12-07 part 3 (owner 13:58Z: assume the conjecture false; work the higher levels), commit 5b16a6311 on #12881

Lean JetLevelTower: A_N = A_0(1+e)^N; transients telescope; shift-invariant infinite tower = 0. Candidate calculi E (3V0, V2, V0+V2, V1) computed: trivial E only rescales; nontrivial E is a colour walk whose normalised invariants do not settle. Open: owner's choice of E and of the readout (finite level vs normalised vs slot functional).

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Re-checked on main 2026-12-24: the question of which evaluation the conjecture uses was settled by the owner on 2026-12-11 (cards "Habiro cyclotomic evaluation" and "Open PR, restate as prop"). The block is now prop:descended-level-zero (folio/quantum-observable-universe/mass-archimedean-realisation/descended-level-zero.{ts,md}), with Lean ref QOU.Descent.HabiroTransient.even_regular_sum_eq_zero (QOU/LiftingDescent/HabiroTransientVanish.lean:70). No owner card is needed for it. What stays open under this bean: lem:descent step 2 (connection restriction) for noncommutative A, which prop:descended-counted-once records as proved for commutative A only. Draft PR #12881 is still open and predates the 12-11 restatement.
