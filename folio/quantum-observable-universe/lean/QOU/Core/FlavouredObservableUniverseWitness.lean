import QOU.Core.QFaithfulObservableUniverseWitness
import QOU.Core.FlavouredQuantumObservableUniverse

set_option autoImplicit false

/-!
# QOU.FlavouredWitness — an instance of the flavoured quantum observable universe

The colour fundamental `W` is built the way `V` is built in `QOU.QFaithfulWitness`: as a weight
object of the Cartan-torus ribbon category `CartanCat R u`, now on the colour plane of the weight
lattice `(ℤ × ℤ) × (ℤ × ℤ)` (the second plane carries the `A₂` Cartan form).

* `W` has weights `w₀ = (1, 0)`, `w₁ = (0, 1)`, `w₂ = (-1, -1)` on the colour plane: each has
  self-pairing `2`, distinct ones pair to `-1`, and they sum to zero.
* `Λ³W` is the unit object; `π₃ : (W ⊗ W) ⊗ W → 𝟙` is the cross product `W ⊗ W → W*`
  followed by the evaluation `W* ⊗ W → 𝟙` (the determinant of three colour vectors).
* `θ_W = q² • 𝟙`, each adjacent crossing acts on `Λ³W` by `c = -q⁻¹`, and `c² θ_W = 1`.
* `Hom(𝟙, W ⊗ W) = 0`: no two colour weights sum to zero.

So the flavoured axioms have a model in which `V`, `A` and `W` live in one category.
-/

universe w

namespace QOU.FlavouredWitness

open CategoryTheory MonoidalCategory
open QOU.QFaithfulWitness QOU.QFaithfulWitness.CartanCat QOU.FreeFin
open scoped TensorProduct

section Colour

variable {R : Type w} [CommRing R]

/-- Colour weights `(1, 0)`, `(0, 1)`, `(-1, -1)` on the colour plane. -/
def wtW : Fin 3 → Wt := ![((0, 0), (1, 0)), ((0, 0), (0, 1)), ((0, 0), (-1, -1))]

/-- Weights of the dual triple. -/
def wtWs : Fin 3 → Wt := fun i => -wtW i

/-- The colour fundamental `W`. -/
abbrev objW (u : Rˣ) : CartanCat R u := mkBasisObj (R := R) u wtW

/-- Its dual `W*`. -/
abbrev objWs (u : Rˣ) : CartanCat R u := mkBasisObj (R := R) u wtWs

lemma forall_fin3 {P : Fin 3 → Prop} (h0 : P 0) (h1 : P 1) (h2 : P 2) : ∀ i : Fin 3, P i := by
  intro i; fin_cases i <;> assumption

