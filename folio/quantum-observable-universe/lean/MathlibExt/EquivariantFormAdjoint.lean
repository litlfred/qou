import MathlibExt.AlternatingPairing
import MathlibExt.InvariantTensor
import MathlibExt.LieCohomology.Casimir

/-!
# Symmetries of the differential and the codifferential, and their adjointness

Let `L` be a Lie algebra, `P` a submodule and `W` a representation of `L`.  The differential
`formD` and the codifferential `formDelta` on alternating forms on `P` with values in `W` commute
with the pairs of operators `τ` of `L` and `σ` of `W` with `σ⁅x, w⁆ = ⁅τ x, σ w⁆` that preserve `P`
and, for the codifferential, the bilinear form.  If `e` is a basis of `P` and `g` is a bilinear form
on `W` for which `L` acts by skew operators, then the two operators are adjoint to each other for
the sum of the values of `g` over the tuples of basis vectors, up to the factor `n + 1`.

* `EquivariantFormAdjoint.formD_comp`, `EquivariantFormAdjoint.formDelta_comp`: the symmetries.
* `EquivariantFormAdjoint.sum_formD`: the adjointness.
-/

namespace MathlibExt.EquivariantFormAdjoint

open LieCohomology Function
open scoped TensorProduct

variable {R L W : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [AddCommGroup W] [Module R W]
  [LieRingModule L W] [LieModule R L W] {P : Submodule R L} {n : ℕ} {β : Type*} [Fintype β]

/-- The differential commutes with symmetries. -/
theorem formD_comp {τ : P →ₗ[R] P} {σ : W →ₗ[R] W}
    (hσ : ∀ (x : P) w, σ ⁅(x : L), w⁆ = ⁅(τ x : L), σ w⁆) {θ : P [⋀^Fin n]→ₗ[R] W}
    (hθ : ∀ v, θ (fun i => τ (v i)) = σ (θ v)) (v : Fin (n + 1) → P) :
    formD θ (fun i => τ (v i)) = σ (formD θ v) := by
  rw [formD_apply, formD_apply, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_zsmul, hσ, ← hθ]
  rfl

/-- The codifferential commutes with symmetries that preserve the bilinear form. -/
theorem formDelta_comp {B : LinearMap.BilinForm R P} (hB : ∀ x y, B x y = B y x) {e : β → P}
    (he : ∀ x, ∑ i, B x (e i) • e i = x) {τ : P ≃ₗ[R] P} (hτ : ∀ x y, B (τ x) (τ y) = B x y)
    {σ : W →ₗ[R] W} (hσ : ∀ (x : P) w, σ ⁅(x : L), w⁆ = ⁅(τ x : L), σ w⁆)
    {θ : P [⋀^Fin (n + 1)]→ₗ[R] W} (hθ : ∀ v, θ (fun i => τ (v i)) = σ (θ v)) (v : Fin n → P) :
    formDelta e θ (fun i => τ (v i)) = σ (formDelta e θ v) := by
  let T : P ⊗[R] P →ₗ[R] W := TensorProduct.lift
    (LinearMap.mk₂ R (fun x y : P => ⁅(x : L), θ (Fin.cons y fun i => τ (v i))⁆)
      (fun x x' y => add_lie _ _ _) (fun c x y => smul_lie _ _ _)
      (fun x y y' => by rw [← lie_add]; exact congrArg _ (θ.toMultilinearMap.cons_add _ _ _))
      (fun c x y => by rw [← lie_smul]; exact congrArg _ (θ.toMultilinearMap.cons_smul _ _ _)))
  have hT (x y : P) : T (x ⊗ₜ y) = ⁅(x : L), θ (Fin.cons y fun i => τ (v i))⁆ := rfl
  have h := congrArg T (InvariantTensor.map_sum_tmul hB he he τ hτ)
  rw [map_sum, map_sum, map_sum] at h
  rw [formDelta_apply, formDelta_apply, map_neg, map_sum]
  refine congrArg _ (h.symm.trans (Finset.sum_congr rfl fun i _ => ?_))
  rw [TensorProduct.map_tmul, hσ, ← hθ]
  refine (hT _ _).trans (congrArg (fun u => ⁅(τ (e i) : L), θ u⁆) (funext fun j => ?_))
  refine Fin.cases rfl (fun j => rfl) j

/-- **The differential and the codifferential are adjoint to each other.** -/
theorem sum_formD {g : W →ₗ[R] W →ₗ[R] R} {e : β → P}
    (hg : ∀ (x : P) u w, g ⁅(x : L), u⁆ w = -g u ⁅(x : L), w⁆) (θ : P [⋀^Fin n]→ₗ[R] W)
    (ψ : P [⋀^Fin (n + 1)]→ₗ[R] W) :
    ∑ x : Fin (n + 1) → β, g (formD θ fun i => e (x i)) (ψ fun i => e (x i)) =
      (n + 1) • ∑ z : Fin n → β, g (θ fun i => e (z i)) (formDelta e ψ fun i => e (z i)) := by
  have h := AlternatingPairing.sum_removeNth g e (fun b z => ⁅(e b : L), θ fun i => e (z i)⁆) ψ
  simp only [formD_apply]
  refine h.trans (congrArg ((n + 1) • ·) (Finset.sum_congr rfl fun z _ => ?_))
  rw [formDelta_apply, map_neg, map_sum, ← Finset.sum_neg_distrib]
  exact Finset.sum_congr rfl fun b _ => hg _ _ _

end MathlibExt.EquivariantFormAdjoint
