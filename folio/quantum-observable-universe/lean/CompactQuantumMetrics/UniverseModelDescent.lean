import CompactQuantumMetrics.UniverseModels
import MathlibExt.PivotalDuality

/-!
# Causal chirality descent with one unit object

`def:quantum-universe-model` asks for causal chirality descent: the closed diagrams and the vacuum rings on causal prefixes
are presheaves, transcription maps the first to the second, and chirality roots glue.

In a model `M` every causal prefix has the same unit object. So the closed diagrams are the endomorphisms of `𝟙` at every
prefix, the vacuum ring is `R` at every prefix, and every restriction is the identity. `UniverseModel.constantDescent`
gives causal chirality descent for these presheaves, with the transcription functor of `M` and any loop value.

Nothing is said about other presheaves, in which the unit object changes with the prefix.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory
open QOU.PreTranscription.T2CausalChiralitySheaf QOU.PreTranscription.T0ChiralityPullback

universe u u' v' w ua

namespace QOU.Core.FunctorialModels.UniverseModel

variable {R : Type w} [CommRing R] (M : UniverseModel.{u, w, u', v', w} R)

/-- A closed diagram of the universe, as a number. -/
def closedValue (f : 𝟙_ M.base.C ⟶ 𝟙_ M.base.C) : R :=
  M.unitEndEquiv.symm (End.of (Functor.LaxMonoidal.ε M.transcribe ≫ M.transcribe.map f ≫
    Functor.OplaxMonoidal.η M.transcribe))

theorem closedValue_id : M.closedValue (𝟙 _) = 1 := by
  rw [closedValue, CategoryTheory.Functor.map_id, Category.id_comp, Functor.Monoidal.ε_η]
  exact map_one M.unitEndEquiv.symm

theorem closedValue_comp (f g : 𝟙_ M.base.C ⟶ 𝟙_ M.base.C) :
    M.closedValue (f ≫ g) = M.closedValue f * M.closedValue g := by
  rw [mul_comm, closedValue, closedValue, closedValue, ← map_mul]
  refine congrArg M.unitEndEquiv.symm (congrArg End.of ?_)
  change _ = (Functor.LaxMonoidal.ε M.transcribe ≫ M.transcribe.map f ≫ Functor.OplaxMonoidal.η M.transcribe) ≫
    Functor.LaxMonoidal.ε M.transcribe ≫ M.transcribe.map g ≫ Functor.OplaxMonoidal.η M.transcribe
  simp only [Functor.map_comp, Category.assoc, Functor.Monoidal.η_ε_assoc]

/-- **Causal chirality descent** for the presheaves that are the same at every causal prefix: the closed diagrams of the
universe, and the ring `R` with the loop value `δ`. -/
def constantDescent (α : Type ua) [DistribLattice α] [OrderBot α] (δ : R) : CausalDescent.{ua, w} α where
  diagrams :=
    { mon := fun _ => End (𝟙_ M.base.C)
      inst := fun _ => inferInstanceAs (CommMonoid (End (𝟙_ M.base.C)))
      res := fun _ => MonoidHom.id _
      res_refl := fun _ => rfl
      res_res := fun _ _ _ => rfl }
  vac :=
    { ring := fun _ => R
      res := fun _ => RingHom.id R
      res_refl := fun _ => rfl
      res_res := fun _ _ _ => rfl
      δ := fun _ => δ
      res_δ := fun _ => rfl }
  transcribe _ :=
    { toFun := fun f => M.closedValue f.asHom
      map_one' := M.closedValue_id
      map_mul' := fun f g => (M.closedValue_comp g.asHom f.asHom).trans (mul_comm _ _) }
  transcribe_res _ _ := rfl
  descent := VacuumPresheaf.chiralityDescent_of_ring_gluing _ fun _ _ _ _ xa _ hab => ⟨xa, ⟨rfl, hab⟩, fun _ hy => hy.1⟩

end QOU.Core.FunctorialModels.UniverseModel
