/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Functor.Basic
import Mathlib.CategoryTheory.Functor.Category
import Mathlib.CategoryTheory.NatTrans
import Mathlib.CategoryTheory.Iso
import MathlibExt.CategoricalPolyJets

/-!
# QOU.QGeometricLanglands.q_gl_fiber_functor — Categorical Fibre-Functor Rigidity, `PolyJetCat` Realisation, & §3b Carrier (`cj463`)

Formalisation for content block
[`conj:q-gl-fiber-functor`](../../../quantum-observable-universe/q-geometric-langlands/q-gl-fiber-functor.md):
*Fibre-functor mediation of the $q$-Langlands correspondence.*

## Architecture & Categorical Discipline (`0 sorry`, `0 Mathlib.Tactic`, `0 Real.*`, `0 [Field]`)

1. **Section 1 — Genuine `CategoryTheory` Tannakian Fibre-Functor Mediation (`RigidFibreMediation`):**
   - Replaces kitchen-sink `Mathlib.Tactic` with targeted `CategoryTheory` imports.
   - Proves (`natTrans_unique_of_whiskerRight_eq`, `iso_unique_of_isoWhiskerRight_eq`,
     `aut_eq_refl_of_fibre_refl`) that for any faithful fibre functor `τ : 𝒟 ⥤ 𝒱`, candidate
     functors `L₁, L₂ : 𝒞 ⥤ 𝒟` admit at most one natural transformation (and at most one natural
     isomorphism) lifting any given `τ`-fibre equivalence `(L₁ ⋙ τ) ≅ (L₂ ⋙ τ)`, while any
     automorphism acting trivially on `L ⋙ τ` is `Iso.refl L`.

2. **Section 2 — Concrete `PolyJetCat` Spectral Fibre Functor (`ScaleSpectralCat R`):**
   - Constructs `ScaleSpectralCat R` over any `[CommRing R]` and the `CategoryTheory.Functor`
     `spectralFibreFunctor R : PolyJetCat R ⥤ ScaleSpectralCat R` mapping a Frobenius–Euler jet
     morphism `(N, P(θ))` to its decimation scale `N` and integer-mode spectrum `n ↦ P(n)`.
   - Proves (`poly_eq_of_eval_nat_eq`, `spectralFibreFunctor_map_injective`) over every
     `[CommRing R] [IsDomain R] [CharZero R]` (including `ℤ` and `ℚ`, zero `[Field]` binder) via
     monic `(X - n)` division descent that `spectralFibreFunctor R` is **faithful**, instantiating
     `RigidFibreMediation` on `PolyJetCat R` (`polyJetRigidFibreMediation`).

3. **Section 3 — §3b Conjectural Class `q_gl_fiber_functor` (No Global Instance):**
   - Preserves `class q_gl_fiber_functor` with **no global instance** (`AGENTS.md` §3b-tax,
     rule 13a) and its conditional corollaries `compatible_subsingleton`, `compatible_apply_eq`,
     and `compatible_iff_eq_of_base`.
-/

set_option autoImplicit false

namespace QOU.QGeometricLanglands

open CategoryTheory
open MathlibExt.CategoricalPolyJets

/-! ## Section 1: Categorical Tannakian Fibre-Functor Rigidity (`CategoryTheory`) -/

section CategoricalFibreRigidity

universe u₁ v₁ u₂ v₂ u₃ v₃

/-- Categorical Tannakian mediation datum: a fibre functor `τ : 𝒟 ⥤ 𝒱` faithful on morphisms. -/
structure RigidFibreMediation (𝒟 : Type u₂) [Category.{v₂} 𝒟]
    (𝒱 : Type u₃) [Category.{v₃} 𝒱] where
  /-- Underlying fibre functor `τ : 𝒟 ⥤ 𝒱`. -/
  τ : 𝒟 ⥤ 𝒱
  /-- Faithfulness (`Hom`-injectivity) of `τ`. -/
  map_injective : ∀ {X Y : 𝒟} {f g : X ⟶ Y}, τ.map f = τ.map g → f = g

namespace RigidFibreMediation

variable {𝒞 : Type u₁} [Category.{v₁} 𝒞]
variable {𝒟 : Type u₂} [Category.{v₂} 𝒟]
variable {𝒱 : Type u₃} [Category.{v₃} 𝒱]

