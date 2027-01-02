import MathlibExt.DualQuasiBialgebra.BalancingAntipode

/-!
# A Hopf algebra with a crossing

`Crossing R H` is a dual quasitriangular form on a Hopf algebra `H` over a commutative ring, together with two facts about
`H`: the antipode reverses products and coproducts, and the matrix coefficients span. Over a field the second fact holds
for every Hopf algebra. It is the setting of `DualQuasiBialgebra.CharacterBalancing`, with the hypotheses in one place.
-/

set_option autoImplicit false

namespace HopfTransmutation

open TensorProduct DualQuasiBialgebra.CharacterBalancing

/-- A dual quasitriangular form on a Hopf algebra spanned by its matrix coefficients. -/
class Crossing (R H : Type*) [CommRing R] [Ring H] [HopfAlgebra R H] where
  /-- The form, invertible for the convolution. -/
  u : (DualQuasiBialgebra.Functional R (H ⊗[R] H))ˣ
  left : ∀ a b c, u.1 ((a * b) ⊗ₜ c) = TensorProduct.lid R R (TensorProduct.map (u.1.lin ∘ₗ TensorProduct.mk R H H a)
    (u.1.lin ∘ₗ TensorProduct.mk R H H b) (Coalgebra.comul (R := R) c))
  right : ∀ a b c, u.1 (a ⊗ₜ (b * c)) = TensorProduct.lid R R (TensorProduct.map
    (u.1.lin ∘ₗ (TensorProduct.mk R H H).flip c) (u.1.lin ∘ₗ (TensorProduct.mk R H H).flip b) (Coalgebra.comul (R := R) a))
  comm : ∀ t, DualQuasiBialgebra.mulHom R H (DualQuasiBialgebra.swap R H H (DualQuasiBialgebra.actR u.1 t)) =
    DualQuasiBialgebra.mulHom R H (DualQuasiBialgebra.actL u.1 t)
  isAntipode : DualQuasiBialgebra.DualComodule.IsAntipode R (HopfAlgebra.antipode R (A := H))
  span : CoefficientsSpan R H

variable {R H : Type*} [CommRing R] [Ring H] [HopfAlgebra R H]

/-- The form, as a bilinear map. -/
noncomputable def Crossing.r (s : Crossing R H) : H →ₗ[R] H →ₗ[R] R := form s.u

variable (s : Crossing R H)

local notation "r" => Crossing.r s
local notation "S" => HopfAlgebra.antipode R (A := H)

theorem lin_tmul (a b : H) : s.u.1.lin (a ⊗ₜ b) = r a b := rfl

theorem lift_r : TensorProduct.lift r = s.u.1.lin := TensorProduct.ext' fun _ _ => rfl

variable {s} {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] {C : ι → ι → H} {D : κ → κ → H}

theorem r_mul_left (hD : Corep (R := R) D) (x y : H) (k l : κ) :
    r (x * y) (D k l) = ∑ m, r x (D k m) * r y (D m l) :=
  DualQuasiBialgebra.CharacterBalancing.r_mul_left s.u s.left hD x y k l

theorem r_mul_right (hC : Corep (R := R) C) (i j : ι) (y z : H) :
    r (C i j) (y * z) = ∑ p, r (C i p) z * r (C p j) y :=
  DualQuasiBialgebra.CharacterBalancing.r_mul_right s.u s.right hC i j y z

theorem r_comm (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C i p) (D k m) • (C p j * D m l : H) = ∑ p, ∑ m, r (C p j) (D m l) • (D k m * C i p : H) :=
  DualQuasiBialgebra.CharacterBalancing.r_comm s.u s.comm hC hD i j k l

theorem r_one_left (hD : Corep (R := R) D) (k l : κ) : r 1 (D k l) = if k = l then 1 else 0 :=
  DualQuasiBialgebra.CharacterBalancing.r_one_left s.u s.left hD k l

theorem r_one_right (hC : Corep (R := R) C) (i j : ι) : r (C i j) 1 = if i = j then 1 else 0 :=
  DualQuasiBialgebra.CharacterBalancing.r_one_right s.u s.right hC i j

