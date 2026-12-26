import QOU.Core.StrandRelation
import QOU.Core.Fan
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# SimplexGluing: closed relations

* `isClosed_strandSetoid`: when the two relations on a compact Hausdorff space `A` and the set of corners are closed,
  the relation `strandSetoid` on `A × [0, 1]` is closed.

Archimedean step: T3 `isClosed_strandSetoid`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The relation at the ends and on the strands is closed.** -/
theorem isClosed_strandSetoid {A : Type*} [TopologicalSpace A] [CompactSpace A] [T2Space A] {C : A → Prop}
    (hC : IsClosed {z | C z}) {B D : Setoid A} (hB : IsClosed {p : A × A | B p.1 p.2})
    (hD : IsClosed {p : A × A | D p.1 p.2}) :
    IsClosed {p : (Under fun _ : A => (1 : ℝ)) × (Under fun _ : A => (1 : ℝ)) | strandSetoid C B D p.1 p.2} := by
  have c1 : Continuous fun x : Under fun _ : A => (1 : ℝ) => x.1.1 := continuous_fst.comp continuous_subtype_val
  have c2 : Continuous fun x : Under fun _ : A => (1 : ℝ) => x.1.2 := continuous_snd.comp continuous_subtype_val
  have sat : ∀ B : Setoid A, IsClosed {p : A × A | B p.1 p.2} → IsClosed {z | ∃ k, C k ∧ B k z} := fun B hB => by
    have : {z | ∃ k, C k ∧ B k z} = Prod.snd '' ({p : A × A | B p.1 p.2} ∩ Prod.fst ⁻¹' {z | C z}) := by
      ext z
      exact ⟨fun ⟨k, a, b⟩ => ⟨(k, z), ⟨b, a⟩, rfl⟩, by rintro ⟨⟨k, z⟩, ⟨b, a⟩, rfl⟩; exact ⟨k, a, b⟩⟩
    rw [this]
    exact ((hB.inter (hC.preimage continuous_fst)).isCompact.image continuous_snd).isClosed
  have on : IsClosed {x : Under fun _ : A => (1 : ℝ) | OnStrand C B D x} :=
    (hC.preimage c1).union (((isClosed_eq c2 continuous_const).inter ((sat B hB).preimage c1)).union
      ((isClosed_eq c2 continuous_const).inter ((sat D hD).preimage c1)))
  have f := continuous_fst (X := Under fun _ : A => (1 : ℝ)) (Y := Under fun _ : A => (1 : ℝ))
  have g := continuous_snd (X := Under fun _ : A => (1 : ℝ)) (Y := Under fun _ : A => (1 : ℝ))
  have cc := (c1.comp f).prodMk (c1.comp g)
  exact (isClosed_eq f g).union (((hB.preimage cc).inter ((isClosed_eq (c2.comp f) continuous_const).inter
    (isClosed_eq (c2.comp g) continuous_const))).union (((hD.preimage cc).inter
      ((isClosed_eq (c2.comp f) continuous_const).inter (isClosed_eq (c2.comp g) continuous_const))).union
        ((on.preimage f).inter (on.preimage g))))

end QOU.Core.SimplexGluing
