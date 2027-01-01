import Mathlib.LinearAlgebra.Trace

/-!
# The trace is additive along a split exact sequence

Let `A → B → C` be a split exact sequence of finite free modules over a commutative ring, and let
`a`, `b`, `c` be endomorphisms that commute with its maps. Then `tr b = tr a + tr c`.

*Proof.* Write the identity of `B` as the projection to `A` plus the projection to `C`, compose with
`b`, and turn each of the two traces round. ∎

For a strand `V` of degree two the sequence `Sᵏ⁻² → Sᵏ⁻¹ ⊗ V → Sᵏ` is of this kind, so the trace on the
colour `Sᵏ` is a difference of two others (`LinearMap.trace_right_of_split`).

TODO upstream: Mathlib.LinearAlgebra.Trace
-/

namespace LinearMap

variable {R A B C : Type*} [CommRing R] [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
  [Module R A] [Module R B] [Module R C] [Module.Free R A] [Module.Finite R A] [Module.Free R B]
  [Module.Finite R B] [Module.Free R C] [Module.Finite R C]

/-- The trace is additive along a split exact sequence, for endomorphisms that commute with its maps. -/
theorem trace_eq_add_of_split (f : A →ₗ[R] B) (g : B →ₗ[R] C) (r : B →ₗ[R] A) (s : C →ₗ[R] B)
    (hrf : r ∘ₗ f = LinearMap.id) (hgs : g ∘ₗ s = LinearMap.id)
    (hsum : f ∘ₗ r + s ∘ₗ g = LinearMap.id)
    (a : Module.End R A) (b : Module.End R B) (c : Module.End R C)
    (hf : b ∘ₗ f = f ∘ₗ a) (hg : g ∘ₗ b = c ∘ₗ g) :
    trace R B b = trace R A a + trace R C c := by
  have h1 : b = (b ∘ₗ f) ∘ₗ r + b ∘ₗ (s ∘ₗ g) := by
    rw [comp_assoc, ← comp_add, hsum, comp_id]
  have h2 : trace R B ((b ∘ₗ f) ∘ₗ r) = trace R A a := by
    rw [hf, comp_assoc, trace_comp_comm', comp_assoc, hrf, comp_id]
  have h3 : trace R B (b ∘ₗ (s ∘ₗ g)) = trace R C c := by
    rw [← comp_assoc, trace_comp_comm', ← comp_assoc, hg, comp_assoc, hgs, comp_id]
  rw [h1, map_add, h2, h3]

/-- The trace on the last term of a split exact sequence is the difference of the other two. -/
theorem trace_right_of_split (f : A →ₗ[R] B) (g : B →ₗ[R] C) (r : B →ₗ[R] A) (s : C →ₗ[R] B)
    (hrf : r ∘ₗ f = LinearMap.id) (hgs : g ∘ₗ s = LinearMap.id)
    (hsum : f ∘ₗ r + s ∘ₗ g = LinearMap.id)
    (a : Module.End R A) (b : Module.End R B) (c : Module.End R C)
    (hf : b ∘ₗ f = f ∘ₗ a) (hg : g ∘ₗ b = c ∘ₗ g) :
    trace R C c = trace R B b - trace R A a :=
  eq_sub_of_add_eq' (trace_eq_add_of_split f g r s hrf hgs hsum a b c hf hg).symm

end LinearMap
