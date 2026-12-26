import QOU.Core.SlopeRelation
import QOU.Transcendental.SimplexGluing.PillowCompact

/-!
# SimplexGluing: an isotopy of the pillowcase changes the slopes of a bridge space

* `exists_bridge_isotopy`: let `G` be an isotopy of the pillowcase that starts with a map that takes the curves of
  the slope `j'` to those of the slope `j`, and ends with one that takes the curves of the slope `k'` to those of the
  slope `k`. Then `(z, s) ↦ (G s z, s)` is a homeomorphism from the bridge space with the slopes `j'`, `k'` to the one
  with the slopes `j`, `k`.

Archimedean step: T3 `exists_bridge_isotopy`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- The map of the product with `[0, 1]` given by an isotopy. -/
def underMap {Z : Type*} (G : ℝ → Z → Z) (x : Under fun _ : Z => (1 : ℝ)) : Under fun _ : Z => (1 : ℝ) :=
  ⟨(G x.1.2 x.1.1, x.1.2), x.2⟩

/-- **An isotopy changes the slopes at the ends.** -/
theorem exists_bridge_isotopy (G : ℝ → Pillowcase ℝ ≃ Pillowcase ℝ)
    (cG : Continuous fun p : ℝ × Pillowcase ℝ => G p.1 p.2)
    (cG' : Continuous fun p : ℝ × Pillowcase ℝ => (G p.1).symm p.2) {j j' k k' : ℤ × ℤ}
    (h0 : ∀ z z', Pillowcase.slopeSetoid ℝ j.1 j.2 (G 0 z) (G 0 z') ↔ Pillowcase.slopeSetoid ℝ j'.1 j'.2 z z')
    (h1 : ∀ z z', Pillowcase.slopeSetoid ℝ k.1 k.2 (G 1 z) (G 1 z') ↔ Pillowcase.slopeSetoid ℝ k'.1 k'.2 z z') :
    ∃ e : Bridge ℝ j'.1 j'.2 k'.1 k'.2 ≃ Bridge ℝ j.1 j.2 k.1 k.2, Continuous e ∧ Continuous e.symm ∧
      ∀ x, e (Quotient.mk _ x) = Quotient.mk _ (underMap (fun s => G s) x) := by
  have off : ∀ {B D : Setoid (Pillowcase ℝ)} {x : Under fun _ : Pillowcase ℝ => (1 : ℝ)},
      ¬OnStrand (fun _ => False) B D x := by
    rintro B D x (h | ⟨-, _, h, -⟩ | ⟨-, _, h, -⟩) <;> exact h
  have cU : ∀ {F : ℝ → Pillowcase ℝ → Pillowcase ℝ}, Continuous (fun p : ℝ × Pillowcase ℝ => F p.1 p.2) →
      Continuous (underMap F) := fun {F} h =>
    ((h.comp ((continuous_snd.comp continuous_subtype_val).prodMk (continuous_fst.comp continuous_subtype_val))).prodMk
      (continuous_snd.comp continuous_subtype_val)).subtype_mk _
  have r1 : ∀ x y, strandSetoid (R := ℝ) (fun _ => False) (Pillowcase.slopeSetoid ℝ j'.1 j'.2)
      (Pillowcase.slopeSetoid ℝ k'.1 k'.2) x y → strandSetoid (R := ℝ) (fun _ => False)
        (Pillowcase.slopeSetoid ℝ j.1 j.2) (Pillowcase.slopeSetoid ℝ k.1 k.2) (underMap (fun s => G s) x)
          (underMap (fun s => G s) y) := by
    rintro x y (rfl | ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨h, -⟩)
    · exact .inl rfl
    · refine .inr (.inl ⟨?_, a, b⟩)
      change Pillowcase.slopeSetoid ℝ j.1 j.2 (G x.1.2 x.1.1) (G y.1.2 y.1.1)
      rw [a, b]; exact (h0 _ _).2 h
    · refine .inr (.inr (.inl ⟨?_, a, b⟩))
      change Pillowcase.slopeSetoid ℝ k.1 k.2 (G x.1.2 x.1.1) (G y.1.2 y.1.1)
      rw [a, b]; exact (h1 _ _).2 h
    · exact absurd h off
  have r2 : ∀ x y, strandSetoid (R := ℝ) (fun _ => False) (Pillowcase.slopeSetoid ℝ j.1 j.2)
      (Pillowcase.slopeSetoid ℝ k.1 k.2) x y → strandSetoid (R := ℝ) (fun _ => False)
        (Pillowcase.slopeSetoid ℝ j'.1 j'.2) (Pillowcase.slopeSetoid ℝ k'.1 k'.2) (underMap (fun s => (G s).symm) x)
          (underMap (fun s => (G s).symm) y) := by
    rintro x y (rfl | ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨h, -⟩)
    · exact .inl rfl
    · refine .inr (.inl ⟨?_, a, b⟩)
      change Pillowcase.slopeSetoid ℝ j'.1 j'.2 ((G x.1.2).symm x.1.1) ((G y.1.2).symm y.1.1)
      rw [a, b, ← h0, Equiv.apply_symm_apply, Equiv.apply_symm_apply]; exact h
    · refine .inr (.inr (.inl ⟨?_, a, b⟩))
      change Pillowcase.slopeSetoid ℝ k'.1 k'.2 ((G x.1.2).symm x.1.1) ((G y.1.2).symm y.1.1)
      rw [a, b, ← h1, Equiv.apply_symm_apply, Equiv.apply_symm_apply]; exact h
    · exact absurd h off
  refine ⟨⟨Quotient.map _ r1, Quotient.map _ r2, ?_, ?_⟩, ?_, ?_, fun x => rfl⟩
  · rintro ⟨x⟩
    exact congrArg (Quotient.mk _) (Subtype.ext (Prod.ext ((G x.1.2).symm_apply_apply _) rfl))
  · rintro ⟨x⟩
    exact congrArg (Quotient.mk _) (Subtype.ext (Prod.ext ((G x.1.2).apply_symm_apply _) rfl))
  · exact (cU cG).quotient_map' r1
  · exact (cU cG').quotient_map' r2

end QOU.Core.SimplexGluing
