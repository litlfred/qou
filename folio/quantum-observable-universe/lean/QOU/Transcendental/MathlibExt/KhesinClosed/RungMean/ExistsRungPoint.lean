import QOU.Transcendental.MathlibExt.KhesinClosed.RungMean.GaussSelf

/-!
# The mean of the absolute Gauss integral of a curve and a random segment: `exists_rung_point`

One step towards `rung_left`; see `RungMean.lean`.

Archimedean step: T2 exists_rung_point
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]
variable [IsManifold I ∞ M]

/-- The density at one pair of times. -/
lemma exists_rung_point {k l : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (hl : SmoothChart I l) {x₀ x₁ : M} (hkx : InChart I k x₀) (hlx : InChart I l x₁) {r : ℝ}
    (hr : 1 ≤ r) (R : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ a : ℝ → M, ∀ q m : R3, nrm q ≤ r → nrm m ≤ r →
      ∀ A : ℝ, ∀ s, MDifferentiableAt 𝓘(ℝ, ℝ) I a s → a s ∈ chartCBall l R →
        ‖deriv (fun t => l (a t)) s‖ ≤ A → ∀ t ∈ Icc (0 : ℝ) 1, cseg k q m t ∈ chartCBall l R →
          ‖gauss (l (a s)) (l (cseg k q m t)) (deriv (fun t => l (a t)) s)
            (deriv (fun t => l (cseg k q m t)) t)‖ₑ ≤ C * (ENNReal.ofReal A +
              (chartCBall k (r + 1)).indicator (fun x =>
                rungU (k x - q) (deriv (fun t => k (a t)) s) (m - q) t) (a s)) := by
  obtain ⟨C, hC, h⟩ := exists_gauss_rung hk hl hkx hlx r R
  refine ⟨ENNReal.ofReal (C * (2 * r + 1)), ENNReal.ofReal_ne_top,
    fun a q m hq hm A s hs hsl hA t ht htl => ?_⟩
  have hA0 : 0 ≤ A := (norm_nonneg _).trans hA
  set X := a s
  set V := deriv (fun t => l (a t)) s
  set v := deriv (fun t => k (a t)) s with hv
  have hη : k (cseg k q m t) = q + t • (m - q) := chart_cseg hk.target q m t
  have hsrc : cseg k q m t ∈ k.source := hk.symm_mem _
  have hw : deriv (fun t => l (cseg k q m t)) t =
      fderiv ℝ (fun z => l (k.symm z)) (q + t • (m - q)) (m - q) := by
    rw [deriv_change hk hl ((contMDiff_cseg hk q m t).mdifferentiableAt one_ne_zero) hsrc htl.1,
      hη, deriv_cseg hk.target]
  rw [hw]
  change ‖gauss (l X) (l (k.symm (q + t • (m - q)))) V _‖ₑ ≤ _
  rcases eq_or_ne X (k.symm (q + t • (m - q))) with h0 | h0
  · rw [h0, gauss_self]; simp
  have h1 := h X hsl V v (fun hX => deriv_change hk hl hs hX.1 hsl.1) (q + t • (m - q)) (m - q)
    (nrm_segment_le hq hm ht) htl h0
  have hwr : ‖m - q‖ ≤ 2 * r := (norm_sub_le _ _).trans (by
    linarith [(norm_le_nrm m).trans hm, (norm_le_nrm q).trans hq])
  have h2 : ∀ x : M, k x - (q + t • (m - q)) = k x - q - t • (m - q) := fun x => by abel
  rw [Real.enorm_eq_ofReal_abs]
  refine (ENNReal.ofReal_le_ofReal h1).trans ?_
  by_cases hXk : X ∈ chartCBall k (r + 1)
  · rw [indicator_of_mem hXk, indicator_of_mem hXk, rungU, h2, ← ENNReal.ofReal_mul (norm_nonneg _),
      ← ENNReal.ofReal_add (by positivity) (by positivity), ← ENNReal.ofReal_add hA0
        (by positivity), ← ENNReal.ofReal_mul (by positivity)]
    refine ENNReal.ofReal_le_ofReal ?_
    rw [mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ hC
    set D := k X - q - t • (m - q)
    have e1 : ‖V‖ * ‖m - q‖ ≤ (2 * r) * A := by
      rw [mul_comm]; exact mul_le_mul hwr hA (norm_nonneg _) (by linarith)
    have e2 : ‖v‖ * ‖m - q‖ / ‖D‖ ≤ (2 * r) * (‖v‖ * ‖D‖⁻¹) := by
      rw [div_eq_mul_inv, mul_comm ‖v‖, mul_assoc]
      exact mul_le_mul_of_nonneg_right hwr (by positivity)
    have e3 : 0 ≤ |det3 D v (m - q)| / ‖D‖ ^ 3 := by positivity
    have e4 : 0 ≤ ‖v‖ * ‖D‖⁻¹ := by positivity
    nlinarith
  · rw [indicator_of_notMem hXk, indicator_of_notMem hXk, add_zero, add_zero,
      ← ENNReal.ofReal_mul (by positivity)]
    refine ENNReal.ofReal_le_ofReal ?_
    rw [mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ hC
    have := mul_le_mul hA hwr (norm_nonneg _) hA0
    linarith

end

end MathlibExt.KhesinClosed
