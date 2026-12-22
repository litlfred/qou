import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Preadditive.Biproducts
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# The braiding acts by scalars and satisfies the Hecke relation

Block: `prop:braiding-hecke-relation`.

`S` and `L` stand for `S²V` and `Λ²V`, and `c` for the braiding, an endomorphism of
`V ⊗ V = S ⊞ L`. Nothing else about the braiding is used.
-/

namespace QOU.BraidingHeckeCat

open CategoryTheory CategoryTheory.Limits

universe u v

variable {R : Type*} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C]
  [Linear R C]

/-- An endomorphism of `S ⊞ L` is `a` on `S` and `b` on `L`, when `End S` and `End L`
consist of scalars and there are no morphisms between `S` and `L`. -/
theorem exists_scalars {S L : C} [HasBinaryBiproduct S L]
    (hS : ∀ f : S ⟶ S, ∃ a : R, f = a • 𝟙 S) (hL : ∀ f : L ⟶ L, ∃ b : R, f = b • 𝟙 L)
    (hSL : ∀ f : S ⟶ L, f = 0) (hLS : ∀ f : L ⟶ S, f = 0) (c : S ⊞ L ⟶ S ⊞ L) :
    ∃ a b : R, c = biprod.map (a • 𝟙 S) (b • 𝟙 L) := by
  obtain ⟨a, ha⟩ := hS (biprod.inl ≫ c ≫ biprod.fst)
  obtain ⟨b, hb⟩ := hL (biprod.inr ≫ c ≫ biprod.snd)
  refine ⟨a, b, ?_⟩
  apply biprod.hom_ext' <;> apply biprod.hom_ext
  · simpa using ha
  · simpa using hSL (biprod.inl ≫ c ≫ biprod.snd)
  · simpa using hLS (biprod.inr ≫ c ≫ biprod.fst)
  · simpa using hb

theorem map_comp_map {S L : C} [HasBinaryBiproduct S L] (a b a' b' : R) :
    biprod.map (a • 𝟙 S) (b • 𝟙 L) ≫ biprod.map (a' • 𝟙 S) (b' • 𝟙 L)
      = biprod.map ((a * a') • 𝟙 S) ((b * b') • 𝟙 L) := by
  apply biprod.hom_ext' <;> apply biprod.hom_ext <;> simp [smul_smul, mul_comm]

theorem map_sub_scalar {S L : C} [HasBinaryBiproduct S L] (a b r : R) :
    biprod.map (a • 𝟙 S) (b • 𝟙 L) - r • 𝟙 (S ⊞ L)
      = biprod.map ((a - r) • 𝟙 S) ((b - r) • 𝟙 L) := by
  apply biprod.hom_ext' <;> apply biprod.hom_ext <;> simp [sub_smul]

/-- **The Hecke relation from Schur's lemma** (`prop:braiding-hecke-relation`).

1. Every endomorphism `c` of `S ⊞ L` acts by a scalar on `S` and a scalar on `L`.
2. If `c` acts by `a` on `S` and `b` on `L` with `a b = -1`, then `a` is a unit `q` with `b = -q⁻¹`, and
   `(c - q)(c + q⁻¹) = 0`; every `R`-linear functor `F` carries this to
   `(F c - q)(F c + q⁻¹) = 0`.
3. If moreover `c² = 1` and `S` is faithful over `R`, then `q² = 1`. -/
theorem braiding_hecke {S L : C} [HasBinaryBiproduct S L]
    (hS : ∀ f : S ⟶ S, ∃ a : R, f = a • 𝟙 S) (hL : ∀ f : L ⟶ L, ∃ b : R, f = b • 𝟙 L)
    (hSL : ∀ f : S ⟶ L, f = 0) (hLS : ∀ f : L ⟶ S, f = 0) (c : S ⊞ L ⟶ S ⊞ L) :
    (∃ a b : R, c = biprod.map (a • 𝟙 S) (b • 𝟙 L)) ∧
      ∀ a b : R, c = biprod.map (a • 𝟙 S) (b • 𝟙 L) → a * b = -1 →
        ∃ q : Rˣ, (q : R) = a ∧ b = -(↑q⁻¹ : R) ∧
        (c - (q : R) • 𝟙 _) ≫ (c + (↑q⁻¹ : R) • 𝟙 _) = 0 ∧
        (∀ {D : Type u} [Category.{v} D] [Preadditive D] [Linear R D] (F : C ⥤ D)
          [F.Additive] [F.Linear R],
          (F.map c - (q : R) • 𝟙 _) ≫ (F.map c + (↑q⁻¹ : R) • 𝟙 _) = 0) ∧
        ((∀ r : R, r • 𝟙 S = 0 → r = 0) → c ≫ c = 𝟙 _ → (q : R) ^ 2 = 1) := by
  refine ⟨exists_scalars hS hL hSL hLS c, fun a b hc hab => ?_⟩
  let q : Rˣ := ⟨a, -b, by rw [mul_neg, hab, neg_neg], by rw [neg_mul, mul_comm, hab, neg_neg]⟩
  have hq : (q : R) = a := rfl
  have hqi : (↑q⁻¹ : R) = -b := rfl
  have hecke : (c - (q : R) • 𝟙 _) ≫ (c + (↑q⁻¹ : R) • 𝟙 _) = 0 := by
    have e : c + (↑q⁻¹ : R) • 𝟙 _ = c - b • 𝟙 _ := by rw [hqi, neg_smul, sub_eq_add_neg]
    rw [e, hq, hc, map_sub_scalar, map_sub_scalar, map_comp_map]
    apply biprod.hom_ext' <;> apply biprod.hom_ext <;> simp
  refine ⟨q, hq, by rw [hqi, neg_neg], hecke, ?_, ?_⟩
  · intro D _ _ _ F _ _
    have h := congrArg (fun f => F.map f) hecke
    simpa [F.map_comp, F.map_sub, F.map_add, F.map_smul, F.map_id] using h
  · intro hf h2
    rw [hc, map_comp_map] at h2
    have h3 := congrArg (fun f => biprod.inl ≫ f ≫ biprod.fst) h2
    simp only [biprod.map_fst, biprod.inl_fst_assoc, Category.id_comp, biprod.inl_fst] at h3
    have h4 := hf (a * a - 1) (by rw [sub_smul, h3, one_smul, sub_self])
    rw [hq, pow_two]
    exact sub_eq_zero.mp h4

/-- **`q = 1` is not forced.** The endomorphism `-1` on `S`, `+1` on `L` has `a b = -1`
and square the identity, with `q = -1`. -/
theorem neg_one_occurs {S L : C} [HasBinaryBiproduct S L] :
    ((-1 : R) * 1 = -1) ∧
      biprod.map ((-1 : R) • 𝟙 S) ((1 : R) • 𝟙 L) ≫
        biprod.map ((-1 : R) • 𝟙 S) ((1 : R) • 𝟙 L) = 𝟙 (S ⊞ L) := by
  refine ⟨by ring, ?_⟩
  rw [map_comp_map]
  apply biprod.hom_ext' <;> apply biprod.hom_ext <;> simp

end QOU.BraidingHeckeCat
