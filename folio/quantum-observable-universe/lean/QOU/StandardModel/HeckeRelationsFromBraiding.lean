/-
  The `H₃(q)` relations from a braiding, and `q` in the quadratic extension of the vacuum ring.

  Owner, 2026-12-14 (issue #14247), verbatim: *"q is (point in) in quadratic extension of
  vacuum ring"*, *"I meant x² − δx+1"*.

  1. **The parameter** (`quadExt_root_*`). Let `k` be a commutative ring (the vacuum ring
     `End(𝟙)`) and `δ ∈ k` (the loop value). In `k′ = k[x]/(x² − δx + 1)` the class `q` of `x`
     is a unit with inverse `δ − q`, and `h = q − q⁻¹ = 2q − δ` satisfies `h² = δ² − 4`. So `h²`
     lies in `k`, while `q` and `h` need the extension.

  2. **The relations** (`heckeH3Rel_of_braiding`). Let `C` be an `R`-linear braided monoidal
     category (`R` any commutative ring, for instance `k′`) and `V` an object whose
     self-braiding `c = β_{V,V}` satisfies `c ∘ c = h·c + 1`, which for `h = q − q⁻¹` is
     `(c − q)(c + q⁻¹) = 0`. On `(V ⊗ V) ⊗ V` put

         a = c ▷ V,    b = α ≫ (V ◁ c) ≫ α⁻¹.

     Then `a, b` satisfy the `H₃(q)` relations (`HeckeH3Rel h a b`) in the `R`-algebra
     `End((V ⊗ V) ⊗ V)`: the two quadratic relations come from the hypothesis and the
     linearity of whiskering, and the braid relation is the Yang–Baxter equation of the
     braiding (Mathlib `yang_baxter`). So every theorem of the corpus stated for `HeckeH3Rel`
     (the photon's tangent space, the Borromean factorisation, the gauge-blind readouts) holds
     for the photon `γ_V = 1 + φ₀a + φ₁b + φ₀₁·ab⁻¹` of any such object.

  No duals, no trace and no numerical `q` are used: this is the linear braided stage.

  -- Ref: [kassel2008] C. Kassel, V. Turaev, Braid Groups, GTM 247 (2008), §§1.3, 4.1
  -- Ref: [turaev1994] V. G. Turaev, Quantum Invariants of Knots and 3-Manifolds (1994), §I.1
  -- Ref: [leitner2026] prop:hecke-relations-from-braiding, def:photon
-/
import QOU.MassTheory.BorromeanPhotonFactorisation
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.RingTheory.AdjoinRoot

set_option autoImplicit false

namespace QOU.StandardModel.HeckeRelationsFromBraiding

open CategoryTheory MonoidalCategory
open QOU.Mass.BorromeanPhotonFactorisation (HeckeH3Rel)

section QuadExt

open Polynomial

variable {k : Type*} [CommRing k] (δ : k)

/-- The quadratic extension `k′ = k[x]/(x² − δx + 1)` of the vacuum ring. -/
abbrev QuadExt := AdjoinRoot (X ^ 2 - C δ * X + 1 : k[X])

/-- The aether deformation parameter `q`: the class of `x` in `k′`. -/
noncomputable abbrev qRoot : QuadExt δ := AdjoinRoot.root _

theorem qRoot_sq : qRoot δ * qRoot δ = algebraMap k (QuadExt δ) δ * qRoot δ - 1 := by
  have h := AdjoinRoot.eval₂_root (X ^ 2 - C δ * X + 1 : k[X])
  simp only [eval₂_add, eval₂_sub, eval₂_mul, eval₂_pow, eval₂_X, eval₂_C, eval₂_one] at h
  rw [← AdjoinRoot.algebraMap_eq] at h
  linear_combination h

/-- **`q` is a unit of `k′`, with inverse `δ − q`.** -/
theorem qRoot_mul_inv : qRoot δ * (algebraMap k (QuadExt δ) δ - qRoot δ) = 1 := by
  linear_combination -(qRoot_sq δ)

/-- **`h = q − q⁻¹ = 2q − δ` and `h² = δ² − 4`:** the square of `h` lies in the vacuum ring. -/
theorem h_sq :
    (qRoot δ - (algebraMap k (QuadExt δ) δ - qRoot δ)) ^ 2
      = algebraMap k (QuadExt δ) (δ ^ 2 - 4) := by
  rw [map_sub, map_pow, map_ofNat]
  linear_combination 4 * qRoot_sq δ

end QuadExt

section Braided

variable {R : Type*} [CommRing R]
variable {C : Type*} [Category C] [Preadditive C] [Linear R C] [MonoidalCategory C]
  [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]

/-- `σ₀ = c ▷ V` on `(V ⊗ V) ⊗ V`. -/
def genA (V : C) : End ((V ⊗ V) ⊗ V) := End.of ((β_ V V).hom ▷ V)

theorem genA_asHom (V : C) : (genA V).asHom = (β_ V V).hom ▷ V := rfl

/-- `σ₁ = α ≫ (V ◁ c) ≫ α⁻¹` on `(V ⊗ V) ⊗ V`. -/
def genB (V : C) : End ((V ⊗ V) ⊗ V) := End.of ((α_ V V V).hom ≫ V ◁ (β_ V V).hom ≫ (α_ V V V).inv)

theorem genB_asHom (V : C) :
    (genB V).asHom = (α_ V V V).hom ≫ V ◁ (β_ V V).hom ≫ (α_ V V V).inv := rfl

/-- **The `H₃(q)` relations from a braiding.** If the self-braiding of `V` satisfies
`c ∘ c = h·c + 1`, then `σ₀ = c ▷ V` and `σ₁ = α ≫ (V ◁ c) ≫ α⁻¹` satisfy the `H₃(q)`
relations in `End((V ⊗ V) ⊗ V)`. -/
theorem heckeH3Rel_of_braiding (V : C) (h : R)
    (hc : (β_ V V).hom ≫ (β_ V V).hom = h • (β_ V V).hom + 𝟙 (V ⊗ V)) :
    HeckeH3Rel h (genA V) (genB V) where
  quad_a := by
    apply End.ext
    show (β_ V V).hom ▷ V ≫ (β_ V V).hom ▷ V = h • ((β_ V V).hom ▷ V) + 𝟙 _
    rw [← comp_whiskerRight, hc, MonoidalPreadditive.add_whiskerRight,
      MonoidalLinear.smul_whiskerRight, id_whiskerRight]
  quad_b := by
    apply End.ext
    show ((α_ V V V).hom ≫ V ◁ (β_ V V).hom ≫ (α_ V V V).inv) ≫
        ((α_ V V V).hom ≫ V ◁ (β_ V V).hom ≫ (α_ V V V).inv)
      = h • ((α_ V V V).hom ≫ V ◁ (β_ V V).hom ≫ (α_ V V V).inv) + 𝟙 _
    simp only [Category.assoc, Iso.inv_hom_id_assoc]
    rw [← whiskerLeft_comp_assoc, hc, MonoidalPreadditive.whiskerLeft_add,
      MonoidalLinear.whiskerLeft_smul, whiskerLeft_id, Preadditive.add_comp,
      Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.id_comp,
      Iso.hom_inv_id]
  braid := by
    apply End.ext
    show (genA V).asHom ≫ (genB V).asHom ≫ (genA V).asHom =
      (genB V).asHom ≫ (genA V).asHom ≫ (genB V).asHom
    have yb := BraidedCategory.yang_baxter V V V
    rw [genA_asHom, genB_asHom]
    rw [← cancel_epi (α_ V V V).inv, ← cancel_mono (α_ V V V).hom]
    simp only [Category.assoc, Iso.inv_hom_id, Iso.inv_hom_id_assoc, Category.comp_id] at yb ⊢
    simpa only [Category.assoc] using yb

end Braided

/-- **A Hecke self-braiding gives the relations of `H₃(q)`, with `q` in a quadratic extension.**
For a commutative ring `k`, `δ ∈ k` and `k_q = k[x]/(x² - δx + 1)`, `q = [x]`:
1. `q⁻¹ = δ - q`, and `h = q - q⁻¹ = 2q - δ` has `h² = δ² - 4 ∈ k`; the exchange `q ↔ q⁻¹` is an
   involution of the `k`-algebra `k_q`.
2. In a `k_q`-linear braided monoidal category, the condition `(c - q)(c + q⁻¹) = 0` on the
   self-braiding `c` of `V` is `c ∘ c = h c + 1`, and then `σ₀ = c ⊗ 1` and `σ₁ = 1 ⊗ c` (carried by
   the associator) satisfy both quadratic relations and the braid relation on `(V ⊗ V) ⊗ V`. -/
theorem hecke_relations_from_braiding {k : Type*} [CommRing k] (δ : k) :
    let q := qRoot δ
    let qi := algebraMap k (QuadExt δ) δ - qRoot δ
    (q * qi = 1 ∧ q - qi = 2 * q - algebraMap k (QuadExt δ) δ ∧
      (q - qi) ^ 2 = algebraMap k (QuadExt δ) (δ ^ 2 - 4) ∧
      ∃ τ : QuadExt δ →ₐ[k] QuadExt δ, τ q = qi ∧ τ qi = q ∧ ∀ x, τ (τ x) = x) ∧
    ∀ {C : Type*} [Category C] [Preadditive C] [Linear (QuadExt δ) C] [MonoidalCategory C]
      [MonoidalPreadditive C] [MonoidalLinear (QuadExt δ) C] [BraidedCategory C] (V : C),
      ((((β_ V V).hom - q • 𝟙 (V ⊗ V)) ≫ ((β_ V V).hom + qi • 𝟙 (V ⊗ V)) = 0) ↔
        (β_ V V).hom ≫ (β_ V V).hom = (q - qi) • (β_ V V).hom + 𝟙 (V ⊗ V)) ∧
      ((β_ V V).hom ≫ (β_ V V).hom = (q - qi) • (β_ V V).hom + 𝟙 (V ⊗ V) →
        genA V * genA V = (q - qi) • genA V + 1 ∧ genB V * genB V = (q - qi) • genB V + 1 ∧
        genA V * genB V * genA V = genB V * genA V * genB V) := by
  intro q qi
  have hq : q * qi = 1 := qRoot_mul_inv δ
  refine ⟨⟨hq, by simp only [qi, q]; ring, h_sq δ, ?_⟩, fun {C _ _ _ _ _ _ _} V =>
    ⟨?_, fun hc => ?_⟩⟩
  · have hr : Polynomial.aeval qi (Polynomial.X ^ 2 - Polynomial.C δ * Polynomial.X + 1) = 0 := by
      simp only [map_add, map_sub, map_mul, map_pow, map_one, Polynomial.aeval_X,
        Polynomial.aeval_C]
      have h2 := qRoot_sq δ
      simp only [qi]
      linear_combination h2
    let τ : QuadExt δ →ₐ[k] QuadExt δ := AdjoinRoot.liftAlgHom _ (Algebra.ofId k (QuadExt δ)) qi
      (by rwa [Polynomial.aeval_def] at hr)
    have h1 : τ q = qi := AdjoinRoot.liftAlgHom_root _ _ _ _
    have h2 : τ qi = q := by
      simp only [qi, map_sub, AlgHom.commutes]
      rw [show τ (qRoot δ) = qi from h1]
      simp only [qi, q, sub_sub_cancel]
    refine ⟨τ, h1, h2, fun x => ?_⟩
    have h3 : τ.comp τ = AlgHom.id k _ := AdjoinRoot.algHom_ext (by
      rw [AlgHom.comp_apply, show τ (AdjoinRoot.root _) = qi from h1, h2]; rfl)
    exact DFunLike.congr_fun h3 x
  · clear_value qi q
    rw [Preadditive.sub_comp, Preadditive.comp_add, Preadditive.comp_add, Linear.smul_comp,
      Linear.smul_comp, Linear.comp_smul, Linear.comp_smul, Category.id_comp, Category.id_comp,
      Category.comp_id, smul_smul, hq, one_smul, sub_smul, ← sub_eq_zero (b := _ + 𝟙 (V ⊗ V))]
    refine Eq.congr_left ?_
    abel
  · have H := heckeH3Rel_of_braiding V (q - qi) hc
    exact ⟨H.quad_a, H.quad_b, H.braid⟩

end QOU.StandardModel.HeckeRelationsFromBraiding
