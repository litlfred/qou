import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.LinearEqOnOfHasDerivWithinAt
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.ExistsIsFundSol

/-!
# `LinearODE`: on a vector where the coefficient acts as a scalar, so does the solution

Let `U` be the fundamental solution of `U' = X U` and `e` an element on which `X t` acts as the
scalar `s t`: `X t e = s t • e`. Then `U t e = g t • e`, where `g` is the
fundamental solution of the scalar equation `g' = s g`. Both `t ↦ U t e` and `t ↦ g t • e` solve
`W' = X W` with `W 0 = e`, so they agree (`linear_eqOn_of_hasDerivWithinAt`).

For the KZ equation: on the symmetric corner of a block every residue acts as one scalar, so the
transport along a half-turn acts there as a scalar too. Step 2b of the higher-spin Drinfeld–Kohno
plan (`docs/audits/2026-12-20-drinfeld-kohno-higher-spin-plan.md`, bean `qou-86jb`).

Archimedean step: T3 IsFundSol.mul_eq_smul_of_mul_eq_smul
-/

open Set

namespace KZHolonomy

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- **The solution acts as a scalar where the coefficient does.** If `X t e = s t • e`, then `U t e = g t • e`, with `g` the fundamental solution of `g' = s g`. -/
theorem IsFundSol.mul_eq_smul_of_mul_eq_smul {X U : ℝ → A} (hX : ContinuousOn X (Icc 0 1))
    (hU : IsFundSol X U) {s g : ℝ → ℂ} (hg : IsFundSol s g) {e : A}
    (hXe : ∀ t ∈ Icc (0:ℝ) 1, X t * e = s t • e) :
    ∀ t ∈ Icc (0:ℝ) 1, U t * e = g t • e := by
  have h := linear_eqOn_of_hasDerivWithinAt hX (W := fun t => U t * e) (W' := fun t => g t • e)
    (fun t ht => ((hU.2 t ht).mul_const e).congr_deriv (by rw [mul_assoc]))
    (fun t ht => ((hg.2 t ht).smul_const e).congr_deriv (by
      rw [mul_smul_comm, hXe t ht, smul_smul, mul_comm]))
    (by simp only [hU.1, hg.1, one_mul, one_smul])
  exact fun t ht => h ht

end KZHolonomy
