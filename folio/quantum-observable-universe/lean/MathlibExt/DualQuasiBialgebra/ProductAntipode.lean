import MathlibExt.DualQuasiBialgebra.LineProduct
import MathlibExt.DualQuasiBialgebra.DualComodule
import Mathlib.RingTheory.HopfAlgebra.MonoidAlgebra
import Mathlib.RingTheory.HopfAlgebra.TensorProduct

/-!
# The antipode of a product, and the inclusions of the factors

* `Quasitriangular.mul_left_apply`, `mul_right_apply`: the two hexagons of a bialgebra with crossing, as the rules for
  `r(a b, c)` and `r(a, b c)`.
* `isAntipode_prod`: if `S` and `S'` are antipodes that reverse the coproducts, so is `S ⊗ S'`.
* `boxF_antipode`: if `θ(S a) = θ(a)` and `ω(S' b) = ω(b)`, the turn of the product has the same property.
* `isAntipode_line`, `units₁_antipode`: the same for lines. Here `t(g⁻¹) = t(g)` is a hypothesis. It holds for `l^(n n)`.
* `inclL`, `inclR`: the inclusions `h ↦ h ⊗ 1` and `k ↦ 1 ⊗ k`. They are maps of bialgebras, and the crossing and the
  turn of the product restrict to those of each factor.

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995 [majid1995].
-/

set_option autoImplicit false

open TensorProduct
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

open DualComodule (IsAntipode)

section Hexagon

variable {R H : Type*} [CommRing R] [Ring H] [Bialgebra R H] (T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H))

/-- `r(a b, c) = r(a, c₁) r(b, c₂)`. -/
theorem Quasitriangular.mul_left_apply (a b c : H) : T.r.1 ((a * b) ⊗ₜ c) = TensorProduct.lid R R (TensorProduct.map
    (T.r.1.lin ∘ₗ TensorProduct.mk R H H a) (T.r.1.lin ∘ₗ TensorProduct.mk R H H b) (comul c)) := by
  have h : HexagonLeft (mulHom R H) 1 T.r := T.hexagon_left
  simp only [HexagonLeft, map_one, _root_.one_mul, inv_one, _root_.mul_one] at h
  have h' := congrArg (fun u : (Functional R (H ⊗[R] (H ⊗[R] H)))ˣ => u.1 (a ⊗ₜ (b ⊗ₜ c))) h
  exact h'.trans ((functional_mul_apply _ _ _).trans (conv_left T.r.1.lin a b c))

/-- `r(a, b c) = r(a₁, c) r(a₂, b)`. -/
theorem Quasitriangular.mul_right_apply (a b c : H) : T.r.1 (a ⊗ₜ (b * c)) = TensorProduct.lid R R (TensorProduct.map
    (T.r.1.lin ∘ₗ (TensorProduct.mk R H H).flip c) (T.r.1.lin ∘ₗ (TensorProduct.mk R H H).flip b) (comul a)) := by
  have h : HexagonRight (mulHom R H) 1 T.r := T.hexagon_right
  simp only [HexagonRight, map_one, _root_.one_mul, inv_one, _root_.mul_one] at h
  have h' := congrArg (fun u : (Functional R (H ⊗[R] (H ⊗[R] H)))ˣ => u.1 (a ⊗ₜ (b ⊗ₜ c))) h
  exact h'.trans ((functional_mul_apply _ _ _).trans (conv_right T.r.1.lin a b c))

/-- `r(1, 1) = 1`. -/
theorem Quasitriangular.one_one : T.r.1 ((1 : H) ⊗ₜ[R] (1 : H)) = 1 := by
  have h1 : GroupLike R (1 : H) := ⟨Bialgebra.comul_one, Bialgebra.counit_one⟩
  have hg := h1.tmul h1
  have h : T.r.1 ((1 : H) ⊗ₜ[R] (1 : H)) = T.r.1 ((1 : H) ⊗ₜ[R] (1 : H)) * T.r.1 ((1 : H) ⊗ₜ[R] (1 : H)) := by
    have := T.mul_left_apply 1 1 1
    rw [_root_.mul_one, h1.1] at this
    exact this
  have hi : T.r.1 ((1 : H) ⊗ₜ[R] (1 : H)) * (T.r⁻¹).1 ((1 : H) ⊗ₜ[R] (1 : H)) = 1 := by
    rw [← hg.mul_apply, T.r.mul_inv]
    exact hg.2
  calc T.r.1 ((1 : H) ⊗ₜ[R] (1 : H)) = T.r.1 ((1 : H) ⊗ₜ[R] (1 : H)) * (T.r.1 ((1 : H) ⊗ₜ[R] (1 : H)) *
        (T.r⁻¹).1 ((1 : H) ⊗ₜ[R] (1 : H))) := by rw [hi, _root_.mul_one]
    _ = 1 := by rw [← mul_assoc, ← h, hi]