theorem r_antipode_left₁ (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (S (C i p)) (D k m) * r (C p j) (D m l) = if i = j ∧ k = l then 1 else 0 :=
  DualQuasiBialgebra.CharacterBalancing.r_antipode_left₁ s.u s.left hC hD i j k l

theorem r_antipode_left₂ (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C i p) (D k m) * r (S (C p j)) (D m l) = if i = j ∧ k = l then 1 else 0 :=
  DualQuasiBialgebra.CharacterBalancing.r_antipode_left₂ s.u s.left hC hD i j k l

theorem r_antipode_antipode (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    r (S (C i j)) (S (D k l)) = r (C i j) (D k l) :=
  DualQuasiBialgebra.CharacterBalancing.r_antipode_antipode s.u s.left s.right s.isAntipode hC hD i j k l

theorem exchange_antipode (hC : Corep (R := R) C) (hD : Corep (R := R) D) (b j : ι) (k c : κ) :
    ∑ p, ∑ m, r (C p j) (D k m) • (C b p * S (D m c) : H) = ∑ p, ∑ m, r (C b p) (D m c) • (S (D k m) * C p j : H) :=
  DualQuasiBialgebra.CharacterBalancing.exchange_antipode s.u s.comm hC hD b j k c

theorem r_inv₁ (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C i p) (S (D m l)) * r (C p j) (D k m) = if i = j ∧ k = l then 1 else 0 := by
  have h := congrArg (r (C i j)) (hD.mul_antipode k l)
  rw [map_sum] at h
  simp only [r_mul_right hC] at h
  rw [Finset.sum_comm, h]
  split_ifs with h1 h2 h2 <;> simp_all [r_one_right hC]

theorem r_inv₂ (hC : Corep (R := R) C) (hD : Corep (R := R) D) (i j : ι) (k l : κ) :
    ∑ p, ∑ m, r (C i p) (D m l) * r (C p j) (S (D k m)) = if i = j ∧ k = l then 1 else 0 := by
  have h := congrArg (r (C i j)) (hD.antipode_mul k l)
  rw [map_sum] at h
  simp only [r_mul_right hC] at h
  rw [Finset.sum_comm, h]
  split_ifs with h1 h2 h2 <;> simp_all [r_one_right hC]

/-- `r(S a, y z) = r(S a₂, z) r(S a₁, y)`, with the order of the legs reversed by `S`. -/
theorem r_antipode_mul_right (hC : Corep (R := R) C) (i j : ι) (y z : H) :
    r (S (C i j)) (y * z) = ∑ p, r (S (C p j)) z * r (S (C i p)) y :=
  r_mul_right (isCorep_antipode s.isAntipode hC) j i y z

theorem r_ite_left (hC : Corep (R := R) C) (P : Prop) [Decidable P] (i j : ι) :
    r (if P then (1 : H) else 0) (C i j) = if P ∧ i = j then 1 else 0 := by
  by_cases h : P <;> simp [h, r_one_left hC]

theorem r_ite_right (hC : Corep (R := R) C) (P : Prop) [Decidable P] (i j : ι) :
    r (C i j) (if P then (1 : H) else 0) = if P ∧ i = j then 1 else 0 :=
  DualQuasiBialgebra.CharacterBalancing.r_ite_right s.u s.right hC P i j

theorem ups'_comm (hC : Corep (R := R) C) (i c : ι) :
    ∑ x, ups' s.u C x c • C i x = ∑ j, ups' s.u C i j • S (S (C j c)) :=
  DualQuasiBialgebra.CharacterBalancing.ups'_comm s.u s.comm s.isAntipode hC i c

theorem ups'_mul_ups (hC : Corep (R := R) C) (i j : ι) :
    ∑ z, ups' s.u C i z * ups s.u C z j = (if i = j then 1 else 0 : R) :=
  DualQuasiBialgebra.CharacterBalancing.ups'_mul_ups s.u s.right s.comm s.isAntipode hC i j

variable (s) in
/-- The dual quasitriangular structure. -/
noncomputable def quasitriangular : DualQuasiBialgebra.Quasitriangular (DualQuasiBialgebra.ofBialgebra R H) :=
  DualQuasiBialgebra.Quasitriangular.ofBialgebra s.u s.left s.right s.comm

end HopfTransmutation
