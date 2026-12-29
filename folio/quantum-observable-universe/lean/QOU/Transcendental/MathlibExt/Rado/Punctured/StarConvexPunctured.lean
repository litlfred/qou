/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Punctured.SegmentMemPunctured

/-!
# A face of a triangulation with its corners removed: `starConvex_punctured`

One step of `QOU.Transcendental.MathlibExt.Rado.Punctured`.

Archimedean step: T3 `starConvex_punctured`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

/-- **A face minus its corners is star-shaped about its barycentre.** -/
theorem starConvex_punctured (s : Finset V) (hs : 2 ≤ s.card) :
    StarConvex ℝ (bary s) (punctured s) := by
  have hne : s.Nonempty := Finset.card_pos.1 (by omega)
  intro x hx a b ha hb hab
  refine ⟨(convex_convexHull ℝ _) (bary_mem s hne) hx.1 ha hb hab, ?_⟩
  rintro ⟨v, hv, hxv⟩
  rcases hb.lt_or_eq with hb' | rfl
  · rcases (eq_or_lt_of_le (show b ≤ 1 by linarith)) with rfl | hb1
    · apply hx.2; refine ⟨v, hv, ?_⟩; rw [hxv]; simp [show a = 0 by linarith]
    · obtain ⟨w, hw, hwv⟩ := Finset.exists_mem_ne (by omega : 1 < s.card) v
      have h := congrFun hxv w
      simp only [vertexVec, Pi.single_apply, hwv, if_false, Pi.add_apply, Pi.smul_apply,
        smul_eq_mul] at h
      have := bary_pos s hw
      have hxw := (simplex_subset_coords s hx.1).1 w
      nlinarith
  · obtain ⟨w, hw, hwv⟩ := Finset.exists_mem_ne (by omega : 1 < s.card) v
    have h := congrFun hxv w
    simp only [vertexVec, Pi.single_apply, hwv, if_false, Pi.add_apply, Pi.smul_apply,
      smul_eq_mul, zero_mul, add_zero] at h
    have := bary_pos s hw
    nlinarith

end MathlibExt.Rado
