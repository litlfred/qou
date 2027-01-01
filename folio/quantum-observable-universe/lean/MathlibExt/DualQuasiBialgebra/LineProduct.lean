import MathlibExt.DualQuasiBialgebra.ComoduleProduct
import Mathlib.RingTheory.Bialgebra.MonoidAlgebra

/-!
# Lines, and the product of a finite family

* `lineCrossing`, `lineBalancing`: the group algebra of a commutative monoid `G` of charges, with a bicharacter `χ` as
  crossing and a function `t` with `t(1) = 1` and `t(g h) = t(g) t(h) χ(h, g) χ(g, h)` as turn.
* `chargeCrossing`, `chargeBalancing`: integer charges with crossing `l^(m n)` and turn `l^(n n)`, for a unit `l`.
* `lineCoaction g`: the comodule of rank one with charge `g`. Two of them cross by the scalar `χ(g, h)`
  (`braidEquiv_line`), and one turns by the scalar `t(g)` (`act_line`).
* `Crossed R`: a bialgebra over `R` with crossing and turn. `Crossed.prod` is the product of two of them, `Crossed.unit`
  is `R` itself, and `Crossed.total` is the product of a finite family.
* `Crossed.boxAll`: a comodule of each factor gives a comodule of the product of the family.

Lines are members of a family like the others, so a symmetry made of special linear factors and charges is one family.
No hypothesis on the commutative ring `R` is needed.

Reference: S. Majid, *Foundations of quantum group theory*, Cambridge University Press 1995 [majid1995].
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory
open Coalgebra (comul counit)

namespace DualQuasiBialgebra

/-! ### Lines -/

section Line

variable {R G : Type*} [CommRing R] [CommMonoid G]

/-- The constant 3-cocycle. -/
def constCocycle (G R : Type*) [CommMonoid G] [CommRing R] : UnitCocycle₃ G R where
  toFun _ _ _ := 1
  one_mid' _ _ := rfl
  pentagon' _ _ _ _ := by rw [_root_.mul_one]

theorem mulHom_group : mulHom R (MonoidAlgebra R G) = groupMul R G := rfl

theorem units₃_constCocycle : units₃ (R := R) (constCocycle G R) = 1 :=
  Units.ext <| functional_ext₃ fun x y z => by
    rw [units₃_δ]
    exact (groupLike₃ (R := R) x y z).2.symm

/-- A bicharacter, as a quasi-bicharacter of the constant cocycle. -/
def trivialBicharacter (χ : G → G → Rˣ) (hl : ∀ x y z, χ (x * y) z = χ x z * χ y z)
    (hr : ∀ x y z, χ x (y * z) = χ x y * χ x z) : QuasiBicharacter (constCocycle G R) where
  toFun := χ
  mul_left x y z := by
    change χ (x * y) z = χ x z * χ y z * (1 * 1 / 1)
    rw [hl, div_one, _root_.mul_one, _root_.mul_one]
  mul_right x y z := by
    change χ x (y * z) = χ x z * χ x y * (1 / (1 * 1))
    rw [hr, _root_.mul_one, div_one, _root_.mul_one, mul_comm]

/-- **The crossing of lines**: two lines of charges `g` and `h` cross by the scalar `χ(g, h)`. -/
noncomputable def lineCrossing (χ : G → G → Rˣ) (hl : ∀ x y z, χ (x * y) z = χ x z * χ y z)
    (hr : ∀ x y z, χ x (y * z) = χ x y * χ x z) :
    Quasitriangular (DualQuasiBialgebra.ofBialgebra R (MonoidAlgebra R G)) where
  r := units₂ χ
  hexagon_left := by
    have h := hexagonLeft_group (trivialBicharacter χ hl hr)
    rwa [units₃_constCocycle] at h
  hexagon_right := by
    have h := hexagonRight_group (trivialBicharacter χ hl hr)
    rwa [units₃_constCocycle] at h
  quasi_comm := quasi_comm_group χ

/-- An invertible function on `G`, as an invertible functional. -/
noncomputable def units₁ (t : G → Rˣ) : (Functional R (MonoidAlgebra R G))ˣ where
  val := Convolution.of (linExt fun g => (t g : R))
  inv := Convolution.of (linExt fun g => (((t g)⁻¹ : Rˣ) : R))
  val_inv := Convolution.ext <| LinearMap.congr_fun <| δ_ext fun g => by
    refine ((groupLike_δ g).mul_apply _ _).trans ?_
    refine (congrArg₂ (· * ·) (linearCombination_δ _ g) (linearCombination_δ _ g)).trans ?_
    exact (Units.mul_inv _).trans (groupLike_δ g).2.symm
  inv_val := Convolution.ext <| LinearMap.congr_fun <| δ_ext fun g => by
    refine ((groupLike_δ g).mul_apply _ _).trans ?_
    refine (congrArg₂ (· * ·) (linearCombination_δ _ g) (linearCombination_δ _ g)).trans ?_
    exact (Units.inv_mul _).trans (groupLike_δ g).2.symm

