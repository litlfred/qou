import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicBounds.ThreeLe

/-!
# Uniform bounds for the solutions of the geodesic equation: `three_sub_le`

One step towards `lintegral_two_geodesics`; see `GeodesicBounds.lean`.

Archimedean step: T3 three_sub_le
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal MathlibExt.AsymptoticLinking

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

section three

noncomputable local instance : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup

noncomputable local instance : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

noncomputable local instance : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup

noncomputable local instance : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

omit [FiniteDimensional ℝ E] in
/-- The difference of a trilinear form at two points. -/
lemma three_sub_le {T T' : E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {G d e P : ℝ} (hG : 0 ≤ G)
    (h1 : ‖T - T'‖ ≤ G * d) (h2 : ‖T'‖ ≤ G) {p q : E} (hp : ‖p‖ ≤ P) (hq : ‖q‖ ≤ P)
    (he : ‖p - q‖ ≤ e) (z : E) :
    |T z p p - T' z q q| ≤ (G * P ^ 2 * d + 2 * G * P * e) * ‖z‖ ∧
      |T p p z - T' q q z| ≤ (G * P ^ 2 * d + 2 * G * P * e) * ‖z‖ := by
  have hP : 0 ≤ P := (norm_nonneg _).trans hp
  have he0 : 0 ≤ e := (norm_nonneg _).trans he
  have hd : 0 ≤ G * d := (norm_nonneg _).trans h1
  have b : ∀ (U : E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ) (A : ℝ) (x y w : E) (X Y W : ℝ), 0 ≤ A → 0 ≤ X →
      0 ≤ Y → ‖U‖ ≤ A → ‖x‖ ≤ X → ‖y‖ ≤ Y → ‖w‖ ≤ W → |U x y w| ≤ A * X * Y * W :=
    fun U A x y w X Y W hA hX hY h1 h2 h3 h4 => (three_le U x y w).trans (by gcongr)
  constructor
  · have e1 : T z p p - T' z q q = (T - T') z p p + T' z (p - q) p + T' z q (p - q) := by
      simp only [ContinuousLinearMap.sub_apply, map_sub]; ring
    rw [e1]
    refine (abs_add_three _ _ _).trans ?_
    have a1 := b (T - T') (G * d) z p p ‖z‖ P P hd (norm_nonneg _) hP h1 le_rfl hp hp
    have a2 := b T' G z (p - q) p ‖z‖ e P hG (norm_nonneg _) he0 h2 le_rfl he hp
    have a3 := b T' G z q (p - q) ‖z‖ P e hG (norm_nonneg _) hP h2 le_rfl hq he
    linarith
  · have e1 : T p p z - T' q q z = (T - T') p p z + T' (p - q) p z + T' q (p - q) z := by
      simp only [ContinuousLinearMap.sub_apply, map_sub]; ring
    rw [e1]
    refine (abs_add_three _ _ _).trans ?_
    have a1 := b (T - T') (G * d) p p z P P ‖z‖ hd hP hP h1 hp hp le_rfl
    have a2 := b T' G (p - q) p z e P ‖z‖ hG he0 hP h2 he hp le_rfl
    have a3 := b T' G q (p - q) z P e ‖z‖ hG hP he0 h2 hq he le_rfl
    linarith

end three

end general

end MathlibExt.KhesinClosed
