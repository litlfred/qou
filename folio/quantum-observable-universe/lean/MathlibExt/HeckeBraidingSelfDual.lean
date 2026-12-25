import MathlibExt.FibreBraidingRankOne
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic
import Mathlib.Tactic.Module

/-!
# A Hecke braiding on a self-dual object is the Kauffman crossing

Let `C` be an `R`-linear braided monoidal category and `(η, ε)` a self-duality of an object `V`
(both snake identities). Write `B = β_{V,V}` and `U = ε ≫ η` for the cup–cap.

* `rotation`: if `B ≫ B = a • B + b • 𝟙`, then `B⁻¹ = b • B + a • U`. Naturality of the braiding
  against `ε` turns a crossing by a quarter turn into its inverse, and turns the identity into `U`;
  the second snake identity cancels the spare strand.
* `cube_mul_eq_neg_one`: if moreover `(B - p)(B - r) = 0`, `B ≫ ε = r • ε` and `B` is not the scalar
  `r`, then `p³ r = -1`.
* `eq_kauffman`: if also `p⁴ ≠ 1`, then `B = p • 𝟙 + p⁻¹ • U`, the Kauffman crossing.
* `cupCap_sq`: `U ≫ U = -(p² + p⁻²) • U`.
* `antisymmetriser_eq_zero`: the `q`-antisymmetriser of `H₃(q)`, `q = p²`, with generators
  `σ_i = p • B_i`, is zero on `V ⊗ V ⊗ V`.

`R` is any commutative ring and the inverse of `p` is an explicit witness `p * p' = 1`; "not a
scalar" and "`p⁴ ≠ 1`" are used through `NoZeroSMulDivisors R (V ⊗ V ⟶ V ⊗ V)`.

Kazhdan and Wenzl (`[kazhdanwenzl1993]`) classify the monoidal categories with `SL(N)` fusion
rules; the argument here does not use that classification or the fusion rules.
-/

set_option autoImplicit false

namespace MathlibExt.HeckeBraidingSelfDual

open CategoryTheory MonoidalCategory BraidedCategory

universe u v w

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]

section Snake

variable {V : C} (η : 𝟙_ C ⟶ V ⊗ V) (ε : V ⊗ V ⟶ 𝟙_ C)

/-- A morphism into `V ⊗ V` is determined by its closure with `ε` against a spare strand. -/
theorem eq_snake_closure {W : C}
    (hr : (ρ_ V).inv ≫ V ◁ η ≫ (α_ V V V).inv ≫ ε ▷ V ≫ (λ_ V).hom = 𝟙 V) (X : W ⟶ V ⊗ V) :
    X = (ρ_ W).inv ≫ W ◁ η ≫ (α_ W V V).inv ≫
      (X ▷ V ≫ (α_ V V V).hom ≫ V ◁ ε ≫ (ρ_ V).hom) ▷ V := by
  calc X = X ≫ V ◁ ((ρ_ V).inv ≫ V ◁ η ≫ (α_ V V V).inv ≫ ε ▷ V ≫ (λ_ V).hom) := by
        rw [hr, MonoidalCategory.whiskerLeft_id, Category.comp_id]
    _ = (ρ_ W).inv ≫ (X ▷ 𝟙_ C ≫ (V ⊗ V) ◁ η) ≫ (α_ V V (V ⊗ V)).hom ≫
          V ◁ (α_ V V V).inv ≫ V ◁ ε ▷ V ≫ V ◁ (λ_ V).hom := by monoidal
    _ = _ := by rw [← whisker_exchange]; monoidal

/-- The cup–cap on strands one and two, then on two and three, then on one and two. -/
theorem cupCap_braid
    (hl : (λ_ V).inv ≫ η ▷ V ≫ (α_ V V V).hom ≫ V ◁ ε ≫ (ρ_ V).hom = 𝟙 V)
    (hr : (ρ_ V).inv ≫ V ◁ η ≫ (α_ V V V).inv ≫ ε ▷ V ≫ (λ_ V).hom = 𝟙 V) :
    (ε ≫ η) ▷ V ≫ ((α_ V V V).hom ≫ V ◁ (ε ≫ η) ≫ (α_ V V V).inv) ≫ (ε ≫ η) ▷ V
      = (ε ≫ η) ▷ V := by
  calc _ = ε ▷ V ≫ (λ_ V).hom ≫
        ((λ_ V).inv ≫ η ▷ V ≫ (α_ V V V).hom ≫ V ◁ ε ≫ (ρ_ V).hom) ≫
        ((ρ_ V).inv ≫ V ◁ η ≫ (α_ V V V).inv ≫ ε ▷ V ≫ (λ_ V).hom) ≫ (λ_ V).inv ≫ η ▷ V := by
        monoidal
    _ = _ := by rw [hl, hr]; monoidal