omit [CommMonoid G] in
@[simp] theorem units₁_δ (t : G → Rˣ) (g : G) : (units₁ t).1 (δ R g) = t g := linearCombination_δ _ g

theorem units₁_turn (χ : G → G → Rˣ) (t : G → Rˣ) (ht : ∀ g h, t (g * h) = t g * t h * (χ h g * χ g h)) :
    pull (groupMul R G) (units₁ t).1 = pull (dropR R _ _) (units₁ t).1 * pull (dropL R _ _) (units₁ t).1 *
      (pull (swap R _ _) (units₂ χ).1 * (units₂ χ).1) :=
  functional_ext₂ fun g h => by
    have hg := groupLike₂ (R := R) g h
    rw [hg.mul_apply, hg.mul_apply, hg.mul_apply, pull_apply, pull_apply, pull_apply, pull_apply, groupMul_δ,
      dropR_tmul, dropL_tmul, (groupLike_δ g).2, (groupLike_δ h).2, one_smul, one_smul, swap_tmul, units₂_δ, units₂_δ,
      units₁_δ, units₁_δ, units₁_δ, ht]
    push_cast
    rfl

/-- **The turn of lines**: a line of charge `g` turns by the scalar `t(g)`. -/
noncomputable def lineBalancing {χ : G → G → Rˣ} (hl : ∀ x y z, χ (x * y) z = χ x z * χ y z)
    (hr : ∀ x y z, χ x (y * z) = χ x y * χ x z) (t : G → Rˣ) (h1 : t 1 = 1)
    (ht : ∀ g h, t (g * h) = t g * t h * (χ h g * χ g h)) : Balancing (lineCrossing χ hl hr) where
  θ := units₁ t
  central := LinearMap.congr_fun <| δ_ext fun g => by rw [(groupLike_δ g).actL, (groupLike_δ g).actR]
  one := (units₁_δ t 1).trans (by rw [h1, Units.val_one])
  mul := units₁_turn χ t ht

/-- Integer charges with crossing `l^(m n)`. -/
noncomputable def chargeCrossing (l : Rˣ) :
    Quasitriangular (DualQuasiBialgebra.ofBialgebra R (MonoidAlgebra R (Multiplicative ℤ))) :=
  lineCrossing (fun m n => l ^ (m.toAdd * n.toAdd)) (fun x y z => by rw [toAdd_mul, add_mul, zpow_add])
    (fun x y z => by rw [toAdd_mul, mul_add, zpow_add])

/-- Integer charges with turn `l^(n n)`. -/
noncomputable def chargeBalancing (l : Rˣ) : Balancing (chargeCrossing l) :=
  lineBalancing _ _ (fun n => l ^ (n.toAdd * n.toAdd)) (by simp) (fun g h => by
    rw [toAdd_mul, ← zpow_add, ← zpow_add, ← zpow_add]
    congr 1
    ring)

/-- The coaction of charge `g` on the ring: `v ↦ v ⊗ g`. -/
noncomputable def lineCoaction (g : G) : Coaction R (MonoidAlgebra R G) R where
  ρ := (TensorProduct.mk R R (MonoidAlgebra R G)).flip (δ R g)
  coassoc v := by
    change TensorProduct.assoc R _ _ _ ((v ⊗ₜ[R] δ R g) ⊗ₜ[R] δ R g) = v ⊗ₜ[R] comul (δ R g)
    rw [(groupLike_δ g).1]
    rfl
  rid_counit v := by
    change counit (R := R) (δ R g) • v = v
    rw [(groupLike_δ g).2, one_smul]

omit [CommMonoid G] in
/-- A functional acts on the line of charge `g` by its value at `g`. -/
theorem lineCoaction_act (g : G) (u : Functional R (MonoidAlgebra R G)) (v : R) :
    (lineCoaction g).act u v = u (δ R g) * v := by
  rw [Coaction.act_apply]
  rfl

/-- **A line of charge `g` turns by the scalar `t(g)`.** -/
theorem act_line {χ : G → G → Rˣ} (hl : ∀ x y z, χ (x * y) z = χ x z * χ y z)
    (hr : ∀ x y z, χ x (y * z) = χ x y * χ x z) (t : G → Rˣ) (h1 : t 1 = 1)
    (ht : ∀ g h, t (g * h) = t g * t h * (χ h g * χ g h)) (g : G) (v : R) :
    (lineCoaction g).act (lineBalancing hl hr t h1 ht).θ.1 v = t g * v :=
  (lineCoaction_act g _ v).trans (congrArg (· * v) (units₁_δ t g))

