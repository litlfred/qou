import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Endomorphism
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic
import HeckeTemperleyLieb.BraidGroup

set_option autoImplicit false

/-!
# QOU.Braiding.braid_action_tensor — Braid action on tensor products

For a braided monoidal category C with braiding c_{X,Y},
there is a group homomorphism ρ_n : B_n → Aut_C(V^⊗n) given by
  ρ_n(σ_i) = id^⊗(i-1) ⊗ c_{V,V} ⊗ id^⊗(n-i-1)

The braid relation is equivalent to the Yang–Baxter equation.

## Main declarations

- `yang_baxter_braiding`: σ₁σ₂σ₁ = σ₂σ₁σ₂ on `(V ⊗ V) ⊗ V`, from the hexagon axiom and naturality.
- `tensorPow V n`: `V^{⊗ n}`, nested to the left; `gen V n i`: the braiding `c_{V,V}` on
  factors `i, i+1` (counted from `0`), built by right whiskering, identity out of range.
- `far_comm`: `ρ(σ_i) ρ(σ_j) = ρ(σ_j) ρ(σ_i)` for `i + 2 ≤ j`, every `n`.
- `braid_rel`: `ρ(σ_i) ρ(σ_{i+1}) ρ(σ_i) = ρ(σ_{i+1}) ρ(σ_i) ρ(σ_{i+1})` for every `n`, `i + 3 ≤ n`.
- `braid_action_tensor V m : BraidGroup m →* Aut (V^{⊗(m+1)})`: the homomorphism out of the
  Artin presentation of the braid group on `m + 1` strands (corpus
  `QOU.MathlibExt.Braid.BraidGroup`), with `braid_action_tensor_σ` on generators.

No ring enters: the statement is over any braided monoidal category. No `sorry`, no custom axiom.

LaTeX label: `prop:braid-action-tensor`

## References

