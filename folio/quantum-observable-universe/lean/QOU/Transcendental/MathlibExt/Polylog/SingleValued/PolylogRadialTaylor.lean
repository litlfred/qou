import QOU.Transcendental.MathlibExt.Polylog.SingleValued.IsLittleOPowSucc
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.TendstoPolylogBoundary

/-!
# `SingleValued`, `polylog_radial_taylor`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 polylog_radial_taylor
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- **Radial Taylor expansion.** `Li_m(eᵗ u) = ∑_{i ≤ m} tⁱ/i! · Li_{m-i}(u) + o(tᵐ)` as `t → 0` from the left, for `|u| = 1`, `u ≠ 1`. -/
theorem polylog_radial_taylor (m : ℕ) {u : ℂ} (hu : ‖u‖ = 1) (h1 : u ≠ 1) :
    (fun t : ℝ => polylog m (Complex.exp t * u) - ∑ i ∈ Finset.range (m + 1), (t : ℂ) ^ i / (i.factorial : ℂ) * boundaryPolylog (m - i) u)
      =o[𝓝[<] 0] fun t : ℝ => t ^ m := by
  have hu0 : u ≠ 0 := by rintro rfl; simp at hu
  induction m with
  | zero =>
    simp only [pow_zero]
    refine (isLittleO_one_iff ℝ).2 ?_
    simpa using (tendsto_polylog_boundary 0 hu h1).sub_const (boundaryPolylog 0 u)
  | succ m ih =>
    refine isLittleO_pow_succ_of_hasDerivAt ?_ (fun t ht => ?_) ih
    · have h2 : Continuous fun t : ℝ => ∑ i ∈ Finset.range (m + 1 + 1), (t : ℂ) ^ i / (i.factorial : ℂ) * boundaryPolylog (m + 1 - i) u := by
        fun_prop
      have h3 := (tendsto_polylog_boundary (m + 1) hu h1).sub ((h2.tendsto 0).mono_left (nhdsWithin_le_nhds (s := Set.Iio 0)))
      rw [Finset.sum_range_succ'] at h3
      simpa using h3
    · have hz : ‖Complex.exp t * u‖ < 1 := by rw [norm_exp_mul_of_norm_one hu]; exact (by simpa using ht)
      have hz0 : Complex.exp t * u ≠ 0 := mul_ne_zero (Complex.exp_ne_zero _) hu0
      have h2 := (hasDerivAt_polylog (s := m + 1) (by omega) hz hz0).comp (t : ℂ) ((Complex.hasDerivAt_exp (t : ℂ)).mul_const u)
      rw [div_mul_cancel₀ _ hz0, Nat.add_sub_cancel] at h2
      refine h2.comp_ofReal.sub ?_
      simp only [Finset.sum_range_succ' _ (m + 1)]
      have h3 : ∀ i ∈ Finset.range (m + 1), HasDerivAt
          (fun s : ℝ => (s : ℂ) ^ (i + 1) / ((i + 1).factorial : ℂ) * boundaryPolylog (m + 1 - (i + 1)) u)
          ((t : ℂ) ^ i / (i.factorial : ℂ) * boundaryPolylog (m - i) u) t := fun i _ => by
        have h4 := ((((hasDerivAt_pow (i + 1) (t : ℂ)).div_const ((i + 1).factorial : ℂ)).mul_const
          (boundaryPolylog (m + 1 - (i + 1)) u))).comp_ofReal
        refine h4.congr_deriv ?_
        rw [show i + 1 - 1 = i by omega, show m + 1 - (i + 1) = m - i by omega, Nat.factorial_succ]
        have : ((i : ℂ) + 1) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero i
        have h5 : (i.factorial : ℂ) ≠ 0 := by exact_mod_cast i.factorial_ne_zero
        push_cast
        field_simp
      have h5 := (HasDerivAt.fun_sum h3).add_const ((t : ℂ) ^ 0 / ((0 : ℕ).factorial : ℂ) * boundaryPolylog (m + 1 - 0) u)
      simpa using h5

end Polylog
