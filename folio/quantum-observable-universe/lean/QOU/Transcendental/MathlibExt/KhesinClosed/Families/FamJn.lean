import QOU.Transcendental.MathlibExt.KhesinClosed.Families.SpeedJn
import MathlibExt.CurvePieces.Joined

/-!
# Families of curves that start at the points of the manifold: `Fam.jn`

One step towards `fam_orbit`; see `Families.lean`.

Archimedean step: T1 Fam.jn
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν₀ ν : Measure M} {P : Type*}
variable {m : M} {a b : P → M → ℝ → M}

/-- **Joining two families.** -/
theorem Fam2.jn (ha : Fam2 I ν₀ ν m a) (hb : Fam2 I ν₀ ν m b) (h : ∀ p x, a p x 1 = b p x 0) :
    Fam2 I ν₀ ν m fun p x => jn (a p x) (b p x) where
  smooth := fun p x => piecewiseC1_jn (ha.smooth p x) (hb.smooth p x) (h p x)
  meas := fun p t ht => by
    rcases le_or_gt t (1 / 2) with h1 | h1
    · simp_rw [jn_left _ _ h1]
      exact ha.meas p _ ⟨by linarith [ht.1], by linarith⟩
    · simp_rw [KhesinClosed.jn, if_neg (not_le.2 h1)]
      exact hb.meas p _ ⟨by linarith, by linarith [ht.2]⟩
  spread := fun U hU => by
    obtain ⟨C, hC, h1⟩ := ha.spread U hU
    obtain ⟨D, hD, h2⟩ := hb.spread U hU
    refine ⟨max C D, (max_lt hC.lt_top hD.lt_top).ne, fun p t ht => ?_⟩
    rcases le_or_gt t (1 / 2) with h3 | h3
    · simp_rw [jn_left _ _ h3]
      refine (h1 p _ ⟨by linarith [ht.1], by linarith⟩).imp id fun h4 A hA => ?_
      exact (h4 A hA).trans (mul_le_mul_right' (le_max_left _ _) _)
    · simp_rw [KhesinClosed.jn, if_neg (not_le.2 h3)]
      refine (h2 p _ ⟨by linarith, by linarith [ht.2]⟩).imp id fun h4 A hA => ?_
      exact (h4 A hA).trans (mul_le_mul_right' (le_max_right _ _) _)
  misses := fun p e he hem => by
    filter_upwards [ha.misses p e he hem, hb.misses p e he hem] with x h1 h2 using jn_apart h1 h2
  speed := fun ℓ hℓ => by
    obtain ⟨C, hC, h1⟩ := ha.speed ℓ hℓ
    obtain ⟨D, hD, h2⟩ := hb.speed ℓ hℓ
    exact ⟨2 * (C + D), by positivity, fun p x => speed_jn hℓ (ha.smooth p x) (hb.smooth p x) hC hD
      (h1 p x) (h2 p x)⟩
  equi := fun ε hε => by
    obtain ⟨δ, hδ, h1⟩ := ha.equi (ε / 2) (by linarith)
    obtain ⟨δ', hδ', h2⟩ := hb.equi (ε / 2) (by linarith)
    have hle : ∀ p x, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, s ≤ t →
        dist s t < min δ δ' / 2 →
        dist (KhesinClosed.jn (a p x) (b p x) s) (KhesinClosed.jn (a p x) (b p x) t) < ε := by
      intro p x s hs t ht hst hd
      rw [Real.dist_eq, abs_sub_comm, abs_of_nonneg (by linarith)] at hd
      have d1 : 2 * (t - s) < δ := by linarith [min_le_left δ δ']
      have d2 : 2 * (t - s) < δ' := by linarith [min_le_right δ δ']
      have k1 : ∀ s t, s ∈ Icc (0 : ℝ) (1 / 2) → t ∈ Icc (0 : ℝ) (1 / 2) → s ≤ t →
          2 * (t - s) < δ → dist (a p x (2 * s)) (a p x (2 * t)) < ε / 2 := fun s t hs ht hst hd =>
        h1 p x _ ⟨by linarith [hs.1], by linarith [hs.2]⟩ _ ⟨by linarith [ht.1], by linarith [ht.2]⟩
          (by rw [Real.dist_eq, abs_sub_comm, abs_of_nonneg (by linarith)]; linarith)
      have k2 : ∀ s t, s ∈ Icc (1 / 2 : ℝ) 1 → t ∈ Icc (1 / 2 : ℝ) 1 → s ≤ t →
          2 * (t - s) < δ' → dist (b p x (2 * s - 1)) (b p x (2 * t - 1)) < ε / 2 :=
        fun s t hs ht hst hd =>
        h2 p x _ ⟨by linarith [hs.1], by linarith [hs.2]⟩ _ ⟨by linarith [ht.1], by linarith [ht.2]⟩
          (by rw [Real.dist_eq, abs_sub_comm, abs_of_nonneg (by linarith)]; linarith)
      rcases le_total t (1 / 2) with h3 | h3
      · rw [jn_left _ _ (hst.trans h3), jn_left _ _ h3]
        linarith [k1 s t ⟨hs.1, hst.trans h3⟩ ⟨ht.1, h3⟩ hst d1]
      rcases le_total s (1 / 2) with h4 | h4
      · rw [jn_left _ _ h4, jn_right (h p x) h3]
        have e1 := k1 s (1 / 2) ⟨hs.1, h4⟩ ⟨by norm_num, le_rfl⟩ h4 (by linarith)
        have e2 := k2 (1 / 2) t ⟨le_rfl, by norm_num⟩ ⟨h3, ht.2⟩ h3 (by linarith)
        have e3 : a p x (2 * (1 / 2)) = b p x (2 * (1 / 2) - 1) := by
          rw [show (2 : ℝ) * (1 / 2) = 1 by norm_num, sub_self]; exact h p x
        rw [← e3] at e2
        linarith [dist_triangle (a p x (2 * s)) (a p x (2 * (1 / 2))) (b p x (2 * t - 1))]
      · rw [jn_right (h p x) h4, jn_right (h p x) h3]
        linarith [k2 s t ⟨h4, hs.2⟩ ⟨h3, ht.2⟩ hst d2]
    refine ⟨min δ δ' / 2, by have := lt_min hδ hδ'; linarith, fun p x s hs t ht hd => ?_⟩
    rcases le_total s t with h3 | h3
    · exact hle p x s hs t ht h3 hd
    · rw [dist_comm]; exact hle p x t ht s hs h3 (by rwa [dist_comm])


/-- `Fam` is `Fam2` with one measure. -/
theorem Fam.jn (ha : Fam I ν m a) (hb : Fam I ν m b) (h : ∀ p x, a p x 1 = b p x 0) :
    Fam I ν m fun p x => jn (a p x) (b p x) :=
  Fam2.jn ha hb h

end

end MathlibExt.KhesinClosed
