import Mathlib.Topology.Constructions

/-!
# SimplexGluing: an open part of a quotient

* `exists_open_quotient`: let `ι : X → Y` be an open embedding whose image is a union of classes of an equivalence
  relation on `Y`. The quotient of `X` by a relation that generates the restriction of this relation is the image of
  `X` in the quotient of `Y`.

Archimedean step: T3 `exists_open_quotient`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The quotient of an open union of classes.** -/
theorem exists_open_quotient {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {ι : X → Y}
    (hι : IsOpenEmbedding ι)
    (s : Setoid Y) (r : X → X → Prop) (hr : ∀ x x', Relation.EqvGen r x x' ↔ s (ι x) (ι x'))
    (sat : ∀ x y, s (ι x) y → ∃ x', ι x' = y) :
    ∃ e : Quot r ≃ {q : Quotient s // ∃ x, Quotient.mk s (ι x) = q}, Continuous e ∧ Continuous e.symm ∧
      ∀ x, (e (Quot.mk r x)).1 = Quotient.mk s (ι x) := by
  let F : Quot r → {q : Quotient s // ∃ x, Quotient.mk s (ι x) = q} :=
    Quot.lift (fun x => ⟨Quotient.mk s (ι x), x, rfl⟩) fun x x' h =>
      Subtype.ext (Quotient.sound ((hr x x').1 (.rel _ _ h)))
  have cF : Continuous F := continuous_quot_lift _ ((continuous_quot_mk.comp hι.continuous).subtype_mk _)
  have bF : Function.Bijective F := by
    constructor
    · rintro ⟨x⟩ ⟨x'⟩ h
      exact Quot.eqvGen_sound ((hr x x').2 (Quotient.exact (congrArg Subtype.val h)))
    · rintro ⟨_, x, rfl⟩
      exact ⟨Quot.mk _ x, rfl⟩
  have oF : IsOpenMap F := by
    intro U hU
    have oU : IsOpen (ι '' (Quot.mk r ⁻¹' U)) := hι.isOpenMap _ (hU.preimage continuous_quot_mk)
    have pre : Quotient.mk s ⁻¹' (Quotient.mk s '' (ι '' (Quot.mk r ⁻¹' U))) = ι '' (Quot.mk r ⁻¹' U) := by
      refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro y ⟨_, ⟨x, hx, rfl⟩, e⟩
      obtain ⟨x', rfl⟩ := sat x y (Quotient.exact e)
      refine ⟨x', ?_, rfl⟩
      change Quot.mk r x' ∈ U
      rw [← Quot.eqvGen_sound ((hr x x').2 (Quotient.exact e))]
      exact hx
    have oQ : IsOpen (Quotient.mk s '' (ι '' (Quot.mk r ⁻¹' U))) := isOpen_coinduced.2 (by
      change IsOpen (Quotient.mk s ⁻¹' _)
      rwa [pre])
    convert oQ.preimage continuous_subtype_val using 1
    ext ⟨q, x, rfl⟩
    constructor
    · rintro ⟨⟨x'⟩, hx', e⟩
      exact ⟨_, ⟨x', hx', rfl⟩, congrArg Subtype.val e⟩
    · rintro ⟨_, ⟨x', hx', rfl⟩, e⟩
      exact ⟨Quot.mk _ x', hx', Subtype.ext e⟩
  refine ⟨Equiv.ofBijective F bF, cF, continuous_def.2 fun U hU => ?_, fun x => rfl⟩
  convert oF U hU using 1
  ext b
  constructor
  · intro hb
    exact ⟨_, hb, (Equiv.ofBijective F bF).apply_symm_apply b⟩
  · rintro ⟨a, ha, rfl⟩
    change (Equiv.ofBijective F bF).symm (Equiv.ofBijective F bF a) ∈ U
    rwa [Equiv.symm_apply_apply]

end QOU.Core.SimplexGluing