/-- Post-composition / fibre-evaluation functor `(𝒞 ⥤ 𝒟) ⥤ (𝒞 ⥤ 𝒱)` sending `L ↦ L ⋙ m.τ`. -/
def whiskerFibre (𝒞 : Type u₁) [Category.{v₁} 𝒞] (m : RigidFibreMediation 𝒟 𝒱) :
    (𝒞 ⥤ 𝒟) ⥤ (𝒞 ⥤ 𝒱) where
  obj L := L ⋙ m.τ
  map α :=
    { app := fun X => m.τ.map (α.app X)
      naturality := fun _ _ f => by
        dsimp
        rw [← m.τ.map_comp, α.naturality, m.τ.map_comp] }
  map_id _ := by
    ext X
    exact m.τ.map_id _
  map_comp _ _ := by
    ext X
    exact m.τ.map_comp _ _

/-- **Uniqueness of `τ`-Mediated Natural Transformations:**
Any two natural transformations `α, β : L₁ ⟶ L₂` inducing the same transformation under
`(m.whiskerFibre 𝒞).map` are equal. -/
theorem natTrans_unique_of_whiskerRight_eq (m : RigidFibreMediation 𝒟 𝒱)
    {L₁ L₂ : 𝒞 ⥤ 𝒟} {α β : L₁ ⟶ L₂}
    (h : (m.whiskerFibre 𝒞).map α = (m.whiskerFibre 𝒞).map β) :
    α = β := by
  ext X
  have hX := congr_app h X
  dsimp [whiskerFibre] at hX
  exact m.map_injective hX

/-- **Uniqueness of `τ`-Mediated Natural Isomorphisms:**
Any two natural isomorphisms `e₁, e₂ : L₁ ≅ L₂` lifting the same fibre isomorphism under
`(m.whiskerFibre 𝒞).mapIso` coincide (`e₁ = e₂`). -/
theorem iso_unique_of_isoWhiskerRight_eq (m : RigidFibreMediation 𝒟 𝒱)
    {L₁ L₂ : 𝒞 ⥤ 𝒟} {e₁ e₂ : L₁ ≅ L₂}
    (h : (m.whiskerFibre 𝒞).mapIso e₁ = (m.whiskerFibre 𝒞).mapIso e₂) :
    e₁ = e₂ := by
  apply Iso.ext
  exact m.natTrans_unique_of_whiskerRight_eq (congrArg Iso.hom h)

/-- **Triviality of Fibre-Preserving Automorphisms (`Tannakian Rigidity`):**
Any natural automorphism `e : L ≅ L` acting as `Iso.refl (L ⋙ m.τ)` on the fibre functor
equals `Iso.refl L`. -/
theorem aut_eq_refl_of_fibre_refl (m : RigidFibreMediation 𝒟 𝒱)
    {L : 𝒞 ⥤ 𝒟} {e : L ≅ L}
    (h : (m.whiskerFibre 𝒞).mapIso e = Iso.refl (L ⋙ m.τ)) :
    e = Iso.refl L :=
  m.iso_unique_of_isoWhiskerRight_eq (h.trans ((m.whiskerFibre 𝒞).mapIso_refl L).symm)

end RigidFibreMediation

end CategoricalFibreRigidity

/-! ## Section 2: Concrete `PolyJetCat R` Spectral Fibre Functor (`0 [Field]`) -/

section PolyJetFibreFunctor

/-- Spectral target category `ScaleSpectralCat R`: objects are formal power series `PowerSeries R`
and morphisms `(N, s)` record the Kubert–Kummer decimation scale `N ≥ 1` and Euler mode spectrum
`s : ℕ → R` under the semi-direct law `(N₁, s₁) ≫ (N₂, s₂) = (N₁ * N₂, n ↦ s₂ n * s₁ (N₂ * n))`. -/
structure ScaleSpectralCat (R : Type*) [CommRing R] where
  /-- Underlying formal series object. -/
  series : PowerSeries R

/-- Morphisms in `ScaleSpectralCat R`. -/
structure ScaleSpectralHom {R : Type*} [CommRing R]
    (X Y : ScaleSpectralCat R) where
  /-- Positive Kubert–Kummer scale `N ≥ 1`. -/
  scale : ℕ
  scale_pos : 1 ≤ scale
  /-- Mode multiplier `n ↦ s(n)` on `ℕ`. -/
  spectrum : ℕ → R

@[ext] theorem ScaleSpectralHom.ext {R : Type*} [CommRing R]
    {X Y : ScaleSpectralCat R} {f g : ScaleSpectralHom X Y}
    (hs : f.scale = g.scale) (hsp : f.spectrum = g.spectrum) : f = g := by
  cases f
  cases g
  cases hs
  cases hsp
  rfl

