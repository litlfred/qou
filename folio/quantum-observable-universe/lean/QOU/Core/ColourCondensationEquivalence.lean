import MathlibExt.MugerCentre
import QOU.Core.FlavouredObservableUniverseWitness

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# What `Λ³W ≅ 𝟙` says: the colour determinant is invisible to `V` and `W`

Bean `qou-omyv`. The hypothesis "physical colour is the condensed sector" asks why the determinant
`Λ³W` of the colour fundamental is the unit object. Condensing it (de-equivariantisation) needs
`Λ³W` to lie in the Müger centre. This file settles how the two statements are related.

## Results

1. **The volume form puts the determinant in the Müger centre** (`inMugerCentre_of_iso_unit`, in any
   braided category; `exteriorCube_inMugerCentre` for every flavoured quantum observable universe).
   With clause 2 of `def:flavoured-quantum-observable-universe` there is nothing left to condense.
2. **The other clauses do not give clause 2** (`not_forced`). In the ribbon category that carries the
   model of the flavoured universe, shift the three colour weights by a null vector `(n, n)` of the
   plane of `V`. The shifted object `W_n` has the same twist `q²`, the same crossing scalar `-q⁻¹` on
   an epimorphism `W_n^{⊗3} ↠ L`, the same underlying volume tensor, and no morphism `𝟙 ⟶ W_n ⊗ W_n`.
   Its determinant `L` even braids trivially with `W_n`. But `L ≇ 𝟙` for `n ≠ 0`, and `V` detects it.
   So no equation between the scalars of `W` alone can give `Λ³W ≅ 𝟙`.
3. **Transparency is equivalent to clause 2** (`condensed_iff`). For every shift `(a, b)`, null or not,
   and `q` with `qᵏ ≠ 1` for `k ≥ 1`, the following agree: `L ≅ 𝟙`; `L` is in the Müger centre;
   `L` is transparent to the two generators `V` and `W`; the shift is zero.

So the content of the hypothesis is one statement about crossings: the determinant of three colour
strands passes through a `V` strand and through a `W` strand without a trace.

4. **Triality** (`triality`): the additive map from weights to `ZMod 3` that is `1` on every colour
   weight and `0` on `V`, so it kills the determinant.

Model scope: `CartanCat` is the weight-graded category of the existence proof, with diagonal
crossings. Results 2 and 3 are about objects of that category; result 1 is general. Ring-first; no
measured value enters.

## Literature

Müger, *Galois theory for braided tensor categories and the modular closure* (2000); Bruguières,
*Catégories prémodulaires, modularisations et invariants des variétés de dimension 3* (2000);
Drinfeld–Gelaki–Nikshych–Ostrik, *On braided fusion categories I* (2010), §4.
-/

universe w v u

namespace QOU.ColourCondensation

open CategoryTheory MonoidalCategory BraidedCategory
open _root_.MathlibExt.MugerCentre

/-! ## §1 An object isomorphic to the unit lies in the Müger centre -/

