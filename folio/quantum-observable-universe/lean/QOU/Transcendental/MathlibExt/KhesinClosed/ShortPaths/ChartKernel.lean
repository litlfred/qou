import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.ChartExit
import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.KapOfMem

/-!
# The inverse-square bound in a chart

Let `K` be a kernel with the bound `1/r²` (`HasInverseSquareBound`): for `x ≠ y` some path from `x`
to `y` has `|K x y v w| · length² ≤ C · |v| · |w|`. Every path from the chart ball of radius `ρ`
has length at least a constant times the smaller of `1` and the chart distance
(`ofReal_min_le_curveLength`), or at least a constant if its end leaves the ball of radius `ρ + 1`
(`ofReal_le_curveLength_of_exit`). So in the chart, `|K x y v w|` is at most a constant times
`(kap k (ρ + 1) x y + 1) · |v| · |w|`, where `kap` is the chart Gauss kernel `1 / (4π |k x - k y|²)`
on the ball (`exists_enorm_kernel_le`).

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- From a lower bound `e` on the length of the path in `HasInverseSquareBound`. -/
lemma abs_mul_sq_le {a e C₀ l : ℝ} {L : ℝ≥0∞} (he : 0 ≤ e) (hl : 0 ≤ l)
    (hL : ENNReal.ofReal e ≤ L) (hK : ENNReal.ofReal |a| * L ^ 2 ≤ ENNReal.ofReal (C₀ * l)) :
    |a| * e ^ 2 ≤ max C₀ 0 * l := by
  have h1 : ENNReal.ofReal (|a| * e ^ 2) ≤ ENNReal.ofReal (C₀ * l) := by
    rw [ENNReal.ofReal_mul (abs_nonneg _), ENNReal.ofReal_pow he]
    exact le_trans (mul_le_mul_left' (pow_le_pow_left₀ (zero_le _) hL 2) _) hK
  rcases ENNReal.ofReal_le_ofReal_iff'.1 h1 with h | h
  · exact h.trans (mul_le_mul_of_nonneg_right (le_max_left _ _) hl)
  · have h0 : |a| * e ^ 2 = 0 := le_antisymm h (by positivity)
    rw [h0]; positivity

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {G : Metric2 I M} {k : OpenPartialHomeomorph M R3}

/-- **The inverse-square bound in a chart.** -/
theorem exists_enorm_kernel_le (hG : IsMetric G) (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) (ρ : ℝ) {K : Kernel I M} (hK : HasInverseSquareBound G K) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ x y : M, x ∈ chartCBall k ρ → x ≠ y →
      ∀ (v : TangentSpace I x) (w : TangentSpace I y),
        ‖K x y v w‖ₑ ≤ ENNReal.ofReal (C * (len G x v * len G y w)) * (kap k (ρ + 1) x y + 1) := by
  obtain ⟨C₀, hC₀⟩ := hK
  obtain ⟨c, hc, hmin⟩ := ofReal_min_le_curveLength hG hk hx ρ
  obtain ⟨c₀, hc₀, hexit⟩ := ofReal_le_curveLength_of_exit hG hk hx ρ
  set e := min c c₀ with he_def
  have he : 0 < e := lt_min hc hc₀
  set D := max C₀ 0 / e ^ 2 * (1 + 36 * Real.pi) with hD
  have hD0 : 0 ≤ D := by positivity
  refine ⟨D, hD0, fun x y hxB hxy v w => ?_⟩
  obtain ⟨a, ha, hKa⟩ := hC₀ x y hxy
  set l := len G x v * len G y w with hl_def
  have hl : 0 ≤ l := mul_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)
  have key := hKa v w
  rw [mul_assoc] at key
  rw [Real.enorm_eq_ofReal_abs]
  set A := |K x y v w| with hA
  have hfar : ENNReal.ofReal e ≤ curveLength G a →
      ENNReal.ofReal A ≤ ENNReal.ofReal (D * l) * (kap k (ρ + 1) x y + 1) := by
    intro hLe
    have h1 := abs_mul_sq_le he.le hl hLe key
    have h2 : A ≤ D * l := by
      have h3 : A ≤ max C₀ 0 * l / e ^ 2 := by
        rw [le_div_iff₀ (by positivity)]; exact h1
      refine h3.trans ?_
      rw [hD, div_mul_eq_mul_div, div_mul_eq_mul_div, div_le_div_iff_of_pos_right (by positivity)]
      have : 0 ≤ max C₀ 0 * l := by positivity
      nlinarith [Real.pi_pos]
    calc ENNReal.ofReal A ≤ ENNReal.ofReal (D * l) := ENNReal.ofReal_le_ofReal h2
      _ = ENNReal.ofReal (D * l) * 1 := (mul_one _).symm
      _ ≤ ENNReal.ofReal (D * l) * (kap k (ρ + 1) x y + 1) := by gcongr; exact le_add_self
  by_cases hy : y ∈ chartCBall k (ρ + 1)
  · have hLd := hmin a x y ha hxB
    by_cases hd : 1 ≤ ‖k y - k x‖
    · refine hfar (le_trans (ENNReal.ofReal_le_ofReal ?_) hLd)
      rw [min_eq_left hd, mul_one]; exact min_le_left _ _
    · push_neg at hd
      set d := ‖k y - k x‖ with hd_def
      have hxB' : x ∈ chartCBall k (ρ + 1) :=
        ⟨hxB.1, show nrm (k x) ≤ ρ + 1 from le_trans hxB.2 (by linarith)⟩
      have hkxy : k x ≠ k y := fun h => hxy (k.injOn hxB.1 hy.1 h)
      have hd0 : 0 < d := norm_pos_iff.2 (sub_ne_zero.2 (Ne.symm hkxy))
      rw [min_eq_right hd.le] at hLd
      have hLe : ENNReal.ofReal (e * d) ≤ curveLength G a :=
        le_trans (ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right (min_le_left _ _) hd0.le))
          hLd
      have h1 := abs_mul_sq_le (by positivity) hl hLe key
      set z := k x - k y with hz
      have hnz : 0 < nrm z := lt_of_lt_of_le (norm_pos_iff.2 (sub_ne_zero.2 hkxy)) (norm_le_nrm z)
      have hnz3 : nrm z ≤ 3 * d := by
        have := nrm_le z; rwa [hz, norm_sub_rev] at this
      have hker : 1 ≤ 36 * Real.pi * d ^ 2 * ker z := by
        rw [AsymptoticLinking.ker, inv_pow, ← mul_assoc, ← div_eq_mul_inv, le_div_iff₀ (by positivity), one_mul]
        have h4 : nrm z ^ 2 ≤ 9 * d ^ 2 := by nlinarith
        have h5 : (4 * Real.pi)⁻¹ * 36 * Real.pi = 9 := by field_simp; ring
        nlinarith [Real.pi_pos]
      have hk0 : 0 ≤ ker z := ker_nonneg z
      have hKd : A * d ^ 2 ≤ max C₀ 0 * l / e ^ 2 := by
        rw [le_div_iff₀ (by positivity)]
        calc A * d ^ 2 * e ^ 2 = A * (e * d) ^ 2 := by ring
          _ ≤ _ := h1
      have h2 : A ≤ D * l * ker z := by
        calc A ≤ A * (36 * Real.pi * d ^ 2 * ker z) := le_mul_of_one_le_right (abs_nonneg _) hker
          _ = 36 * Real.pi * ker z * (A * d ^ 2) := by ring
          _ ≤ 36 * Real.pi * ker z * (max C₀ 0 * l / e ^ 2) :=
              mul_le_mul_of_nonneg_left hKd (by positivity)
          _ ≤ D * l * ker z := by
              have h6 : 0 ≤ max C₀ 0 * l / e ^ 2 * ker z := by positivity
              have h7 : D * l * ker z =
                  36 * Real.pi * ker z * (max C₀ 0 * l / e ^ 2) + max C₀ 0 * l / e ^ 2 * ker z := by
                rw [hD]; ring
              linarith
      rw [kap_of_mem ⟨hxB'.1, hxB'.2⟩ ⟨hy.1, hy.2⟩]
      calc ENNReal.ofReal A ≤ ENNReal.ofReal (D * l * ker z) := ENNReal.ofReal_le_ofReal h2
        _ = ENNReal.ofReal (D * l) * ENNReal.ofReal (ker z) :=
            ENNReal.ofReal_mul (mul_nonneg hD0 hl)
        _ ≤ ENNReal.ofReal (D * l) * (ENNReal.ofReal (ker z) + 1) := by gcongr; exact le_self_add
  · refine hfar (le_trans (ENNReal.ofReal_le_ofReal (min_le_right _ _)) (hexit a ha.2.2 ?_ ?_))
    · rw [ha.1]; exact hxB
    · exact ⟨1, ⟨zero_le_one, le_rfl⟩, by rw [ha.2.1]; exact hy⟩

end

end MathlibExt.KhesinClosed
