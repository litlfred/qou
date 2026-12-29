import MathlibExt.SplitAlgebraPairing
import Mathlib.LinearAlgebra.PiTensorProduct
import Mathlib.LinearAlgebra.Multilinear.Curry
import Mathlib.RepresentationTheory.Basic

/-!
# `(V ⊗ W)^{⊗ n} ≅ V^{⊗ n} ⊗ W^{⊗ n}`

For modules `V`, `W` over a commutative ring `R`, the linear equivalence `distrib` sends
`(v₁ ⊗ w₁) ⊗ ⋯ ⊗ (vₙ ⊗ wₙ)` to `(v₁ ⊗ ⋯ ⊗ vₙ) ⊗ (w₁ ⊗ ⋯ ⊗ wₙ)`. No bases are used, and the modules
need not be free. It commutes with the permutations of the factors (`distrib_perm`) and with linear
maps of `V` and `W` (`distrib_map`).
-/

set_option autoImplicit false

namespace MathlibExt.PiTensor

open TensorProduct PiTensorProduct

noncomputable section

variable {R : Type*} [CommRing R] {V W : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W]
  [Module R W]

/-- The tensor power `V^{⊗ n}`. -/
abbrev Pow (R V : Type*) [CommRing R] [AddCommGroup V] [Module R V] (n : ℕ) : Type _ :=
  ⨂[R] _ : Fin n, V

/-- `v ↦ (v₁ ⊗ ⋯ ⊗ vₙ ↦ v ⊗ v₁ ⊗ ⋯ ⊗ vₙ)`. -/
def consMap (R V : Type*) [CommRing R] [AddCommGroup V] [Module R V] (n : ℕ) :
    V →ₗ[R] Pow R V n →ₗ[R] Pow R V (n + 1) :=
  (PiTensorProduct.lift : MultilinearMap R (fun _ : Fin n => V) (Pow R V (n + 1)) ≃ₗ[R]
    _).toLinearMap ∘ₗ (tprod R : MultilinearMap R (fun _ : Fin (n + 1) => V) _).curryLeft

theorem consMap_tprod (n : ℕ) (v : V) (x : Fin n → V) :
    consMap R V n v (tprod R x) = tprod R (Fin.cons v x) := by
  simp [consMap]

/-- The multilinear map `(vᵢ ⊗ wᵢ)ᵢ ↦ (⨂ᵢ vᵢ) ⊗ (⨂ᵢ wᵢ)`. -/
def pull (R V W : Type*) [CommRing R] [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W] :
    ∀ n : ℕ, MultilinearMap R (fun _ : Fin n => V ⊗[R] W) (Pow R V n ⊗[R] Pow R W n)
  | 0 => MultilinearMap.constOfIsEmpty R _ (tprod R Fin.elim0 ⊗ₜ tprod R Fin.elim0)
  | n + 1 => LinearMap.uncurryLeft
      { toFun := fun z => (TensorProduct.homTensorHomMap (RingHom.id R) (Pow R V n) (Pow R W n) (Pow R V (n + 1))
          (Pow R W (n + 1)) (TensorProduct.map (consMap R V n) (consMap R W n)
            z)).compMultilinearMap (pull R V W n)
        map_add' := fun x y => by
          ext u
          simp only [map_add, LinearMap.compMultilinearMap_apply, LinearMap.add_apply,
            MultilinearMap.add_apply]
        map_smul' := fun r x => by
          ext u
          simp only [map_smul, LinearMap.compMultilinearMap_apply, LinearMap.smul_apply,
            MultilinearMap.smul_apply, RingHom.id_apply] }

theorem pull_tmul : ∀ (n : ℕ) (v : Fin n → V) (w : Fin n → W),
    pull R V W n (fun i => v i ⊗ₜ w i) = tprod R v ⊗ₜ tprod R w
  | 0, v, w => by
    rw [Subsingleton.elim v Fin.elim0, Subsingleton.elim w Fin.elim0]; rfl
  | n + 1, v, w => by
    have h := pull_tmul n (Fin.tail v) (Fin.tail w)
    show TensorProduct.map (consMap R V n (v 0)) (consMap R W n (w 0))
      (pull R V W n (Fin.tail fun i => v i ⊗ₜ w i)) = _
    rw [show (Fin.tail fun i => v i ⊗ₜ[R] w i) = fun i => Fin.tail v i ⊗ₜ Fin.tail w i from rfl, h,
      TensorProduct.map_tmul, consMap_tprod, consMap_tprod, Fin.cons_self_tail, Fin.cons_self_tail]