section General

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- Transparency is invariant under isomorphism in the first variable. -/
theorem transparent_of_iso {L L' : C} (e : L ≅ L') (Y : C) (h : Transparent L' Y) :
    Transparent L Y := by
  unfold Transparent doubleBraiding at h ⊢
  have h1 : (β_ L Y).hom ≫ (β_ Y L).hom ≫ (e.hom ▷ Y) = e.hom ▷ Y := by
    rw [← braiding_naturality_right, ← braiding_naturality_left_assoc, h, Category.comp_id]
  calc (β_ L Y).hom ≫ (β_ Y L).hom
      = ((β_ L Y).hom ≫ (β_ Y L).hom ≫ (e.hom ▷ Y)) ≫ (e.inv ▷ Y) := by
        simp [← comp_whiskerRight]
    _ = 𝟙 _ := by rw [h1]; simp [← comp_whiskerRight]

/-- **An object isomorphic to `𝟙` is transparent to every object.** -/
theorem inMugerCentre_of_iso_unit {L : C} (e : L ≅ 𝟙_ C) : InMugerCentre L :=
  fun Y => transparent_of_iso e Y (transparent_unit_left Y)

end General

attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst
  QuantumUniverse.preInst QuantumUniverse.linInst
  QuantumUniverse.braidedInst QuantumUniverse.balancedInst

/-- **In a flavoured quantum observable universe the colour determinant is in the Müger centre.** -/
theorem exteriorCube_inMugerCentre {R : Type*} [CommRing R]
    (F : FlavouredQuantumObservableUniverse.{u, v} R) :
    InMugerCentre (C := F.C) F.exteriorCube :=
  inMugerCentre_of_iso_unit F.flavourVolumeIso

/-! ## §2 The colour triple shifted by a vector of the plane of `V` -/

section Shift

open QOU.QFaithfulWitness QOU.QFaithfulWitness.CartanCat QOU.FreeFin QOU.FlavouredWitness
open scoped TensorProduct

variable {R : Type w} [CommRing R]

/-- The shift `(a, b)`, a vector of the Lorentzian plane that carries `V`. -/
def sh (a b : ℤ) : Wt := ((a, b), (0, 0))

/-- Shifted colour weights `wᵢ + λ`. -/
def wtS (a b : ℤ) : Fin 3 → Wt := fun i => wtW i + sh a b

/-- Weights of the two-strand antisymmetric channel, `-wᵢ + 2λ`. -/
def wtS2 (a b : ℤ) : Fin 3 → Wt := fun i => -wtW i + (sh a b + sh a b)

/-- The determinant weight `3λ`. -/
def wtL (a b : ℤ) : Fin 1 → Wt := fun _ => sh a b + sh a b + sh a b

/-- The shifted colour fundamental `W_λ`. -/
abbrev objS (u : Rˣ) (a b : ℤ) : CartanCat R u := mkBasisObj (R := R) u (wtS a b)

/-- Its two-strand antisymmetric channel. -/
abbrev objS2 (u : Rˣ) (a b : ℤ) : CartanCat R u := mkBasisObj (R := R) u (wtS2 a b)

/-- Its determinant line `L_λ`. -/
abbrev objL (u : Rˣ) (a b : ℤ) : CartanCat R u := mkBasisObj (R := R) u (wtL a b)

lemma form_sh (a b c d : ℤ) : lorentzForm (sh a b) (sh c d) = a * c - b * d := by
  simp [sh, lorentzForm]

lemma form_sh_wtW (a b : ℤ) (i : Fin 3) : lorentzForm (sh a b) (wtW i) = 0 := by
  fin_cases i <;> simp [sh, wtW, lorentzForm]

lemma form_wtW_sh (a b : ℤ) (i : Fin 3) : lorentzForm (wtW i) (sh a b) = 0 := by
  fin_cases i <;> simp [sh, wtW, lorentzForm]

/-- The shift adds the constant `λ·λ` to every pairing of colour weights. -/
lemma form_wtS (a b : ℤ) (i j : Fin 3) :
    lorentzForm (wtS a b i) (wtS a b j) = (if i = j then 2 else -1) + (a * a - b * b) := by
  simp only [wtS, lorentzForm_add_left, lorentzForm_add_right, form_sh, form_sh_wtW, form_wtW_sh,
    lf_wtW]
  ring

lemma form_wtL_wtS (a b : ℤ) (k : Fin 1) (i : Fin 3) :
    lorentzForm (wtL a b k) (wtS a b i) = 3 * (a * a - b * b) := by
  simp only [wtS, wtL, lorentzForm_add_left, lorentzForm_add_right, form_sh, form_sh_wtW]
  ring

lemma form_comm (x y : Wt) : lorentzForm x y = lorentzForm y x := by
  simp only [lorentzForm]; ring

lemma sum_wtW : ∀ i j k : Fin 3, i ≠ j → i ≠ k → j ≠ k → wtW i + wtW j = -wtW k := by
  intro i j k h1 h2 h3
  fin_cases i <;> fin_cases j <;> fin_cases k <;> first | contradiction | rfl

lemma crossL_eb_ne {i j k : Fin 3} (h : ¬(i ≠ j ∧ i ≠ k ∧ j ≠ k)) :
    crossL ((eb i : Fin 3 → R) ⊗ₜ[R] eb j) k = 0 := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> first | (exact absurd (by decide) h) | simp [eb]

/-- The cross product `W_λ ⊗ W_λ ⟶ Λ²W_λ`. -/
noncomputable def crossS (u : Rˣ) (a b : ℤ) : (objS (R := R) u a b ⊗ objS u a b) ⟶ objS2 u a b :=
  mkHomTensorTo u (wtS a b) (wtS a b) (objS2 u a b) crossL (by
    intro i j
    change basisProjL (wtS2 a b) (wtS a b i + wtS a b j) (crossL (eb i ⊗ₜ[R] eb j)) =
      crossL (eb i ⊗ₜ[R] eb j)
    ext k
    rw [QFaithfulWitness.basisProjL_apply]
    by_cases h : i ≠ j ∧ i ≠ k ∧ j ≠ k
    · rw [if_pos]
      simp only [wtS, wtS2, ← sum_wtW i j k h.1 h.2.1 h.2.2]
      abel
    · rw [crossL_eb_ne h, ite_self])

/-- The evaluation, with values in the determinant line. -/
noncomputable def evL1 : (Fin 3 → R) ⊗[R] (Fin 3 → R) →ₗ[R] (Fin 1 → R) :=
  LinearMap.pi fun _ => evL

lemma evL1_apply (t : (Fin 3 → R) ⊗[R] (Fin 3 → R)) (k : Fin 1) : evL1 t k = evL t := rfl

lemma evL_eb (i j : Fin 3) : evL ((eb i : Fin 3 → R) ⊗ₜ[R] eb j) = if i = j then 1 else 0 := by
  fin_cases i <;> fin_cases j <;> simp [eb]

/-- The evaluation `Λ²W_λ ⊗ W_λ ⟶ L_λ`. -/
noncomputable def evS (u : Rˣ) (a b : ℤ) : (objS2 (R := R) u a b ⊗ objS u a b) ⟶ objL u a b :=
  mkHomTensorTo u (wtS2 a b) (wtS a b) (objL u a b) evL1 (by
    intro i j
    change basisProjL (wtL a b) (wtS2 a b i + wtS a b j) (evL1 (eb i ⊗ₜ[R] eb j)) =
      evL1 (eb i ⊗ₜ[R] eb j)
    ext k
    rw [QFaithfulWitness.basisProjL_apply, evL1_apply, evL_eb]
    by_cases h : i = j
    · subst h
      rw [if_pos]
      simp only [wtS, wtS2, wtL]
      abel
    · rw [if_neg h, ite_self])

/-- The antisymmetrisation `π₃ : (W_λ ⊗ W_λ) ⊗ W_λ ⟶ L_λ`. -/
noncomputable def piS (u : Rˣ) (a b : ℤ) :
    ((objS (R := R) u a b ⊗ objS u a b) ⊗ objS u a b) ⟶ objL u a b :=
  crossS u a b ▷ objS u a b ≫ evS u a b

lemma piS_apply (u : Rˣ) (a b : ℤ) (x y z : Fin 3 → R) :
    (piS (R := R) u a b).hom.hom ((x ⊗ₜ[R] y) ⊗ₜ[R] z) = evL1 (crossL (x ⊗ₜ[R] y) ⊗ₜ[R] z) := by
  have h : (piS (R := R) u a b).hom = fh (X := ((objS (R := R) u a b ⊗ objS u a b) ⊗ objS u a b).V)
      (Y := (objL (R := R) u a b).V) (evL1 ∘ₗ crossL.rTensor (Fin 3 → R)) := by
    simp only [piS, CartanCat.comp_hom, CartanCat.whiskerRight_hom, crossS, evS, mkHomTensorTo]
    rfl
  rw [h]; rfl

/-- **The volume tensor does not see the shift**: `π₃` on `W_λ` and on `W` have the same coefficient
on every basis triple. -/
lemma piS_eb (u : Rˣ) (a b : ℤ) (i j k : Fin 3) :
    (piS (R := R) u a b).hom.hom ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) =
      (fun _ => eps i j k : Fin 1 → R) := piS_apply u a b _ _ _

