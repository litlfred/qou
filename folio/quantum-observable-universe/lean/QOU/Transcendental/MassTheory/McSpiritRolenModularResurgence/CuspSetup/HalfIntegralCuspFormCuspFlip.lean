import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspSetup.ExpFlip

/-!
# The function `G(t) = f(-d/c + t)` and its second expansion: `HalfIntegralCuspForm.cusp_flip`

A step of `CuspSetup`.

Archimedean step: T2 HalfIntegralCuspForm.cusp_flip
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real
open MathlibExt.SLTwoEntries (det_eq)

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- The constant of the second expansion. -/
noncomputable def HalfIntegralCuspForm.C₀ (γ : SL2Z) : ℂ :=
  F.ν γ * cutPow γ.c ((m : ℝ) + 1 / 2)

/-- `G(t) t^k = C₀ G'(-1/(c²t))`. -/
theorem HalfIntegralCuspForm.cusp_flip {γ : SL2Z} (hγ : γ ∈ Gamma0 N) (hc : γ.c ≠ 0) (ζ : ℂ)
    (h0 : 0 < ζ.im) (h1 : ζ.im < π) :
    F.at (-(γ.d / γ.c)) (exp ζ) * exp ((((m : ℝ) - 3 / 2 : ℝ) + 2) * ζ) =
      F.C₀ γ * F.at (γ.a / γ.c) (exp (invFlip (2 * Real.log |(γ.c : ℝ)|) ζ)) := by
  have hc' : (γ.c : ℂ) ≠ 0 := by exact_mod_cast hc
  have him : 0 < (exp ζ).im := by
    rw [exp_im]; exact mul_pos (Real.exp_pos _) (Real.sin_pos_of_pos_of_lt_pi h0 h1)
  have h2 := F.modular γ hγ (-(γ.d / γ.c) + exp ζ) (by
    show 0 < (-((γ.d : ℂ) / γ.c) + exp ζ).im
    rw [show (-((γ.d : ℂ) / γ.c)) = ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) by push_cast; rfl,
      add_im, ofReal_im, zero_add]; exact him)
  have e1 : (γ.c : ℂ) * (-(γ.d / γ.c) + exp ζ) + γ.d = γ.c * exp ζ := by field_simp; ring
  have em : moebius γ (-(γ.d / γ.c) + exp ζ) = γ.a / γ.c - 1 / ((γ.c : ℂ) ^ 2 * exp ζ) := by
    have h : (γ.a : ℂ) * γ.d - γ.b * γ.c = 1 := by exact_mod_cast det_eq γ
    have h' := exp_ne_zero ζ
    rw [moebius, e1]; field_simp; linear_combination -h
  rw [em, e1, show ((m : ℂ) + 1 / 2) =
    (((m : ℝ) + 1 / 2 : ℝ) : ℂ) by push_cast; ring, intCast_mul_cpow hc _ h0 h1] at h2
  rw [HalfIntegralCuspForm.at, h2, exp_flip hc, HalfIntegralCuspForm.at, ← sub_eq_add_neg,
    HalfIntegralCuspForm.C₀]
  have e2 : exp (-(((m : ℝ) + 1 / 2 : ℝ) * ζ)) * exp ((((m : ℝ) - 3 / 2 : ℝ) + 2) * ζ) = 1 := by
    rw [← exp_add, ← exp_zero]; congr 1; push_cast; ring
  linear_combination F.ν γ * cutPow γ.c ((m : ℝ) + 1 / 2) *
    F.f (γ.a / γ.c - 1 / ((γ.c : ℂ) ^ 2 * exp ζ)) * e2

end QOU.MassTheory.McSpiritRolenModularResurgence
