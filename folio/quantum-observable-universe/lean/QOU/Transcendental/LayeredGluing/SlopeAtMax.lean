import QOU.Core.LayeredGluing.Slope
import QOU.Transcendental.LayeredGluing.FlatLayer

/-!
# The slope of the volume at its maximum

Let the volume have a maximum at `W` among all numbers whose angles are not negative. Move `W` in the direction `v`. A layer with positive angles
changes its volume with the slope that the logarithms of the sines give. A flat layer adds nothing if its angles do not change, and `flatSlope` if it
opens. The sum of the slopes is at most `0`.

Archimedean step: T3 `slope_nonpos`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, § 6 and § 8.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open _root_.BlochWignerLobachevsky Topology Filter Set

/-- The volume of one tetrahedron in every layer. -/
noncomputable def bendVolume {m : ℕ} (σ : Equiv.Perm (Fin m)) (w : Fin m → Bool) (W : Fin m → ℝ) : ℝ :=
  ∑ i, ∑ j, Lob (layerAngle σ w Real.pi W i j)

/-- **A maximum of the volume** among the numbers whose angles are not negative. -/
structure IsBendMax {m : ℕ} (σ : Equiv.Perm (Fin m)) (w : Fin m → Bool) (W : Fin m → ℝ) : Prop where
  nonneg : ∀ i j, 0 ≤ layerAngle σ w Real.pi W i j
  le : ∀ V, (∀ i j, 0 ≤ layerAngle σ w Real.pi V i j) → bendVolume σ w V ≤ bendVolume σ w W

/-- The logarithms of the sines of the angles. -/
noncomputable def logSines {m : ℕ} (σ : Equiv.Perm (Fin m)) (w : Fin m → Bool) (W : Fin m → ℝ) (i : Fin m) (j : Fin 3) : ℝ :=
  Real.log (Real.sin (layerAngle σ w Real.pi W i j))

