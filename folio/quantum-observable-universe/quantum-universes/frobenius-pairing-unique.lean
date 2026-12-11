import QOU.Core.Basic
import QOU.Core.CategoricalFoundations
import Mathlib.CategoryTheory.Simple
import Mathlib.CategoryTheory.Preadditive.Schur
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.Algebra.Algebra.Bilinear


/-!
# QOU.FrobeniusHopfData.frobeniusForm_unique — uniqueness of the Frobenius pairing

Two non-degenerate Frobenius pairings on the same QU object A differ
by an invertible scalar c ∈ Aut_𝐂(𝟙).  For simple A, this follows
from 1-dimensionality of Hom(𝟙, A).

LaTeX: `\label{prop:frobenius-pairing-unique}`

## Honest statement (2026-06-09 axiom audit)

The previous version asserted
`axiom : Subsingleton (FrobeniusHopfData C)`, which is **strictly
false**: (1) `FrobeniusHopfData C` bundles the carrier `obj : C`, so
two instances may differ at the object level; (2) even on a fixed
object the Frobenius form is unique only *up to an invertible scalar*
in `End(𝟙)`, not on the nose.

This file replaces that false `Subsingleton` axiom with the honest
**conditional** statement: on a *simple* common object the Frobenius
form is unique up to an invertible scalar.  That sharpened claim is
the genuine categorical content (Schur 1-dimensionality of
`Hom(A, 𝟙)` for simple `A`, [kock2004] Ch 2).  It is proved here as
`frobeniusForm_unique_of_schur`, under the Schur hypotheses it needs
(preadditive with kernels, monoidal-preadditive, simple unit). A former
named axiom stating it without those hypotheses had no Lean consumer
and was deleted on owner approval, 2026-11-23.  `FrobeniusHopfData` is imported here from the `QOU`
library.

## References

- [leitner2026] §1-quantum-universes/frobenius-pairing-unique
- [kock2004] Frobenius Algebras and 2D Topological Quantum Field
  Theories (Cambridge LMS 59), Ch 2
-/

namespace QOU

open CategoryTheory
open MonoidalCategory

universe u v

/-- A Frobenius form is nonzero whenever its object is simple: if `λ = 0`
    then `ev = μ ≫ λ = 0`, and the left snake identity makes `𝟙_A = 0`. -/
