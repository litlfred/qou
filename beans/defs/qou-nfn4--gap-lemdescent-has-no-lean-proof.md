---
# qou-nfn4
$schema: bean/1.0.0
title: 'GAP: lem:descent has no Lean proof'
status: completed
type: task
priority: normal
tags:
    - lean
created_at: 2026-11-22T09:20:31Z
updated_at: 2026-12-22T22:15:00Z
parent: qou-uwyf
---

lifting-and-descent/descent-lemma.lean defines the predicate descent_surjective and proves composition and a counterexample, but nothing states or proves that the descent homomorphism End(A_n) -> End(A_{n-1}) is surjective. The ref now points at the predicate (PR #8977). State the lemma and prove it, or queue it with sorry + Ref.

Record: docs/audits/2026-11-22-lean-audit-snapshot-gaps.md (§3). Epic qou-uwyf.


2026-11-22 (branch claude/honest-lean-descent-reidemeister-schurweyl-2026-11-22, commit 1420e8fb9): descent-lemma.lean now proves, from r ∘ ℓ = id alone: descentCompression_surjective (φ ↦ r∘φ∘ℓ surjective linear) and descentHom_surjective (surjective algebra hom on the subalgebra commuting with e = ℓ∘r). It also proves the .md wording does not follow: descentCompression_not_multiplicative (ℤ×ℤ counterexample) and not_surjective_matrix_algHom (no surjective algebra map M_k → M_j over a field, 0<j<k). Proof Step 4 shows r_n onto, not 𝔡_n. Open: owner decision on the .md wording; repoint lean.ref to QOU.descentHom_surjective after #8977 merges.


## 2026-11-22 progress (PR #8999, 987570e0e)
Proved in descent-lemma.lean (lean-verify exit 0, axioms propext/Quot.sound/Classical.choice): descent surjective linear on End; surjective algebra hom on the commutant of e_n = ℓr (descentHom_surjective); not multiplicative on all End; no surjective M_k(K)→M_j(K), 0<j<k; Hopf adjoint-action equivariance of r, ℓ derived from Hopf-morphism equations and intertwining of induced actions; archimedean surjective StarAlgHom in a Hilbert-space model (ℓ isometry, r = ℓ†); tower corollary.
STILL OPEN (keep this bean open): (1) J¹(A) is not defined in Lean, and the claim that restriction yields a Frobenius-Hopf object with (C, A_{n-1}, τ) again a QuantumObservableUniverse (proof Steps 1-3) is unformalised; (2) the identification of Γ(J¹S_n, SU_q(2)) with the Hilbert-space operator algebras (the functor τ) is unformalised.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

2026-12-22 (thread "Prove cited descent and Bring results in Lean"): claimed. Target: T(A) = Sym_A(Omega^1) of a commutative Hopf algebra is a Hopf algebra over any commutative ring, with l and r Hopf maps, and the tower at every level (proof Step 1).

2026-12-22: done on a branch, waiting for the owner card (not merged). `MathlibExt/TangentHopfAlgebra.lean`: `TangentAlgebra.instHopfAlgebra` (T(A) = Sym_A(Omega^1) of a commutative Hopf algebra over any commutative ring), `retrHom_comp_inclHom` (l, r bialgebra maps, r l = id), `tower`, `towerRetr_towerIncl`, antipode compatibility. `MathlibExt/TangentHopfIntegral.lean`: `integral_eq_zero` (over a domain of characteristic zero, no nonzero left integral on T(A) once A has a nonzero tangent vector at the identity), which replaces the Sullivan citation. `descent-lemma.lean`: `tower_descentHom_surjective`, `tower_descent_intertwines`, `adEnd_of_comm` (adjoint action on a commutative Hopf algebra is the counit, so equivariance on the tower is automatic; now said in the lemma). Axioms propext, Classical.choice, Quot.sound; no sorry. Independent review: jet-prolongation pass, recursive-brane-tower pass, descent-lemma warn on one note, corrected after. Patch: /mnt/project-files/tangent-hopf-2026-12-22/tangent-hopf.patch. Remaining and not planned here: the identification of the section algebras with operator algebras (functor tau), stated as an assumption in the lemma. Follow-up content defects: qou-tj1x.

2026-12-22: draft PR #17438 (issue #17437) opened after the owner card "Open PR, correct the metric". Merging needs its own card.

2026-12-22: closed. PR #17438 merged 21:45Z (d2e1eaf5480d); lem:descent is proved by `tower_descentHom_surjective` and `tower_descent_intertwines` in descent-lemma.lean, standard axioms only.
