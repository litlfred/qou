import QOU.Core.LayeredGluing.WhiteheadWord
import QOU.Transcendental.LayeredGluing.FoldedComplement
import QOU.Transcendental.LayeredGluing.FoldedVolume
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.LobPiDivTwo

/-!

* `whitehead_complement`: the four tetrahedra of the word `RLR` are the complement in the 3-sphere of the 2-bridge link with the curves of the
  slopes `(1, -1)` and `(3, 5)`. In the tables it is the link `8/3`, the Whitehead link (cited).
* `whitehead_shape`: at the common axis every tetrahedron has the shape `i`. Four of them round an axis are the regular ideal octahedron.
* `whitehead_critical`: these angles solve Thurston's equations.
* `whitehead_volume`: so the hyperbolic volume is `8 Λ(π/4) = 4 Cl₂(π/2)`, four times Catalan's constant.

Archimedean step: T3 `whitehead_volume`

-- Ref: [thurston1978] The geometry and topology of three-manifolds, chapter 3.
-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open SimplexGluing QOU.Core.AngledGluing QOU.HyperbolicVolume.Angled BlochWignerLobachevsky

/-- **The four tetrahedra of `RLR` are the complement of the 2-bridge link `8/3` in the 3-sphere.** -/
theorem whitehead_complement :
    ∃ s : Bridge ℝ 1 (-1) 3 5 ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1,
      Nonempty (Glue.Space (Glue.ofGluing (folded whitehead)) ℝ 2 ≃ₜ {x // ¬∃ y : Bridge ℝ 1 (-1) 3 5, y.IsLink ∧ s y = x}) := by
  have key := folded_complement (w := whitehead) ⟨0, rfl⟩ ⟨1, rfl⟩
  rw [bridgeSlope_whitehead] at key
  obtain ⟨s, h, -⟩ := key
  exact ⟨s, h⟩

theorem isAngled_octahedron : IsAngled (folded whitehead) Real.pi (octAngle (Real.pi / 4)) := by
  have h := isAngled_whitehead (y := Real.pi / 8) (by positivity)
  convert h using 1
  · ring
  · congr 1; ring

/-- **At the axis every tetrahedron has the shape `i`.** -/
theorem whitehead_shape (t : Fin (2 * 2)) : shape (octAngle (Real.pi / 4)) (t, 1) = Complex.I := by
  have h : Real.sin (Real.pi / 4) ≠ 0 := by rw [Real.sin_pi_div_four]; positivity
  have h2 : ((Real.pi / 4 + Real.pi / 4 : ℝ) : ℂ) * Complex.I = Real.pi / 2 * Complex.I := by push_cast; ring
  simp only [shape, octAngle, show (1 : Fin 3) + 1 = 2 from rfl, show (1 : Fin 3) + 2 = 0 from rfl, Matrix.cons_val, div_self h]
  rw [h2, Complex.exp_pi_div_two_mul_I]; simp

/-- **The octahedron solves Thurston's equations.** -/
theorem whitehead_critical : IsCritical (folded whitehead) (octAngle (Real.pi / 4)) := by
  refine (isCritical_iff isAngled_octahedron).2 fun w hw => ?_
  have h1 := tangent_axis hw
  have h2 : Real.pi / 4 + Real.pi / 4 = Real.pi / 2 := by ring
  rw [Fintype.sum_prod_type]
  have e : ∀ t, ∑ j, w (t, j) * Real.log (Real.sin (octAngle (Real.pi / 4) (t, j))) = -(Real.log (Real.sin (Real.pi / 4)) * w (t, 1)) := fun t => by
    have ht := hw.tet t
    rw [Fin.sum_univ_three] at ht ⊢
    simp only [octAngle, Matrix.cons_val, h2, Real.sin_pi_div_two, Real.log_one]
    linear_combination Real.log (Real.sin (Real.pi / 4)) * ht
  rw [Finset.sum_congr rfl fun t _ => e t, Finset.sum_neg_distrib, ← Finset.mul_sum, h1, mul_zero, neg_zero]

theorem volume_octahedron : volume (octAngle (Real.pi / 4)) = 8 * Lob (Real.pi / 4) := by
  have h2 : Real.pi / 4 + Real.pi / 4 = Real.pi / 2 := by ring
  rw [volume, Fintype.sum_prod_type]
  simp only [Fin.sum_univ_three, octAngle, Matrix.cons_val, h2, Lob_pi_div_two, Finset.sum_const, Finset.card_univ, Fintype.card_fin]
  ring

/-- **The hyperbolic volume of the Whitehead link complement is that of the regular ideal octahedron**, and only these angles reach it. -/
theorem whitehead_volume : IsFoldedVolume whitehead (8 * Lob (Real.pi / 4)) ∧
    ∀ q, IsAngled (folded whitehead) Real.pi q → q ≠ octAngle (Real.pi / 4) → volume q < 8 * Lob (Real.pi / 4) := by
  have key := fun q hq hne => volume_octahedron ▸ volume_lt_of_isCritical (q := q) isAngled_octahedron whitehead_critical hq hne
  refine ⟨⟨⟨_, isAngled_octahedron, volume_octahedron⟩, ?_⟩, key⟩
  rintro _ ⟨q, hq, rfl⟩
  by_cases h : q = octAngle (Real.pi / 4)
  · rw [h, volume_octahedron]
  · exact (key q hq h).le

/-- `8 Λ(π/4) = 4 Cl₂(π/2)`. -/
theorem octahedron_volume_eq : 8 * Lob (Real.pi / 4) = 4 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 2) := by
  rw [Lob, show 2 * (Real.pi / 4) = Real.pi / 2 by ring]; ring

/-- It is the limit in `whiteheadLink_volume_conjecture_of_braidLink`: the growth of the coloured Jones polynomials of the Whitehead link at the roots of
unity `e^{2πi/N}` is the volume of this octahedron. -/
theorem octahedron_volume_eq_jones : 8 * Lob (Real.pi / 4) = ClausenFunctionMathlibFiller.Vol_Borromean / 2 := by
  rw [octahedron_volume_eq, ClausenFunctionMathlibFiller.Vol_Borromean]; ring

end QOU.Core.LayeredGluing
