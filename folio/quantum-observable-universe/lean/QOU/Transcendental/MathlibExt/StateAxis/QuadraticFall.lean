import QOU.Transcendental.MathlibExt.StateAxis.PhaseDeriv
import QOU.Transcendental.MathlibExt.StateHeight.SecondOrder

/-!
# The quadratic fall along the steepest direction

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 quadratic_fall
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **Along the real direction** through a critical point with a negative second derivative, the exponent is at most `upper(r) − κx²`. -/
theorem quadratic_fall (A : ℕ) (m : ℝ) {r : ℂ} {a : ℝ} (hr : 0 < r.im) (ha : a < 0) (h2 : HasDerivAt (upperDer A m) a r)
    (h0 : upperDer A m r = 0) : ∃ η > 0, ∀ x : ℝ, |x| ≤ η → (phase A m (r + x) - phase A m r).re ≤ -(-a / 4) * x ^ 2 := by
  have h1 : ∀ᶠ z in 𝓝 r, HasDerivAt (phase A m) (upperDer A m z) z := by
    filter_upwards [(isOpen_lt continuous_const continuous_im).mem_nhds hr] with z hz using (phase_deriv A m hz).1
  have one : ∀ u : ℝ, u ^ 2 = 1 → ∀ᶠ h : ℝ in 𝓝[>] 0, (phase A m (r + h * u) - phase A m r).re ≤ -(-a / 4) * h ^ 2 := fun u hu => by
    have k := (continuous_re.tendsto _).comp (Complex.StateHeight.second_order h1 h2 h0 u)
    have e : (a * (u : ℂ) ^ 2 / 2 : ℂ).re = a / 2 := by
      rw [show (a * (u : ℂ) ^ 2 / 2 : ℂ) = ((a * u ^ 2 / 2 : ℝ) : ℂ) by push_cast; ring, ofReal_re, hu, mul_one]
    rw [e] at k
    filter_upwards [k.eventually (gt_mem_nhds (show a / 2 < a / 4 by linarith)), self_mem_nhdsWithin] with h hh hp
    have hp : 0 < h := hp
    rw [Function.comp_apply, ← ofReal_pow, div_ofReal_re, div_lt_iff₀ (by positivity)] at hh
    linarith
  obtain ⟨η, η0, hη⟩ := mem_nhdsGT_iff_exists_Ioc_subset.1 ((one 1 (by norm_num)).and (one (-1) (by norm_num)))
  refine ⟨η, η0, fun x hx => ?_⟩
  rcases lt_trichotomy x 0 with h | rfl | h
  · have := (hη ⟨neg_pos.2 h, by rwa [← abs_of_neg h]⟩).2
    rw [neg_sq, show r + ((-x : ℝ) : ℂ) * ((-1 : ℝ) : ℂ) = r + x by push_cast; ring] at this
    exact this
  · simp
  · have := (hη ⟨h, by rwa [← abs_of_pos h]⟩).1
    rwa [ofReal_one, mul_one] at this

end Complex.StateAxis