/-- Multilinear maps on tensor products are determined by the pure tensors. -/
theorem ext_tmul {M : Type*} [AddCommGroup M] [Module R M] : ∀ {n : ℕ}
    {f g : MultilinearMap R (fun _ : Fin n => V ⊗[R] W) M},
    (∀ (v : Fin n → V) (w : Fin n → W), f (fun i => v i ⊗ₜ w i) = g (fun i => v i ⊗ₜ w i)) → f = g
  | 0, f, g, h => by
    ext x
    rw [Subsingleton.elim x fun i => (Fin.elim0 i : V) ⊗ₜ (Fin.elim0 i : W)]
    exact h _ _
  | n + 1, f, g, h => by
    have : f.curryLeft = g.curryLeft := by
      refine TensorProduct.ext' fun v w => ext_tmul fun v' w' => ?_
      have := h (Fin.cons v v') (Fin.cons w w')
      have e : (fun i => (Fin.cons v v' : Fin (n + 1) → V) i
          ⊗ₜ[R] (Fin.cons w w' : Fin (n + 1) → W) i)
          = Fin.cons (v ⊗ₜ w) fun i => v' i ⊗ₜ w' i := by
        funext i; refine Fin.cases ?_ (fun i => ?_) i <;> simp
      rw [e] at this
      simpa using this
    rw [← f.uncurry_curryLeft, this, g.uncurry_curryLeft]

/-- **`(V ⊗ W)^{⊗ n} ≅ V^{⊗ n} ⊗ W^{⊗ n}`.** -/
def distrib (R V W : Type*) [CommRing R] [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
    (n : ℕ) : Pow R (V ⊗[R] W) n ≃ₗ[R] Pow R V n ⊗[R] Pow R W n :=
  LinearEquiv.ofLinear (PiTensorProduct.lift (pull R V W n))
    (TensorProduct.lift (PiTensorProduct.map₂ fun _ => TensorProduct.mk R V W))
    (by
      refine TensorProduct.ext (PiTensorProduct.ext (MultilinearMap.ext fun v =>
        PiTensorProduct.ext (MultilinearMap.ext fun w => ?_)))
      simp [PiTensorProduct.map₂_tprod_tprod, pull_tmul])
    (by
      refine PiTensorProduct.ext (ext_tmul fun v w => ?_)
      simp [PiTensorProduct.map₂_tprod_tprod, pull_tmul])

theorem distrib_tprod (n : ℕ) (v : Fin n → V) (w : Fin n → W) :
    distrib R V W n (tprod R fun i => v i ⊗ₜ w i) = tprod R v ⊗ₜ tprod R w := by
  rw [distrib, LinearEquiv.ofLinear_apply, PiTensorProduct.lift.tprod, pull_tmul]

/-- The permutation `v₁ ⊗ ⋯ ⊗ vₙ ↦ ⨂ᵢ v_{σ⁻¹ i}` of the factors. -/
def permMap (R V : Type*) [CommRing R] [AddCommGroup V] [Module R V] (n : ℕ)
    (σ : Equiv.Perm (Fin n)) : Pow R V n →ₗ[R] Pow R V n :=
  PiTensorProduct.lift ((tprod R : MultilinearMap R (fun _ : Fin n => V) _).domDomCongr σ.symm)

theorem permMap_tprod (n : ℕ) (σ : Equiv.Perm (Fin n)) (v : Fin n → V) :
    permMap R V n σ (tprod R v) = tprod R fun i => v (σ.symm i) := by
  rw [permMap, PiTensorProduct.lift.tprod]; rfl

/-- The representation of the symmetric group on `V^{⊗ n}` by permutations of the factors:
`σ (v₁ ⊗ ⋯ ⊗ vₙ)` has the factor `v_{σ⁻¹ i}` at the place `i`. -/
def perm (R V : Type*) [CommRing R] [AddCommGroup V] [Module R V] (n : ℕ) :
    Representation R (Equiv.Perm (Fin n)) (Pow R V n) where
  toFun := permMap R V n
  map_one' := PiTensorProduct.ext (MultilinearMap.ext fun v => by
    rw [LinearMap.compMultilinearMap_apply, LinearMap.compMultilinearMap_apply, permMap_tprod]; rfl)
  map_mul' σ τ := PiTensorProduct.ext (MultilinearMap.ext fun v => by
    rw [LinearMap.compMultilinearMap_apply, LinearMap.compMultilinearMap_apply,
      Module.End.mul_apply, permMap_tprod, permMap_tprod, permMap_tprod]; rfl)

theorem perm_tprod (n : ℕ) (σ : Equiv.Perm (Fin n)) (v : Fin n → V) :
    perm R V n σ (tprod R v) = tprod R fun i => v (σ.symm i) := permMap_tprod n σ v

/-- The permutations of the factors commute with `φ^{⊗ n}`. -/
theorem map_perm {V' : Type*} [AddCommGroup V'] [Module R V'] (n : ℕ) (φ : V →ₗ[R] V')
    (σ : Equiv.Perm (Fin n)) (t : Pow R V n) :
    PiTensorProduct.map (fun _ => φ) (perm R V n σ t)
      = perm R V' n σ (PiTensorProduct.map (fun _ => φ) t) := by
  have h : (PiTensorProduct.map fun _ => φ) ∘ₗ perm R V n σ
      = perm R V' n σ ∘ₗ PiTensorProduct.map fun _ => φ := by
    refine PiTensorProduct.ext (MultilinearMap.ext fun v => ?_)
    simp only [LinearMap.compMultilinearMap_apply, LinearMap.comp_apply, perm_tprod,
      PiTensorProduct.map_tprod]
  exact LinearMap.congr_fun h t

/-- `distrib` commutes with the permutations of the factors. -/
theorem distrib_perm (n : ℕ) (σ : Equiv.Perm (Fin n)) (t : Pow R (V ⊗[R] W) n) :
    distrib R V W n (perm R (V ⊗[R] W) n σ t)
      = TensorProduct.map (perm R V n σ) (perm R W n σ) (distrib R V W n t) := by
  have h : (distrib R V W n).toLinearMap ∘ₗ perm R (V ⊗[R] W) n σ
      = TensorProduct.map (perm R V n σ) (perm R W n σ) ∘ₗ (distrib R V W n).toLinearMap := by
    refine PiTensorProduct.ext (ext_tmul fun v w => ?_)
    simp only [LinearMap.compMultilinearMap_apply, LinearMap.comp_apply, LinearEquiv.coe_coe,
      perm_tprod, distrib_tprod, TensorProduct.map_tmul]
  exact LinearMap.congr_fun h t

/-- `distrib` is natural in `V` and `W`. -/
theorem distrib_map {V' W' : Type*} [AddCommGroup V'] [Module R V'] [AddCommGroup W'] [Module R W']
    (n : ℕ) (f : V →ₗ[R] V') (g : W →ₗ[R] W') (t : Pow R (V ⊗[R] W) n) :
    distrib R V' W' n (PiTensorProduct.map (fun _ => TensorProduct.map f g) t)
      = TensorProduct.map (PiTensorProduct.map fun _ => f) (PiTensorProduct.map fun _ => g)
          (distrib R V W n t) := by
  have h : (distrib R V' W' n).toLinearMap ∘ₗ PiTensorProduct.map (fun _ => TensorProduct.map f g)
      = TensorProduct.map (PiTensorProduct.map fun _ => f) (PiTensorProduct.map fun _ => g)
        ∘ₗ (distrib R V W n).toLinearMap := by
    refine PiTensorProduct.ext (ext_tmul fun v w => ?_)
    simp only [LinearMap.compMultilinearMap_apply, LinearMap.comp_apply, LinearEquiv.coe_coe,
      PiTensorProduct.map_tprod, distrib_tprod, TensorProduct.map_tmul]
  exact LinearMap.congr_fun h t

end

end MathlibExt.PiTensor
