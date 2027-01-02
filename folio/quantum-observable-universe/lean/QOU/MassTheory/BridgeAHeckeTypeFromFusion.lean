import HeckeTemperleyLieb.BraidedStrandAction
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.Tactic.LinearCombination


/-!
# Bridge A's P1 in the aether's own category: Hecke type from the fusion rule

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §4–§5 (bean `qou-xp08`).
Companion: `BridgeAP1FromAether.lean` (the braid monodromy of the aether's TL tower).

`def:frobenius-hopf-aether` takes the aether's category `C` braided. Its braiding gives a braid
action on `X ⊗ (X ⊗ X)` for every object (`BraidedStrandAction.braidAut3`): that is the
topological half of P1, read off `C`. This file derives what #13161 left as a posit, that this
action is of **Hecke type**, from one hypothesis about `C`: the two-strand algebra
`End(X ⊗ X)` is `K × K` (Schur's lemma for `X ⊗ X` a direct sum of two non-isomorphic simple
objects, each once: `V₁ ⊗ V₁ = V₀ ⊕ V₂` for `𝔰𝔩₂`, `V ⊗ V = S²V ⊕ Λ²V` for the `𝔰𝔩₃`
fundamental).

## Part 1: any `K`-linear braided category (ring-first, no square root)

* `quad_of_algEquiv_prod`: in an algebra `A₂ ≃ₐ K × K`, every `c` satisfies
  `(c − λ)(c − μ) = 0` with `(λ, μ) = φ c`; `normalForm_of_algEquiv_prod`: `c = λ Π₁ + μ Π₂` for
  the two primitive idempotents. Both scalars are in `K`: no root is extracted.
* `whiskerLeftAlg`, `conjWhiskerRightAlg`: `f ↦ X ◁ f` and `f ↦ α⁻¹ (f ▷ X) α` are `K`-algebra
  maps `End(X ⊗ X) → End(X ⊗ (X ⊗ X))`; `cross₁ = whiskerLeftAlg β`,
  `cross₀ = conjWhiskerRightAlg β` (**cluster factorization**: both crossings are images of the
  one two-body braiding `β = β_{X,X}`).
* `braiding_quad`, `cross₀_quad`, `cross₁_quad`: the braiding and both three-strand crossings
  satisfy the same quadratic. With `cross_braid` (Yang–Baxter, from the hexagons) the
  three-strand action is a representation of the two-parameter Hecke algebra `H₃(λ, μ)`.

## Part 2: the `𝔰𝔩₂` loop value is forced by the braid relation

When `X` is self-dual the two-strand algebra is spanned by `1` and the cup-cap `e`, so the
braiding is `g = a + b e`. `kauffman_braid_defect`: for Temperley–Lieb elements `Eᵢ, Eⱼ`
(`E² = d E`, `EᵢEⱼEᵢ = Eᵢ`, `EⱼEᵢEⱼ = Eⱼ`),
`gᵢgⱼgᵢ − gⱼgᵢgⱼ = b(a² + a b d + b²)(Eᵢ − Eⱼ)`. `loopValue_of_braid`: if the braid relation
holds, `b` is a unit and `Eᵢ − Eⱼ` is not killed by a nonzero scalar, then `a` is a unit and,
with `q = −a b⁻¹`, `t = −b a⁻¹`: `q t = 1`, `d = q + t` and `g = (−b)(q − e)`. So the aether's
loop value `δ = q + t` is not chosen: it is the only value at which the cup-cap and a braiding
in its span satisfy the braid relation, and the braiding is a scalar times the generator
`heckeGen q t = q − e` of `BridgeAP1FromAether`.

## Scope

Three strands; general `n` needs a bracketing of `X^{⊗(n+1)}` and coherence (Joyal–Street, cited
as in `BraidedStrandAction`). `End(X ⊗ X) ≃ K × K` is a hypothesis: it is the fusion rule plus
Schur's lemma, which the corpus proves over a field in the form `finrank = 2`
(`QOU.Core.BraidingQuadratic`). No measured value enters.

-- Ref: [joyal1993]; [kassel1995] Ch. VIII, XIII; [kauffman1987]; [jones1987]
-/

namespace QOU.MassTheory.BridgeAHeckeTypeFromFusion

open CategoryTheory MonoidalCategory
open QOU.HeckeTemperleyLieb.BraidedStrandAction

/-! ## Part 1a: two-dimensional split algebras -/

section Split

variable {K : Type*} [CommRing K] {A₂ : Type*} [Ring A₂] [Algebra K A₂]

/-- **Every element of a split two-dimensional algebra satisfies its own quadratic.** -/
theorem quad_of_algEquiv_prod (φ : A₂ ≃ₐ[K] K × K) (c : A₂) :
    (c - algebraMap K A₂ (φ c).1) * (c - algebraMap K A₂ (φ c).2) = 0 := by
  apply φ.injective
  rw [map_mul, map_sub, map_sub, AlgEquiv.commutes, AlgEquiv.commutes, map_zero]
  ext <;> simp

/-- **Normal form.** `c = λ Π₁ + μ Π₂` for complementary orthogonal idempotents. -/
theorem normalForm_of_algEquiv_prod (φ : A₂ ≃ₐ[K] K × K) (c : A₂) :
    ∃ p₁ p₂ : A₂, p₁ + p₂ = 1 ∧ p₂ * p₁ = 0 ∧ p₁ * p₁ = p₁ ∧
      c = (φ c).1 • p₁ + (φ c).2 • p₂ := by
  refine ⟨φ.symm (1, 0), φ.symm (0, 1), ?_, ?_, ?_, ?_⟩ <;> apply φ.injective <;>
    simp [map_add, map_mul, map_smul, Prod.ext_iff]

end Split

/-! ## Part 1b: the crossings are algebra images of the one braiding -/

section Category

variable {K : Type*} [CommRing K]
variable {C : Type*} [Category C] [Preadditive C] [Linear K C] [MonoidalCategory C]
  [MonoidalPreadditive C] [MonoidalLinear K C] [BraidedCategory C]

/-- `f ↦ X ◁ f` as a `K`-algebra map `End Y → End (X ⊗ Y)`. -/
noncomputable def whiskerLeftAlg (X Y : C) : End Y →ₐ[K] End (X ⊗ Y) where
  toFun f := End.of (X ◁ f.asHom)
  map_one' := by ext; exact MonoidalCategory.whiskerLeft_id X Y
  map_mul' f g := by ext; exact MonoidalCategory.whiskerLeft_comp X g.asHom f.asHom
  map_zero' := by ext; exact MonoidalPreadditive.whiskerLeft_zero
  map_add' f g := by ext; exact MonoidalPreadditive.whiskerLeft_add f.asHom g.asHom
  commutes' r := by
    ext
    simp only [Algebra.algebraMap_eq_smul_one, End.smul_asHom, End.one_asHom]
    rw [MonoidalLinear.whiskerLeft_smul]
    exact congrArg (r • ·) (MonoidalCategory.whiskerLeft_id X Y)

/-- `f ↦ α⁻¹ ≫ (f ▷ X) ≫ α` as a `K`-algebra map `End (X ⊗ X) → End (X ⊗ (X ⊗ X))`. -/
noncomputable def conjWhiskerRightAlg (X : C) : End (X ⊗ X) →ₐ[K] End (X ⊗ (X ⊗ X)) where
  toFun f := End.of ((α_ X X X).inv ≫ (f.asHom ▷ X) ≫ (α_ X X X).hom)
  map_one' := by
    ext
    show (α_ X X X).inv ≫ (𝟙 (X ⊗ X) ▷ X) ≫ (α_ X X X).hom = 𝟙 _
    simp
  map_mul' f g := by
    ext
    simp only [End.mul_asHom, MonoidalCategory.comp_whiskerRight, Category.assoc,
      Iso.hom_inv_id_assoc]
  map_zero' := by
    ext
    show (α_ X X X).inv ≫ ((0 : X ⊗ X ⟶ X ⊗ X) ▷ X) ≫ (α_ X X X).hom = 0
    simp
  map_add' f g := by
    ext
    show (α_ X X X).inv ≫ ((f.asHom + g.asHom) ▷ X) ≫ (α_ X X X).hom =
      (α_ X X X).inv ≫ (f.asHom ▷ X) ≫ (α_ X X X).hom +
        (α_ X X X).inv ≫ (g.asHom ▷ X) ≫ (α_ X X X).hom
    rw [MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp, Preadditive.comp_add]
  commutes' r := by
    ext
    simp only [Algebra.algebraMap_eq_smul_one]
    show (α_ X X X).inv ≫ ((r • 𝟙 (X ⊗ X)) ▷ X) ≫ (α_ X X X).hom = r • 𝟙 _
    rw [MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul]
    simp

/-- The two-body braiding as an element of the two-strand algebra. -/
abbrev braidEnd (X : C) : End (X ⊗ X) := End.of (β_ X X).hom

/-- The crossing of the first two of three strands, as an element of the three-strand algebra. -/
noncomputable abbrev c₀ (X : C) : End (X ⊗ (X ⊗ X)) := End.of (cross₀ X).hom

/-- The crossing of the last two of three strands. -/
noncomputable abbrev c₁ (X : C) : End (X ⊗ (X ⊗ X)) := End.of (cross₁ X).hom

/-- **Cluster factorization, three strands.** The crossing of the last two strands is the left
whiskering of the one braiding. -/
theorem cross₁_eq (X : C) : c₁ X = whiskerLeftAlg (K := K) X (X ⊗ X) (braidEnd X) := rfl

/-- **Cluster factorization, three strands.** The crossing of the first two strands is the
associator-conjugate right whiskering of the one braiding. -/
theorem cross₀_eq (X : C) :
    c₀ X = conjWhiskerRightAlg (K := K) X (braidEnd X) := by
  ext
  show (cross₀ X).hom = _
  simp [cross₀, conjWhiskerRightAlg, braidEnd]

omit [MonoidalPreadditive C] [MonoidalLinear K C] in
/-- **Hecke type of the braiding, from the fusion rule.** If `End(X ⊗ X) ≅ K × K`, the braiding
satisfies `(β − λ)(β − μ) = 0` with `(λ, μ) = φ β`. -/
theorem braiding_quad {X : C} (φ : End (X ⊗ X) ≃ₐ[K] K × K) :
    (braidEnd X - algebraMap K _ (φ (braidEnd X)).1) *
      (braidEnd X - algebraMap K _ (φ (braidEnd X)).2) = 0 :=
  quad_of_algEquiv_prod φ _

private theorem quad_map {A B : Type*} [Ring A] [Algebra K A] [Ring B] [Algebra K B]
    (ψ : A →ₐ[K] B) {c : A} {l m : K}
    (h : (c - algebraMap K A l) * (c - algebraMap K A m) = 0) :
    (ψ c - algebraMap K B l) * (ψ c - algebraMap K B m) = 0 := by
  have := congrArg ψ h
  rwa [map_mul, map_sub, map_sub, AlgHom.commutes, AlgHom.commutes, map_zero] at this

/-- **Both three-strand crossings satisfy the braiding's quadratic** (same `λ, μ`). -/
theorem cross₁_quad {X : C} (φ : End (X ⊗ X) ≃ₐ[K] K × K) :
    (c₁ X - algebraMap K (End (X ⊗ (X ⊗ X))) (φ (braidEnd X)).1) *
      (c₁ X - algebraMap K _ (φ (braidEnd X)).2) = 0 := by
  rw [cross₁_eq (K := K)]
  exact quad_map _ (braiding_quad φ)

theorem cross₀_quad {X : C} (φ : End (X ⊗ X) ≃ₐ[K] K × K) :
    (c₀ X - algebraMap K (End (X ⊗ (X ⊗ X))) (φ (braidEnd X)).1) *
      (c₀ X - algebraMap K _ (φ (braidEnd X)).2) = 0 := by
  rw [cross₀_eq (K := K)]
  exact quad_map _ (braiding_quad φ)

/-- **Three-strand Hecke presentation in the aether's category.** Given the fusion rule in the
form `End(X ⊗ X) ≅ K × K`, the two crossings on `X ⊗ (X ⊗ X)` satisfy the braid relation and the
two-parameter Hecke quadratic `(σ − λ)(σ − μ) = 0` with the same `(λ, μ)`. -/
theorem three_strand_hecke {X : C} (φ : End (X ⊗ X) ≃ₐ[K] K × K) :
    (cross₀ X).hom ≫ (cross₁ X).hom ≫ (cross₀ X).hom =
        (cross₁ X).hom ≫ (cross₀ X).hom ≫ (cross₁ X).hom ∧
      (c₀ X - algebraMap K (End (X ⊗ (X ⊗ X))) (φ (braidEnd X)).1) *
        (c₀ X - algebraMap K _ (φ (braidEnd X)).2) = 0 ∧
      (c₁ X - algebraMap K (End (X ⊗ (X ⊗ X))) (φ (braidEnd X)).1) *
        (c₁ X - algebraMap K _ (φ (braidEnd X)).2) = 0 :=
  ⟨cross_braid X, cross₀_quad φ, cross₁_quad φ⟩

end Category

/-! ## Part 2: the loop value is forced by the braid relation -/

section Loop

variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-- **The braid defect of a Kauffman-type crossing.** For `Eᵢ² = d Eᵢ`, `Eⱼ² = d Eⱼ`,
`EᵢEⱼEᵢ = Eᵢ`, `EⱼEᵢEⱼ = Eⱼ` and `g = a + b E`:
`gᵢgⱼgᵢ − gⱼgᵢgⱼ = b (a² + a b d + b²) (Eᵢ − Eⱼ)`. -/
theorem kauffman_braid_defect (a b d : K) {Ei Ej : A}
    (hi : Ei * Ei = d • Ei) (hj : Ej * Ej = d • Ej)
    (hiji : Ei * Ej * Ei = Ei) (hjij : Ej * Ei * Ej = Ej) :
    (a • 1 + b • Ei) * (a • 1 + b • Ej) * (a • 1 + b • Ei) -
        (a • 1 + b • Ej) * (a • 1 + b • Ei) * (a • 1 + b • Ej) =
      (b * (a ^ 2 + a * b * d + b ^ 2)) • (Ei - Ej) := by
  have hiji' : Ei * (Ej * Ei) = Ei := by rw [← mul_assoc, hiji]
  have hjij' : Ej * (Ei * Ej) = Ej := by rw [← mul_assoc, hjij]
  simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_assoc,
    mul_smul_comm, mul_assoc, hiji', hjij', hi, hj, smul_smul]
  module

