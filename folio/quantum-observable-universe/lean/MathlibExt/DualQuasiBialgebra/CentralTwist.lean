import MathlibExt.DualQuasiBialgebra.OfBialgebra

/-!
# Multiplying a crossing by a pairing of a central grading

`H` is a bialgebra over a commutative ring `R` with a crossing `T`, and `π : H → K` is a map of bialgebras with
`π(a₁) ⊗ a₂ = π(a₂) ⊗ a₁`. Then the crossing of `H` times the pulled back crossing of `K` is a crossing of `H`.

* `Cocentral`: the condition on `π`; `Cocentral.commute`, `Cocentral.tmap`.
* `Quasitriangular.centralTwist`: the new crossing.
* `HasDegree`: a comodule of degree `x`, for `x` in `K`. `braidEquiv_centralTwist`: comodules of degrees `x`, `y`
  cross by the old crossing times the value of the form at `x ⊗ y`.
* `braidEquiv_centralTwist_twice`: comodules that do not see each other then meet by the product of two values.

The intended use is the strand of a quantum special linear group of degree `k`, with `K` the group algebra of `ℤ/k`.
That instance is not in this file.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

section Cocentral

variable {R C D C' D' : Type*} [CommRing R] [AddCommGroup C] [Module R C] [Coalgebra R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D] [AddCommGroup C'] [Module R C'] [Coalgebra R C']
  [AddCommGroup D'] [Module R D'] [Coalgebra R D']

/-- `π(a₁) ⊗ a₂ = π(a₂) ⊗ a₁`. -/
def Cocentral (π : C →ₗc[R] D) : Prop :=
  ∀ c, TensorProduct.map π.toLinearMap LinearMap.id (comul (R := R) c) =
    TensorProduct.map π.toLinearMap LinearMap.id (TensorProduct.comm R C C (comul c))

/-- Functionals pulled back along a cocentral map commute with all functionals. -/
theorem Cocentral.commute {π : C →ₗc[R] D} (h : Cocentral π) (w : Functional R D) (u : Functional R C) :
    Commute (pull π w) u := by
  refine Convolution.ext fun c => ?_
  have a : ∀ t : C ⊗[R] C, TensorProduct.lid R R (TensorProduct.map (pull π w).lin u.lin t) =
      TensorProduct.lid R R (TensorProduct.map w.lin u.lin (TensorProduct.map π.toLinearMap LinearMap.id t)) :=
    LinearMap.congr_fun (f := (TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map (pull π w).lin u.lin)
      (g := (TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map w.lin u.lin ∘ₗ
        TensorProduct.map π.toLinearMap LinearMap.id) (TensorProduct.ext' fun _ _ => rfl)
  have b : ∀ t : C ⊗[R] C, TensorProduct.lid R R (TensorProduct.map u.lin (pull π w).lin t) =
      TensorProduct.lid R R (TensorProduct.map (pull π w).lin u.lin (TensorProduct.comm R C C t)) :=
    LinearMap.congr_fun (f := (TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map u.lin (pull π w).lin)
      (g := (TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map (pull π w).lin u.lin ∘ₗ
        (TensorProduct.comm R C C).toLinearMap) (TensorProduct.ext' fun _ _ => mul_comm _ _)
  refine (functional_mul_apply _ _ c).trans (Eq.trans ?_ (functional_mul_apply _ _ c).symm)
  rw [a, b, a, h c]

/-- The two actions of such a functional agree. -/
theorem Cocentral.actL_eq_actR {π : C →ₗc[R] D} (h : Cocentral π) (w : Functional R D) (c : C) :
    actL (pull π w) c = actR (pull π w) c := by
  have a : ∀ t : C ⊗[R] C, TensorProduct.lid R C (TensorProduct.map (pull π w).lin LinearMap.id t) =
      TensorProduct.lid R C (TensorProduct.map w.lin LinearMap.id (TensorProduct.map π.toLinearMap LinearMap.id t)) :=
    LinearMap.congr_fun (f := (TensorProduct.lid R C).toLinearMap ∘ₗ TensorProduct.map (pull π w).lin LinearMap.id)
      (g := (TensorProduct.lid R C).toLinearMap ∘ₗ TensorProduct.map w.lin LinearMap.id ∘ₗ
        TensorProduct.map π.toLinearMap LinearMap.id) (TensorProduct.ext' fun _ _ => rfl)
  have b : ∀ t : C ⊗[R] C, TensorProduct.rid R C (TensorProduct.map LinearMap.id (pull π w).lin t) =
      TensorProduct.lid R C (TensorProduct.map (pull π w).lin LinearMap.id (TensorProduct.comm R C C t)) :=
    LinearMap.congr_fun (f := (TensorProduct.rid R C).toLinearMap ∘ₗ TensorProduct.map LinearMap.id (pull π w).lin)
      (g := (TensorProduct.lid R C).toLinearMap ∘ₗ TensorProduct.map (pull π w).lin LinearMap.id ∘ₗ
        (TensorProduct.comm R C C).toLinearMap) (TensorProduct.ext' fun _ _ => rfl)
  rw [actL_apply, actR_apply, a, b, a, h c]

theorem Cocentral.tmap {π : C →ₗc[R] D} {ρ : C' →ₗc[R] D'} (h : Cocentral π) (h' : Cocentral ρ) :
    Cocentral (tmap π ρ) := by
  refine LinearMap.congr_fun (f := TensorProduct.map (DualQuasiBialgebra.tmap π ρ).toLinearMap LinearMap.id ∘ₗ comul)
    (g := TensorProduct.map (DualQuasiBialgebra.tmap π ρ).toLinearMap LinearMap.id ∘ₗ
      (TensorProduct.comm R _ _).toLinearMap ∘ₗ comul) (TensorProduct.ext' fun a b => ?_)
  have e : ∀ (x : C ⊗[R] C) (y : C' ⊗[R] C'), TensorProduct.map (DualQuasiBialgebra.tmap π ρ).toLinearMap LinearMap.id
      (TensorProduct.tensorTensorTensorComm R C C C' C' (x ⊗ₜ y)) = TensorProduct.tensorTensorTensorComm R D C D' C'
        (TensorProduct.map π.toLinearMap LinearMap.id x ⊗ₜ TensorProduct.map ρ.toLinearMap LinearMap.id y) :=
    fun x y => by
      induction x with
      | add _ _ hx hy => simp only [TensorProduct.add_tmul, map_add, hx, hy]
      | tmul _ _ =>
        induction y with
        | add _ _ hx hy => simp only [TensorProduct.tmul_add, map_add, hx, hy]
        | tmul _ _ => rfl
  have s : ∀ (x : C ⊗[R] C) (y : C' ⊗[R] C'), TensorProduct.comm R _ _
      (TensorProduct.tensorTensorTensorComm R C C C' C' (x ⊗ₜ y)) = TensorProduct.tensorTensorTensorComm R C C C' C'
        (TensorProduct.comm R C C x ⊗ₜ TensorProduct.comm R C' C' y) := fun x y => by
      induction x with
      | add _ _ hx hy => simp only [TensorProduct.add_tmul, map_add, hx, hy]
      | tmul _ _ =>
        induction y with
        | add _ _ hx hy => simp only [TensorProduct.tmul_add, map_add, hx, hy]
        | tmul _ _ => rfl
  change TensorProduct.map _ _ (TensorProduct.tensorTensorTensorComm R C C C' C'
      (comul (R := R) a ⊗ₜ comul (R := R) b)) =
    TensorProduct.map _ _ (TensorProduct.comm R _ _
      (TensorProduct.tensorTensorTensorComm R C C C' C' (comul (R := R) a ⊗ₜ comul (R := R) b)))
  rw [e, s, e, h a, h' b]

end Cocentral

section Twist

variable {R H K : Type*} [CommRing R] [Ring H] [Bialgebra R H] [Ring K] [Bialgebra R K]

/-- **The crossing of `H` times the pulled back crossing of `K`.** -/
noncomputable def Quasitriangular.centralTwist (T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H))
    (U : Quasitriangular (DualQuasiBialgebra.ofBialgebra R K)) (π : H →ₗc[R] K) (hm : ∀ a b, π (a * b) = π a * π b)
    (hc : Cocentral π) : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H) where
  r := T.r * pullUnits (tmap π π) U.r
  hexagon_left := by
    have hu : HexagonLeft (mulHom R H) 1 T.r := T.hexagon_left
    have hv : HexagonLeft (mulHom R H) 1 (pullUnits (tmap π π) U.r) := by
      have := HexagonLeft.pullback π (m := mulHom R H) (m' := mulHom R K) U.hexagon_left hm
      rwa [show (DualQuasiBialgebra.ofBialgebra R K).φ = 1 from rfl, map_one] at this
    have k : Commute (pullUnits (dropL R H (H ⊗[R] H)) T.r)
        (pullUnits (pairAC R H) (pullUnits (tmap π π) U.r)) := by
      rw [← pullUnits_comp, tmap_pairAC, pullUnits_comp]
      exact Units.ext (((hc.tmap (hc.tmap hc)).commute _ _).symm)
    change HexagonLeft (mulHom R H) 1 _
    simp only [HexagonLeft, map_one, _root_.one_mul, inv_one, _root_.mul_one] at hu hv ⊢
    rw [map_mul, map_mul, map_mul, hu, hv, k.mul_mul_mul_comm]
  hexagon_right := by
    have hu : HexagonRight (mulHom R H) 1 T.r := T.hexagon_right
    have hv : HexagonRight (mulHom R H) 1 (pullUnits (tmap π π) U.r) := by
      have := HexagonRight.pullback π (m := mulHom R H) (m' := mulHom R K) U.hexagon_right hm
      rwa [show (DualQuasiBialgebra.ofBialgebra R K).φ = 1 from rfl, map_one] at this
    have k : Commute (pullUnits (init₃ R H H) T.r) (pullUnits (pairAC R H) (pullUnits (tmap π π) U.r)) := by
      rw [← pullUnits_comp, tmap_pairAC, pullUnits_comp]
      exact Units.ext (((hc.tmap (hc.tmap hc)).commute _ _).symm)
    change HexagonRight (mulHom R H) 1 _
    simp only [HexagonRight, map_one, _root_.one_mul, inv_one, _root_.mul_one] at hu hv ⊢
    rw [map_mul, map_mul, map_mul, hu, hv, k.mul_mul_mul_comm]
  quasi_comm t := by
    have c : (T.r.1 * pull (tmap π π) U.r.1) = pull (tmap π π) U.r.1 * T.r.1 :=
      ((hc.tmap hc).commute U.r.1 T.r.1).symm
    change (DualQuasiBialgebra.ofBialgebra R H).mul (swap R H H (actR (T.r.1 * pull (tmap π π) U.r.1) t)) =
      (DualQuasiBialgebra.ofBialgebra R H).mul (actL (T.r.1 * pull (tmap π π) U.r.1) t)
    rw [actR_mul, T.quasi_comm, c, actL_mul, (hc.tmap hc).actL_eq_actR]

variable {V W : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]

/-- `V` has degree `x`: the coaction pushed to `K` is `v ↦ v ⊗ x`. -/
def HasDegree (π : H →ₗc[R] K) (A : Coaction R H V) (x : K) : Prop :=
  ∀ v, TensorProduct.map LinearMap.id π.toLinearMap (A.ρ v) = v ⊗ₜ x

theorem HasDegree.act_tensor {π : H →ₗc[R] K} {A : Coaction R H V} {B : Coaction R H W} {x y : K}
    (hA : HasDegree π A x) (hB : HasDegree π B y) (u : Functional R (K ⊗[R] K)) (t : V ⊗[R] W) :
    (A.tensor B).act (pull (tmap π π) u) t = u (x ⊗ₜ y) • t := by
  induction t with
  | add a b ha hb => rw [map_add, ha, hb, smul_add]
  | tmul v w =>
    rw [Coaction.act_apply, Coaction.tensor_ρ_tmul]
    have e : ∀ (p : V ⊗[R] H) (q : W ⊗[R] H), TensorProduct.map LinearMap.id (pull (tmap π π) u).lin
        (TensorProduct.tensorTensorTensorComm R V H W H (p ⊗ₜ q)) = TensorProduct.map LinearMap.id u.lin
          (TensorProduct.tensorTensorTensorComm R V K W K (TensorProduct.map LinearMap.id π.toLinearMap p ⊗ₜ
            TensorProduct.map LinearMap.id π.toLinearMap q)) := fun p q => by
      induction p with
      | add _ _ hx hy => simp only [TensorProduct.add_tmul, map_add, hx, hy]
      | tmul _ _ =>
        induction q with
        | add _ _ hx hy => simp only [TensorProduct.tmul_add, map_add, hx, hy]
        | tmul _ _ => rfl
    rw [e, hA v, hB w]
    rfl

/-- **Comodules of degrees `x` and `y` cross by the old crossing times the value at `x ⊗ y`.** -/
theorem braidEquiv_centralTwist (T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H)) (U : Quasitriangular
    (DualQuasiBialgebra.ofBialgebra R K))
    {π : H →ₗc[R] K} (hm : ∀ a b, π (a * b) = π a * π b) (hc : Cocentral π) {A : Coaction R H V}
    {B : Coaction R H W} {x y : K} (hA : HasDegree π A x) (hB : HasDegree π B y) (t : V ⊗[R] W) :
    braidEquiv A B (T.centralTwist U π hm hc) t = U.r.1 (x ⊗ₜ y) • braidEquiv A B T t := by
  rw [braidEquiv_apply, braidEquiv_apply]
  change TensorProduct.comm R V W ((A.tensor B).act (T.r.1 * pull (tmap π π) U.r.1) t) = _
  rw [Coaction.act_mul, hA.act_tensor hB, map_smul, map_smul]

/-- **The double braiding is multiplied by both values.** If two comodules of degrees `x`, `y` do not see each other for
the old crossing, they meet by the scalar `u(x ⊗ y) u(y ⊗ x)` for the new one. -/
theorem braidEquiv_centralTwist_twice (T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H))
    (U : Quasitriangular (DualQuasiBialgebra.ofBialgebra R K)) {π : H →ₗc[R] K} (hm : ∀ a b, π (a * b) = π a * π b)
    (hc : Cocentral π) {A : Coaction R H V} {B : Coaction R H W} {x y : K} (hA : HasDegree π A x)
    (hB : HasDegree π B y) (h : ∀ t, braidEquiv B A T (braidEquiv A B T t) = t) (t : V ⊗[R] W) :
    braidEquiv B A (T.centralTwist U π hm hc) (braidEquiv A B (T.centralTwist U π hm hc) t) =
      (U.r.1 (x ⊗ₜ y) * U.r.1 (y ⊗ₜ x)) • t := by
  rw [braidEquiv_centralTwist T U hm hc hA hB, map_smul, braidEquiv_centralTwist T U hm hc hB hA, h, smul_smul]

end Twist

end DualQuasiBialgebra
