import QOU.MassTheory.BridgeAHeckeTypeFromFusion
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Bridge A's P1 for every number of strands: braid monodromy and Hecke type in the aether's category

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §2c (bean `qou-xp08`).
Extends `BridgeAHeckeTypeFromFusion` (three strands) to `n + 1` strands, so the Joyal–Street
citation that `BraidedStrandAction` needs for `n > 3` is not needed for P1.

For an object `X` of a braided monoidal category put `X^{⊗1} = X`, `X^{⊗(n+2)} = X ⊗ X^{⊗(n+1)}`
(`tpow X n` has `n + 1` factors). The crossing of strands `i, i+1` is defined by recursion:
the first crossing is `α⁻¹ ≫ (β_{X,X} ▷ Y) ≫ α` on `X ⊗ (X ⊗ Y)`, and the later ones are `X ◁`
the crossings one level down. Then:

* `crossN_braid`, `crossN_far`: the braid relation for adjacent crossings and commutation for
  far ones, from the hexagon axioms (Mathlib's `yang_baxter'`) and the interchange law;
* `monodromyN`: a group homomorphism `BraidGroup (n+1) →* Aut (X^{⊗(n+2)})` (**P1, topological
  half, read off the braiding**, every `n`);
* in a `K`-linear braided category, `crossN_eq_algHom`: every crossing is `ψ(β_{X,X})` for a
  `K`-algebra map `ψ : End(X ⊗ X) → End(X^{⊗(n+2)})` (**cluster factorization**, every `n`);
* `crossN_quad`: given `End(X ⊗ X) ≃ₐ K × K` (the fusion rule plus Schur), every crossing
  satisfies the braiding's quadratic `(σ − λ)(σ − μ) = 0`. So the monodromy is a representation
  of the two-parameter Hecke algebra `H_{n+2}(λ, μ)`, for `𝔰𝔩₂` and for the `𝔰𝔩₃` fundamental.

No measured value; `K` any commutative ring; no field, no square root.

-- Ref: [joyal1993]; [kassel1995] Ch. XIII
-/

namespace QOU.MassTheory.BridgeAHeckeNStrand

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.Braid
open QOU.MassTheory.BridgeAHeckeTypeFromFusion

section Braided

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] (X : C)

/-- `tpow X n = X^{⊗(n+1)}`, bracketed to the right. -/
def tpow : ℕ → C
  | 0 => X
  | n + 1 => X ⊗ tpow n

/-- The first crossing on `X ⊗ (X ⊗ Y)`, as an isomorphism. -/
noncomputable def firstCrossIso (Y : C) : X ⊗ (X ⊗ Y) ≅ X ⊗ (X ⊗ Y) :=
  (α_ X X Y).symm ≪≫ whiskerRightIso (β_ X X) Y ≪≫ α_ X X Y

/-- The crossing of strands `i, i+1` on `X^{⊗(n+2)}` (meaningful for `i ≤ n`). -/
noncomputable def crossIsoN : (n : ℕ) → ℕ → (tpow X (n + 1) ≅ tpow X (n + 1))
  | 0, _ => β_ X X
  | m + 1, 0 => firstCrossIso X (tpow X m)
  | m + 1, i + 1 => whiskerLeftIso X (crossIsoN m i)

/-- The crossing as a morphism. -/
noncomputable abbrev crossN (n i : ℕ) : tpow X (n + 1) ⟶ tpow X (n + 1) := (crossIsoN X n i).hom

/-- The crossing as an element of the endomorphism algebra. -/
noncomputable abbrev crossE (n i : ℕ) : End (tpow X (n + 1)) := End.of (crossN X n i)

theorem crossN_succ_zero (m : ℕ) :
    crossN X (m + 1) 0 = (α_ X X (tpow X m)).inv ≫ (β_ X X).hom ▷ tpow X m ≫ (α_ X X _).hom := by
  simp [crossN, crossIsoN, firstCrossIso]

theorem crossN_succ_succ (m i : ℕ) : crossN X (m + 1) (i + 1) = X ◁ crossN X m i := by
  simp [crossN, crossIsoN]

/-- **Yang–Baxter, whiskered.** On `X ⊗ (X ⊗ (X ⊗ Y))` the first crossing and `X ◁` the first
crossing of `X ⊗ (X ⊗ Y)` satisfy the braid relation. -/
theorem first_braid_whiskered (Y : C) :
    ((α_ X X (X ⊗ Y)).inv ≫ (β_ X X).hom ▷ (X ⊗ Y) ≫ (α_ X X (X ⊗ Y)).hom) ≫
        (X ◁ ((α_ X X Y).inv ≫ (β_ X X).hom ▷ Y ≫ (α_ X X Y).hom)) ≫
        ((α_ X X (X ⊗ Y)).inv ≫ (β_ X X).hom ▷ (X ⊗ Y) ≫ (α_ X X (X ⊗ Y)).hom) =
      (X ◁ ((α_ X X Y).inv ≫ (β_ X X).hom ▷ Y ≫ (α_ X X Y).hom)) ≫
        ((α_ X X (X ⊗ Y)).inv ≫ (β_ X X).hom ▷ (X ⊗ Y) ≫ (α_ X X (X ⊗ Y)).hom) ≫
        (X ◁ ((α_ X X Y).inv ≫ (β_ X X).hom ▷ Y ≫ (α_ X X Y).hom)) := by
  have yb := congrArg (· ▷ Y) (BraidedCategory.yang_baxter' X X X)
  try simp only at yb
  calc _ = 𝟙 _ ⊗≫ (((β_ X X).hom ▷ X ⊗≫ X ◁ (β_ X X).hom ⊗≫ (β_ X X).hom ▷ X) ▷ Y) ⊗≫ 𝟙 _ := by
          monoidal
    _ = 𝟙 _ ⊗≫ ((𝟙 _ ⊗≫ (X ◁ (β_ X X).hom ⊗≫ (β_ X X).hom ▷ X ⊗≫ X ◁ (β_ X X).hom) ⊗≫ 𝟙 _)
          ▷ Y) ⊗≫ 𝟙 _ := by rw [yb]
    _ = _ := by monoidal

/-- The first crossing commutes with anything acting two strands further on. -/
theorem first_comm_whiskered (Y : C) (f : Y ⟶ Y) :
    ((α_ X X Y).inv ≫ (β_ X X).hom ▷ Y ≫ (α_ X X Y).hom) ≫ (X ◁ X ◁ f) =
      (X ◁ X ◁ f) ≫ ((α_ X X Y).inv ≫ (β_ X X).hom ▷ Y ≫ (α_ X X Y).hom) := by
  simp only [Category.assoc, ← associator_naturality_right]
  rw [← whisker_exchange_assoc, associator_inv_naturality_right_assoc]

theorem crossN_braid : ∀ (n i : ℕ), i + 1 ≤ n →
    crossN X n i ≫ crossN X n (i + 1) ≫ crossN X n i =
      crossN X n (i + 1) ≫ crossN X n i ≫ crossN X n (i + 1)
  | 0, _, h => absurd h (by omega)
  | 1, 0, _ => by
      simp only [crossN_succ_zero, crossN_succ_succ]
      have := BraidedCategory.yang_baxter X X X
      simp only [crossN, crossIsoN, tpow]
      simpa [Category.assoc] using this
  | m + 2, 0, _ => by
      rw [crossN_succ_zero, crossN_succ_succ, crossN_succ_zero]
      exact first_braid_whiskered X (tpow X m)
  | m + 1, i + 1, h => by
      rw [crossN_succ_succ, crossN_succ_succ, ← whiskerLeft_comp, ← whiskerLeft_comp,
        ← whiskerLeft_comp, ← whiskerLeft_comp, crossN_braid m i (by omega)]

theorem crossN_far : ∀ (n i j : ℕ), i + 2 ≤ j → j ≤ n →
    crossN X n i ≫ crossN X n j = crossN X n j ≫ crossN X n i
  | 0, _, _, h, h' => absurd h (by omega)
  | m + 1, 0, 0, h, _ => absurd h (by omega)
  | m + 1, 0, 1, h, _ => absurd h (by omega)
  | 0 + 1, 0, j + 2, _, h' => absurd h' (by omega)
  | m + 2, 0, j + 2, _, _ => by
      rw [crossN_succ_zero, crossN_succ_succ, crossN_succ_succ]
      exact first_comm_whiskered X (tpow X (m + 1)) _
  | m + 1, i + 1, 0, h, _ => absurd h (by omega)
  | m + 1, i + 1, j + 1, h, h' => by
      rw [crossN_succ_succ, crossN_succ_succ, ← whiskerLeft_comp, ← whiskerLeft_comp,
        crossN_far m i j (by omega) (by omega)]

/-- The crossings as elements of the automorphism group (generator `i` of `BraidGroup (n+1)`). -/
noncomputable def crossAut (n : ℕ) (i : Fin (n + 1)) : Aut (tpow X (n + 1)) := Aut.of (crossIsoN X n i)

theorem crossAut_relators (n : ℕ) :
    ∀ r ∈ braidRelators (n + 1), FreeGroup.lift (crossAut X n) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
    apply Aut.ext; apply Iso.ext
    simp only [crossAut, Aut.mul_asIso, Iso.trans_hom]
    exact (crossN_far X n i j hij (by omega)).symm
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one]
    apply Aut.ext; apply Iso.ext
    simp only [crossAut, Aut.mul_asIso, Iso.trans_hom]
    exact crossN_braid X n i (by simp at h ⊢; omega)

/-- **P1, topological half, every `n`.** The braid group on `n + 2` strands acts on
`X^{⊗(n+2)}` through the braiding, `σᵢ ↦` the crossing of strands `i, i+1`. -/
noncomputable def monodromyN (n : ℕ) : BraidGroup (n + 1) →* Aut (tpow X (n + 1)) :=
  PresentedGroup.toGroup (crossAut_relators X n)

theorem monodromyN_σ (n : ℕ) (i : Fin (n + 1)) :
    (monodromyN X n (σ i)).asIso.hom = crossN X n i := by
  simp only [monodromyN, σ]
  erw [PresentedGroup.toGroup.of]
  rfl

end Braided

/-! ## Linear case: cluster factorization and the Hecke quadratic, every `n` -/

section Linear

variable {K : Type*} [CommRing K]
variable {C : Type*} [Category C] [Preadditive C] [Linear K C] [MonoidalCategory C]
  [MonoidalPreadditive C] [MonoidalLinear K C] [BraidedCategory C] (X : C)

/-- `f ↦ α⁻¹ ≫ (f ▷ Y) ≫ α` as a `K`-algebra map `End (X ⊗ X) → End (X ⊗ (X ⊗ Y))`. -/
noncomputable def conjWhiskerRightAlgY (Y : C) : End (X ⊗ X) →ₐ[K] End (X ⊗ (X ⊗ Y)) where
  toFun f := End.of ((α_ X X Y).inv ≫ (f.asHom ▷ Y) ≫ (α_ X X Y).hom)
  map_one' := by
    ext
    show (α_ X X Y).inv ≫ (𝟙 (X ⊗ X) ▷ Y) ≫ (α_ X X Y).hom = 𝟙 _
    simp
  map_mul' f g := by
    ext
    simp only [End.mul_asHom, MonoidalCategory.comp_whiskerRight, Category.assoc,
      Iso.hom_inv_id_assoc]
  map_zero' := by
    ext
    show (α_ X X Y).inv ≫ ((0 : X ⊗ X ⟶ X ⊗ X) ▷ Y) ≫ (α_ X X Y).hom = 0
    simp
  map_add' f g := by
    ext
    show (α_ X X Y).inv ≫ ((f.asHom + g.asHom) ▷ Y) ≫ (α_ X X Y).hom =
      (α_ X X Y).inv ≫ (f.asHom ▷ Y) ≫ (α_ X X Y).hom +
        (α_ X X Y).inv ≫ (g.asHom ▷ Y) ≫ (α_ X X Y).hom
    rw [MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp, Preadditive.comp_add]
  commutes' r := by
    ext
    simp only [Algebra.algebraMap_eq_smul_one]
    show (α_ X X Y).inv ≫ ((r • 𝟙 (X ⊗ X)) ▷ Y) ≫ (α_ X X Y).hom = r • 𝟙 _
    rw [MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul]
    simp

/-- **Cluster factorization, every `n`.** Each crossing is the image of the one two-body
braiding under a `K`-algebra map. -/
theorem crossN_eq_algHom : ∀ (n i : ℕ), i ≤ n →
    ∃ ψ : End (X ⊗ X) →ₐ[K] End (tpow X (n + 1)), crossE X n i = ψ (braidEnd X)
  | 0, 0, _ => ⟨AlgHom.id K _, rfl⟩
  | 0, _ + 1, h => absurd h (by omega)
  | m + 1, 0, _ => ⟨conjWhiskerRightAlgY X (tpow X m), by
      ext
      show crossN X (m + 1) 0 = _
      rw [crossN_succ_zero]; rfl⟩
  | m + 1, i + 1, h => by
      obtain ⟨ψ, hψ⟩ := crossN_eq_algHom m i (by omega)
      refine ⟨(whiskerLeftAlg X (tpow X (m + 1))).comp ψ, ?_⟩
      ext
      show crossN X (m + 1) (i + 1) = X ◁ (ψ (braidEnd X)).asHom
      rw [crossN_succ_succ, ← hψ]

/-- **Hecke type, every `n`.** Given the fusion rule as `End(X ⊗ X) ≃ₐ K × K`, every crossing on
`X^{⊗(n+2)}` satisfies the braiding's quadratic. -/
theorem crossN_quad (φ : End (X ⊗ X) ≃ₐ[K] K × K) (n i : ℕ) (hi : i ≤ n) :
    (crossE X n i - algebraMap K (End (tpow X (n + 1))) (φ (braidEnd X)).1) *
      (crossE X n i - algebraMap K _ (φ (braidEnd X)).2) = 0 := by
  obtain ⟨ψ, hψ⟩ := crossN_eq_algHom (K := K) X n i hi
  have := congrArg ψ (braiding_quad φ)
  rw [map_mul, map_sub, map_sub, AlgHom.commutes, AlgHom.commutes, map_zero] at this
  rw [hψ]; exact this

end Linear

end QOU.MassTheory.BridgeAHeckeNStrand
