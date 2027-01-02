import MathlibExt.DualQuasiBialgebra.HopfProduct

/-!
# The comodules of a product of two bialgebras

`H` and `K` are bialgebras over a commutative ring `R`, each with crossing and turn, and `H ⊗ K` has the product
crossing and turn of `HopfProduct`.

* `Comod.box X Y` is the comodule `X ⊠ Y` of `H ⊗ K`: the module `X ⊗ Y`, where `H` coacts on `X` and `K` on `Y`.
* `braidEquiv_box`: the crossing of `X ⊠ Y` with `X' ⊠ Y'` is the product of the two crossings, up to the interchange of
  the two middle factors.
* `Comod.twistHom_box`: the turn of `X ⊠ Y` is the product of the two turns.

No hypothesis on `R`, `H`, `K` or the comodules is needed.

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995 [majid1995].
-/

open TensorProduct CategoryTheory MonoidalCategory
open Coalgebra (comul counit)

set_option autoImplicit false

namespace DualQuasiBialgebra

/-! ### Comodules of the product -/

section Coactions

variable {R C D C' D' V W V' W' : Type*} [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D] [AddCommGroup C'] [Module R C'] [Coalgebra R C']
  [AddCommGroup D'] [Module R D'] [Coalgebra R D'] [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
  [AddCommGroup V'] [Module R V'] [AddCommGroup W'] [Module R W']

/-- The interchange of comodules covers the interchange of coalgebras. -/
theorem covariant_interchange (A : Coaction R C V) (B : Coaction R D W) (A' : Coaction R C' V') (B' : Coaction R D' W') :
    ((A.tensor B).tensor (A'.tensor B')).Covariant ((A.tensor A').tensor (B.tensor B'))
      (TensorProduct.tensorTensorTensorComm R V W V' W').toLinearMap (interchange R C D C' D') := by
  have key : ∀ (a : V ⊗[R] C) (b : W ⊗[R] D) (a' : V' ⊗[R] C') (b' : W' ⊗[R] D'),
      TensorProduct.tensorTensorTensorComm R _ _ _ _ (TensorProduct.tensorTensorTensorComm R V C V' C' (a ⊗ₜ a') ⊗ₜ
          TensorProduct.tensorTensorTensorComm R W D W' D' (b ⊗ₜ b')) =
        TensorProduct.map (TensorProduct.tensorTensorTensorComm R V W V' W').toLinearMap
          (interchange R C D C' D').toLinearMap (TensorProduct.tensorTensorTensorComm R _ _ _ _
            (TensorProduct.tensorTensorTensorComm R V C W D (a ⊗ₜ b) ⊗ₜ
              TensorProduct.tensorTensorTensorComm R V' C' W' D' (a' ⊗ₜ b'))) := by
    intro a b a' b'
    induction a with
    | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, hx, hy]
    | tmul v c =>
      induction b with
      | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, TensorProduct.tmul_add, hx, hy]
      | tmul w d =>
        induction a' with
        | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, TensorProduct.tmul_add, hx, hy]
        | tmul v' c' =>
          induction b' with
          | add x y hx hy => simp only [map_add, TensorProduct.tmul_add, hx, hy]
          | tmul w' d' => rfl
  refine LinearMap.congr_fun (f := ((A.tensor A').tensor (B.tensor B')).ρ ∘ₗ
      (TensorProduct.tensorTensorTensorComm R V W V' W').toLinearMap)
    (g := TensorProduct.map (TensorProduct.tensorTensorTensorComm R V W V' W').toLinearMap
      (interchange R C D C' D').toLinearMap ∘ₗ ((A.tensor B).tensor (A'.tensor B')).ρ) ?_
  ext v w v' w'
  exact key (A.ρ v) (B.ρ w) (A'.ρ v') (B'.ρ w')

/-- A product functional acts on a product comodule factor by factor. -/
theorem act_boxF (A : Coaction R C V) (B : Coaction R D W) (u : Functional R C) (v : Functional R D) :
    (A.tensor B).act (boxF u v) = TensorProduct.map (A.act u) (B.act v) :=
  Coaction.act_tmul A B u v _ (boxF_tmul u v)

end Coactions

section Crossing

variable {R H K : Type*} [CommRing R] [Ring H] [Bialgebra R H] [Ring K] [Bialgebra R K]
  {V W V' W' : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
  [AddCommGroup V'] [Module R V'] [AddCommGroup W'] [Module R W']

/-- **The crossing of `X ⊠ Y` with `X' ⊠ Y'` is the product of the crossings**, up to the interchange. -/
theorem braidEquiv_box (T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H)) (U : Quasitriangular (DualQuasiBialgebra.ofBialgebra R K))
    (A : Coaction R H V) (B : Coaction R K W) (A' : Coaction R H V') (B' : Coaction R K W')
    (t : (V ⊗[R] W) ⊗[R] (V' ⊗[R] W')) :
    TensorProduct.tensorTensorTensorComm R V' W' V W (braidEquiv (A.tensor B) (A'.tensor B') (T.prod U) t) =
      TensorProduct.map (braidEquiv A A' T).toLinearMap (braidEquiv B B' U).toLinearMap
        (TensorProduct.tensorTensorTensorComm R V W V' W' t) := by
  have h := (covariant_interchange A B A' B').map_act (boxF T.r.1 U.r.1) t
  rw [act_boxF] at h
  have e : ∀ x, TensorProduct.tensorTensorTensorComm R V' W' V W (TensorProduct.comm R (V ⊗[R] W) (V' ⊗[R] W') x) =
      TensorProduct.map (TensorProduct.comm R V V').toLinearMap (TensorProduct.comm R W W').toLinearMap
        (TensorProduct.tensorTensorTensorComm R V W V' W' x) := LinearMap.congr_fun
    (f := (TensorProduct.tensorTensorTensorComm R V' W' V W).toLinearMap ∘ₗ (TensorProduct.comm R _ _).toLinearMap)
    (g := TensorProduct.map (TensorProduct.comm R V V').toLinearMap (TensorProduct.comm R W W').toLinearMap ∘ₗ
      (TensorProduct.tensorTensorTensorComm R V W V' W').toLinearMap) (by ext; rfl)
  rw [braidEquiv_apply, e]
  refine (congrArg _ h).trans ?_
  rw [map_map_apply]
  rfl

end Crossing

namespace Comod

universe u w w'

variable {R : Type u} {H : Type w} {K : Type w'} [CommRing R] [Ring H] [Bialgebra R H] [Ring K] [Bialgebra R K]

/-- **The comodule `X ⊠ Y`** of `H ⊗ K`: the module `X ⊗ Y`, where `H` coacts on `X` and `K` on `Y`. -/
noncomputable def box (X : Comod (DualQuasiBialgebra.ofBialgebra R H)) (Y : Comod (DualQuasiBialgebra.ofBialgebra R K)) : Comod (DualQuasiBialgebra.ofBialgebra R (H ⊗[R] K)) :=
  ⟨X.carrier ⊗[R] Y.carrier, X.coaction.tensor Y.coaction⟩

/-- `f ⊠ g`. -/
noncomputable def boxMap {X X' : Comod (DualQuasiBialgebra.ofBialgebra R H)} {Y Y' : Comod (DualQuasiBialgebra.ofBialgebra R K)} (f : X ⟶ X') (g : Y ⟶ Y') :
    box X Y ⟶ box X' Y' :=
  ⟨TensorProduct.map f.lin g.lin, by
    have h := f.covariant.tensor g.covariant
    rwa [show tmap (CoalgHom.id R H) (CoalgHom.id R K) = CoalgHom.id R (H ⊗[R] K) from hom_ext₂ fun _ _ => rfl] at h⟩

@[simp] theorem boxMap_lin {X X' : Comod (DualQuasiBialgebra.ofBialgebra R H)} {Y Y' : Comod (DualQuasiBialgebra.ofBialgebra R K)} (f : X ⟶ X') (g : Y ⟶ Y') :
    (boxMap f g).lin = TensorProduct.map f.lin g.lin := rfl

/-- **The turn of `X ⊠ Y` is the product of the turns.** -/
theorem twistHom_box {T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H)} {U : Quasitriangular (DualQuasiBialgebra.ofBialgebra R K)}
    (Θ : Balancing T) (Ω : Balancing U) (X : Comod (DualQuasiBialgebra.ofBialgebra R H)) (Y : Comod (DualQuasiBialgebra.ofBialgebra R K)) :
    twistHom (Θ.prod Ω) (box X Y) = boxMap (twistHom Θ X) (twistHom Ω Y) :=
  Hom.ext (act_boxF X.coaction Y.coaction Θ.θ.1 Ω.θ.1)

end Comod

end DualQuasiBialgebra
