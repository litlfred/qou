import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.LinearEqOnOfHasDerivWithinAt

/-!
# `LinearODE`: a fundamental solution commutes with what its coefficient commutes with

If `u` commutes with the coefficient `X t` at every time, then `t ↦ u U(t)` and `t ↦ U(t) u`
solve the same linear equation `W' = X W` with the same initial value `u`, so they are equal
(`linear_eqOn_of_hasDerivWithinAt`). Step 2b of the higher-spin Drinfeld–Kohno plan
(`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`, bean `qou-86jb`): with it, the
KZ braid representation commutes with every operator that commutes with the residues and with
the permutation action, such as the symmetriser of each block (`kzBraidRepOf_commute`).

Archimedean step: T3 IsFundSol.commute
-/

open Set

namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

/-- **A fundamental solution commutes with every `u` that commutes with its coefficient.** -/
theorem IsFundSol.commute {X U : ℝ → A} (hX : ContinuousOn X (Icc 0 1)) (hU : IsFundSol X U)
    {u : A} (hu : ∀ t ∈ Icc (0:ℝ) 1, Commute u (X t)) :
    ∀ t ∈ Icc (0:ℝ) 1, Commute u (U t) := by
  have h := linear_eqOn_of_hasDerivWithinAt hX (W := fun t => u * U t) (W' := fun t => U t * u)
    (fun t ht => ((hU.2 t ht).const_mul u).congr_deriv (by
      rw [← mul_assoc, (hu t ht).eq, mul_assoc]))
    (fun t ht => ((hU.2 t ht).mul_const u).congr_deriv (by rw [mul_assoc]))
    (by simp only [hU.1, mul_one, one_mul])
  exact fun t ht => h ht

end KZHolonomy
