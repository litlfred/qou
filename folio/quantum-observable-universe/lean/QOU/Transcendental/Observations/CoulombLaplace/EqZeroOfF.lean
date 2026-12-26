import QOU.Transcendental.Observations.CoulombLaplace.NormFSqLe

/-!
# CoulombLaplace: `eq_zero_of_F`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLaplace`.

Archimedean step: T3 eq_zero_of_F
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {u : L2}

/-- If `F` vanishes on the half plane then `u = 0`. -/
theorem eq_zero_of_F {k : ℕ} (h : ∀ z ∈ H, lapl u k z = 0) : u = 0 := by
  have hall : ∀ n, ∀ z ∈ H, lapl u (k + n) z = 0 := by
    intro n
    induction n with
    | zero => exact h
    | succ n ih =>
      intro z hz
      have h1 := hasDerivAt_F u (k + n) hz
      have h2 : HasDerivAt (lapl u (k + n)) 0 z :=
        (hasDerivAt_const z (0 : ℂ)).congr_of_eventuallyEq
          (Filter.eventually_of_mem (isOpen_H.mem_nhds hz) ih)
      exact neg_eq_zero.1 (h1.unique h2)
  refine eq_zero_of_inner one_pos k fun Q => ?_
  induction Q using Polynomial.induction_on' with
  | add P Q hP hQ => rw [mul_add, expL2_add, inner_add_left, hP, hQ, add_zero]
  | monomial n a =>
    rw [← C_mul_X_pow_eq_monomial, show X ^ k * (C a * X ^ n) = C a * (X ^ (k + n) : ℝ[X]) by ring,
      expL2_smul, inner_smul_left, ← F_real u _ one_pos, hall n _ (by simp [H]), mul_zero]

end QOU.Transcendental.Observations.CoulombLaplace
