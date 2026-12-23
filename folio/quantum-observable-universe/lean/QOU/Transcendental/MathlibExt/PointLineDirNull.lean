/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussMapAreaFormula
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# Directions from a point to a line are null

For a point `p` and a line `t ↦ b + t b'` in `ℝ³`, the unit directions `v` of the segments from
`p` to points of the line other than `p` form a null set of the sphere
(`toSphere_setOf_pointLine_eq_zero`). Such a direction is `± (y - p)/‖y - p‖` with `y` on the
line, the image of a segment `{0} × S` or `S × {0}` of the parameter plane under a Gauss map. The
segment is null in the plane, so its image is null by the area formula
(`lintegral_toSphere_encard_gauss_eq`).

Archimedean step: T3 toSphere_setOf_pointLine_eq_zero

No `sorry`, no axiom, no empirical input.
-/

namespace MathlibExt

open MeasureTheory Set
open scoped ENNReal

/-- **The directions from a point to a line form a null set of the sphere.** -/
theorem toSphere_setOf_pointLine_eq_zero (p b b' : EuclideanSpace ℝ (Fin 3)) :
    (volume : Measure (EuclideanSpace ℝ (Fin 3))).toSphere
      {v | ∃ t : ℝ, b + t • b' ≠ p ∧
        ∃ l : ℝ, (b + t • b') - p = l • (v : EuclideanSpace ℝ (Fin 3))} = 0 := by
  let S : Set ℝ := {t | b + t • b' ≠ p}
  have hS : MeasurableSet S := (measurableSet_eq_fun (by fun_prop) measurable_const).compl
  have hβ : ∀ t : ℝ, HasDerivAt (fun t : ℝ => b + t • b') b' t := fun t => by
    convert ((hasDerivAt_id t).smul_const b').const_add b using 1; simp
  have hnull : ∀ T : Set ℝ, (volume : Measure ℝ) T = 0 → ∀ T' : Set ℝ,
      (volume : Measure (ℝ × ℝ)) (T ×ˢ T') = 0 ∧ (volume : Measure (ℝ × ℝ)) (T' ×ˢ T) = 0 :=
    fun T hT T' => by
      rw [Measure.volume_eq_prod, Measure.prod_prod, Measure.prod_prod, hT]; simp
  have h0 : (volume : Measure ℝ) {0} = 0 := measure_singleton 0
  have G1 := (lintegral_toSphere_encard_gauss_eq (α := fun _ => p) (α' := fun _ => 0)
    (β := fun t => b + t • b') (β' := fun _ => b') (U := {(0 : ℝ)} ×ˢ S)
    ((measurableSet_singleton _).prod hS) (fun _ _ => hasDerivAt_const _ _)
    (fun q _ => hβ q.2) (fun q hq => hq.2)).2
  have G2 := (lintegral_toSphere_encard_gauss_eq (α := fun t => b + t • b') (α' := fun _ => b')
    (β := fun _ => p) (β' := fun _ => 0) (U := S ×ˢ {(0 : ℝ)})
    (hS.prod (measurableSet_singleton _)) (fun q _ => hβ q.1)
    (fun _ _ => hasDerivAt_const _ _) (fun q hq => Ne.symm hq.1)).2
  rw [setLIntegral_measure_zero _ _ (hnull _ h0 S).1] at G1
  rw [setLIntegral_measure_zero _ _ (hnull _ h0 S).2] at G2
  refine measure_mono_null ?_ (measure_union_null (le_zero_iff.mp G1) (le_zero_iff.mp G2))
  rintro v ⟨t, hne, l, hl⟩
  have hv : ‖(v : EuclideanSpace ℝ (Fin 3))‖ = 1 := norm_eq_of_mem_sphere v
  set V : EuclideanSpace ℝ (Fin 3) := (v : EuclideanSpace ℝ (Fin 3))
  have hunit : ∀ k : ℝ, 0 < k → ‖k • V‖⁻¹ • (k • V) = V := fun k hk => by
    rw [norm_smul, hv, mul_one, Real.norm_eq_abs, abs_of_pos hk, smul_smul,
      inv_mul_cancel₀ hk.ne', one_smul]
  have hl0 : l ≠ 0 := by rintro rfl; rw [zero_smul, sub_eq_zero] at hl; exact hne hl
  rcases hl0.lt_or_gt with hneg | hpos
  · right
    refine ⟨(t, 0), ⟨hne, rfl⟩, ?_⟩
    show ‖p - (b + t • b')‖⁻¹ • (p - (b + t • b')) = V
    rw [← neg_sub, hl, ← neg_smul]; exact hunit _ (neg_pos.mpr hneg)
  · left
    refine ⟨(0, t), ⟨rfl, hne⟩, ?_⟩
    show ‖(b + t • b') - p‖⁻¹ • ((b + t • b') - p) = V
    rw [hl]; exact hunit _ hpos

end MathlibExt
