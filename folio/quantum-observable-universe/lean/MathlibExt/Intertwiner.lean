import Mathlib.Algebra.Algebra.Prod
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Algebra.Module.Equiv.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.End

/-!
# Pairs of operators intertwined by a linear map

Let `L : V → W` be a linear map of modules over a commutative ring `R`. The pairs `(z, w)` of operators on `V` and `W` with `L z = w L` form a subalgebra
`intertwined L` of `End V × End W`. So a map that intertwines the generators of two representations intertwines every operator built from them.
-/

set_option autoImplicit false

namespace LinearMap

variable {R V W : Type*} [CommRing R] [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]

theorem comp_mul_of {L : V →ₗ[R] W} {z z' : Module.End R V} {w w' : Module.End R W} (e : L ∘ₗ z = w ∘ₗ L) (e' : L ∘ₗ z' = w' ∘ₗ L) :
    L ∘ₗ (z * z') = (w * w') ∘ₗ L := by
  rw [Module.End.mul_eq_comp, ← LinearMap.comp_assoc, e, LinearMap.comp_assoc, e', Module.End.mul_eq_comp, LinearMap.comp_assoc]

/-- The pairs of operators `(z, w)` with `L z = w L`. -/
def intertwined (L : V →ₗ[R] W) : Subalgebra R (Module.End R V × Module.End R W) where
  carrier := {z | L ∘ₗ z.1 = z.2 ∘ₗ L}
  mul_mem' hz hw := comp_mul_of hz hw
  add_mem' {z w} hz hw := by
    change L ∘ₗ (z.1 + w.1) = (z.2 + w.2) ∘ₗ L
    rw [LinearMap.comp_add, LinearMap.add_comp]; exact congrArg₂ _ hz hw
  algebraMap_mem' c := LinearMap.ext fun v => map_smul L c v

theorem mem_intertwined {L : V →ₗ[R] W} {z : Module.End R V} {w : Module.End R W} : (z, w) ∈ intertwined L ↔ L ∘ₗ z = w ∘ₗ L := Iff.rfl

/-- An intertwiner in coordinates `d`. -/
theorem comp_eq_iff_coord {M P Q : Type*} [AddCommGroup M] [Module R M] [AddCommGroup P] [Module R P] [AddCommGroup Q] [Module R Q] (d : P ≃ₗ[R] Q)
    {T : Module.End R P} {S : Module.End R Q} (h : ∀ v, S (d v) = d (T v)) (G : M →ₗ[R] Q) (X : Module.End R M) :
    G ∘ₗ X = S ∘ₗ G ↔ ∀ w, d.symm (G (X w)) = T (d.symm (G w)) := by
  have h1 : ∀ w, S (G w) = d (T (d.symm (G w))) := fun w => by rw [← h, d.apply_symm_apply]
  refine ⟨fun e w => ?_, fun e => LinearMap.ext fun w => ?_⟩
  · rw [d.symm_apply_eq, ← h1]; exact LinearMap.congr_fun e w
  · rw [LinearMap.comp_apply, LinearMap.comp_apply, h1, ← e, d.apply_symm_apply]

end LinearMap