theorem FrobeniusHopfData.frobeniusForm_ne_zero
    {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
    [MonoidalPreadditive C] [CategoryTheory.BraidedCategory C]
    (fh : FrobeniusHopfData C) [Simple fh.obj] :
    fh.frobeniusForm ≠ 0 := by
  intro h
  apply id_nonzero fh.obj
  rw [← fh.pairing_snake_left, h, Limits.comp_zero, MonoidalPreadditive.zero_whiskerRight]
  simp

/-- **Uniqueness of the Frobenius form up to an invertible scalar, proved
    under Schur hypotheses.**

    If `C` is preadditive with kernels and monoidal-preadditive, and both the
    common object and the tensor unit are simple, then each Frobenius form
    `A ⟶ 𝟙` is nonzero, hence an isomorphism by Schur's lemma, and
    `c := (e ≫ λ₂)⁻¹ ≫ λ₁` is the required invertible scalar.

    Whether the statement holds without these hypotheses (no linear
    structure, no simplicity of `𝟙`) is open (bean `qou-n2un`); the former
    axiom asserting that was deleted on owner approval, 2026-11-23. -/
-- Ref: [kock2004] Frobenius Algebras and 2D TQFT, Ch 2
theorem FrobeniusHopfData.frobeniusForm_unique_of_schur
    {C : Type u} [Category.{v} C] [Preadditive C] [Limits.HasKernels C]
    [MonoidalCategory C] [MonoidalPreadditive C] [CategoryTheory.BraidedCategory C]
    [Simple (𝟙_ C)]
    (fh₁ fh₂ : FrobeniusHopfData C)
    (hobj : fh₁.obj = fh₂.obj)
    (hsimple : Simple fh₁.obj) :
    ∃ c : End (𝟙_ C), IsIso c ∧
      fh₁.frobeniusForm = (eqToHom hobj ≫ fh₂.frobeniusForm) ≫ c := by
  have hs₂ : Simple fh₂.obj := hobj ▸ hsimple
  haveI := hsimple
  haveI := hs₂
  haveI h₁ : IsIso fh₁.frobeniusForm := isIso_of_hom_simple fh₁.frobeniusForm_ne_zero
  haveI h₂ : IsIso fh₂.frobeniusForm := isIso_of_hom_simple fh₂.frobeniusForm_ne_zero
  refine ⟨inv (eqToHom hobj ≫ fh₂.frobeniusForm) ≫ fh₁.frobeniusForm, inferInstance, ?_⟩
  simp

/-! ## The central symmetric case (`prop:frobenius-pairing-unique` as stated)

The block's statement is proved in two steps, matching its narrative proof:

1. `frobeniusForm_unique_central_symmetric` — the algebraic core on `B = τ(A)`:
   two non-degenerate symmetric `R`-linear forms on an `R`-algebra whose centre is
   `R · 1` (structure map injective) differ by a unit of `R`. Non-degeneracy is the
   bijectivity of `a ↦ λ(a · _)`, `B → B* = Hom_R(B, R)`; for `B` finitely generated
   projective this is the usual non-degeneracy of the trace form.
2. `eq_smul_of_faithful_linear` — the transport back to `C`: a faithful `R`-linear
   functor reflects `g = c • f`.

Ring-first: `R` is any commutative ring, `B` any `R`-algebra; no field, no ℝ. -/

/-- **Algebraic core of `prop:frobenius-pairing-unique`.** Let `B` be an algebra over a
commutative ring `R` with centre `R · 1_B` (every central element is `r · 1_B`, and
`r ↦ r · 1_B` is injective). Two non-degenerate symmetric forms `λ₁ λ₂ : B → R` differ
by a unit: `λ₂ = c • λ₁` with `c ∈ Rˣ`. -/
theorem frobeniusForm_unique_central_symmetric
    {R B : Type*} [CommRing R] [Ring B] [Algebra R B]
    (l₁ l₂ : B →ₗ[R] R)
    (hnd₁ : Function.Bijective (fun a : B => l₁ ∘ₗ LinearMap.mulLeft R a))
    (hnd₂ : Function.Bijective (fun a : B => l₂ ∘ₗ LinearMap.mulLeft R a))
    (hsym₁ : ∀ x y : B, l₁ (x * y) = l₁ (y * x))
    (hsym₂ : ∀ x y : B, l₂ (x * y) = l₂ (y * x))
    (hcent : ∀ z : B, (∀ x : B, z * x = x * z) → ∃ r : R, z = algebraMap R B r)
    (hinj : Function.Injective (algebraMap R B)) :
    ∃ c : Rˣ, l₂ = (c : R) • l₁ := by
  -- the twist element `a` with `λ₂ = λ₁(a · _)`
  obtain ⟨a, ha⟩ := hnd₁.2 l₂
  have ha' : ∀ x, l₂ x = l₁ (a * x) := fun x => by
    rw [← ha]; rfl
  -- the inverse twist `a'` with `λ₁ = λ₂(a' · _)`
  obtain ⟨b, hb⟩ := hnd₂.2 l₁
  have hb' : ∀ x, l₁ x = l₂ (b * x) := fun x => by
    rw [← hb]; rfl
  -- symmetry of both forms makes `a` central
  have hacent : ∀ x : B, a * x = x * a := by
    intro x
    apply hnd₁.1
    refine LinearMap.ext fun y => ?_
    show l₁ (a * x * y) = l₁ (x * a * y)
    calc l₁ (a * x * y) = l₂ (x * y) := by rw [ha', mul_assoc]
      _ = l₂ (y * x) := hsym₂ x y
      _ = l₁ (a * y * x) := by rw [ha', mul_assoc]
      _ = l₁ (x * (a * y)) := hsym₁ _ _
      _ = l₁ (x * a * y) := by rw [mul_assoc]
  have hbcent : ∀ x : B, b * x = x * b := by
    intro x
    apply hnd₂.1
    refine LinearMap.ext fun y => ?_
    show l₂ (b * x * y) = l₂ (x * b * y)
    calc l₂ (b * x * y) = l₁ (x * y) := by rw [hb', mul_assoc]
      _ = l₁ (y * x) := hsym₁ x y
      _ = l₂ (b * y * x) := by rw [hb', mul_assoc]
      _ = l₂ (x * (b * y)) := hsym₂ _ _
      _ = l₂ (x * b * y) := by rw [mul_assoc]
  -- `a * b = 1`, by uniqueness of the twist of `λ₁` by itself
  have hab : a * b = 1 := by
    apply hnd₁.1
    refine LinearMap.ext fun x => ?_
    show l₁ (a * b * x) = l₁ (1 * x)
    rw [one_mul, mul_assoc, ← ha', ← hb']
  -- centrality turns `a`, `b` into scalars `c`, `d` with `c d = 1`
  obtain ⟨c, hc⟩ := hcent a hacent
  obtain ⟨d, hd⟩ := hcent b hbcent
  have hcd : c * d = 1 := hinj (by rw [map_mul, ← hc, ← hd, hab, map_one])
  refine ⟨⟨c, d, hcd, by rw [mul_comm]; exact hcd⟩, LinearMap.ext fun x => ?_⟩
  show l₂ x = c • l₁ x
  rw [ha', hc, ← Algebra.smul_def, map_smul]

/-- **Transport step of `prop:frobenius-pairing-unique`.** A faithful `R`-linear functor
reflects proportionality: if `F g = c • F f` then `g = c • f`. Applied to the
transcription functor `τ`, it lifts `τ(∫⁽²⁾) = c · τ(∫⁽¹⁾)` to `∫⁽²⁾ = c · ∫⁽¹⁾`. -/
theorem eq_smul_of_faithful_linear
    {R : Type*} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
    {D : Type*} [Category D] [Preadditive D] [Linear R D]
    (F : C ⥤ D) [F.Faithful] [F.Additive] [F.Linear R]
    {X Y : C} (f g : X ⟶ Y) (c : R) (h : F.map g = c • F.map f) : g = c • f :=
  F.map_injective (by rw [Functor.map_smul]; exact h)

end QOU
