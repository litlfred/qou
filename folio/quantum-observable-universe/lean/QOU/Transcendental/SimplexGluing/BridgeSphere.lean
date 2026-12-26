import QOU.Transcendental.SimplexGluing.ConeEnd
import QOU.Transcendental.SimplexGluing.OffStrands
import QOU.Transcendental.SimplexGluing.SuspensionSphere

/-!
# SimplexGluing: the closed-up product is the 3-sphere

* `exists_bridge_sphere`: for coprime `m₀`, `n₀` and coprime `m`, `n`, the space `Bridge ℝ m₀ n₀ m n` is the unit
  sphere of `ℝ⁴`. Each of its halves is a ball, whatever the slope is.

Archimedean step: T3 `exists_bridge_sphere`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

/-- **The closed-up product is the 3-sphere.** -/
theorem exists_bridge_sphere {m₀ n₀ m n : ℤ} (h₀ : IsCoprime m₀ n₀) (h : IsCoprime m n) :
    ∃ e : Bridge ℝ m₀ n₀ m n ≃ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1, Continuous e ∧ Continuous e.symm := by
  obtain ⟨e₁, c₁, c₁', -⟩ := (exists_cone_end h₀).2 _ (exists_cone_end h).1
  obtain ⟨e₂, c₂, c₂', -⟩ := (exists_cone_end h).2 ⊤ isClosed_univ
  obtain ⟨e₃, c₃, c₃'⟩ := exists_suspension_sphere
  -- There are no strands to leave out.
  have all : ∀ B D : Setoid (Pillowcase ℝ), Nonempty (Quotient (strandSetoid (R := ℝ) (fun _ => False) B D) ≃ₜ
      OffStrand ℝ (fun _ => False) B D) := fun B D => by
    have no : ∀ q : Quotient (strandSetoid (R := ℝ) (fun _ : Pillowcase ℝ => False) B D),
        ∃ x, ¬OnStrand (fun _ => False) B D x ∧ Quotient.mk _ x = q := fun q => by
      obtain ⟨x, h⟩ := Quotient.exists_rep q
      refine ⟨x, ?_, h⟩
      rintro (h | ⟨-, k, h, -⟩ | ⟨-, k, h, -⟩) <;> exact h
    exact ⟨⟨⟨fun q => ⟨q, no q⟩, Subtype.val, fun _ => rfl, fun _ => rfl⟩, continuous_id.subtype_mk _,
      continuous_subtype_val⟩⟩
  obtain ⟨a⟩ := all ⊤ (Pillowcase.slopeSetoid ℝ m n)
  obtain ⟨b⟩ := (off_strands (fun _ : Pillowcase ℝ => False) ⊤ (Pillowcase.slopeSetoid ℝ m n)).1
  obtain ⟨c⟩ := all (Pillowcase.slopeSetoid ℝ m n) ⊤
  let g := (a.trans b).trans c.symm
  exact ⟨((e₁.trans g.toEquiv).trans e₂).trans e₃, c₃.comp (c₂.comp (g.continuous.comp c₁)),
    c₁'.comp (g.symm.continuous.comp (c₂'.comp c₃'))⟩

end QOU.Core.SimplexGluing
