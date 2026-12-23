import QOU.Transcendental.MathlibExt.HalfPlaneGrowth.ExistsLog
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# The normalised logarithm

Where `Z` is within `1/2` of `1`, the logarithm differs from the principal one by a constant.

Step of `QOU.Transcendental.MathlibExt.HalfPlaneGrowth`; bean qou-pddf.

Archimedean step: T2 exists_log_bounded
-/

set_option autoImplicit false

namespace HalfPlaneGrowth

open Filter Topology Set Complex Metric

/-- The normalised logarithm: bounded where `Z` is close to `1`. -/
theorem exists_log_bounded {Z : ℂ → ℂ} {r σ₁ : ℝ} (hr : r ≤ σ₁)
    (hZ : DifferentiableOn ℂ Z {s | r < s.re}) (h0 : ∀ s : ℂ, r < s.re → Z s ≠ 0)
    (h1 : ∀ s : ℂ, σ₁ < s.re → ‖Z s - 1‖ ≤ 1 / 2) :
    ∃ L : ℂ → ℂ, DifferentiableOn ℂ L {s | r < s.re} ∧ (∀ s : ℂ, r < s.re → exp (L s) = Z s) ∧
      ∀ s : ℂ, σ₁ < s.re → ‖L s‖ ≤ 1 := by
  obtain ⟨L, hL, hexp⟩ := exists_log hZ h0
  have hor : IsOpen {s : ℂ | r < s.re} := isOpen_lt continuous_const continuous_re
  have ho : IsOpen {s : ℂ | σ₁ < s.re} := isOpen_lt continuous_const continuous_re
  have hd : ∀ s : ℂ, σ₁ < s.re → HasDerivAt (fun s => L s - log (Z s)) 0 s := fun s hs => by
    have hs' : r < s.re := hr.trans_lt hs
    have a := (hL.differentiableAt (hor.mem_nhds hs')).hasDerivAt
    have b := (hZ.differentiableAt (hor.mem_nhds hs')).hasDerivAt
    have hslit : Z s ∈ slitPlane := by
      have := mem_slitPlane_of_norm_lt_one (z := Z s - 1) ((h1 s hs).trans_lt (by norm_num))
      simpa using this
    have e : deriv Z s = Z s * deriv L s := by
      have h2 := a.cexp.congr_of_eventuallyEq
        (Filter.eventually_of_mem (hor.mem_nhds hs') fun w hw => (hexp w hw).symm)
      rw [h2.deriv, hexp s hs']
    convert a.sub (b.clog hslit) using 1
    rw [e]; field_simp [h0 s hs']; simp
  obtain ⟨k, hk⟩ := ho.exists_is_const_of_deriv_eq_zero (convex_halfSpace_re_gt σ₁).isPreconnected
    (fun s hs => (hd s hs).differentiableAt.differentiableWithinAt) (fun s hs => (hd s hs).deriv)
  have hk1 : exp k = 1 := by
    have hp : σ₁ < ((σ₁ + 1 : ℝ) : ℂ).re := by simp
    rw [← hk _ hp, exp_sub, hexp _ (hr.trans_lt hp), exp_log (h0 _ (hr.trans_lt hp)),
      div_self (h0 _ (hr.trans_lt hp))]
  refine ⟨fun s => L s - k, hL.sub_const _, fun s hs => by rw [exp_sub, hexp s hs, hk1, div_one],
    fun s hs => ?_⟩
  have : L s - k = log (1 + (Z s - 1)) := by rw [← hk s hs]; ring_nf
  simp only [this]
  refine (norm_log_one_add_half_le_self (h1 s hs)).trans ?_
  linarith [h1 s hs]

end HalfPlaneGrowth
