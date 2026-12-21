import QOU.Transcendental.Observations.LayeredRLSliceMax
import QOU.Transcendental.BraidKnotOctonion.FigureEightTriangulation
import QOU.Transcendental.BraidKnotOctonion.FigureEightTriangulation.FigureEightTriangulationVolume
import QOU.Core.EisensteinShape

/-!
# The complete shapes of the layered `RL` triangulation, and their volume

Thurston's gluing equations for the Floyd–Hatcher layered triangulation of the monodromy word
`RL` are its edge equations (`layeredRLGluingData`, computed in
`QOU.Observations.LayeredTriangulation`) and its completeness equations, the trivial holonomy of
a meridian and a longitude of the cusp:

* meridian `z₀ (1 − z₁) = 1`, longitude `z₀ (1 − z₀) = z₁ (1 − z₁)`

(shapes `zᵢ` on the type-`0` edges, as read from the cusp triangulation by
`computations/probes/nz_gluing_from_braid_monodromy_probe.py`, `data.meridian_row_rect` and
`data.longitude_row_rect`). This module proves that the regular shapes `e^{iπ/3}` solve all of
them, that they are the **only** solution in the upper half plane
(`QOU.Observations.LayeredTriangulation.rl_cusp_shapes`), and that the volume `Σ D(zᵢ)` of that
solution is `Vol(4₁) = 2 Cl₂(π/3)`. With Thurston's gluing theorem (a solution in the upper half
plane gives the complete hyperbolic metric, of volume `Σ D(zᵢ)`; [futer-gueritaud-angled]
Prop 2.5) this gives the volume of the bundle without the Casson–Rivin theorem.

Archimedean step: T3 `layeredRL_complete_shapes` (the upper half plane picks the root, and the
Bloch–Wigner volume of the regular shape).

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Def 2.4, Prop 2.5
-- Ref: [thurston1978] Ch. 4
-/

namespace QOU.Observations.ConnectorVol41Chain

open QOU.MathlibExt QOU.Knot.FigureEightTri

/-- The completeness equations of the layered `RL` triangulation: meridian `z₀ (1 − z₁) = 1` and
longitude `z₀ (1 − z₀) = z₁ (1 − z₁)`. -/
def RLComplete (T : IdealTriangulation 2) : Prop :=
  ((T.tet 0).shape : ℂ) * (1 - ((T.tet 1).shape : ℂ)) = 1 ∧
    ((T.tet 0).shape : ℂ) * (1 - ((T.tet 0).shape : ℂ)) =
      ((T.tet 1).shape : ℂ) * (1 - ((T.tet 1).shape : ℂ))

/-- **The complete shapes of the layered `RL` triangulation.** The regular triangulation (both
shapes `e^{iπ/3}`) solves the edge and completeness equations; and every triangulation with
shapes in the upper half plane that solves the completeness equations has volume
`Σ D(zᵢ) = Vol(4₁)`, because those shapes are `e^{iπ/3}`. -/
theorem layeredRL_complete_shapes :
    (SatisfiesEdgeEquations figureEightTriangulation layeredRLGluingData ∧
        RLComplete figureEightTriangulation) ∧
      ∀ T : IdealTriangulation 2, RLComplete T →
        T.volume = QOU.Knot.FigureEightVolume.VOL_4_1 := by
  have hw1 : w * (1 - w) = 1 := QOU.Core.EisensteinShape.mul_one_sub w_sq_sub
  have hpar : ∀ j, regularTet.param j = w := by
    intro j
    have hinv : (1 - w)⁻¹ = w := by
      rw [← Ring.inverse_eq_inv]; exact QOU.Core.EisensteinShape.inverse_one_sub w_sq_sub
    have hinv' : w⁻¹ = 1 - w := by
      rw [← Ring.inverse_eq_inv]; exact QOU.Core.EisensteinShape.inverse w_sq_sub
    fin_cases j <;>
      simp [IdealTetrahedron.param, regularTet, hinv, hinv']
  refine ⟨⟨fun k => ?_, ?_⟩, fun T hT => ?_⟩
  · have hexp := QOU.Observations.LayeredTriangulation.layeredExp_RL
    have h6 : w ^ 6 = 1 := QOU.Core.EisensteinShape.pow_six w_sq_sub
    simp only [figureEightTriangulation, IdealTriangulation.const, hpar, layeredRLGluingData,
      Finset.prod_pow_eq_pow_sum]
    have hs : ∑ i : Fin 2, ∑ j : Fin 3, QOU.Observations.LayeredTriangulation.layeredExp
        QOU.Observations.LayeredTriangulation.wRL k i j = 6 := by
      have := fun i => congrFun (congrFun (congrFun hexp k) i)
      fin_cases k <;> simp [Fin.sum_univ_two, Fin.sum_univ_three, this]
    rw [hs]
    exact h6
  · refine ⟨?_, rfl⟩
    show w * (1 - w) = 1
    exact hw1
  · obtain ⟨hm, hl⟩ := hT
    set a : ℂ := ((T.tet 0).shape : ℂ)
    set b : ℂ := ((T.tet 1).shape : ℂ)
    have hbim : 0 < b.im := (T.tet 1).shape.im_pos
    have hb0 : b ≠ 0 := fun h => by rw [h, Complex.zero_im] at hbim; exact lt_irrefl _ hbim
    have hb2 : b ≠ 2 := fun h => by
      rw [h] at hbim; norm_num at hbim
    obtain ⟨hab, hq⟩ := QOU.Observations.LayeredTriangulation.rl_cusp_shapes hb0 hb2 hm hl
    have hbw : b = w := by
      have h : (b - w) * (b - (1 - w)) = 0 := by linear_combination hq + hw1
      rcases mul_eq_zero.mp h with h | h
      · exact sub_eq_zero.mp h
      · have hb : b = 1 - w := sub_eq_zero.mp h
        have : b.im = -w.im := by rw [hb]; simp
        linarith [w_im_pos]
    have haw : a = w := hab.trans hbw
    rw [← figureEightTriangulation_volume]
    simp only [IdealTriangulation.volume, Fin.sum_univ_two, IdealTetrahedron.volume,
      figureEightTriangulation, IdealTriangulation.const, regularTet]
    change BlochWignerLobachevsky.BlochWigner_lob a + BlochWignerLobachevsky.BlochWigner_lob b = _
    rw [haw, hbw]
    rfl

end QOU.Observations.ConnectorVol41Chain