/-- **The loop value is forced.** If a crossing `g = a + b E` in the span of `1` and the cup-cap
satisfies the braid relation, `b` is a unit and `Eᵢ − Eⱼ` is faithful on scalars, then `a` is a
unit and, with `q = −a b⁻¹`, `t = −b a⁻¹`: `q t = 1`, `d = q + t`, and
`a • 1 + b • E = (−b) • (q • 1 − E)` for every `E`. -/
theorem loopValue_of_braid (a d : K) (b : Kˣ) {Ei Ej : A}
    (hi : Ei * Ei = d • Ei) (hj : Ej * Ej = d • Ej)
    (hiji : Ei * Ej * Ei = Ei) (hjij : Ej * Ei * Ej = Ej)
    (hfaith : ∀ k : K, k • (Ei - Ej) = 0 → k = 0)
    (hbraid : (a • 1 + (b : K) • Ei) * (a • 1 + (b : K) • Ej) * (a • 1 + (b : K) • Ei) =
        (a • 1 + (b : K) • Ej) * (a • 1 + (b : K) • Ei) * (a • 1 + (b : K) • Ej)) :
    ∃ ha : IsUnit a, (-a * ↑b⁻¹) * (-(b : K) * ↑ha.unit⁻¹) = 1 ∧
      d = -a * ↑b⁻¹ + -(b : K) * ↑ha.unit⁻¹ ∧
      ∀ E : A, a • (1 : A) + (b : K) • E = (-(b : K)) • ((-a * ↑b⁻¹) • (1 : A) - E) := by
  have hdef := kauffman_braid_defect a (b : K) d hi hj hiji hjij
  rw [hbraid, sub_self] at hdef
  have hk := hfaith _ hdef.symm
  have hrel : a ^ 2 + a * b * d + (b : K) ^ 2 = 0 := by
    have := congrArg ((↑b⁻¹ : K) * ·) hk
    simpa only [← mul_assoc, Units.inv_mul, one_mul, mul_zero] using this
  have ha : IsUnit a := by
    have hu : IsUnit (a * (-(a + b * d))) := by
      have : a * (-(a + b * d)) = (b : K) ^ 2 := by linear_combination -hrel
      rw [this]; exact (b ^ 2).isUnit
    exact isUnit_of_mul_isUnit_left hu
  refine ⟨ha, ?_, ?_, ?_⟩
  · have h1 : a * ↑ha.unit⁻¹ = 1 := ha.mul_val_inv
    have h2 : (b : K) * ↑b⁻¹ = 1 := b.mul_inv
    linear_combination (a * ↑ha.unit⁻¹) * h2 + h1
  · have h1 : a * ↑ha.unit⁻¹ = 1 := ha.mul_val_inv
    have h2 : (b : K) * ↑b⁻¹ = 1 := b.mul_inv
    linear_combination ((↑b⁻¹ : K) * ↑ha.unit⁻¹) * hrel + (-a * ↑b⁻¹ - d) * h1
      + (-d * a * ↑ha.unit⁻¹ - (b : K) * ↑ha.unit⁻¹) * h2
  · intro E
    have h2 : (b : K) * ↑b⁻¹ = 1 := b.mul_inv
    rw [smul_sub, smul_smul, sub_eq_add_neg, ← neg_smul, neg_neg,
      show -(b : K) * (-a * ↑b⁻¹) = a * ((b : K) * ↑b⁻¹) by ring, h2, mul_one]

end Loop

end QOU.MassTheory.BridgeAHeckeTypeFromFusion
