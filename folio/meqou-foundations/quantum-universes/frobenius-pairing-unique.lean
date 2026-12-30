import QOU.Core.Basic
import QOU.Core.CategoricalFoundations
import Mathlib.CategoryTheory.Simple
import Mathlib.CategoryTheory.Preadditive.Schur
import Mathlib.CategoryTheory.Monoidal.Preadditive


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
    ∃ c : 𝟙_ C ⟶ 𝟙_ C, IsIso c ∧
      fh₁.frobeniusForm = (eqToHom hobj ≫ fh₂.frobeniusForm) ≫ c := by
  have hs₂ : Simple fh₂.obj := hobj ▸ hsimple
  haveI := hsimple
  haveI := hs₂
  haveI h₁ : IsIso fh₁.frobeniusForm := isIso_of_hom_simple fh₁.frobeniusForm_ne_zero
  haveI h₂ : IsIso fh₂.frobeniusForm := isIso_of_hom_simple fh₂.frobeniusForm_ne_zero
  refine ⟨inv (eqToHom hobj ≫ fh₂.frobeniusForm) ≫ fh₁.frobeniusForm, inferInstance, ?_⟩
  simp

section CentralSymmetric

variable {R B : Type*} [CommRing R] [Ring B] [Algebra R B]

/-- The twisting map `a ↦ λ(a · _)` of a linear form `λ : B → R`.  The form is
    **non-degenerate** when this map `B → B*` is bijective. -/
def frobeniusTwist (lam : B →ₗ[R] R) (a : B) : B →ₗ[R] R :=
  lam ∘ₗ LinearMap.mulLeft R a

theorem frobeniusTwist_apply (lam : B →ₗ[R] R) (a x : B) :
    frobeniusTwist lam a x = lam (a * x) := rfl

/-- If `μ(x) = λ(a x)` for symmetric `λ, μ` and `λ` non-degenerate, then `a`
    is central. -/
theorem frobeniusTwist_central (lam mu : B →ₗ[R] R)
    (hinj : Function.Injective (frobeniusTwist lam))
    (hsl : ∀ x y, lam (x * y) = lam (y * x)) (hsm : ∀ x y, mu (x * y) = mu (y * x))
    (a : B) (ha : ∀ x, mu x = lam (a * x)) : ∀ x, a * x = x * a := by
  intro x
  have h : frobeniusTwist lam (a * x) = frobeniusTwist lam (x * a) := by
    ext y
    simp only [frobeniusTwist_apply]
    calc lam (a * x * y) = mu (x * y) := by rw [mul_assoc, ha]
      _ = mu (y * x) := hsm x y
      _ = lam (a * (y * x)) := ha _
      _ = lam (a * y * x) := by rw [mul_assoc]
      _ = lam (x * (a * y)) := hsl _ _
      _ = lam (x * a * y) := by rw [mul_assoc]
  exact hinj h

/-- **Uniqueness of the Frobenius pairing, central symmetric case**
    (`prop:frobenius-pairing-unique`).  Let `B = τ(A)` be an `R`-algebra whose
    structure map `R → B` is injective and has image the centre (`Z(B) = R·1`).
    If `λ₁, λ₂ : B → R` are symmetric and non-degenerate (`a ↦ λᵢ(a · _)` is a
    bijection `B → B*`), then `λ₂ = c • λ₁` for a unit `c ∈ Rˣ`. -/
-- Ref: [leitner2026] quantum-universes/frobenius-pairing-unique
theorem frobeniusForm_unique_central_symmetric (lam₁ lam₂ : B →ₗ[R] R)
    (hnd₁ : Function.Bijective (frobeniusTwist lam₁))
    (hnd₂ : Function.Bijective (frobeniusTwist lam₂))
    (hs₁ : ∀ x y, lam₁ (x * y) = lam₁ (y * x)) (hs₂ : ∀ x y, lam₂ (x * y) = lam₂ (y * x))
    (hcent : ∀ z : B, (∀ x, z * x = x * z) → ∃ r : R, z = algebraMap R B r)
    (hinj : Function.Injective (algebraMap R B)) :
    ∃ c : Rˣ, lam₂ = (c : R) • lam₁ := by
  obtain ⟨a, ha⟩ := hnd₁.2 lam₂
  obtain ⟨a', ha'⟩ := hnd₂.2 lam₁
  have ha_x : ∀ x, lam₂ x = lam₁ (a * x) := fun x => by
    rw [← ha]; rfl
  have ha'_x : ∀ x, lam₁ x = lam₂ (a' * x) := fun x => by
    rw [← ha']; rfl
  obtain ⟨c, hc⟩ := hcent a (frobeniusTwist_central lam₁ lam₂ hnd₁.1 hs₁ hs₂ a ha_x)
  obtain ⟨d, hd⟩ := hcent a' (frobeniusTwist_central lam₂ lam₁ hnd₂.1 hs₂ hs₁ a' ha'_x)
  have haa' : a * a' = 1 := by
    apply hnd₁.1
    ext x
    simp only [frobeniusTwist_apply, one_mul]
    rw [mul_assoc, ← ha_x, ← ha'_x]
  have hcd : c * d = 1 := by
    apply hinj
    rw [map_mul, ← hc, ← hd, haa', map_one]
  refine ⟨⟨c, d, hcd, by rw [mul_comm, hcd]⟩, ?_⟩
  ext x
  simp only [LinearMap.smul_apply, smul_eq_mul]
  rw [ha_x, hc, ← Algebra.smul_def, map_smul, smul_eq_mul]

/-- **`prop:frobenius-pairing-unique`, both claims.**  `H` stands for the
    `R`-module of morphisms `A → 𝟙` and `T : H → (B → R)` for the action of
    `τ` on them, `R`-linear.  For non-degenerate symmetric forms `∫₁, ∫₂ ∈ H`
    there is a unit `c` with `τ(∫₂) = c • τ(∫₁)`; if `τ` is faithful on `H`
    (`T` injective), then `∫₂ = c • ∫₁`. -/
-- Ref: [leitner2026] quantum-universes/frobenius-pairing-unique
theorem frobenius_pairing_unique {H : Type*} [AddCommGroup H] [Module R H]
    (T : H →ₗ[R] (B →ₗ[R] R)) (f₁ f₂ : H)
    (hnd₁ : Function.Bijective (frobeniusTwist (T f₁)))
    (hnd₂ : Function.Bijective (frobeniusTwist (T f₂)))
    (hs₁ : ∀ x y, T f₁ (x * y) = T f₁ (y * x)) (hs₂ : ∀ x y, T f₂ (x * y) = T f₂ (y * x))
    (hcent : ∀ z : B, (∀ x, z * x = x * z) → ∃ r : R, z = algebraMap R B r)
    (hinj : Function.Injective (algebraMap R B)) :
    ∃ c : Rˣ, T f₂ = (c : R) • T f₁ ∧ (Function.Injective T → f₂ = (c : R) • f₁) := by
  obtain ⟨c, hc⟩ :=
    frobeniusForm_unique_central_symmetric (T f₁) (T f₂) hnd₁ hnd₂ hs₁ hs₂ hcent hinj
  exact ⟨c, hc, fun hT => hT (by rw [map_smul]; exact hc)⟩

end CentralSymmetric

end QOU

