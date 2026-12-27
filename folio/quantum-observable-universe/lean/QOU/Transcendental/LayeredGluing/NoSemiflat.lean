import QOU.Transcendental.LayeredGluing.SlopeAtMax
import QOU.Transcendental.MassTheory.NZVolumeInteriorMax

/-!
# At a maximum of the volume every layer has positive angles or is flat

If exactly one angle of a layer is `0`, and the layer is not a fold (`P`), then the volume grows with infinite slope on the way to an angle structure.

Archimedean step: T3 `dichotomy_of_max`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, § 7 (no simple degeneracies).
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open _root_.BlochWignerLobachevsky Topology Filter Set QOU.Archimedean.NZVolumeInteriorMax QOU.Archimedean.NZVolumeCritical

/-- **No layer has exactly one angle zero** at a maximum of the volume. -/
theorem dichotomy_of_max {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {P : Fin m → Prop} {W U : Fin m → ℝ} (hW : IsBendMax σ w P W)
    (hU : ∀ i, ¬ P i → ∀ j, 0 < layerAngle σ w Real.pi U i j) (hn : ∀ i j, 0 ≤ layerAngle σ w Real.pi U i j) (hP : ∀ i, P i → U i = Real.pi / 2)
    {i₀ : Fin m} (h₀ : ¬ P i₀) :
    (∀ j, 0 < layerAngle σ w Real.pi W i₀ j) ∨ (layerAngle σ w Real.pi W i₀ 1 = 0 ∨ layerAngle σ w Real.pi W i₀ 1 = Real.pi) ∧
      (layerAngle σ w Real.pi W i₀ 2 = 0 ∨ layerAngle σ w Real.pi W i₀ 2 = Real.pi) := by
  have hsum : ∀ (V : Fin m → ℝ) i, layerAngle σ w Real.pi V i 0 + layerAngle σ w Real.pi V i 1 + layerAngle σ w Real.pi V i 2 = Real.pi :=
    fun V i => by rw [← Fin.sum_univ_three]; exact sum_layerAngle _ _ _
  suffices TetDichotomy (layerAngle σ w Real.pi W i₀ 1) (layerAngle σ w Real.pi W i₀ 2) by
    rcases this with ⟨a, b, c⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩
    · refine .inl fun j => ?_
      have := hsum W i₀
      fin_cases j
      · show 0 < layerAngle σ w Real.pi W i₀ 0
        linarith
      · exact a
      · exact b
    · exact .inr ⟨.inr a, .inl b⟩
    · exact .inr ⟨.inl a, .inr b⟩
    · exact .inr ⟨.inl a, .inl b⟩
  by_contra hnot
  have hle : ∀ i, layerAngle σ w Real.pi W i 1 + layerAngle σ w Real.pi W i 2 ≤ Real.pi := fun i => by linarith [hsum W i, hW.nonneg i 0]
  have hlt : ∀ i, ¬ P i → layerAngle σ w Real.pi U i 1 + layerAngle σ w Real.pi U i 2 < Real.pi := fun i hi => by linarith [hsum U i, hU i hi 0]
  have hvol : ∀ V : Fin m → ℝ, bendVolume σ w V = ∑ i, tetV (layerAngle σ w Real.pi V i 1) (layerAngle σ w Real.pi V i 2) := fun V => by
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [tetV_eq_three_lob, show Real.pi - layerAngle σ w Real.pi V i 1 - layerAngle σ w Real.pi V i 2 = layerAngle σ w Real.pi V i 0 by
      linarith [hsum V i], Fin.sum_univ_three]
    ring
  have hline : ∀ (t : ℝ) i j, layerAngle σ w Real.pi (W + t • (U - W)) i j =
      (1 - t) * layerAngle σ w Real.pi W i j + t * layerAngle σ w Real.pi U i j := fun t i j => by
    have h1 := layerAngle_add (σ := σ) (w := w) Real.pi W (U - W) 1 i j
    rw [one_smul, add_sub_cancel, one_mul] at h1
    rw [layerAngle_add, h1]; ring
  let Q : Fin m → ℝ → ℝ := fun i t =>
    (tetV ((1 - t) * layerAngle σ w Real.pi W i 1 + t * layerAngle σ w Real.pi U i 1) ((1 - t) * layerAngle σ w Real.pi W i 2 +
      t * layerAngle σ w Real.pi U i 2) - tetV (layerAngle σ w Real.pi W i 1) (layerAngle σ w Real.pi W i 2)) / t
  have hlow : ∀ i, ∃ M : ℝ, ∀ᶠ t in 𝓝[>] (0 : ℝ), M ≤ Q i t := fun i => by
    by_cases hi : P i
    · -- a fold has the volume zero
      have h0 : ∀ V : Fin m → ℝ, V i = Real.pi / 2 → layerAngle σ w Real.pi V i 2 = Real.pi - layerAngle σ w Real.pi V i 1 := fun V hV => by
        have := hsum V i
        rw [show layerAngle σ w Real.pi V i 0 = Real.pi - 2 * V i from rfl, hV] at this
        linarith
      have hz : ∀ y, tetV y (Real.pi - y) = 0 := fun y => by
        rw [tetV_eq_three_lob, IdealTetrahedronConcavity.Lob_pi_sub, show Real.pi - y - (Real.pi - y) = 0 by ring, Lob_zero]; ring
      refine ⟨0, Eventually.of_forall fun t => ?_⟩
      simp only [Q]
      rw [h0 W (hW.fold i hi), h0 U (hP i hi), hz, show (1 - t) * (Real.pi - layerAngle σ w Real.pi W i 1) + t * (Real.pi - layerAngle σ w Real.pi U i 1) =
        Real.pi - ((1 - t) * layerAngle σ w Real.pi W i 1 + t * layerAngle σ w Real.pi U i 1) by ring, hz, sub_self, zero_div]
    · exact eventually_bddBelow_tetV_chord (hW.nonneg i 1) (hW.nonneg i 2) (hle i) (hU i hi 1) (hU i hi 2) (hlt i hi)
  choose M hM using hlow
  have hrest : ∀ᶠ t in 𝓝[>] (0 : ℝ), ∑ i ∈ Finset.univ.erase i₀, M i ≤ ∑ i ∈ Finset.univ.erase i₀, Q i t :=
    ((Filter.eventually_all_finset (Finset.univ.erase i₀)).2 fun i _ => hM i).mono fun t ht => Finset.sum_le_sum ht
  have htop : Tendsto (Q i₀) (𝓝[>] (0 : ℝ)) atTop :=
    tendsto_atTop_tetV_semiflat (hW.nonneg i₀ 1) (hW.nonneg i₀ 2) (hle i₀) hnot (hU i₀ h₀ 1) (hU i₀ h₀ 2) (hlt i₀ h₀)
  have hio : ∀ᶠ t in 𝓝[>] (0 : ℝ), t ∈ Ioo (0 : ℝ) 1 := Ioo_mem_nhdsGT zero_lt_one
  obtain ⟨t, ht, h1, h2⟩ := (hio.and (hrest.and
    (htop.eventually_gt_atTop (-∑ i ∈ Finset.univ.erase i₀, M i)))).exists
  have h3 : 0 < ∑ i, Q i t := by
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i₀)]
    linarith
  have h4 : ∑ i, Q i t = (bendVolume σ w (W + t • (U - W)) - bendVolume σ w W) / t := by
    simp only [Q, hvol, hline, ← Finset.sum_div, Finset.sum_sub_distrib]
  rw [h4, div_pos_iff_of_pos_right ht.1] at h3
  have h5 := hW.le (W + t • (U - W)) (fun i j => by
    rw [hline]
    exact add_nonneg (mul_nonneg (by linarith [ht.2]) (hW.nonneg i j)) (mul_nonneg ht.1.le (hn i j))) fun i hi => by
      show W i + t * (U i - W i) = _
      rw [hW.fold i hi, hP i hi]; ring
  linarith

end QOU.Core.LayeredGluing
