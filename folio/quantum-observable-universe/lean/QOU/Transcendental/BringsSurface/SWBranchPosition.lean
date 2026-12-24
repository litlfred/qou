import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Order.IntermediateValue
import QOU.Core.SWBranchLocus

/-!
# Two of the six Seiberg–Witten branch points lie on the unit circle

Bean `qou-w8z3`, the "2 + 4" step of `prf:sw-period-residue-sum`. The branch points are the zeros
of `Δ(z) = 16z⁶ + 24z⁵ + 35z⁴ + 50z³ + 35z² + 24z + 16`, and `z⁻³ Δ(z) = C(z + z⁻¹)` with
`C(w) = 16w³ + 24w² - 13w + 2` (`QOU.Core.SWBranchLocus.branch_reduction`). The real root `w₀` of
`C` lies in `(-2, -1)`; it is the only real root (`QOU.Core.SWBranchLocus.cubic_root_unique`, over
an ordered ring). A zero `z` of `Δ` with `|z| = 1` has `z⁻¹ = z̄`, so `z + z⁻¹ = 2 Re z` is a real
root of `C`, hence equals `w₀`; this pins `z` to `w₀/2 ± i √(1 - w₀²/4)`. Conversely these two
conjugate points are zeros of `Δ` on the unit circle. With the six distinct zeros of `Δ`
(`branchPoly_separable`) the other four lie off the circle, in reciprocal pairs
(`branch_palindromic`).

Archimedean step: T3 branch_points_on_unit_circle (the existence of the real root of `C` by the
intermediate value theorem; the rest is algebra in `ℂ`).
-/

namespace QOU.Transcendental.Brings.SWBranchPosition

open Complex QOU.Core.SWBranchLocus