end Hexagon

section Product

variable {R H K : Type*} [CommRing R] [Ring H] [Bialgebra R H] [Ring K] [Bialgebra R K]

/-- **The antipode of a product.** -/
theorem isAntipode_prod {S : H →ₗ[R] H} {S' : K →ₗ[R] K} (hS : IsAntipode R S) (hS' : IsAntipode R S') :
    IsAntipode R (TensorProduct.map S S') where
  comul_S t := by
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b =>
      rw [TensorProduct.map_tmul, TensorProduct.comul_tmul, TensorProduct.comul_tmul, hS.comul_S, hS'.comul_S]
      generalize comul (R := R) a = x
      generalize comul (R := R) b = y
      induction x with
      | add _ _ h h' => simp only [map_add, TensorProduct.add_tmul, h, h']
      | tmul x x' =>
        induction y with
        | add _ _ h h' => simp only [map_add, TensorProduct.tmul_add, h, h']
        | tmul y y' => rfl
  counit_S t := by
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b =>
      rw [TensorProduct.map_tmul, TensorProduct.counit_tmul, TensorProduct.counit_tmul, hS.counit_S, hS'.counit_S]
  left t := by
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b =>
      have h : ∀ (x : H ⊗[R] H) (y : K ⊗[R] K), LinearMap.mul' R (H ⊗[R] K) (TensorProduct.map (TensorProduct.map S S')
          .id (TensorProduct.AlgebraTensorModule.tensorTensorTensorComm R R R R H H K K (x ⊗ₜ y))) =
            LinearMap.mul' R H (TensorProduct.map S .id x) ⊗ₜ LinearMap.mul' R K (TensorProduct.map S' .id y) := by
        intro x y
        induction x with
        | add _ _ h h' => simp only [map_add, TensorProduct.add_tmul, h, h']
        | tmul x x' =>
          induction y with
          | add _ _ h h' => simp only [map_add, TensorProduct.tmul_add, h, h']
          | tmul y y' => exact Algebra.TensorProduct.tmul_mul_tmul _ _ _ _
      rw [TensorProduct.comul_tmul, h, hS.left, hS'.left, TensorProduct.counit_tmul]
      rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one,
        TensorProduct.smul_tmul_smul, Algebra.TensorProduct.one_def, smul_eq_mul, mul_comm (counit (R := R) b)]
  right t := by
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b =>
      have h : ∀ (x : H ⊗[R] H) (y : K ⊗[R] K), LinearMap.mul' R (H ⊗[R] K) (TensorProduct.map .id
          (TensorProduct.map S S') (TensorProduct.AlgebraTensorModule.tensorTensorTensorComm R R R R H H K K (x ⊗ₜ y))) =
            LinearMap.mul' R H (TensorProduct.map .id S x) ⊗ₜ LinearMap.mul' R K (TensorProduct.map .id S' y) := by
        intro x y
        induction x with
        | add _ _ h h' => simp only [map_add, TensorProduct.add_tmul, h, h']
        | tmul x x' =>
          induction y with
          | add _ _ h h' => simp only [map_add, TensorProduct.tmul_add, h, h']
          | tmul y y' => exact Algebra.TensorProduct.tmul_mul_tmul _ _ _ _
      rw [TensorProduct.comul_tmul, h, hS.right, hS'.right, TensorProduct.counit_tmul]
      rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one,
        TensorProduct.smul_tmul_smul, Algebra.TensorProduct.one_def, smul_eq_mul, mul_comm (counit (R := R) b)]

