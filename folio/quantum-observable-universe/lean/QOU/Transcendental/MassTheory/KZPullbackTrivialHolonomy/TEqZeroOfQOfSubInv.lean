import QOU.Transcendental.MassTheory.KZPullbackGeneratorsKZ

/-!
# `KZPullbackTrivialHolonomy`, step 1 of 6: `t_eq_zero_of_qOf_sub_inv`

Split from `QOU.Transcendental.MassTheory.KZPullbackTrivialHolonomy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 t_eq_zero_of_qOf_sub_inv
-/

namespace QOU.Mass.KZPullbackTrivial

open QOU.Mass.KZPullbackKZ QOU.Mass.KohnoAssembly QOU.MathlibExt.OcneanuTrace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- `q = e^t` with `t` real equals its own inverse only at `t = 0`. -/
theorem t_eq_zero_of_qOf_sub_inv {t : ℝ} (h : qOf t - (qOf t)⁻¹ = 0) : t = 0 := by
  rw [qOf_eq] at h
  have h' : ((Real.exp t - (Real.exp t)⁻¹ : ℝ) : ℂ) = 0 := by
    rw [Complex.ofReal_sub, Complex.ofReal_inv]; exact h
  have hr : Real.exp t - (Real.exp t)⁻¹ = 0 := by exact_mod_cast h'
  have hpos := Real.exp_pos t
  have hsq : Real.exp t * Real.exp t = 1 := by
    field_simp at hr; nlinarith [hr]
  have h2 : Real.exp (t + t) = Real.exp 0 := by rw [Real.exp_add, hsq, Real.exp_zero]
  have := Real.exp_injective h2
  linarith
end QOU.Mass.KZPullbackTrivial