/-- **The 2 + 4 position of the branch points.** `C` has a unique real root `w₀`, and it lies in
`(-2, -1)`. Exactly two zeros of `Δ` lie on the unit circle: the point
`z₁ = w₀/2 + i √(1 - w₀²/4)`, with `Im z₁ > 0` and `z₁ + z₁⁻¹ = w₀`, and its conjugate
`z̄₁ = z₁⁻¹`. -/
theorem branch_points_on_unit_circle :
    ∃ w₀ : ℝ, -2 < w₀ ∧ w₀ < -1 ∧ cubic w₀ = 0 ∧ (∀ w : ℝ, cubic w = 0 → w = w₀) ∧
      ∃ z₁ : ℂ, z₁ = ⟨w₀ / 2, Real.sqrt (1 - (w₀ / 2) ^ 2)⟩ ∧ ‖z₁‖ = 1 ∧ 0 < z₁.im ∧
        z₁ + z₁⁻¹ = (w₀ : ℂ) ∧
        branch z₁ = 0 ∧ branch ((starRingEnd ℂ) z₁) = 0 ∧
        ∀ z : ℂ, branch z = 0 → ‖z‖ = 1 → z = z₁ ∨ z = (starRingEnd ℂ) z₁ := by
  -- the real root, by the intermediate value theorem on [-2, -243/125]
  have hcont : ContinuousOn (fun w : ℝ => cubic w) (Set.Icc (-2) (-243/125)) := by
    unfold cubic; fun_prop
  have hmem : (0 : ℝ) ∈ Set.Ioo (cubic (-2 : ℝ)) (cubic (-243/125 : ℝ)) := by
    unfold cubic; constructor <;> norm_num
  obtain ⟨w₀, ⟨hlo, hhi⟩, hw₀⟩ := intermediate_value_Ioo (by norm_num) hcont hmem
  have hw₀ : cubic w₀ = 0 := hw₀
  have huniq : ∀ w : ℝ, cubic w = 0 → w = w₀ := fun w hw =>
    cubic_root_unique w w₀ (by linarith) hw₀ hw
  -- a unit complex number: its inverse is its conjugate
  have hinv : ∀ z : ℂ, ‖z‖ = 1 → z⁻¹ = (starRingEnd ℂ) z := by
    intro z hz
    have hn : normSq z = 1 := by rw [normSq_eq_norm_sq, hz, one_pow]
    rw [inv_def, hn]; simp
  have hsum : ∀ z : ℂ, ‖z‖ = 1 → z + z⁻¹ = ((2 * z.re : ℝ) : ℂ) := by
    intro z hz; rw [hinv z hz, add_conj]
  have hne : ∀ z : ℂ, ‖z‖ = 1 → z ≠ 0 := by
    intro z hz h; rw [h, norm_zero] at hz; exact zero_ne_one hz
  have hcast : ∀ w : ℝ, cubic (w : ℂ) = ((cubic w : ℝ) : ℂ) := by
    intro w; unfold cubic; push_cast; ring
  -- a zero of `Δ` is a zero of `C` at `z + z⁻¹`, and conversely
  have hred : ∀ z : ℂ, z ≠ 0 → (branch z = 0 ↔ cubic (z + z⁻¹) = 0) := by
    intro z hz
    rw [← branch_reduction z z⁻¹ (mul_inv_cancel₀ hz)]
    constructor
    · intro h; rw [h, mul_zero]
    · intro h; exact (mul_eq_zero.mp h).resolve_left (pow_ne_zero _ (inv_ne_zero hz))
  -- the two points on the circle
  set s : ℝ := Real.sqrt (1 - (w₀ / 2) ^ 2) with hs
  have hpos : 0 < 1 - (w₀ / 2) ^ 2 := by nlinarith
  have hs0 : 0 < s := Real.sqrt_pos.mpr hpos
  have hs2 : s ^ 2 = 1 - (w₀ / 2) ^ 2 := Real.sq_sqrt hpos.le
  set z₁ : ℂ := ⟨w₀ / 2, s⟩ with hz₁
  have hnorm : ∀ z : ℂ, z.re = w₀ / 2 → (z.im = s ∨ z.im = -s) → ‖z‖ = 1 := by
    intro z hre him
    have : normSq z = 1 := by
      rw [normSq_apply, hre]; rcases him with h | h <;> rw [h] <;> nlinarith
    have h2 : ‖z‖ ^ 2 = 1 := by rw [← normSq_eq_norm_sq, this]
    rw [← Real.sqrt_sq (norm_nonneg z), h2, Real.sqrt_one]
  have hroot : ∀ z : ℂ, z.re = w₀ / 2 → (z.im = s ∨ z.im = -s) → branch z = 0 := by
    intro z hre him
    have hz := hnorm z hre him
    rw [hred z (hne z hz), hsum z hz, hre, show 2 * (w₀ / 2) = w₀ by ring, hcast, hw₀,
      ofReal_zero]
  refine ⟨w₀, by linarith, by linarith, hw₀, huniq, z₁, rfl, hnorm z₁ rfl (Or.inl rfl), hs0, ?_,
    hroot z₁ rfl (Or.inl rfl), hroot _ (by simp [hz₁]) (Or.inr (by simp [hz₁])), ?_⟩
  · rw [hsum z₁ (hnorm z₁ rfl (Or.inl rfl))]; congr 1; show 2 * (w₀ / 2) = w₀; ring
  · intro z hz hz1
    have hre : 2 * z.re = w₀ := by
      apply huniq
      rw [← ofReal_inj, ← hcast, ← hsum z hz1, ofReal_zero, ← hred z (hne z hz1)]
      · exact hz
    have hn : z.re ^ 2 + z.im ^ 2 = 1 := by
      have := normSq_eq_norm_sq z; rw [hz1, normSq_apply] at this; nlinarith
    have him : z.im ^ 2 = s ^ 2 := by rw [hs2]; nlinarith
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp him with h | h
    · left; apply Complex.ext <;> simp [hz₁] <;> linarith
    · right; apply Complex.ext <;> simp [hz₁] <;> linarith

end QOU.Transcendental.Brings.SWBranchPosition