/-- **Two lines cross by the scalar `χ(g, h)`.** -/
theorem braidEquiv_line {χ : G → G → Rˣ} (hl : ∀ x y z, χ (x * y) z = χ x z * χ y z)
    (hr : ∀ x y z, χ x (y * z) = χ x y * χ x z) (g h : G) (v w : R) :
    braidEquiv (lineCoaction g) (lineCoaction h) (lineCrossing χ hl hr) (v ⊗ₜ w) = (χ g h : R) • (w ⊗ₜ[R] v) := by
  rw [braidEquiv_apply, Coaction.act_apply]
  exact (congrArg (TensorProduct.comm R R R) (congrArg (· • (v ⊗ₜ[R] w)) (units₂_δ χ g h))).trans (map_smul _ _ _)

end Line

/-! ### Finite families -/

universe u

/-- A bialgebra over `R` with crossing and turn. -/
structure Crossed (R : Type u) [CommRing R] where
  /-- The bialgebra. -/
  carrier : Type u
  [ring : Ring carrier]
  [bialgebra : Bialgebra R carrier]
  /-- The crossing. -/
  crossing : Quasitriangular (DualQuasiBialgebra.ofBialgebra R carrier)
  /-- The turn. -/
  turn : Balancing crossing

namespace Crossed

variable {R : Type u} [CommRing R]

attribute [instance] ring bialgebra

/-- The comodules of a factor. -/
abbrev Mod (A : Crossed R) := Comod (DualQuasiBialgebra.ofBialgebra R A.carrier)

/-- The ring itself, with the plain exchange. -/
noncomputable def unit (R : Type u) [CommRing R] : Crossed R where
  carrier := R
  crossing :=
    { r := 1
      hexagon_left := by
        change HexagonLeft _ 1 1
        simp only [HexagonLeft, map_one, _root_.one_mul, inv_one]
      hexagon_right := by
        change HexagonRight _ 1 1
        simp only [HexagonRight, map_one, _root_.one_mul, inv_one]
      quasi_comm := fun t => by
        rw [Units.val_one, actL_one, actR_one]
        exact LinearMap.congr_fun (f := LinearMap.mul' R R ∘ₗ (swap R R R).toLinearMap) (g := LinearMap.mul' R R)
          (TensorProduct.ext' fun a b => mul_comm b a) t }
  turn :=
    { θ := 1
      central := fun a => by rw [Units.val_one, actL_one, actR_one]
      one := Bialgebra.counit_one
      mul := by simp only [Units.val_one, map_one, _root_.one_mul] }

/-- The product of two factors. They cross each other by the plain exchange. -/
noncomputable def prod (A B : Crossed R) : Crossed R where
  carrier := A.carrier ⊗[R] B.carrier
  crossing := A.crossing.prod B.crossing
  turn := A.turn.prod B.turn

/-- **The product of a finite family.** -/
noncomputable def total : List (Crossed R) → Crossed R
  | [] => unit R
  | A :: L => A.prod (total L)

/-- A comodule for each factor of a family. -/
def Labels : List (Crossed R) → Type (u + 1)
  | [] => PUnit
  | A :: L => A.Mod × Labels L

/-- **A comodule for each factor gives a comodule of the product of the family.** -/
noncomputable def boxAll : (L : List (Crossed R)) → Labels L → (total L).Mod
  | [], _ => ⟨R, unitCoaction (DualQuasiBialgebra.ofBialgebra R R)⟩
  | _ :: L, X => Comod.box X.1 (boxAll L X.2)

/-- The factor of lines: charges in a commutative monoid. -/
noncomputable def line {G : Type u} [CommMonoid G] {χ : G → G → Rˣ} (hl : ∀ x y z, χ (x * y) z = χ x z * χ y z)
    (hr : ∀ x y z, χ x (y * z) = χ x y * χ x z) (t : G → Rˣ) (h1 : t 1 = 1)
    (ht : ∀ g h, t (g * h) = t g * t h * (χ h g * χ g h)) : Crossed R where
  carrier := MonoidAlgebra R G
  crossing := lineCrossing χ hl hr
  turn := lineBalancing hl hr t h1 ht

/-- The factor of integer charges, with crossing `l^(m n)` and turn `l^(n n)`. -/
noncomputable def charge (l : Rˣ) : Crossed R where
  carrier := MonoidAlgebra R (Multiplicative ℤ)
  crossing := chargeCrossing l
  turn := chargeBalancing l

end Crossed

end DualQuasiBialgebra