/-- The cross product `x × y`. -/
noncomputable def crossL : (Fin 3 → R) ⊗[R] (Fin 3 → R) →ₗ[R] (Fin 3 → R) :=
  TensorProduct.lift
    { toFun := fun x =>
        { toFun := fun y => ![x 1 * y 2 - x 2 * y 1, x 2 * y 0 - x 0 * y 2, x 0 * y 1 - x 1 * y 0]
          map_add' := fun y y' => by ext i; fin_cases i <;> simp <;> ring
          map_smul' := fun r y => by ext i; fin_cases i <;> simp <;> ring }
      map_add' := fun x x' => by ext y i; fin_cases i <;> simp <;> ring
      map_smul' := fun r x => by ext y i; fin_cases i <;> simp <;> ring }

@[simp] lemma crossL_tmul (x y : Fin 3 → R) :
    crossL (x ⊗ₜ[R] y) = ![x 1 * y 2 - x 2 * y 1, x 2 * y 0 - x 0 * y 2, x 0 * y 1 - x 1 * y 0] :=
  rfl

/-- The evaluation pairing `ξ ⊗ x ↦ Σ ξᵢ xᵢ`. -/
noncomputable def evL : (Fin 3 → R) ⊗[R] (Fin 3 → R) →ₗ[R] R :=
  TensorProduct.lift
    { toFun := fun x =>
        { toFun := fun y => x 0 * y 0 + x 1 * y 1 + x 2 * y 2
          map_add' := fun y y' => by simp; ring
          map_smul' := fun r y => by simp; ring }
      map_add' := fun x x' => by ext y; simp; ring
      map_smul' := fun r x => by ext y; simp; ring }

@[simp] lemma evL_tmul (x y : Fin 3 → R) :
    evL (x ⊗ₜ[R] y) = x 0 * y 0 + x 1 * y 1 + x 2 * y 2 := rfl

lemma basisProjL_apply {ι : Type} [DecidableEq ι] (wt : ι → Wt) (g : Wt) (f : ι → R) (i : ι) :
    basisProjL (R := R) wt g f i = if wt i = g then f i else 0 := rfl

/-- The cross product as a morphism `W ⊗ W ⟶ W*`. -/
noncomputable def crossC (u : Rˣ) : (objW (R := R) u ⊗ objW u) ⟶ objWs u :=
  mkHomTensorTo u wtW wtW (objWs u) crossL (by
    intro i j
    change basisProjL wtWs (wtW i + wtW j) (crossL (eb i ⊗ₜ[R] eb j)) = crossL (eb i ⊗ₜ[R] eb j)
    ext k
    rw [basisProjL_apply]
    fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [wtW, wtWs, eb])

/-- The evaluation as a morphism `W* ⊗ W ⟶ 𝟙`. -/
noncomputable def evC (u : Rˣ) : (objWs (R := R) u ⊗ objW u) ⟶ 𝟙_ (CartanCat R u) :=
  mkHomTensorTo u wtWs wtW (𝟙_ (CartanCat R u)) evL (by
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp [wtW, wtWs, eb, CartanCat.tensorUnit_wtProj] <;> erw [evL_tmul] <;> simp)

lemma eq_of_eb_tmul3 {M : Type*} [AddCommMonoid M] [Module R M]
    (L₁ L₂ : (((Fin 3 → R) ⊗[R] (Fin 3 → R)) ⊗[R] (Fin 3 → R)) →ₗ[R] M)
    (h : ∀ i j k : Fin 3,
      L₁ ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) = L₂ ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k)) :
    L₁ = L₂ := by
  apply TensorProduct.ext_threefold; intro x y z
  rw [pi_eq_sum_eb x, pi_eq_sum_eb y, pi_eq_sum_eb z]
  simp only [TensorProduct.sum_tmul, TensorProduct.tmul_sum, map_sum, ← TensorProduct.smul_tmul',
    TensorProduct.tmul_smul, map_smul, h]

/-- `π₃ : (W ⊗ W) ⊗ W ⟶ 𝟙`, the cross product followed by evaluation. -/
noncomputable def piC (u : Rˣ) : ((objW (R := R) u ⊗ objW u) ⊗ objW u) ⟶ 𝟙_ (CartanCat R u) :=
  crossC u ▷ objW u ≫ evC u

lemma piC_hom (u : Rˣ) :
    (piC (R := R) u).hom = fh (X := ((objW (R := R) u ⊗ objW u) ⊗ objW u).V)
      (Y := (𝟙_ (CartanCat R u)).V) (evL ∘ₗ crossL.rTensor (Fin 3 → R)) := by
  simp only [piC, CartanCat.comp_hom, CartanCat.whiskerRight_hom, crossC, evC, mkHomTensorTo]
  rw [fh_whiskerRight, fh_comp]

lemma piC_apply (u : Rˣ) (x y z : Fin 3 → R) :
    (piC (R := R) u).hom.hom ((x ⊗ₜ[R] y) ⊗ₜ[R] z) = evL (crossL (x ⊗ₜ[R] y) ⊗ₜ[R] z) := by
  rw [piC_hom]; rfl

lemma piC_epi (u : Rˣ) : Epi (piC (R := R) u) where
  left_cancellation {Z} g h hgh := by
    apply CartanCat.Hom.ext; apply ModuleCat.hom_ext; apply LinearMap.ext; intro r
    have hr : (piC (R := R) u).hom.hom
        (((((show R from r) • eb 0 : Fin 3 → R)) ⊗ₜ[R] eb 1) ⊗ₜ[R] eb 2) = r := by
      rw [piC_apply]; simp [eb]
    rw [← hr]
    exact congrArg (fun φ : ((objW u ⊗ objW u) ⊗ objW u) ⟶ Z => φ.hom.hom _) hgh

/-- `θ_W = q² • 𝟙_W`: every colour weight has self-pairing `2`. -/
lemma twist_objW (u : Rˣ) :
    MathlibExt.BalancedCategory.twist (objW (R := R) u) =
      (((u ^ (2 : ℤ) : Rˣ) : R)) • 𝟙 (objW u) := by
  have hi : ∀ i : Fin 3,
      (MathlibExt.BalancedCategory.twist (mkBasisObj (R := R) u wtW)).hom.hom (eb i) =
        (((u ^ (2 : ℤ) : Rˣ) : R)) • eb i := by
    refine forall_fin3 ?_ ?_ ?_ <;> (rw [twist_eb]; rfl)
  apply CartanCat.Hom.ext; apply ModuleCat.hom_ext
  apply LinearMap.ext; intro x
  rw [pi_eq_sum_eb x]
  simp only [map_sum, map_smul, CartanCat.smul_hom, CartanCat.id_hom, ff_hom_smul,
    ff_hom_id, LinearMap.smul_apply, LinearMap.id_apply]
  apply Finset.sum_congr rfl; intro i _
  congr 1
  exact hi i

lemma braid_whiskerRight_apply (u : Rˣ) (i j k : Fin 3) :
    ((β_ (objW (R := R) u) (objW u)).hom ▷ objW u).hom.hom ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) =
      (((u ^ lorentzForm (wtW i) (wtW j) : Rˣ) : R)) • ((eb j ⊗ₜ[R] eb i) ⊗ₜ[R] eb k) := by
  rw [CartanCat.whiskerRight_hom, CartanCat.braiding_hom_hom]
  change ((braidRaw u (objW u) (objW u)).hom.rTensor (Fin 3 → R)) ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) = _
  rw [LinearMap.rTensor_tmul, braidRaw_eb_tmul]
  exact (TensorProduct.smul_tmul' _ _ _).symm

/-- The determinant of three colour basis vectors. -/
noncomputable def eps (i j k : Fin 3) : R := evL (crossL ((eb i : Fin 3 → R) ⊗ₜ[R] eb j) ⊗ₜ[R] eb k)

lemma eps_swap (i j k : Fin 3) : eps (R := R) j i k = -eps i j k := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [eps, eb]

lemma eps_rot (i j k : Fin 3) : eps (R := R) i j k = eps j k i := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> simp [eps, eb]

lemma eps_diag (i k : Fin 3) : eps (R := R) i i k = 0 := by
  fin_cases i <;> fin_cases k <;> simp [eps, eb]

lemma lf_wtW (i j : Fin 3) : lorentzForm (wtW i) (wtW j) = if i = j then 2 else -1 := by
  fin_cases i <;> fin_cases j <;> rfl

lemma piC_eb (u : Rˣ) (i j k : Fin 3) :
    (piC (R := R) u).hom.hom ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) = (eps i j k : R) := piC_apply u _ _ _