lemma piS_epi (u : Rˣ) (a b : ℤ) : Epi (piS (R := R) u a b) where
  left_cancellation {Z} g h hgh := by
    apply CartanCat.Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext; apply LinearMap.ext; intro r
    have hr : (piS (R := R) u a b).hom.hom
        ((((show Fin 1 → R from r) 0 • eb 0 : Fin 3 → R) ⊗ₜ[R] eb 1) ⊗ₜ[R] eb 2) = r := by
      rw [piS_apply]
      ext k
      rw [evL1_apply, Subsingleton.elim k 0]
      simp [eb]
    rw [← hr]
    exact congrArg (fun φ : ((objS u a b ⊗ objS u a b) ⊗ objS u a b) ⟶ Z => φ.hom.hom _) hgh

/-- `θ = q^{2 + λ·λ}` on `W_λ`. -/
lemma twist_objS (u : Rˣ) (a b : ℤ) :
    MathlibExt.BalancedCategory.twist (objS (R := R) u a b) =
      (((u ^ (2 + (a * a - b * b)) : Rˣ) : R)) • 𝟙 (objS u a b) := by
  apply CartanCat.Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext
  apply LinearMap.ext; intro x
  rw [pi_eq_sum_eb x]
  simp only [map_sum, map_smul, CartanCat.smul_hom, CartanCat.id_hom, ff_hom_smul,
    ff_hom_id, ff_smul_apply, ff_id_apply, LinearMap.smul_apply, LinearMap.id_apply]
  apply Finset.sum_congr rfl; intro i _
  congr 1
  rw [twist_eb, quadForm, form_wtS, if_pos rfl]