end Snake

variable [BraidedCategory C]

/-- Naturality of the inverse braiding against `ε`. -/
theorem whiskerLeft_comp_rightUnitor_eq_braid_inv {V : C} (ε : V ⊗ V ⟶ 𝟙_ C) :
    V ◁ ε ≫ (ρ_ V).hom = ((α_ V V V).inv ≫ (β_ V V).inv ▷ V ≫ (α_ V V V).hom ≫
      V ◁ (β_ V V).inv ≫ (α_ V V V).inv) ≫ ε ▷ V ≫ (λ_ V).hom := by
  have h := BraidedCategory.braiding_inv_naturality_right V ε
  rw [BraidedCategory.braiding_tensor_left_inv] at h
  have h1 : (β_ (𝟙_ C) V).inv ≫ (λ_ V).hom = (ρ_ V).hom := by
    rw [Iso.inv_comp_eq, braiding_rightUnitor]
  rw [← h1, reassoc_of% h]
  simp only [Category.assoc]

variable [Preadditive C] [Linear R C] [MonoidalPreadditive C] [MonoidalLinear R C]
variable {V : C} {η : 𝟙_ C ⟶ V ⊗ V} {ε : V ⊗ V ⟶ 𝟙_ C}

/-- **Rotation.** A quadratic relation on the crossing of a self-dual object, turned by a quarter
turn, expresses the inverse crossing through the crossing and the cup–cap. -/
theorem rotation
    (hl : (λ_ V).inv ≫ η ▷ V ≫ (α_ V V V).hom ≫ V ◁ ε ≫ (ρ_ V).hom = 𝟙 V)
    (hr : (ρ_ V).inv ≫ V ◁ η ≫ (α_ V V V).inv ≫ ε ▷ V ≫ (λ_ V).hom = 𝟙 V) {a b : R}
    (hH : (β_ V V).hom ≫ (β_ V V).hom = a • (β_ V V).hom + b • 𝟙 (V ⊗ V)) :
    (β_ V V).inv = b • (β_ V V).hom + a • (ε ≫ η) := by
  have hB : (β_ V V).hom = a • 𝟙 (V ⊗ V) + b • (β_ V V).inv := by
    have := congrArg (fun f => f ≫ (β_ V V).inv) hH
    simpa [Preadditive.add_comp, Linear.smul_comp] using this
  -- `R` closes strands two and three, `L` closes strands one and two.
  set K : (V ⊗ V) ⊗ V ⟶ V := (α_ V V V).hom ≫ V ◁ ε ≫ (ρ_ V).hom with hK
  set L : (V ⊗ V) ⊗ V ⟶ V := ε ▷ V ≫ (λ_ V).hom with hL
  set T : (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V :=
    (α_ V V V).hom ≫ V ◁ (β_ V V).hom ≫ (α_ V V V).inv with hT
  set T' : (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V :=
    (α_ V V V).hom ≫ V ◁ (β_ V V).inv ≫ (α_ V V V).inv with hT'
  have n1 : (β_ V V).inv ▷ V ≫ K = T ≫ L := by
    rw [hK, MathlibExt.FibreLoopScalar.whiskerLeft_comp_rightUnitor_eq_braid ε]
    simp [hT, hL]
  have n2 : (β_ V V).hom ▷ V ≫ K = T' ≫ L := by
    rw [hK, whiskerLeft_comp_rightUnitor_eq_braid_inv ε]
    simp [hT', hL]
  have hTT : T = a • 𝟙 _ + b • T' := by
    rw [hT, hT']
    conv_lhs => rw [hB]
    simp [MonoidalPreadditive.whiskerLeft_add, MonoidalLinear.whiskerLeft_smul,
      Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul]
  have hU : (ε ≫ η) ▷ V ≫ K = L := by
    calc _ = ε ▷ V ≫ (λ_ V).hom ≫
          ((λ_ V).inv ≫ η ▷ V ≫ (α_ V V V).hom ≫ V ◁ ε ≫ (ρ_ V).hom) := by simp [hK]
      _ = _ := by rw [hl, Category.comp_id]
  have key : (β_ V V).inv ▷ V ≫ K = (b • (β_ V V).hom + a • (ε ≫ η)) ▷ V ≫ K := by
    rw [MonoidalPreadditive.add_whiskerRight, MonoidalLinear.smul_whiskerRight,
      MonoidalLinear.smul_whiskerRight, Preadditive.add_comp, Linear.smul_comp, Linear.smul_comp,
      n1, n2, hU, hTT, Preadditive.add_comp, Linear.smul_comp, Linear.smul_comp, Category.id_comp,
      add_comm]
  rw [eq_snake_closure η ε hr (β_ V V).inv, eq_snake_closure η ε hr (b • _ + a • _)]
  rw [hK] at key
  rw [key]

section Hecke

variable
  (hl : (λ_ V).inv ≫ η ▷ V ≫ (α_ V V V).hom ≫ V ◁ ε ≫ (ρ_ V).hom = 𝟙 V)
  (hr : (ρ_ V).inv ≫ V ◁ η ≫ (α_ V V V).inv ≫ ε ▷ V ≫ (λ_ V).hom = 𝟙 V) {p r : R}
  (hH : (β_ V V).hom ≫ (β_ V V).hom = (p + r) • (β_ V V).hom - (p * r) • 𝟙 (V ⊗ V))
  (hε : (β_ V V).hom ≫ ε = r • ε)

include hl hr hH hε

/-- The scalar relation before torsion is cancelled: `(p³ r + 1) (B - r) = 0`. -/
theorem smul_sub_eq_zero :
    (p ^ 3 * r + 1) • ((β_ V V).hom - r • 𝟙 (V ⊗ V)) = 0 := by
  have hrot := rotation (a := p + r) (b := -(p * r)) hl hr
    (by rw [hH, neg_smul, sub_eq_add_neg])
  have hBU : (β_ V V).hom ≫ (ε ≫ η) = r • (ε ≫ η) := by
    rw [← Category.assoc, hε, Linear.smul_comp]
  set B := (β_ V V).hom with hBdef
  set U := ε ≫ η with hUdef
  have h1 : 𝟙 (V ⊗ V) = -(p * r) • (B ≫ B) + ((p + r) * r) • U := by
    calc 𝟙 (V ⊗ V) = B ≫ (β_ V V).inv := by simp [hBdef]
      _ = _ := by rw [hrot]; simp only [Preadditive.comp_add, Linear.comp_smul, hBU, smul_smul]
  have h2 : B = -(p * r) • (B ≫ B ≫ B) + ((p + r) * r * r) • U := by
    have := congrArg (fun f => B ≫ f) h1
    simpa only [Category.comp_id, Preadditive.comp_add, Linear.comp_smul, hBU, smul_smul]
      using this
  have h3 : B ≫ B ≫ B = (p + r) • (B ≫ B) - (p * r) • B := by
    rw [hH]; simp only [Preadditive.comp_sub, Linear.comp_smul, Category.comp_id, hH]
  rw [h3] at h2
  rw [hH] at h1 h2
  have h4 : B - r • 𝟙 (V ⊗ V) = -(p * r) • ((p + r) • ((p + r) • B - (p * r) • 𝟙 (V ⊗ V))
      - (p * r) • B) + ((p + r) * r * r) • U - r • (-(p * r) • ((p + r) • B
      - (p * r) • 𝟙 (V ⊗ V)) + ((p + r) * r) • U) := by
    rw [← h1, ← h2]
  have h5 : (p ^ 3 * r + 1) • (B - r • 𝟙 (V ⊗ V)) = (p ^ 3 * r) • (B - r • 𝟙 (V ⊗ V))
      + (B - r • 𝟙 (V ⊗ V)) := by module
  rw [h5]
  nth_rewrite 2 [h4]
  module

/-- **The two eigenvalues are tied:** `p³ r = -1`, unless the crossing is the scalar `r`. -/
theorem cube_mul_eq_neg_one [NoZeroSMulDivisors R (V ⊗ V ⟶ V ⊗ V)]
    (hne : (β_ V V).hom ≠ r • 𝟙 (V ⊗ V)) : p ^ 3 * r = -1 := by
  rcases eq_zero_or_eq_zero_of_smul_eq_zero (smul_sub_eq_zero hl hr hH hε) with h | h
  · exact eq_neg_of_add_eq_zero_left h
  · exact absurd (sub_eq_zero.mp h) hne

/-- **A Hecke braiding on a self-dual object is the Kauffman crossing** `p + p⁻¹ U`. -/
theorem eq_kauffman [NoZeroSMulDivisors R (V ⊗ V ⟶ V ⊗ V)]
    (hne : (β_ V V).hom ≠ r • 𝟙 (V ⊗ V)) {p' : R} (hp : p * p' = 1) (hp4 : p ^ 4 ≠ 1) :
    (β_ V V).hom = p • 𝟙 (V ⊗ V) + p' • (ε ≫ η) := by
  have hpr := cube_mul_eq_neg_one hl hr hH hε hne
  have hr' : r = -p' ^ 3 := by
    linear_combination p' ^ 3 * hpr - r * (1 + p * p' + (p * p') ^ 2) * hp
  have hrot := rotation (a := p + r) (b := -(p * r)) hl hr
    (by rw [hH, neg_smul, sub_eq_add_neg])
  have hBU : (β_ V V).hom ≫ (ε ≫ η) = r • (ε ≫ η) := by
    rw [← Category.assoc, hε, Linear.smul_comp]
  have h1 : 𝟙 (V ⊗ V) = -(p * r) • ((p + r) • (β_ V V).hom - (p * r) • 𝟙 (V ⊗ V))
      + ((p + r) * r) • (ε ≫ η) := by
    rw [← hH]
    calc 𝟙 (V ⊗ V) = (β_ V V).hom ≫ (β_ V V).inv := by simp
      _ = _ := by rw [hrot]; simp only [Preadditive.comp_add, Linear.comp_smul, hBU, smul_smul]
  set B := (β_ V V).hom
  set U := ε ≫ η
  have h2 : (p ^ 4 - 1) • (B - (p • 𝟙 (V ⊗ V) + p' • U)) = 0 := by
    have e1 : -(p * r) = p' ^ 2 := by rw [hr']; linear_combination p' ^ 2 * hp
    have e2 : p * r = -p' ^ 2 := by linear_combination -e1
    rw [e1, e2] at h1
    have h3 : (p ^ 5) • (p' ^ 2 • ((p + r) • B - (-p' ^ 2) • 𝟙 (V ⊗ V)) + ((p + r) * r) • U
        - 𝟙 (V ⊗ V)) = 0 := by rw [← h1, sub_self, smul_zero]
    have c1 : p ^ 5 * p' ^ 2 * (p + r) = p ^ 4 - 1 := by
      rw [hr']
      linear_combination (p ^ 4 * (p * p' + 1) - ((p * p') ^ 4 + (p * p') ^ 3 + (p * p') ^ 2 + p * p' + 1)) * hp
    have c2 : p ^ 5 * p' ^ 4 - p ^ 5 = -(p ^ 4 - 1) * p := by
      linear_combination p * ((p * p') ^ 3 + (p * p') ^ 2 + p * p' + 1) * hp
    have c3 : p ^ 5 * ((p + r) * r) = -(p ^ 4 - 1) * p' := by
      rw [hr']
      linear_combination (-p ^ 3 * p' * p * (p * p' + 1) + p' * ((p * p') ^ 4 + (p * p') ^ 3 + (p * p') ^ 2 + p * p' + 1)) * hp
    calc _ = (p ^ 4 - 1) • B + (-(p ^ 4 - 1) * p) • 𝟙 (V ⊗ V) + (-(p ^ 4 - 1) * p') • U := by
          module
      _ = _ := by rw [← h3, ← c2, ← c3, ← c1]; module
  rcases eq_zero_or_eq_zero_of_smul_eq_zero h2 with h | h
  · exact absurd (sub_eq_zero.mp h) hp4
  · exact sub_eq_zero.mp h

/-- **The loop value** of the forced self-duality is `-(p² + p⁻²)`. -/
theorem cupCap_sq [NoZeroSMulDivisors R (V ⊗ V ⟶ V ⊗ V)]
    (hne : (β_ V V).hom ≠ r • 𝟙 (V ⊗ V)) {p' : R} (hp : p * p' = 1) (hp4 : p ^ 4 ≠ 1) :
    (ε ≫ η) ≫ (ε ≫ η) = (-(p ^ 2 + p' ^ 2)) • (ε ≫ η) := by
  have hpr := cube_mul_eq_neg_one hl hr hH hε hne
  have hr' : r = -p' ^ 3 := by
    linear_combination p' ^ 3 * hpr - r * (1 + p * p' + (p * p') ^ 2) * hp
  have hK := eq_kauffman hl hr hH hε hne hp hp4
  have hBU : (β_ V V).hom ≫ (ε ≫ η) = r • (ε ≫ η) := by
    rw [← Category.assoc, hε, Linear.smul_comp]
  rw [hK, Preadditive.add_comp, Linear.smul_comp, Linear.smul_comp, Category.id_comp] at hBU
  set U := ε ≫ η
  have h : U ≫ U = (p * p') • (U ≫ U) := by rw [hp, one_smul]
  calc U ≫ U = (p * p') • (U ≫ U) := h
    _ = p • ((p • U + p' • (U ≫ U)) - p • U) := by module
    _ = (p * (r - p)) • U := by rw [hBU]; module
    _ = _ := by
      congr 1; rw [hr']; linear_combination (-p' ^ 2) * hp

/-- **The `q`-antisymmetriser of `H₃(q)` acts as zero** (`q = p²`, `σ_i = p • B_i`,
`Σ_w (-q⁻¹)^{ℓ(w)} σ_w`, with the scalars `(-q⁻¹)^k p^k = (-p⁻¹)^k` collected). -/
theorem antisymmetriser_eq_zero [NoZeroSMulDivisors R (V ⊗ V ⟶ V ⊗ V)]
    (hne : (β_ V V).hom ≠ r • 𝟙 (V ⊗ V)) {p' : R} (hp : p * p' = 1) (hp4 : p ^ 4 ≠ 1)
    {T₁ T₂ : (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V} (hT₁ : T₁ = (β_ V V).hom ▷ V)
    (hT₂ : T₂ = (α_ V V V).hom ≫ V ◁ (β_ V V).hom ≫ (α_ V V V).inv) :
    𝟙 _ - p' • (T₁ + T₂) + p' ^ 2 • (T₁ ≫ T₂ + T₂ ≫ T₁) - p' ^ 3 • (T₁ ≫ T₂ ≫ T₁) = 0 := by
  have hK := eq_kauffman hl hr hH hε hne hp hp4
  have hUU := cupCap_sq hl hr hH hε hne hp hp4
  have h121 := cupCap_braid η ε hl hr
  set U₁ : (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V := (ε ≫ η) ▷ V with hU₁
  set U₂ : (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V :=
    (α_ V V V).hom ≫ V ◁ (ε ≫ η) ≫ (α_ V V V).inv with hU₂
  have t1 : T₁ = p • 𝟙 _ + p' • U₁ := by
    rw [hT₁, hK, MonoidalPreadditive.add_whiskerRight, MonoidalLinear.smul_whiskerRight,
      MonoidalLinear.smul_whiskerRight, id_whiskerRight]
  have t2 : T₂ = p • 𝟙 _ + p' • U₂ := by
    rw [hT₂, hK, MonoidalPreadditive.whiskerLeft_add, MonoidalLinear.whiskerLeft_smul,
      MonoidalLinear.whiskerLeft_smul, MonoidalCategory.whiskerLeft_id]
    simp only [Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul,
      Category.id_comp, Iso.hom_inv_id, hU₂]
  have h11 : U₁ ≫ U₁ = (-(p ^ 2 + p' ^ 2)) • U₁ := by
    rw [hU₁, ← comp_whiskerRight, hUU, MonoidalLinear.smul_whiskerRight]
  have hpp : ∀ X : (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V, p' • p • X = X := fun X => by
    rw [smul_smul, mul_comm, hp, one_smul]
  -- `p⁻¹ B_i = 1 + p⁻² U_i`
  have s1 : p' • T₁ = 𝟙 _ + p' ^ 2 • U₁ := by rw [t1, smul_add, hpp]; module
  have s2 : p' • T₂ = 𝟙 _ + p' ^ 2 • U₂ := by rw [t2, smul_add, hpp]; module
  have e12 : p' ^ 2 • (T₁ ≫ T₂ + T₂ ≫ T₁)
      = (p' • T₁) ≫ (p' • T₂) + (p' • T₂) ≫ (p' • T₁) := by
    simp only [Linear.smul_comp, Linear.comp_smul]; module
  have e121 : p' ^ 3 • (T₁ ≫ T₂ ≫ T₁) = (p' • T₁) ≫ (p' • T₂) ≫ (p' • T₁) := by
    simp only [Linear.smul_comp, Linear.comp_smul]; module
  rw [e12, e121, smul_add, s1, s2]
  simp only [Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul,
    Category.id_comp, Category.comp_id, h121, h11]
  have hc : p' ^ 4 * p ^ 2 = p' ^ 2 := by linear_combination p' ^ 2 * (p * p' + 1) * hp
  have : (p' ^ 4 * p ^ 2 - p' ^ 2) • U₁ = 0 := by rw [hc, sub_self, zero_smul]
  rw [← this]
  module

end Hecke

end MathlibExt.HeckeBraidingSelfDual