/-- The crossing scalar `c = -q⁻¹` on `Λ³W`, first crossing. -/
lemma piC_antisym₁ (u : Rˣ) :
    (β_ (objW (R := R) u) (objW u)).hom ▷ objW u ≫ piC u = (-(↑u⁻¹ : R)) • piC u := by
  apply CartanCat.Hom.ext; apply ModuleCat.hom_ext
  apply eq_of_eb_tmul3; intro i j k
  simp only [CartanCat.comp_hom, CartanCat.smul_hom, ff_hom_comp, ff_hom_smul,
    LinearMap.comp_apply, LinearMap.smul_apply]
  erw [braid_whiskerRight_apply, map_smul, piC_eb, piC_eb]
  change (((u ^ lorentzForm (wtW i) (wtW j) : Rˣ) : R)) * eps (R := R) j i k =
    -(↑u⁻¹ : R) * eps (R := R) i j k
  rw [lf_wtW]
  split_ifs with h
  · subst h; simp [eps_diag]
  · rw [eps_swap, zpow_neg_one]; ring

lemma eps_swap23 (i j k : Fin 3) : eps (R := R) i k j = -eps i j k := by
  rw [eps_rot i k j, eps_swap, ← eps_rot]

/-- The second crossing `W ◁ β`, conjugated by the associator, on basis triples. -/
lemma braid2_apply (u : Rˣ) (i j k : Fin 3) :
    ((α_ (objW (R := R) u) (objW u) (objW u)).hom ≫ objW u ◁ (β_ (objW u) (objW u)).hom ≫
        (α_ (objW u) (objW u) (objW u)).inv).hom.hom ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) =
      (((u ^ lorentzForm (wtW j) (wtW k) : Rˣ) : R)) • ((eb i ⊗ₜ[R] eb k) ⊗ₜ[R] eb j) := by
  simp only [CartanCat.comp_hom, CartanCat.associator_hom_hom, CartanCat.associator_inv_hom,
    CartanCat.whiskerLeft_hom, CartanCat.braiding_hom_hom, ff_hom_comp, LinearMap.comp_apply]
  rw [assoc_hom_eq, assoc_inv_eq]
  change (TensorProduct.assoc R (Fin 3 → R) (Fin 3 → R) (Fin 3 → R)).symm
      (((braidRaw u (objW u) (objW u)).hom.lTensor (Fin 3 → R))
        (eb i ⊗ₜ[R] (eb j ⊗ₜ[R] eb k))) = _
  rw [LinearMap.lTensor_tmul, braidRaw_eb_tmul, TensorProduct.tmul_smul, LinearEquiv.map_smul]
  rfl

