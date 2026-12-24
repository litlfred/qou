import QOU.Transcendental.Observations.CoulombLaplace.FReal

/-!
# CoulombLaplace: `norm_F_sq_le`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLaplace`.

Archimedean step: T3 norm_F_sq_le
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {u : L2}

/-- The Cauchy–Schwarz bound: `|F(z)|² ≤ ‖u‖² ∫ r^{2k} e^{−2 Re z · r}`. -/
theorem norm_F_sq_le (u : L2) (k : ℕ) {z : ℂ} (hz : 0 < z.re) :
    ‖lapl u k z‖ ^ 2 * (2 * z.re) ^ (2 * k + 1) ≤ ‖u‖ ^ 2 * (2 * k).factorial := by
  -- replace `u` by `|u|` and use the inner product with the real kernel
  have hv : MemLp (fun r => ((‖u r‖ : ℝ) : ℂ)) 2 (volume.restrict (Ioi 0)) :=
    (Lp.memLp u).norm.ofReal
  let v : L2 := hv.toLp _
  have hvn : ‖v‖ = ‖u‖ := by
    refine le_antisymm (Lp.norm_le_norm_of_ae_le ?_) (Lp.norm_le_norm_of_ae_le ?_) <;>
    · filter_upwards [hv.coeFn_toLp] with r h1
      simp [v, h1]
  have h1 : ‖lapl u k z‖ ≤ ‖⟪expL2 hz (X ^ k), v⟫‖ := by
    have e : ⟪expL2 hz (X ^ k), v⟫ = ((∫ r in Ioi 0, expPoly z.re (X ^ k) r * ‖u r‖ : ℝ) : ℂ) := by
      rw [L2.inner_def, ← integral_complex_ofReal]
      refine integral_congr_ae ?_
      filter_upwards [(expPoly_memLp hz (X ^ k)).coeFn_toLp, hv.coeFn_toLp] with r h1 h2
      simp only [v]
      rw [expL2, h1, h2]; simp [mul_comm]
    rw [e, Complex.norm_real]
    refine (norm_integral_le_of_norm_le (bound_integrable u k hz) ?_).trans (le_abs_self _)
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
    rw [norm_mul, norm_kernel k z hr]
  have h2 := h1.trans (norm_inner_le_norm (𝕜 := ℂ) (expL2 hz (X ^ k)) v)
  have h3 : ‖expL2 hz (X ^ k)‖ ^ 2 * (2 * z.re) ^ (2 * k + 1) = (2 * k).factorial := by
    have h4 := inner_expL2 hz hz (X ^ k) (X ^ k)
    rw [inner_self_eq_norm_sq_to_K] at h4
    have h5 : ‖expL2 hz (X ^ k)‖ ^ 2 = expInt (add_pos hz hz) (X ^ k * X ^ k) :=
      Complex.ofReal_injective (by rw [Complex.ofReal_pow]; exact h4)
    have h6 := CoulombRadialIntegralReal.radialReal_X_pow (a := 0) (by norm_num) (add_pos hz hz)
      (2 * k)
    rw [h5, ← pow_add, ← two_mul k, expInt, h6, two_mul z.re]
    have e : (0 : ℝ) + ((2 * k : ℕ) : ℝ) + 1 = ((2 * k + 1 : ℕ) : ℝ) := by push_cast; ring
    rw [e, Real.rpow_natCast, Nat.cast_add, Nat.cast_one, Real.Gamma_nat_eq_factorial,
      one_div, inv_pow]
    have : (z.re + z.re) ^ (2 * k + 1) ≠ 0 := by positivity
    field_simp
  calc ‖lapl u k z‖ ^ 2 * (2 * z.re) ^ (2 * k + 1)
      ≤ (‖expL2 hz (X ^ k)‖ * ‖v‖) ^ 2 * (2 * z.re) ^ (2 * k + 1) := by gcongr
    _ = ‖v‖ ^ 2 * (‖expL2 hz (X ^ k)‖ ^ 2 * (2 * z.re) ^ (2 * k + 1)) := by ring
    _ = _ := by rw [h3, hvn]

end QOU.Transcendental.Observations.CoulombLaplace
