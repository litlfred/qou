import QOU.Transcendental.MathlibExt.EquivariantForms
import QOU.Transcendental.MathlibExt.SmoothingAdjoint
import QOU.Transcendental.MathlibExt.WeakDecomposition

/-!
# The decomposition of forms with values in an orthogonal representation, step 1 of 3: `casimirForm_apply`

The overview is in `QOU.Transcendental.MathlibExt.EquivariantDecomposition`.

Archimedean step: T3 `EquivariantDecomposition.casimirForm_apply`
-/

namespace MathlibExt.EquivariantDecomposition

open Set Function MeasureTheory Filter UnitsMeasurable RingInverseSupport SmoothVectors EquivariantForms
open scoped ContDiff Topology InnerProductSpace TensorProduct

variable {A H E β : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [InnerProductSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} [AddCommGroup E]
  [Module ℝ E] [Fintype β] {b : Module.Basis β ℝ E} {n : ℕ} {U : Subgroup Aˣ}
  {a : U → E →ₗ[ℝ] E}

variable (b n π a) in
/-- The Hilbert space of equivariant forms. -/
abbrev Forms : Submodule ℝ (PiLp 2 fun _ : Fin n → β => H) := forms b n a fun k : U => π k

variable (b n π a) in
/-- The forms with smooth values. -/
def smooth : Submodule ℝ (Forms π b n a) where
  carrier := {F | ∀ x, F.1 x ∈ smoothVectors π}
  zero_mem' _ := (smoothVectors π).zero_mem
  add_mem' hF hG x := (smoothVectors π).add_mem (hF x) (hG x)
  smul_mem' c _ hF x := (smoothVectors π).smul_mem c (hF x)

/-- The action of an invariant tensor on smooth forms. -/
noncomputable def casimirForm (t : A ⊗[ℝ] A)
    (ht : ∀ g : Aˣ, TensorProduct.map (conj g) (conj g) t = t) :
    smooth π b n a →ₗ[ℝ] smooth π b n a where
  toFun F := ⟨⟨WithLp.toLp 2 fun x => (quad π t ⟨F.1.1 x, F.2 x⟩ : H),
    comp_mem_forms (b := b) (a := a) (u := fun k : U => π k) (W := smoothVectors π) (F := F.1)
      ((smoothVectors π).subtype ∘ₗ quad π t) (fun k _ hw => apply_mem hw k)
      (fun k w => congrArg Subtype.val (quad_apply_comm π (ht k) w)) F.2⟩,
    fun x => (quad π t ⟨F.1.1 x, F.2 x⟩).2⟩
  map_add' F G := by
    refine Subtype.ext (Subtype.ext (PiLp.ext fun x => ?_))
    have h := map_add (quad π t) (⟨F.1.1 x, F.2 x⟩ : smoothVectors π) ⟨G.1.1 x, G.2 x⟩
    exact congrArg (fun v : smoothVectors π => (v : H)) h
  map_smul' c F := by
    refine Subtype.ext (Subtype.ext (PiLp.ext fun x => ?_))
    have h := map_smul (quad π t) c (⟨F.1.1 x, F.2 x⟩ : smoothVectors π)
    exact congrArg (fun v : smoothVectors π => (v : H)) h

theorem casimirForm_apply (t : A ⊗[ℝ] A)
    (ht : ∀ g : Aˣ, TensorProduct.map (conj g) (conj g) t = t) (F : smooth π b n a)
    (x : Fin n → β) : (casimirForm t ht F).1.1 x = quad π t ⟨F.1.1 x, F.2 x⟩ := rfl

end MathlibExt.EquivariantDecomposition