instance scaleSpectralCategory {R : Type*} [CommRing R] :
    Category (ScaleSpectralCat R) where
  Hom X Y := ScaleSpectralHom X Y
  id _ :=
    { scale := 1
      scale_pos := le_rfl
      spectrum := fun _ => 1 }
  comp f g :=
    { scale := f.scale * g.scale
      scale_pos := Nat.mul_pos f.scale_pos g.scale_pos
      spectrum := fun n => g.spectrum n * f.spectrum (g.scale * n) }
  id_comp f := by
    apply ScaleSpectralHom.ext (Nat.one_mul f.scale)
    funext n
    exact mul_one (f.spectrum n)
  comp_id f := by
    apply ScaleSpectralHom.ext (Nat.mul_one f.scale)
    funext n
    simp
  assoc f g h := by
    apply ScaleSpectralHom.ext (Nat.mul_assoc f.scale g.scale h.scale)
    funext n
    simp [mul_assoc]

/-- **Spectral Fibre Functor `PolyJetCat R ⥤ ScaleSpectralCat R`:**
Evaluates every Frobenius–Euler differential-decimation morphism `(N, P(θ))` on the `θ`-eigenspectrum
`ℕ → R`. -/
noncomputable def spectralFibreFunctor (R : Type*) [CommRing R] :
    PolyJetCat R ⥤ ScaleSpectralCat R where
  obj f := ⟨f.jet⟩
  map φ :=
    { scale := φ.scale
      scale_pos := φ.scale_pos
      spectrum := fun n => φ.diffPoly.eval (n : R) }
  map_id _ := by
    apply ScaleSpectralHom.ext
    · rfl
    · funext n
      change Polynomial.eval (n : R) (1 : Polynomial R) = 1
      simp
  map_comp φ ψ := by
    apply ScaleSpectralHom.ext
    · rfl
    · funext n
      change Polynomial.eval (n : R)
          (ψ.diffPoly * φ.diffPoly.comp (Polynomial.C (ψ.scale : R) * Polynomial.X)) =
        Polynomial.eval (n : R) ψ.diffPoly * Polynomial.eval ((ψ.scale * n : ℕ) : R) φ.diffPoly
      simp [Polynomial.eval_mul, Polynomial.eval_comp]

/-- Monic linear division descent: over `[CommRing R] [IsDomain R] [CharZero R]`, any polynomial
vanishing on all `n ≥ m₀` in `ℕ` is identically `0` (zero `[Field]` binder). -/
private theorem poly_eq_zero_of_eval_nat_ge_zero
    {R : Type*} [CommRing R] [IsDomain R] [CharZero R] :
    ∀ (d : ℕ) (D : Polynomial R), D.natDegree ≤ d →
      (∃ m₀ : ℕ, ∀ n : ℕ, m₀ ≤ n → D.eval (n : R) = 0) → D = 0
  | 0, D, hd, ⟨m₀, hm₀⟩ => by
      rw [Polynomial.eq_C_of_natDegree_le_zero hd] at hm₀ ⊢
      have h0 := hm₀ m₀ le_rfl
      rw [Polynomial.eval_C] at h0
      rw [h0, map_zero]
  | d + 1, D, hd, ⟨m₀, hm₀⟩ => by
      by_cases hD0 : D = 0
      · exact hD0
      · have hmon : (Polynomial.X - Polynomial.C (m₀ : R)).Monic := Polynomial.monic_X_sub_C _
        have hroot : Polynomial.IsRoot D (m₀ : R) := hm₀ m₀ le_rfl
        have hmul : (Polynomial.X - Polynomial.C (m₀ : R)) *
            (D /ₘ (Polynomial.X - Polynomial.C (m₀ : R))) = D :=
          Polynomial.mul_divByMonic_eq_iff_isRoot.mpr hroot
        set Q := D /ₘ (Polynomial.X - Polynomial.C (m₀ : R))
        have hQ_ne : Q ≠ 0 := by
          intro hQ0
          rw [hQ0, mul_zero] at hmul
          exact hD0 hmul.symm
        have hdeg_eq : D.natDegree = 1 + Q.natDegree := by
          rw [← hmul, Polynomial.natDegree_mul hmon.ne_zero hQ_ne, Polynomial.natDegree_X_sub_C]
        have hQ_eval : ∀ n : ℕ, m₀ + 1 ≤ n → Q.eval (n : R) = 0 := by
          intro n hn
          have hDn : D.eval (n : R) = 0 := hm₀ n (by omega)
          rw [← hmul, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
            Polynomial.eval_C] at hDn
          rcases mul_eq_zero.mp hDn with hsub | hQn
          · exfalso
            have hne_nat : n ≠ m₀ := by omega
            exact hne_nat (Nat.cast_injective (sub_eq_zero.mp hsub))
          · exact hQn
        have hQ0 : Q = 0 :=
          poly_eq_zero_of_eval_nat_ge_zero d Q (by omega) ⟨m₀ + 1, hQ_eval⟩
        exact absurd hQ0 hQ_ne