lemma braidS_whiskerRight_apply (u : Rˣ) (a b : ℤ) (i j k : Fin 3) :
    ((β_ (objS (R := R) u a b) (objS u a b)).hom ▷ objS u a b).hom.hom
        ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) =
      (((u ^ lorentzForm (wtS a b i) (wtS a b j) : Rˣ) : R)) • ((eb j ⊗ₜ[R] eb i) ⊗ₜ[R] eb k) := by
  rw [CartanCat.whiskerRight_hom, CartanCat.braiding_hom_hom]
  change ((braidRaw u (objS u a b) (objS u a b)).hom.hom.rTensor (Fin 3 → R))
    ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) = _
  rw [LinearMap.rTensor_tmul, braidRaw_eb_tmul]
  exact (TensorProduct.smul_tmul' _ _ _).symm

/-- The crossing scalar on the determinant of `W_λ`. -/
def cS (u : Rˣ) (a b : ℤ) : R := -((u ^ (-1 + (a * a - b * b)) : Rˣ) : R)

/-- First crossing: `π₃` is antisymmetric with scalar `cS`. -/
lemma piS_antisym₁ (u : Rˣ) (a b : ℤ) :
    (β_ (objS (R := R) u a b) (objS u a b)).hom ▷ objS u a b ≫ piS u a b = cS u a b • piS u a b := by
  apply CartanCat.Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext
  apply eq_of_eb_tmul3; intro i j k
  simp only [CartanCat.comp_hom, CartanCat.smul_hom, ff_hom_comp, ff_hom_smul, ff_comp_apply, ff_smul_apply,
    LinearMap.comp_apply, LinearMap.smul_apply]
  erw [braidS_whiskerRight_apply, map_smul, piS_eb, piS_eb]
  funext l
  change (((u ^ lorentzForm (wtS a b i) (wtS a b j) : Rˣ) : R)) * eps (R := R) j i k =
    cS u a b * eps (R := R) i j k
  rw [form_wtS, cS]
  split_ifs with h
  · subst h; simp [eps_diag]
  · rw [eps_swap]; ring

lemma braidS2_apply (u : Rˣ) (a b : ℤ) (i j k : Fin 3) :
    ((α_ (objS (R := R) u a b) (objS u a b) (objS u a b)).hom ≫
        objS u a b ◁ (β_ (objS u a b) (objS u a b)).hom ≫
        (α_ (objS u a b) (objS u a b) (objS u a b)).inv).hom.hom ((eb i ⊗ₜ[R] eb j) ⊗ₜ[R] eb k) =
      (((u ^ lorentzForm (wtS a b j) (wtS a b k) : Rˣ) : R)) • ((eb i ⊗ₜ[R] eb k) ⊗ₜ[R] eb j) := by
  simp only [CartanCat.comp_hom, CartanCat.associator_hom_hom, CartanCat.associator_inv_hom,
    CartanCat.whiskerLeft_hom, CartanCat.braiding_hom_hom, ff_hom_comp, ff_comp_apply, LinearMap.comp_apply]
  rw [assoc_hom_eq, assoc_inv_eq]
  change (TensorProduct.assoc R (Fin 3 → R) (Fin 3 → R) (Fin 3 → R)).symm
      (((braidRaw u (objS u a b) (objS u a b)).hom.hom.lTensor (Fin 3 → R))
        (eb i ⊗ₜ[R] (eb j ⊗ₜ[R] eb k))) = _
  rw [LinearMap.lTensor_tmul, braidRaw_eb_tmul, TensorProduct.tmul_smul, LinearEquiv.map_smul]
  rfl

/-- Second crossing: the same scalar. -/
lemma piS_antisym₂ (u : Rˣ) (a b : ℤ) :
    (α_ (objS (R := R) u a b) (objS u a b) (objS u a b)).hom ≫
      objS u a b ◁ (β_ (objS u a b) (objS u a b)).hom ≫
      (α_ (objS u a b) (objS u a b) (objS u a b)).inv ≫ piS u a b = cS u a b • piS u a b := by
  apply CartanCat.Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext
  apply eq_of_eb_tmul3; intro i j k
  have h := braidS2_apply (R := R) u a b i j k
  simp only [← Category.assoc]
  simp only [CartanCat.comp_hom, CartanCat.smul_hom, ff_hom_comp, ff_hom_smul, ff_comp_apply, ff_smul_apply,
    LinearMap.comp_apply, LinearMap.smul_apply] at h ⊢
  erw [h, map_smul, piS_eb, piS_eb]
  funext l
  change (((u ^ lorentzForm (wtS a b j) (wtS a b k) : Rˣ) : R)) * eps (R := R) i k j =
    cS u a b * eps (R := R) i j k
  rw [form_wtS, cS]
  split_ifs with hjk
  · subst hjk; rw [eps_rot, eps_diag]; ring
  · rw [eps_swap23]; ring

lemma wtS_add_ne_zero (a b : ℤ) (i j : Fin 3) : wtS a b i + wtS a b j ≠ 0 := by
  intro h
  have h2 : (wtS a b i + wtS a b j).2 = (0 : ℤ × ℤ) := congrArg Prod.snd h
  revert h2
  fin_cases i <;> fin_cases j <;> simp [wtS, wtW, sh]

/-- `Hom(𝟙, W_λ ⊗ W_λ) = 0`: `W_λ` is not self-dual. -/
lemma unit_to_SS_subsingleton (u : Rˣ) (a b : ℤ) :
    Subsingleton (𝟙_ (CartanCat R u) ⟶ (objS (R := R) u a b ⊗ objS u a b)) := by
  have h0 : ((objS (R := R) u a b ⊗ objS u a b).wtProj 0).hom.hom = 0 := by
    apply eq_of_eb_tmul; intro i j
    erw [tensorProj_eb_tmul, if_neg (wtS_add_ne_zero a b i j)]
    rfl
  have hz : ∀ f : 𝟙_ (CartanCat R u) ⟶ (objS (R := R) u a b ⊗ objS u a b), f.hom = 0 := by
    intro f
    have h := f.comm 0
    rw [CartanCat.tensorUnit_wtProj, if_pos rfl, Category.id_comp] at h
    apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext
    rw [h, ff_hom_comp, h0, LinearMap.zero_comp]
    rfl
  exact ⟨fun f g => CartanCat.Hom.ext (by rw [hz f, hz g])⟩

/-! ## §3 When is the determinant the unit, and when is it transparent? -/

/-- The monodromy of the determinant line with a weight object acts on `e₀ ⊗ e_j` by
`q^{2 (3λ · w_j)}`. -/
lemma mono_eb (u : Rˣ) (a b : ℤ) {κ : Type} [Fintype κ] [DecidableEq κ] (wt : κ → Wt) (j : κ) :
    (doubleBraiding (objL (R := R) u a b) (mkBasisObj u wt)).hom.hom (eb 0 ⊗ₜ[R] eb j) =
      ((u ^ (2 * lorentzForm (wtL a b 0) (wt j)) : Rˣ) : R) • (eb 0 ⊗ₜ[R] eb j) := by
  simp only [doubleBraiding, CartanCat.comp_hom, CartanCat.braiding_hom_hom, ff_hom_comp,
    ff_comp_apply, LinearMap.comp_apply]
  erw [braidRaw_eb_tmul, map_smul, braidRaw_eb_tmul, smul_smul]
  rw [form_comm (wt j), ← Units.val_mul, ← zpow_add, two_mul]

/-- The determinant line is transparent to a weight object exactly when `q` kills every pairing. -/
theorem transparent_objL_iff (u : Rˣ) (a b : ℤ) {κ : Type} [Fintype κ] [DecidableEq κ]
    (wt : κ → Wt) :
    Transparent (objL (R := R) u a b) (mkBasisObj u wt) ↔
      ∀ j, (u : Rˣ) ^ (2 * lorentzForm (wtL a b 0) (wt j)) = 1 := by
  constructor
  · intro h j
    have h1 := congrArg (fun φ : (objL (R := R) u a b ⊗ mkBasisObj u wt) ⟶ _ =>
      (LinearMap.mul' R R ∘ₗ TensorProduct.map (LinearMap.proj (0 : Fin 1)) (LinearMap.proj j))
        (φ.hom.hom (eb 0 ⊗ₜ[R] eb j))) h
    simp only at h1
    erw [mono_eb, map_smul] at h1
    apply Units.ext
    simpa [eb] using h1
  · intro h
    apply CartanCat.Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext
    apply eq_of_eb_tmul; intro i j
    rw [Subsingleton.elim i 0]
    erw [mono_eb, h j]
    rw [Units.val_one, one_smul]
    rfl

/-- The determinant line is the unit exactly for the zero shift. -/
theorem objL_iso_unit_iff [Nontrivial R] (u : Rˣ) (a b : ℤ) :
    Nonempty (objL (R := R) u a b ≅ 𝟙_ (CartanCat R u)) ↔ a = 0 ∧ b = 0 := by
  constructor
  · rintro ⟨e⟩
    by_contra hne
    have hw : wtL a b 0 ≠ 0 := by
      intro h
      apply hne
      simp only [wtL, sh, Prod.mk_add_mk, Prod.mk_eq_zero, add_zero] at h
      constructor <;> omega
    have h := e.hom.comm (wtL a b 0)
    rw [CartanCat.tensorUnit_wtProj, if_neg hw, Limits.comp_zero] at h
    have h2 : (objL (R := R) u a b).wtProj (wtL a b 0) = 0 := by
      have h3 := congrArg (fun φ => φ ≫ e.inv.hom) h
      simpa [← CartanCat.comp_hom] using h3
    have h4 := congrArg (fun φ : (objL (R := R) u a b).V ⟶ (objL (R := R) u a b).V =>
      (φ.hom (eb 0 : Fin 1 → R) : Fin 1 → R) 0) h2
    change basisProjL (wtL a b) (wtL a b 0) (eb 0 : Fin 1 → R) 0 = 0 at h4
    rw [QFaithfulWitness.basisProjL_apply, if_pos rfl] at h4
    simp [eb] at h4
  · rintro ⟨rfl, rfl⟩
    refine ⟨⟨mkHomBasisTo u _ _ (LinearMap.proj 0) ?_, mkHomUnitTo u _
      (LinearMap.pi fun _ => LinearMap.id) ?_, ?_, ?_⟩⟩
    · intro i
      rw [CartanCat.tensorUnit_wtProj, if_pos (by simp [wtL, sh])]
      rfl
    · change basisProjL (wtL 0 0) 0 (fun _ => (1 : R)) = fun _ => 1
      ext k
      rw [QFaithfulWitness.basisProjL_apply, if_pos (by simp [wtL, sh])]
    · apply CartanCat.Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext; apply LinearMap.ext
      intro (x : Fin 1 → R)
      change (fun _ => x 0) = x
      ext k; rw [Subsingleton.elim k 0]
    · apply CartanCat.Hom.ext; apply ObjectProperty.hom_ext; apply ModuleCat.hom_ext; apply LinearMap.ext
      intro x; rfl

lemma zpow_eq_one_imp (u : Rˣ) (hu : ∀ k : ℕ, 1 ≤ k → (u : R) ^ k ≠ 1) {n : ℤ}
    (h : u ^ n = 1) : n = 0 := by
  by_contra hn
  refine hu n.natAbs (Int.natAbs_pos.2 hn) ?_
  have h2 : u ^ (n.natAbs : ℤ) = 1 := by
    rcases Int.natAbs_eq n with h1 | h1
    · rwa [← h1]
    · rw [h1, zpow_neg, inv_eq_one] at h; exact h
  rw [zpow_natCast] at h2
  rw [← Units.val_pow_eq_pow_val, h2, Units.val_one]

/-- **Condensed = transparent to the two generators.** For `q` with no power equal to `1` and any
shift `(a, b)`: the determinant of `W_λ` is the unit, iff it lies in the Müger centre, iff it is
transparent to `V` and to `W_λ`, iff the shift vanishes. -/
theorem condensed_iff [Nontrivial R] (u : Rˣ) (hu : ∀ k : ℕ, 1 ≤ k → (u : R) ^ k ≠ 1) (a b : ℤ) :
    List.TFAE [Nonempty (objL (R := R) u a b ≅ 𝟙_ (CartanCat R u)),
      InMugerCentre (objL (R := R) u a b),
      Transparent (objL (R := R) u a b) (objVf u) ∧ Transparent (objL (R := R) u a b) (objS u a b),
      a = 0 ∧ b = 0] := by
  tfae_have 1 → 2 := fun ⟨e⟩ => inMugerCentre_of_iso_unit e
  tfae_have 2 → 3 := fun h => ⟨h _, h _⟩
  tfae_have 3 → 4 := by
    rintro ⟨hV, hW⟩
    have h1 := zpow_eq_one_imp u hu ((transparent_objL_iff u a b wtV).1 hV 0)
    have h2 := zpow_eq_one_imp u hu ((transparent_objL_iff u a b (wtS a b)).1 hW 0)
    rw [form_wtL_wtS] at h2
    have ha : a = 0 := by
      simp [wtL, sh, wtV, lorentzForm] at h1
      omega
    subst ha
    refine ⟨rfl, ?_⟩
    have : b * b = 0 := by linarith
    exact mul_self_eq_zero.1 this
  tfae_have 4 → 1 := (objL_iso_unit_iff u a b).2
  tfae_finish

/-- **The other colour clauses do not force `Λ³W ≅ 𝟙`.** For every `n ≠ 0` the null shift `(n, n)`
gives an object `W_n` and an epimorphism `π₃ : W_n^{⊗3} ↠ L` with the twist `q²` and the crossing
scalar `-q⁻¹` of the flavoured model, with `Hom(𝟙, W_n ⊗ W_n) = 0` and with `L` transparent to
`W_n`; yet `L ≇ 𝟙`, and `V` detects `L`. -/
theorem not_forced [Nontrivial R] (u : Rˣ) (hu : ∀ k : ℕ, 1 ≤ k → (u : R) ^ k ≠ 1)
    (n : ℤ) (hn : n ≠ 0) :
    Epi (piS (R := R) u n n) ∧
    MathlibExt.BalancedCategory.twist (objS (R := R) u n n) =
      ((u ^ (2 : ℤ) : Rˣ) : R) • 𝟙 (objS u n n) ∧
    (β_ (objS (R := R) u n n) (objS u n n)).hom ▷ objS u n n ≫ piS u n n =
      (-(↑u⁻¹ : R)) • piS u n n ∧
    (α_ (objS (R := R) u n n) (objS u n n) (objS u n n)).hom ≫
      objS u n n ◁ (β_ (objS u n n) (objS u n n)).hom ≫
      (α_ (objS u n n) (objS u n n) (objS u n n)).inv ≫ piS u n n = (-(↑u⁻¹ : R)) • piS u n n ∧
    Subsingleton (𝟙_ (CartanCat R u) ⟶ (objS (R := R) u n n ⊗ objS u n n)) ∧
    Transparent (objL (R := R) u n n) (objS u n n) ∧
    IsEmpty (objL (R := R) u n n ≅ 𝟙_ (CartanCat R u)) ∧
    ¬ Transparent (objL (R := R) u n n) (objVf u) := by
  have hc : cS (R := R) u n n = -(↑u⁻¹ : R) := by simp [cS]
  have hW : Transparent (objL (R := R) u n n) (objS u n n) := by
    rw [transparent_objL_iff]; intro j; rw [form_wtL_wtS]; simp
  refine ⟨piS_epi u n n, ?_, ?_, ?_, unit_to_SS_subsingleton u n n, hW, ?_, ?_⟩
  · rw [twist_objS]; simp
  · rw [piS_antisym₁, hc]
  · rw [piS_antisym₂, hc]
  · rw [← not_nonempty_iff, objL_iso_unit_iff]
    exact fun h => hn h.1
  · intro hV
    have e : (Transparent (objL (R := R) u n n) (objVf u) ∧
        Transparent (objL (R := R) u n n) (objS u n n)) ↔ (n = 0 ∧ n = 0) :=
      (condensed_iff (R := R) u hu n n).out 3 4
    have h := e.1 (And.intro hV hW)
    exact hn h.1

/-! ## §4 Triality -/

/-- **Triality of a weight**: the sum of the two colour coordinates mod `3`. -/
def triality : Wt →+ ZMod 3 where
  toFun x := ((x.2.1 + x.2.2 : ℤ) : ZMod 3)
  map_zero' := by simp
  map_add' x y := by simp; ring

/-- Every colour weight has triality `1`, with or without a shift. -/
theorem triality_wtS (a b : ℤ) (i : Fin 3) : triality (wtS a b i) = 1 := by
  fin_cases i <;> (simp [triality, wtS, wtW, sh]; try decide)

theorem triality_wtW (i : Fin 3) : triality (wtW i) = 1 := by
  fin_cases i <;> (simp [triality, wtW]; try decide)

/-- `V` has triality `0`. -/
theorem triality_wtV (i : Fin 2) : triality (wtV i) = 0 := by
  fin_cases i <;> simp [triality, wtV]

/-- The determinant has triality `0`. -/
theorem triality_wtL (a b : ℤ) (k : Fin 1) : triality (wtL a b k) = 0 := by
  simp [triality, wtL, sh]

end Shift

end QOU.ColourCondensation
