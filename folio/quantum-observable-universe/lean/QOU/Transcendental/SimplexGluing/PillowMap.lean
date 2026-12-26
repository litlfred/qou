import QOU.Core.SlopeRelation
import QOU.Transcendental.SimplexGluing.PillowTopology

/-!
# SimplexGluing: maps of the plane that act on the pillowcase, and the curves of one slope

* `exists_pillow_map`: a homeomorphism `f` of the plane that respects the orbits, and the integral points, together with
  its inverse, acts on the pillowcase. If `f` takes the lines of the slope `k` to those of the slope `k'`, so does this
  action for the curves on the pillowcase.

Archimedean step: T3 `exists_pillow_map`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

/-- **A homeomorphism of the plane that respects the orbits acts on the pillowcase.** -/
theorem exists_pillow_map (f : ℝ × ℝ ≃ ℝ × ℝ) (cf : Continuous f) (cf' : Continuous f.symm)
    (hf : ∀ {x y}, PillowRel x y → PillowRel (f x) (f y))
    (hf' : ∀ {x y}, PillowRel x y → PillowRel (f.symm x) (f.symm y))
    (hc : ∀ x, (Pillowcase.mk (f x)).IsCorner ↔ (Pillowcase.mk x).IsCorner) :
    ∃ T : Pillowcase ℝ ≃ Pillowcase ℝ, Continuous T ∧ Continuous T.symm ∧ (∀ z, (T z).IsCorner ↔ z.IsCorner) ∧
      (∀ x, T (Pillowcase.mk x) = Pillowcase.mk (f x)) ∧ ∀ k k' : ℤ × ℤ,
        (∀ x : ℝ × ℝ, (k'.1 : ℝ) * (f x).1 + k'.2 * (f x).2 = k.1 * x.1 + k.2 * x.2) → ∀ z z',
          Pillowcase.slopeSetoid ℝ k'.1 k'.2 (T z) (T z') ↔ Pillowcase.slopeSetoid ℝ k.1 k.2 z z' := by
  have cm : Continuous (Pillowcase.mk (R := ℝ)) := pillow_topology.1
  let T : Pillowcase ℝ ≃ Pillowcase ℝ := ⟨Quot.map f fun _ _ h => hf h, Quot.map f.symm fun _ _ h => hf' h,
    by rintro ⟨x⟩; exact congrArg _ (f.symm_apply_apply x), by rintro ⟨x⟩; exact congrArg _ (f.apply_symm_apply x)⟩
  refine ⟨T, continuous_quot_lift _ (cm.comp cf), continuous_quot_lift _ (cm.comp cf'), ?_, fun x => rfl, ?_⟩
  · rintro ⟨x⟩; exact hc x
  · intro k k' h z z'
    constructor
    · rintro ⟨y, y', e, e', hy⟩
      refine ⟨f.symm y, f.symm y', ?_, ?_, ?_⟩
      · rw [← T.symm_apply_apply z, e]; rfl
      · rw [← T.symm_apply_apply z', e']; rfl
      · rw [← h, ← h, f.apply_symm_apply, f.apply_symm_apply]; exact hy
    · rintro ⟨x, x', rfl, rfl, hx⟩
      exact ⟨f x, f x', rfl, rfl, by rw [h, h]; exact hx⟩

end QOU.Core.SimplexGluing