/-- The second crossing also acts by `c = -q⁻¹`. -/
lemma piC_antisym₂ (u : Rˣ) :
    (α_ (objW (R := R) u) (objW u) (objW u)).hom ≫ objW u ◁ (β_ (objW u) (objW u)).hom ≫
      (α_ (objW u) (objW u) (objW u)).inv ≫ piC u = (-(↑u⁻¹ : R)) • piC u := by
  apply CartanCat.Hom.ext; apply ModuleCat.hom_ext
  apply eq_of_eb_tmul3; intro i j k
  have h := braid2_apply (R := R) u i j k
  simp only [← Category.assoc]
  simp only [CartanCat.comp_hom, CartanCat.smul_hom, ff_hom_comp, ff_hom_smul,
    LinearMap.comp_apply, LinearMap.smul_apply] at h ⊢
  erw [h, map_smul, piC_eb, piC_eb]
  change (((u ^ lorentzForm (wtW j) (wtW k) : Rˣ) : R)) * eps (R := R) i k j =
    -(↑u⁻¹ : R) * eps (R := R) i j k
  rw [lf_wtW]
  split_ifs with hjk
  · subst hjk; rw [eps_rot, eps_diag]; ring
  · rw [eps_swap23, zpow_neg_one]; ring

/-- No two colour weights sum to zero, so the weight-`0` part of `W ⊗ W` vanishes. -/
lemma tensorWW_proj0 (u : Rˣ) :
    ((objW (R := R) u ⊗ objW u).wtProj 0).hom = 0 := by
  apply eq_of_eb_tmul; intro i j
  erw [tensorProj_eb_tmul]

/-- `Hom(𝟙, W ⊗ W) = 0`: `W` is not self-dual. -/
lemma unit_to_WW_subsingleton (u : Rˣ) :
    Subsingleton (𝟙_ (CartanCat R u) ⟶ (objW (R := R) u ⊗ objW u)) := by
  have hz : ∀ f : 𝟙_ (CartanCat R u) ⟶ (objW (R := R) u ⊗ objW u), f.hom = 0 := by
    intro f
    have h := f.comm 0
    rw [CartanCat.tensorUnit_wtProj, if_pos rfl, Category.id_comp] at h
    apply ModuleCat.hom_ext
    rw [h, ff_hom_comp, tensorWW_proj0, LinearMap.zero_comp]
    rfl
  exact ⟨fun f g => CartanCat.Hom.ext (by rw [hz f, hz g])⟩

end Colour


/-! ### The instance -/

attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst
  QuantumUniverse.preInst QuantumUniverse.linInst
  QuantumUniverse.braidedInst QuantumUniverse.balancedInst

/-- `1 + q⁻¹` is a unit when `q - q⁻¹` is: `q - q⁻¹ = (1 + q⁻¹)(q - 1)`. -/
lemma one_add_qinv_isUnit {R : Type w} [CommRing R] (q qinv : R) (hq : q * qinv = 1)
    (hcasimir : IsUnit (q - qinv)) : IsUnit (1 + qinv) := by
  have h : q - qinv = (1 + qinv) * (q - 1) := by linear_combination -hq
  rw [h] at hcasimir
  exact isUnit_of_mul_isUnit_left hcasimir

/-- **An instance of the flavoured quantum observable universe.**  The aether part is
`qFaithfulQOU`; the colour fundamental `W` sits on the `A₂` colour plane of the same
`CartanCat R u`, with `Λ³W = 𝟙`, `θ_W = q²`, crossing scalar `c = -q⁻¹`. -/
noncomputable def flavouredQOU (R : Type w) [CommRing R] [IsNoetherianRing R] (q qinv : R)
    (hq : q * qinv = 1) (hcasimir : IsUnit (q - qinv)) (hsix : IsUnit (6 : R))
    (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1) :
    QOU.FlavouredQuantumObservableUniverse.{w + 1, w} R :=
  let u : Rˣ := ⟨q, qinv, hq, mul_comm q qinv ▸ hq⟩
  { toQuantumObservableUniverse := qFaithfulQOU R q qinv hq hcasimir hsix hgeneric
    flavourObj := objW u
    exteriorCube := 𝟙_ (CartanCat R u)
    exteriorCubeProj := piC u
    exteriorCube_epi := piC_epi u
    flavourVolumeIso := Iso.refl _
    flavour_not_selfDual := unit_to_WW_subsingleton u
    flavourTwistScalar := q ^ 2
    twist_flavour := by
      rw [twist_objW]; congr 1
    flavourBraidScalar := -qinv
    exteriorCube_antisym₁ := piC_antisym₁ u
    exteriorCube_antisym₂ := piC_antisym₂ u
    flavourBraid_regular := by
      intro f hf
      obtain ⟨v, hv⟩ := one_add_qinv_isUnit q qinv hq hcasimir
      have h2 : (1 - -qinv) = (v : R) := by rw [hv]; ring
      rw [h2] at hf
      have h3 := congrArg (fun g => ((v⁻¹ : Rˣ) : R) • g) hf
      simpa [smul_smul] using h3 }

end QOU.FlavouredWitness