/-- Two polynomials over `[CommRing R] [IsDomain R] [CharZero R]` agreeing on all `n : ℕ` coincide. -/
theorem poly_eq_of_eval_nat_eq {R : Type*} [CommRing R] [IsDomain R] [CharZero R]
    {P Q : Polynomial R} (h : ∀ n : ℕ, P.eval (n : R) = Q.eval (n : R)) :
    P = Q := by
  have h0 : P - Q = 0 :=
    poly_eq_zero_of_eval_nat_ge_zero (P - Q).natDegree (P - Q) le_rfl
      ⟨0, fun n _ => by simp [Polynomial.eval_sub, h n]⟩
  exact sub_eq_zero.mp h0

/-- **Faithfulness of `spectralFibreFunctor R` over `[CommRing R] [IsDomain R] [CharZero R]`:** -/
theorem spectralFibreFunctor_map_injective
    {R : Type*} [CommRing R] [IsDomain R] [CharZero R]
    {f g : PolyJetCat R} {φ ψ : f ⟶ g}
    (h : (spectralFibreFunctor R).map φ = (spectralFibreFunctor R).map ψ) :
    φ = ψ := by
  have hs : φ.scale = ψ.scale := congrArg ScaleSpectralHom.scale h
  have hsp : ∀ n : ℕ, φ.diffPoly.eval (n : R) = ψ.diffPoly.eval (n : R) :=
    fun n => congrFun (congrArg ScaleSpectralHom.spectrum h) n
  exact PolyJetHom.ext hs (poly_eq_of_eval_nat_eq hsp)

/-- Concrete `RigidFibreMediation` instance-datum for `PolyJetCat R` (`R = ℤ`, `ℚ`, etc.). -/
noncomputable def polyJetRigidFibreMediation
    (R : Type*) [CommRing R] [IsDomain R] [CharZero R] :
    RigidFibreMediation (PolyJetCat R) (ScaleSpectralCat R) where
  τ := spectralFibreFunctor R
  map_injective := spectralFibreFunctor_map_injective

end PolyJetFibreFunctor

/-! ## Section 3: §3b Conjectural Class `q_gl_fiber_functor` (No Global Instance) -/

/-- **Fibre-functor mediation of the $q$-Langlands correspondence.**

    Conjectural class — see
    [`conj:q-gl-fiber-functor`](../../../quantum-observable-universe/q-geometric-langlands/q-gl-fiber-functor.md). -/
class q_gl_fiber_functor where
  /-- Candidate $q$-GL equivalences $\mathbb{L}_q$. -/
  Equivalence : Type
  /-- Compatibility with the Hecke-eigensheaf structure and the fibre
      functor $\tau$. -/
  compatible : Equivalence → Prop
  /-- **The conjecture**: the rigidity of $\tau$ forces $\mathbb{L}_q$
      to be unique — any two $\tau$/Hecke-compatible equivalences are
      connected by a unique natural isomorphism (modelled as equality). -/
  uniqueness : ∀ L L' : Equivalence, compatible L → compatible L' → L = L'

namespace q_gl_fiber_functor

variable [h : q_gl_fiber_functor]

/-- **The subtype of $\tau$-compatible equivalences is a subsingleton.** -/
theorem compatible_subsingleton :
    Subsingleton { L : h.Equivalence // h.compatible L } :=
  ⟨fun ⟨L₁, h₁⟩ ⟨L₂, h₂⟩ => Subtype.ext (h.uniqueness L₁ L₂ h₁ h₂)⟩

/-- **Any observable functional on candidate equivalences is constant across
    $\tau$-compatible realisations.** -/
theorem compatible_apply_eq {α : Type*} (f : h.Equivalence → α)
    {L₁ L₂ : h.Equivalence} (h₁ : h.compatible L₁) (h₂ : h.compatible L₂) :
    f L₁ = f L₂ :=
  congrArg f (h.uniqueness L₁ L₂ h₁ h₂)

/-- **Pointed characterisation of $\tau$-compatibility.**
    Once a base $\tau$-compatible equivalence $L_0$ is given, another
    candidate $L$ is $\tau$-compatible if and only if $L = L_0$. -/
theorem compatible_iff_eq_of_base {L₀ : h.Equivalence} (h₀ : h.compatible L₀)
    (L : h.Equivalence) :
    h.compatible L ↔ L = L₀ :=
  ⟨fun hL => h.uniqueness L L₀ hL h₀, fun hEq => hEq ▸ h₀⟩

end q_gl_fiber_functor

-- **No instance is provided — that is the honest open state** (AGENTS.md
-- §3b-tax, rule 13a). Downstream results must take `[q_gl_fiber_functor]`
-- as an explicit hypothesis.

end QOU.QGeometricLanglands