/-- **The turn of a product does not change under the antipode**, if that holds for the factors. -/
theorem boxF_antipode {S : H →ₗ[R] H} {S' : K →ₗ[R] K} {θ : Functional R H} {ω : Functional R K}
    (h : ∀ a, θ (S a) = θ a) (h' : ∀ b, ω (S' b) = ω b) (t : H ⊗[R] K) :
    boxF θ ω (TensorProduct.map S S' t) = boxF θ ω t :=
  LinearMap.congr_fun (f := (boxF θ ω).lin ∘ₗ TensorProduct.map S S') (g := (boxF θ ω).lin)
    (TensorProduct.ext' fun a b => by
      refine (boxF_tmul θ ω (S a) (S' b)).trans ?_
      rw [h, h']
      exact (boxF_tmul θ ω a b).symm) t

variable (R H K) in
/-- The inclusion `h ↦ h ⊗ 1`. -/
noncomputable def inclL : H →ₗc[R] H ⊗[R] K where
  toLinearMap := (TensorProduct.mk R H K).flip 1
  counit_comp := LinearMap.ext fun h => by
    change counit (R := R) (h ⊗ₜ[R] (1 : K)) = counit (R := R) h
    rw [TensorProduct.counit_tmul, Bialgebra.counit_one, smul_eq_mul, _root_.one_mul]
  map_comp_comul := LinearMap.ext fun h => by
    change TensorProduct.map _ _ (comul h) = comul (h ⊗ₜ[R] (1 : K))
    rw [TensorProduct.comul_tmul, Bialgebra.comul_one]
    generalize comul (R := R) h = x
    induction x with
    | add _ _ h h' => simp only [map_add, TensorProduct.add_tmul, h, h']
    | tmul x x' => rfl

variable (R H K) in
/-- The inclusion `k ↦ 1 ⊗ k`. -/
noncomputable def inclR : K →ₗc[R] H ⊗[R] K where
  toLinearMap := TensorProduct.mk R H K 1
  counit_comp := LinearMap.ext fun k => by
    change counit (R := R) ((1 : H) ⊗ₜ[R] k) = counit (R := R) k
    rw [TensorProduct.counit_tmul, Bialgebra.counit_one, smul_eq_mul, _root_.mul_one]
  map_comp_comul := LinearMap.ext fun k => by
    change TensorProduct.map _ _ (comul k) = comul ((1 : H) ⊗ₜ[R] k)
    rw [TensorProduct.comul_tmul, Bialgebra.comul_one]
    generalize comul (R := R) k = x
    induction x with
    | add _ _ h h' => simp only [map_add, TensorProduct.tmul_add, h, h']
    | tmul x x' => rfl

theorem inclL_mul (a b : H) : inclL R H K (a * b) = inclL R H K a * inclL R H K b :=
  (congrArg ((a * b) ⊗ₜ[R] ·) (_root_.mul_one (1 : K)).symm).trans (Algebra.TensorProduct.tmul_mul_tmul a b 1 1).symm

theorem inclR_mul (a b : K) : inclR R H K (a * b) = inclR R H K a * inclR R H K b :=
  (congrArg (· ⊗ₜ[R] (a * b)) (_root_.mul_one (1 : H)).symm).trans (Algebra.TensorProduct.tmul_mul_tmul 1 1 a b).symm

theorem inclL_one : inclL R H K 1 = 1 := rfl
theorem inclR_one : inclR R H K 1 = 1 := rfl

theorem dropR_inclL (h : H) : dropR R H K (inclL R H K h) = h := by
  change counit (R := R) (1 : K) • h = h
  rw [Bialgebra.counit_one, one_smul]

theorem dropL_inclR (k : K) : dropL R H K (inclR R H K k) = k := by
  change counit (R := R) (1 : H) • k = k
  rw [Bialgebra.counit_one, one_smul]

variable (T : Quasitriangular (DualQuasiBialgebra.ofBialgebra R H))
  (U : Quasitriangular (DualQuasiBialgebra.ofBialgebra R K))

/-- **The crossing of the product restricts to the crossing of the first factor.** -/
theorem prod_r_inclL (a b : H) : (T.prod U).r.1 (inclL R H K a ⊗ₜ inclL R H K b) = T.r.1 (a ⊗ₜ b) :=
  (prodForm_tmul T.r U.r a b 1 1).trans (by rw [U.one_one, _root_.mul_one])

/-- **The crossing of the product restricts to the crossing of the second factor.** -/
theorem prod_r_inclR (a b : K) : (T.prod U).r.1 (inclR R H K a ⊗ₜ inclR R H K b) = U.r.1 (a ⊗ₜ b) :=
  (prodForm_tmul T.r U.r 1 1 a b).trans (by rw [T.one_one, _root_.one_mul])

variable {T U} (Θ : Balancing T) (Ω : Balancing U)

/-- **The turn of the product restricts to the turn of the first factor.** -/
theorem prod_θ_inclL (a : H) : (Θ.prod Ω).θ.1 (inclL R H K a) = Θ.θ.1 a :=
  (boxF_tmul Θ.θ.1 Ω.θ.1 a 1).trans (by rw [show Ω.θ.1 (1 : K) = 1 from Ω.one, _root_.mul_one])

/-- **The turn of the product restricts to the turn of the second factor.** -/
theorem prod_θ_inclR (b : K) : (Θ.prod Ω).θ.1 (inclR R H K b) = Ω.θ.1 b :=
  (boxF_tmul Θ.θ.1 Ω.θ.1 1 b).trans (by rw [show Θ.θ.1 (1 : H) = 1 from Θ.one, _root_.one_mul])

end Product

section Line

variable {R G : Type*} [CommRing R] [CommGroup G]

theorem antipode_δ (g : G) : HopfAlgebra.antipode R (δ R g) = δ R g⁻¹ := by
  simp [δ, MonoidAlgebra.antipode_single]

/-- The antipode `g ↦ g⁻¹` of the group algebra of charges. -/
theorem isAntipode_line : IsAntipode R (HopfAlgebra.antipode R (A := MonoidAlgebra R G)) where
  comul_S := LinearMap.congr_fun (f := comul ∘ₗ HopfAlgebra.antipode R) (g := (TensorProduct.comm R _ _).toLinearMap ∘ₗ
    TensorProduct.map (HopfAlgebra.antipode R) (HopfAlgebra.antipode R) ∘ₗ comul) (δ_ext fun g => by
      change comul (HopfAlgebra.antipode R (δ R g)) = TensorProduct.comm R _ _ (TensorProduct.map _ _ (comul (δ R g)))
      rw [antipode_δ, (groupLike_δ g⁻¹).1, (groupLike_δ g).1, TensorProduct.map_tmul, antipode_δ]
      rfl)
  counit_S := LinearMap.congr_fun (f := counit ∘ₗ HopfAlgebra.antipode R) (g := counit) (δ_ext fun g => by
    change counit (R := R) (HopfAlgebra.antipode R (δ R g)) = counit (R := R) (δ R g)
    rw [antipode_δ, (groupLike_δ g⁻¹).2, (groupLike_δ g).2])
  left := HopfAlgebra.mul_antipode_rTensor_comul_apply
  right := HopfAlgebra.mul_antipode_lTensor_comul_apply

/-- The turn of lines does not change under the antipode if `t(g⁻¹) = t(g)`. -/
theorem units₁_antipode (t : G → Rˣ) (ht : ∀ g, t g⁻¹ = t g) (a : MonoidAlgebra R G) :
    (units₁ t).1 (HopfAlgebra.antipode R a) = (units₁ t).1 a :=
  LinearMap.congr_fun (f := (units₁ t).1.lin ∘ₗ HopfAlgebra.antipode R) (g := (units₁ t).1.lin) (δ_ext fun g => by
    change (units₁ t).1 (HopfAlgebra.antipode R (δ R g)) = (units₁ t).1 (δ R g)
    rw [antipode_δ, units₁_δ, units₁_δ, ht]) a

/-- The turn `l^(n n)` of integer charges does not change under the antipode. -/
theorem chargeBalancing_antipode (l : Rˣ) (a : MonoidAlgebra R (Multiplicative ℤ)) :
    (chargeBalancing l).θ.1 (HopfAlgebra.antipode R a) = (chargeBalancing l).θ.1 a :=
  units₁_antipode _ (fun n => by rw [toAdd_inv, neg_mul_neg]) a

end Line

end DualQuasiBialgebra