/-- **At a maximum no slope is positive.** `E i` is the slope that a flat layer adds. -/
theorem slope_nonpos {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {W : Fin m → ℝ} (hW : IsBendMax σ w W) (v E : Fin m → ℝ)
    (hE : ∀ i, (∀ j, 0 < layerAngle σ w Real.pi W i j) ∧ E i = 0 ∨
      (∀ j, layerAngle σ w 0 v i j = 0) ∧ E i = 0 ∨
      layerAngle σ w Real.pi W i 1 = 0 ∧ layerAngle σ w Real.pi W i 2 = 0 ∧
        ∃ s, |s| < 1 ∧ layerAngle σ w 0 v i 1 = 1 + s ∧ layerAngle σ w 0 v i 2 = 1 - s ∧ E i = flatSlope s) :
    ∑ k, v k * layerSlope σ w (logSines σ w W) k + ∑ i, E i ≤ 0 := by
  have hsum : ∀ i, layerAngle σ w Real.pi W i 0 + layerAngle σ w Real.pi W i 1 + layerAngle σ w Real.pi W i 2 = Real.pi := fun i => by
    rw [← Fin.sum_univ_three]; exact sum_layerAngle _ _ _
  have hsum0 : ∀ i, layerAngle σ w 0 v i 0 + layerAngle σ w 0 v i 1 + layerAngle σ w 0 v i 2 = 0 := fun i => by
    rw [← Fin.sum_univ_three]; exact sum_layerAngle _ _ _
  -- the slope of one layer
  have hd : ∀ i, HasDerivWithinAt (fun t : ℝ => ∑ j, Lob (layerAngle σ w Real.pi (W + t • v) i j))
      ((∑ j, -logSines σ w W i j * layerAngle σ w 0 v i j) + E i) (Ici 0) 0 := by
    intro i
    simp only [layerAngle_add]
    obtain ⟨h, h0⟩ | ⟨h, h0⟩ | ⟨h1, h2, s, hs, h3, h4, h0⟩ := hE i
    · rw [h0, add_zero]
      have hlt : ∀ j, layerAngle σ w Real.pi W i j < Real.pi := fun j => by
        have a0 := h 0; have a1 := h 1; have a2 := h 2; have a3 := hsum i
        fin_cases j <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;> linarith
      have h5 : HasDerivAt (fun t : ℝ => ∑ j, Lob (layerAngle σ w Real.pi W i j + t * layerAngle σ w 0 v i j))
          (∑ j, -Real.log (2 * Real.sin (layerAngle σ w Real.pi W i j)) * layerAngle σ w 0 v i j) 0 := by
        refine HasDerivAt.fun_sum fun j _ => ?_
        have h6 : HasDerivAt (fun t : ℝ => layerAngle σ w Real.pi W i j + t * layerAngle σ w 0 v i j) (layerAngle σ w 0 v i j) 0 := by
          simpa using ((hasDerivAt_id (0 : ℝ)).mul_const (layerAngle σ w 0 v i j)).const_add (layerAngle σ w Real.pi W i j)
        exact HasDerivAt.comp (h₂ := Lob) (0 : ℝ) (by rw [zero_mul, add_zero]; exact QOU.Archimedean.hasDerivAt_Lob (h j) (hlt j)) h6
      refine (h5.congr_deriv ?_).hasDerivWithinAt
      have h7 : ∀ j, Real.log (2 * Real.sin (layerAngle σ w Real.pi W i j)) = Real.log 2 + logSines σ w W i j := fun j =>
        Real.log_mul two_ne_zero (Real.sin_pos_of_pos_of_lt_pi (h j) (hlt j)).ne'
      simp only [h7, Fin.sum_univ_three]
      linear_combination -Real.log 2 * hsum0 i
    · simp only [h, h0, mul_zero, Finset.sum_const_zero, add_zero]
      exact hasDerivWithinAt_const _ _ _
    · have h5 : layerAngle σ w Real.pi W i 0 = Real.pi := by linarith [hsum i]
      have h6 : layerAngle σ w 0 v i 0 = -2 := by linarith [hsum0 i]
      have h7 : ∀ j, logSines σ w W i j = 0 := fun j => by fin_cases j <;> simp [logSines, h1, h2, h5]
      simp only [h7, neg_zero, zero_mul, Finset.sum_const_zero, zero_add, h0]
      refine (hasDerivWithinAt_flat hs).congr_of_eventuallyEq (Eventually.of_forall fun t => ?_) ?_ <;>
        simp only [Fin.sum_univ_three, h1, h2, h3, h4, h5, h6] <;> congr 3 <;> ring
  -- the angles stay nonnegative
  have hn : ∀ᶠ t : ℝ in 𝓝[>] 0, ∀ i j, 0 ≤ layerAngle σ w Real.pi (W + t • v) i j := by
    refine eventually_all.2 fun i => eventually_all.2 fun j => ?_
    simp only [layerAngle_add]
    have hpos : 0 < layerAngle σ w Real.pi W i j → ∀ᶠ t : ℝ in 𝓝[>] 0, 0 ≤ layerAngle σ w Real.pi W i j + t * layerAngle σ w 0 v i j := by
      intro h
      have hc : Continuous fun t : ℝ => layerAngle σ w Real.pi W i j + t * layerAngle σ w 0 v i j := by fun_prop
      have := hc.tendsto 0
      simp only [zero_mul, add_zero] at this
      exact ((this.mono_left nhdsWithin_le_nhds).eventually_const_lt h).mono fun t ht => ht.le
    obtain ⟨h, -⟩ | ⟨h, -⟩ | ⟨h1, h2, s, hs, h3, h4, -⟩ := hE i
    · exact hpos (h j)
    · exact Eventually.of_forall fun t => by rw [h j, mul_zero, add_zero]; exact hW.nonneg i j
    · obtain ⟨s1, s2⟩ := abs_lt.1 hs
      fin_cases j
      · refine hpos ?_
        show 0 < layerAngle σ w Real.pi W i 0
        linarith [hsum i, Real.pi_pos]
      · filter_upwards [self_mem_nhdsWithin] with t ht
        show 0 ≤ layerAngle σ w Real.pi W i 1 + t * layerAngle σ w 0 v i 1
        rw [h1, h3, zero_add]
        exact mul_nonneg (le_of_lt ht) (by linarith)
      · filter_upwards [self_mem_nhdsWithin] with t ht
        show 0 ≤ layerAngle σ w Real.pi W i 2 + t * layerAngle σ w 0 v i 2
        rw [h2, h4, zero_add]
        exact mul_nonneg (le_of_lt ht) (by linarith)
  have hF := HasDerivWithinAt.fun_sum fun i (_ : i ∈ Finset.univ) => hd i
  rw [Finset.sum_add_distrib, sum_layerSlope] at hF
  rw [hasDerivWithinAt_iff_tendsto_slope, Ici_diff_left] at hF
  refine le_of_tendsto hF ?_
  filter_upwards [hn, self_mem_nhdsWithin] with t ht h0
  have := hW.le _ ht
  rw [slope_def_field, sub_zero]
  refine div_nonpos_of_nonpos_of_nonneg (sub_nonpos.2 ?_) (le_of_lt h0)
  simpa [bendVolume] using this

end QOU.Core.LayeredGluing