- [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
- [leitner2026] §4-path-integrals-and-braiding/braid-action-tensor
-/

open CategoryTheory MonoidalCategory BraidedCategory

namespace QOU.Braiding

universe u v

/-! ## Braid Representation Structure -/

/-- **Braid representation on V^⊗n** in a braided monoidal category.

    Each Artin generator σ_i acts by applying the braiding c_{V,V}
    at positions i, i+1 and identity elsewhere. -/
-- Ref: [kassel1995], [leitner2026] §4
structure BraidActionTensor (C : Type u) [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] where
  /-- The object V to be tensored. -/
  V : C
  /-- Number of strands n ≥ 2. -/
  numStrands : ℕ
  strands_ge_two : 2 ≤ numStrands
  /-- The braiding c_{V,V} : V ⊗ V → V ⊗ V. -/
  braiding : (V ⊗ V) ⟶ (V ⊗ V) := (β_ V V).hom

/-! ## Braiding Isomorphism Properties -/

/-- The braiding is an isomorphism (invertible). -/
-- Ref: [kassel1995] Chapter XIII
theorem braiding_is_iso {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] (V : C) :
    (β_ V V).hom ≫ (β_ V V).inv = 𝟙 (V ⊗ V) :=
  Iso.hom_inv_id (β_ V V)

/-- The inverse braiding composes correctly. -/
-- Ref: [kassel1995] Chapter XIII
theorem braiding_inv_hom {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] (V : C) :
    (β_ V V).inv ≫ (β_ V V).hom = 𝟙 (V ⊗ V) :=
  Iso.inv_hom_id (β_ V V)

/-! ## Braid Generators on V⊗V⊗V -/

/-- σ₁ acting on (V ⊗ V) ⊗ V: applies the braiding to the first
    two tensor factors. This is ρ₃(σ₁) = c_{V,V} ⊗ id_V. -/
def sigma1 {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] (V : C) :
    (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V :=
  (β_ V V).hom ▷ V

/-- σ₂ acting on (V ⊗ V) ⊗ V: applies the braiding to the last
    two tensor factors, transported through the associator.
    This is ρ₃(σ₂) = id_V ⊗ c_{V,V} (in strict form). -/
def sigma2 {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] (V : C) :
    (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V :=
  (α_ V V V).hom ≫ (V ◁ (β_ V V).hom) ≫ (α_ V V V).inv

/-- σ₁ is an isomorphism: σ₁ ≫ σ₁⁻¹ = id. -/
theorem sigma1_is_iso {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] (V : C) :
    sigma1 V ≫ ((β_ V V).inv ▷ V) = 𝟙 ((V ⊗ V) ⊗ V) := by
  simp [sigma1, ← MonoidalCategory.comp_whiskerRight, Iso.hom_inv_id]

/-- σ₂ is an isomorphism: σ₂ ≫ σ₂⁻¹ = id. -/
theorem sigma2_is_iso {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] (V : C) :
    sigma2 V ≫ ((α_ V V V).hom ≫ (V ◁ (β_ V V).inv) ≫ (α_ V V V).inv)
    = 𝟙 ((V ⊗ V) ⊗ V) := by
  simp only [sigma2, Category.assoc]
  -- After simp: α ≫ (V◁β) ≫ α⁻¹ ≫ α ≫ (V◁β⁻¹) ≫ α⁻¹ = id
  -- Cancel α⁻¹ ≫ α = id in the middle:
  rw [Iso.inv_hom_id_assoc]
  -- Now: α ≫ (V◁β) ≫ (V◁β⁻¹) ≫ α⁻¹ = id.
  -- `rw [← whiskerLeft_comp]` does NOT apply here: `≫` is right-associated,
  -- so the two whiskers are `V◁β ≫ (V◁β⁻¹ ≫ α⁻¹)` and the pattern
  -- `?W ◁ ?f ≫ ?W ◁ ?g` is not a syntactic subterm.  `slice_lhs` re-brackets
  -- the named segment first, which is what it exists for (AGENTS.md §5).
  slice_lhs 2 3 => rw [← MonoidalCategory.whiskerLeft_comp, Iso.hom_inv_id,
                       MonoidalCategory.whiskerLeft_id]
  -- Now: α ≫ α⁻¹ = id
  simp

/-! ## Yang–Baxter Equation (Braid Relation) -/

/-- **Lemma (hexagon reduction).**
    σ₁ ≫ σ₂ = α ≫ β_{V,V⊗V}.

    Proof: from hexagon_forward, (β▷V) ≫ α ≫ (V◁β) = α ≫ β_{V,V⊗V} ≫ α.
    Post-composing with α⁻¹ and using α ≫ α⁻¹ = id gives the result. -/
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2, Ch. XIII
private theorem sigma12_eq_alpha_braiding {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] (V : C) :
    sigma1 V ≫ sigma2 V = (α_ V V V).hom ≫ (β_ V (V ⊗ V)).hom := by
  simp only [sigma1, sigma2]
  -- Goal: (β_ V V).hom ▷ V ≫ (α_ V V V).hom ≫ V ◁ (β_ V V).hom ≫ (α_ V V V).inv
  --     = (α_ V V V).hom ≫ (β_ V (V ⊗ V)).hom
  -- Uses BraidedCategory.hexagon_forward V V V (with X=Y=Z=V):
  --   (α_ V V V).hom ≫ (β_ V (V ⊗ V)).hom ≫ (α_ V V V).hom
  --   = ((β_ V V).hom ▷ V) ≫ (α_ V V V).hom ≫ (V ◁ (β_ V V).hom)
  -- Post-compose both sides with (α_ V V V).inv and cancel α.hom ≫ α.inv = id.
  -- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
  -- Mathlib lemma: BraidedCategory.hexagon_forward
  have hex := BraidedCategory.hexagon_forward (C := C) V V V
  -- hex : (α_ V V V).hom ≫ (β_ V (V ⊗ V)).hom ≫ (α_ V V V).hom
  --     = (β_ V V).hom ▷ V ≫ (α_ V V V).hom ≫ V ◁ (β_ V V).hom
  -- From hex.symm: LHS first 3 terms = RHS with extra α at end
  -- We need: LHS_3_terms ≫ α⁻¹ = α ≫ β_{V,V⊗V}
  -- Same bracketing point as in `sigma2_is_iso`: `hex`'s right-hand side is
  -- the FIRST THREE factors of the goal's left-hand side, but the goal is
  -- `X ≫ (Y ≫ (Z ≫ α⁻¹))`, so `rw [← hex]` finds no `X ≫ (Y ≫ Z)` to match.
  slice_lhs 1 3 => rw [← hex]
  -- Goal: (α_ V V V).hom ≫ (β_ V (V ⊗ V)).hom ≫ (α_ V V V).hom ≫ (α_ V V V).inv
  --     = (α_ V V V).hom ≫ (β_ V (V ⊗ V)).hom
  simp

/-- **Lemma (braiding naturality).**
    β_{V,V⊗V} ≫ (β_{V,V} ▷ V) = (V ◁ β_{V,V}) ≫ β_{V,V⊗V}.

    This is the naturality of the braiding in the second variable,
    applied to the endomorphism β_{V,V} : V⊗V → V⊗V. -/
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2, Ch. XIII
private theorem braiding_nat_sigma {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] (V : C) :
    (β_ V (V ⊗ V)).hom ≫ ((β_ V V).hom ▷ V) =
    (V ◁ (β_ V V).hom) ≫ (β_ V (V ⊗ V)).hom := by
  -- Uses BraidedCategory.braiding_naturality_right.
  -- Naturality of β in the second variable with f = (β_ V V).hom:
  --   (V ◁ f) ≫ (β_ V (V ⊗ V)).hom = (β_ V (V ⊗ V)).hom ≫ (f ▷ V)
  -- which is exactly our goal read right-to-left.
  -- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2
  -- Mathlib lemma: BraidedCategory.braiding_naturality_right
  exact (BraidedCategory.braiding_naturality_right V ((β_ V V).hom)).symm

/-- **Lemma (σ₂–α interchange).**
    σ₂ ≫ α = α ≫ (V ◁ β_{V,V}).

    Proof: expand σ₂ = α ≫ (V◁β) ≫ α⁻¹, then
    (α ≫ (V◁β) ≫ α⁻¹) ≫ α = α ≫ (V◁β) ≫ (α⁻¹ ≫ α) = α ≫ (V◁β). -/
private theorem sigma2_alpha_interchange {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] (V : C) :
    sigma2 V ≫ (α_ V V V).hom = (α_ V V V).hom ≫ (V ◁ (β_ V V).hom) := by
  simp only [sigma2, Category.assoc]
  -- (α ≫ (V◁β) ≫ α⁻¹) ≫ α = α ≫ (V◁β) ≫ (α⁻¹ ≫ α) = α ≫ (V◁β)
  rw [Iso.inv_hom_id, Category.comp_id]

/-- **The Yang–Baxter equation / braid relation** for the categorical braiding.

    **Theorem** (Kassel, Theorem XIII.1.3).
    σ₁σ₂σ₁ = σ₂σ₁σ₂ as endomorphisms of (V ⊗ V) ⊗ V.

    This is the central result connecting B₃ to braided monoidal categories:
    it shows that ρ₃ : B₃ → Aut_C(V^⊗3) is a well-defined group homomorphism.

    **Proof** (diagram chase using three lemmas):
    1. `sigma12_eq_alpha_braiding`: σ₁ ≫ σ₂ = α ≫ β_{V,V⊗V}  (hexagon)
    2. `braiding_nat_sigma`: β_{V,V⊗V} ≫ σ₁ = (V◁β) ≫ β_{V,V⊗V}  (naturality)
    3. `sigma2_alpha_interchange`: σ₂ ≫ α = α ≫ (V◁β)  (definition) -/
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2, Theorem XIII.1.3
theorem yang_baxter_braiding {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] (V : C) :
    sigma1 V ≫ sigma2 V ≫ sigma1 V =
    sigma2 V ≫ sigma1 V ≫ sigma2 V := by
  -- Abbreviations for the three lemmas:
  have key := sigma12_eq_alpha_braiding V
  have nat := braiding_nat_sigma V
  have s2a := sigma2_alpha_interchange V
  -- Both sides are endomorphisms of (V ⊗ V) ⊗ V.
  -- Note: ≫ is right-associative, so a ≫ b ≫ c = a ≫ (b ≫ c).
  -- We prove LHS = RHS by:
  --   σ₁(σ₂σ₁) = (σ₁σ₂)σ₁ = (α·β_{V,V⊗V})σ₁ = α·(β_{V,V⊗V}·σ₁)
  --            = α·((V◁β)·β_{V,V⊗V}) = (α·(V◁β))·β_{V,V⊗V}
  --            = (σ₂·α)·β_{V,V⊗V} = σ₂·(α·β_{V,V⊗V}) = σ₂(σ₁σ₂)
  calc sigma1 V ≫ (sigma2 V ≫ sigma1 V)
      _ = (sigma1 V ≫ sigma2 V) ≫ sigma1 V := by
          rw [← Category.assoc]
      _ = ((α_ V V V).hom ≫ (β_ V (V ⊗ V)).hom) ≫ sigma1 V := by
          rw [key]
      _ = ((α_ V V V).hom ≫ (β_ V (V ⊗ V)).hom) ≫ ((β_ V V).hom ▷ V) := by
          rfl  -- sigma1 V = (β_ V V).hom ▷ V by definition
      _ = (α_ V V V).hom ≫ ((β_ V (V ⊗ V)).hom ≫ ((β_ V V).hom ▷ V)) := by
          rw [Category.assoc]
      _ = (α_ V V V).hom ≫ ((V ◁ (β_ V V).hom) ≫ (β_ V (V ⊗ V)).hom) := by
          rw [nat]
      _ = ((α_ V V V).hom ≫ (V ◁ (β_ V V).hom)) ≫ (β_ V (V ⊗ V)).hom := by
          rw [← Category.assoc]
      _ = (sigma2 V ≫ (α_ V V V).hom) ≫ (β_ V (V ⊗ V)).hom := by
          rw [← s2a]
      _ = sigma2 V ≫ ((α_ V V V).hom ≫ (β_ V (V ⊗ V)).hom) := by
          rw [Category.assoc]
      _ = sigma2 V ≫ (sigma1 V ≫ sigma2 V) := by
          rw [← key]

/-! ## Well-Definedness of the B₃ Representation -/

/-- **B₃ representation data**: the two generators σ₁, σ₂ and
    the proof that they satisfy the braid relation, constituting
    a group homomorphism ρ₃ : B₃ → Aut_C((V ⊗ V) ⊗ V). -/
structure BraidRepB3 (C : Type u) [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] where
  /-- The fundamental object. -/
  V : C
  /-- Generator σ₁ = c_{V,V} ⊗ id_V. -/
  gen1 : (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V := sigma1 V
  /-- Generator σ₂ = id_V ⊗ c_{V,V} (via associator). -/
  gen2 : (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V := sigma2 V
  /-- The braid relation holds. -/
  braid_rel : gen1 ≫ gen2 ≫ gen1 = gen2 ≫ gen1 ≫ gen2

/-- Every braided monoidal category yields a B₃ representation on V⊗³ (the case `n = 3`;
the general `n` is `braid_action_tensor` below). -/
-- Ref: [kassel1995] https://doi.org/10.1007/978-1-4612-0783-2, Cor. XIII.1.4
def braid_action_tensor_three {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [BraidedCategory C] (V : C) :
    BraidRepB3 C where
  V := V
  gen1 := sigma1 V
  gen2 := sigma2 V
  braid_rel := yang_baxter_braiding V

/-! ## The braid-group action on `V^{⊗ n}` for every `n` -/

section General

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- `V^{⊗ n}`, nested to the left. -/
def tensorPow (V : C) : ℕ → C
  | 0 => 𝟙_ C
  | n + 1 => tensorPow V n ⊗ V

/-- The braiding `c_{V,V}` on the last two factors of `(X ⊗ V) ⊗ V`. -/
def topGen (X V : C) : (X ⊗ V) ⊗ V ≅ (X ⊗ V) ⊗ V :=
  α_ X V V ≪≫ whiskerLeftIso X (β_ V V) ≪≫ (α_ X V V).symm

/-- `gen V n i`: the braiding on factors `i, i+1` (from 0) of `V^{⊗ n}`; identity out of range. -/
def gen (V : C) : (n : ℕ) → ℕ → (tensorPow V n ≅ tensorPow V n)
  | 0, _ => Iso.refl _
  | 1, _ => Iso.refl _
  | n + 2, i => if i = n then topGen (tensorPow V n) V else whiskerRightIso (gen V (n + 1) i) V

/-- The top generator of `V^{⊗(n+2)} = (V^{⊗ n} ⊗ V) ⊗ V` is `id ⊗ c_{V,V}` on the last two
factors. -/
theorem gen_top (V : C) (n : ℕ) : gen V (n + 2) n = topGen (tensorPow V n) V := by
  simp [gen] <;> rfl

/-- Every other generator of `V^{⊗(n+2)}` is the generator of `V^{⊗(n+1)}` tensored with `id_V`
on the right: `ρ(σ_i) = (id^{⊗ i} ⊗ c_{V,V} ⊗ id^{⊗(n-i-1)}) ⊗ id_V`. -/
theorem gen_of_ne (V : C) (n i : ℕ) (h : i ≠ n) :
    gen V (n + 2) i = whiskerRightIso (gen V (n + 1) i) V := by
  simp [gen, h] <;> rfl

/-- Out of range (`i + 2 > n`) the generator is the identity. -/
theorem gen_of_le (V : C) : ∀ (n i : ℕ), n ≤ i + 1 → gen V n i = Iso.refl _
  | 0, _, _ => rfl
  | 1, _, _ => rfl
  | n + 2, i, h => by
      rw [gen_of_ne V n i (by omega), gen_of_le V (n + 1) i (by omega)]
      ext
      simp only [whiskerRightIso_hom, Iso.refl_hom, id_whiskerRight]
      rfl

/-- An endomorphism of `X`, tensored with `id_{V ⊗ V}`, commutes with the braiding of the last two
factors: associator naturality and the interchange law. This is far commutation at the top. -/
theorem topGen_comm (X V : C) (h : X ⟶ X) :
    (h ▷ V) ▷ V ≫ (topGen X V).hom = (topGen X V).hom ≫ (h ▷ V) ▷ V := by
  simp only [topGen, Iso.trans_hom, whiskerLeftIso_hom, Iso.symm_hom]
  rw [associator_naturality_left_assoc, ← whisker_exchange_assoc,
    associator_inv_naturality_left]
  simp only [Category.assoc]

/-- The structural isomorphism `((X ⊗ V) ⊗ V) ⊗ V ≅ X ⊗ ((V ⊗ V) ⊗ V)` (associators only). -/
def phi (X V : C) : ((X ⊗ V) ⊗ V) ⊗ V ≅ X ⊗ ((V ⊗ V) ⊗ V) :=
  whiskerRightIso (α_ X V V) V ≪≫ α_ X (V ⊗ V) V

/-- Through `phi`, the second-to-top generator is `id_X ⊗ σ₁` (coherence). -/
theorem conj1 (X V : C) :
    (topGen X V).hom ▷ V = (phi X V).hom ≫ X ◁ sigma1 V ≫ (phi X V).inv := by
  simp only [topGen, phi, sigma1, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom,
    whiskerRightIso_hom, whiskerRightIso_inv, Iso.symm_hom]
  monoidal

/-- Through `phi`, the top generator is `id_X ⊗ σ₂` (coherence). -/
theorem conj2 (X V : C) :
    (topGen (X ⊗ V) V).hom = (phi X V).hom ≫ X ◁ sigma2 V ≫ (phi X V).inv := by
  simp only [topGen, phi, sigma2, Iso.trans_hom, Iso.trans_inv, whiskerLeftIso_hom,
    whiskerRightIso_hom, whiskerRightIso_inv, Iso.symm_hom]
  monoidal

/-- The braid relation for the two top generators: conjugate by `phi` to `id_X ⊗` the
Yang–Baxter equation on `(V ⊗ V) ⊗ V`. -/
theorem topGen_braid (X V : C) :
    (topGen X V).hom ▷ V ≫ (topGen (X ⊗ V) V).hom ≫ (topGen X V).hom ▷ V =
      (topGen (X ⊗ V) V).hom ≫ (topGen X V).hom ▷ V ≫ (topGen (X ⊗ V) V).hom := by
  rw [conj1, conj2]
  simp only [Category.assoc, Iso.inv_hom_id_assoc]
  rw [← whiskerLeft_comp_assoc, ← whiskerLeft_comp_assoc, ← whiskerLeft_comp_assoc,
    ← whiskerLeft_comp_assoc]
  simp only [Category.assoc, yang_baxter_braiding]

/-- The endomorphism `ρ_n(σ_i)` of `V^{⊗ n}`. -/
abbrev sig (V : C) (n i : ℕ) : tensorPow V n ⟶ tensorPow V n := (gen V n i).hom

/-- `gen_of_ne` on morphisms. -/
theorem sig_of_ne (V : C) (n i : ℕ) (h : i ≠ n) : sig V (n + 2) i = sig V (n + 1) i ▷ V := by
  simp [sig, gen_of_ne V n i h] <;> rfl

/-- **Far commutation** for every `n`: `ρ(σ_i) ρ(σ_j) = ρ(σ_j) ρ(σ_i)` when `i + 2 ≤ j`. -/
theorem far_comm (V : C) : ∀ (n i j : ℕ), i + 2 ≤ j →
    sig V n i ≫ sig V n j = sig V n j ≫ sig V n i
  | 0, _, _, _ => rfl
  | 1, _, _, _ => rfl
  | n + 2, i, j, hij => by
      by_cases hj : j = n
      · subst hj
        obtain ⟨m, rfl⟩ : ∃ m, j = m + 1 := ⟨j - 1, by omega⟩
        rw [sig_of_ne V (m + 1) i (by omega), sig_of_ne V m i (by omega)]
        simp only [sig, gen_top]
        exact topGen_comm _ V _
      · by_cases hi : i = n
        · subst hi
          have hj' : sig V (i + 2) j = 𝟙 _ := by
            rw [sig_of_ne V i j hj]; simp [sig, gen_of_le V (i + 1) j (by omega)]; rfl
          rw [hj']; simp
        · rw [sig_of_ne V n i hi, sig_of_ne V n j hj]
          erw [← comp_whiskerRight, far_comm V (n + 1) i j hij, comp_whiskerRight]
          rfl

/-- **Braid relation** for every `n` and every adjacent pair `i, i+1` of generators
(`i + 3 ≤ n`, i.e. `σ_{i+1}` acts on factors `i+1, i+2` of `V^{⊗ n}`). -/
theorem braid_rel (V : C) : ∀ (n i : ℕ), i + 3 ≤ n →
    sig V n i ≫ sig V n (i + 1) ≫ sig V n i = sig V n (i + 1) ≫ sig V n i ≫ sig V n (i + 1)
  | 0, _, h => by omega
  | 1, _, h => by omega
  | n + 2, i, h => by
      by_cases hi : i + 1 = n
      · subst hi
        rw [sig_of_ne V (i + 1) i (by omega)]
        simp only [sig, gen_top]
        exact topGen_braid (tensorPow V i) V
      · rw [sig_of_ne V n i (by omega), sig_of_ne V n (i + 1) hi]
        erw [← comp_whiskerRight, ← comp_whiskerRight, ← comp_whiskerRight, ← comp_whiskerRight,
          braid_rel V (n + 1) i (by omega)]

/-- `gen V (m + 1) i` as an element of the automorphism group `Aut (V^{⊗(m+1)})`. -/
def genAut (V : C) (m : ℕ) (i : Fin m) : Aut (tensorPow V (m + 1)) := Aut.of (gen V (m + 1) i)

open QOU.MathlibExt.Braid in
/-- The generators satisfy every Artin relator, so they define a homomorphism out of `B_{m+1}`. -/
theorem gen_relators (V : C) (m : ℕ) :
    ∀ r ∈ braidRelators m,
      FreeGroup.lift (genAut V m) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
    ext
    simp only [Aut.Aut_mul_def, Iso.trans_hom, genAut]
    exact (far_comm V (m + 1) i j hij).symm
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one]
    ext
    simp only [Aut.Aut_mul_def, Iso.trans_hom, genAut]
    exact braid_rel V (m + 1) i (by omega)

open QOU.MathlibExt.Braid in
/-- **The braid-group action** `ρ_{m+1} : B_{m+1} →* Aut(V^{⊗(m+1)})` for every `m`, i.e. every
`n = m + 1 ≥ 2` strands (and the trivial group for `n = 1`). -/
def braid_action_tensor (V : C) (m : ℕ) : BraidGroup m →* Aut (tensorPow V (m + 1)) :=
  PresentedGroup.toGroup (gen_relators V m)

open QOU.MathlibExt.Braid in
/-- On the Artin generator `σ_i`, `ρ` is the braiding on factors `i, i+1`. -/
theorem braid_action_tensor_σ (V : C) (m : ℕ) (i : Fin m) :
    braid_action_tensor V m (σ i) = genAut V m i :=
  PresentedGroup.toGroup.of _

open QOU.MathlibExt.Braid in
/-- **Braid-group action on tensor powers, bundled** (`prop:braid-action-tensor`). For every object
`V` of a braided monoidal category and every `m` (so `n = m + 1` strands):
1. `ρ := braid_action_tensor V m` is a group homomorphism `B_{m+1} →* Aut (V^{⊗(m+1)})` sending each
   Artin generator `σ_i` to the braiding on factors `i, i+1`, i.e. `(ρ σ_i).hom = sig V (m+1) i`;
2. it is the only homomorphism with these generator values;
3. the generator images satisfy the far-commutation and braid relations (the Artin relations);
4. on `(V ⊗ V) ⊗ V` the braid relation is the Yang–Baxter equation for `c_{V,V}`, which holds. -/
theorem braid_action_tensor_spec (V : C) (m : ℕ) :
    (∀ i : Fin m, braid_action_tensor V m (σ i) = genAut V m i ∧
        (braid_action_tensor V m (σ i)).asIso.hom = sig V (m + 1) i) ∧
    (∀ ρ : BraidGroup m →* Aut (tensorPow V (m + 1)),
        (∀ i : Fin m, ρ (σ i) = genAut V m i) → ρ = braid_action_tensor V m) ∧
    (∀ i j : ℕ, i + 2 ≤ j →
        sig V (m + 1) i ≫ sig V (m + 1) j = sig V (m + 1) j ≫ sig V (m + 1) i) ∧
    (∀ i : ℕ, i + 3 ≤ m + 1 →
        sig V (m + 1) i ≫ sig V (m + 1) (i + 1) ≫ sig V (m + 1) i =
          sig V (m + 1) (i + 1) ≫ sig V (m + 1) i ≫ sig V (m + 1) (i + 1)) ∧
    sigma1 V ≫ sigma2 V ≫ sigma1 V = sigma2 V ≫ sigma1 V ≫ sigma2 V :=
  ⟨fun i => ⟨braid_action_tensor_σ V m i, by rw [braid_action_tensor_σ]; rfl⟩,
    fun ρ h => PresentedGroup.ext fun i => by
      exact (h i).trans (braid_action_tensor_σ V m i).symm,
    far_comm V (m + 1), braid_rel V (m + 1), yang_baxter_braiding V⟩

end General

end QOU.Braiding
