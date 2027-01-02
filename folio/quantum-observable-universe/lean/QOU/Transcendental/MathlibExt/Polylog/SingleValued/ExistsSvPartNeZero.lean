import QOU.Transcendental.MathlibExt.Polylog.Basic.RePolylogOfReal
import QOU.Transcendental.MathlibExt.Polylog.Basic.SummableRealTermOfAbsLe
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.TendstoPolylogBoundary
import QOU.Transcendental.MathlibExt.Polylog.SingleValued.ReflectedPolylogInv

/-!
# `SingleValued`, `exists_svPart_boundaryPolylog_ne_zero`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 exists_svPart_boundaryPolylog_ne_zero
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- In the weights of the wrong parity the part that `D_n` keeps is not zero at some point of the circle. -/
theorem exists_svPart_boundaryPolylog_ne_zero {n m : ℕ} (hm : 1 ≤ m) (hp : Even m ↔ ¬Even n) :
    ∃ u : ℂ, ‖u‖ = 1 ∧ u ≠ 1 ∧ svPart n (boundaryPolylog m u) ≠ 0 := by
  by_cases h : Even n
  · have hmo : ¬Even m := fun h' => hp.1 h' h
    refine ⟨I, by simp, fun h' => by simpa using congrArg re h', ?_⟩
    rw [svPart, if_pos h, imLm_coe]
    match m with
    | 0 => omega
    | 1 =>
      rw [boundaryPolylog, neg_im, log_im, neg_ne_zero, Ne, arg_eq_zero_iff]
      rintro ⟨-, h'⟩
      simp at h'
    | m + 2 => exact (im_polylog_pos_of_norm_le (by omega) (by simp) (by simp)).ne'
  · have hme : Even m := hp.2 h
    refine ⟨-1, by simp, by norm_num [Complex.ext_iff], ?_⟩
    rw [svPart, if_neg h, reLm_coe]
    match m with
    | 0 => omega
    | 1 => exact absurd hme (by decide)
    | m + 2 =>
      rw [boundaryPolylog]
      have h1 := polylog_add_polylog_neg (m := m + 2) (by omega) (z := 1) (by simp)
      have h2 : 1 ≤ (polylog (m + 2) (1 : ℂ)).re := by
        have h3 := re_polylog_ofReal (m + 2) 1
        rw [ofReal_one] at h3
        rw [h3]
        have h4 := (summable_realTerm_of_abs_le (x := 1) (by simp) (s := m + 2) (by omega))
        have := h4.sum_le_tsum {0} (fun i _ => by rw [realTerm]; positivity)
        simpa [realTerm, realPolylog] using this
      rw [one_pow] at h1
      have h5 : (2 : ℂ) / 2 ^ (m + 2) = (((2 : ℝ) / 2 ^ (m + 2) : ℝ) : ℂ) := by push_cast; rfl
      have h6 := congrArg re h1
      rw [h5, add_re, re_ofReal_mul] at h6
      have h7 : (2 : ℝ) / 2 ^ (m + 2) ≤ 1 / 2 := by
        rw [div_le_div_iff₀ (by positivity) (by norm_num), one_mul, pow_add]
        nlinarith [one_le_pow₀ (M₀ := ℝ) (a := 2) (by norm_num) (n := m)]
      nlinarith

end Polylog
