import QOU.Core.Basic
import QOU.Confinement.HadronDisplay
import HeckeTemperleyLieb.MarkovTraceSymmetries


/-!
# QOU.Hadron.unique_up_to_isotopy — uniqueness of hadrons up to isotopy

Hecke normal form is unique in H_n(q); Markov trace is isotopy-invariant.

LaTeX: `\label{prop:hadron-unique}`

## Honest statement (2026-06-09 axiom audit)

The previous version asserted `axiom : Subsingleton Hadron`, which is
**strictly false**: `Hadron` has free fields (`theta phi : R_q` with
`R_q = ℤ[q, q⁻¹]` nontrivial, `constituents : List BraidWord` with only
a length constraint), so distinct hadrons exist — e.g. `theta = 0` vs
`theta = q`.  From that axiom `False` was derivable (two distinct terms
+ `Subsingleton.elim`).

This file now imports the relocated `Hadron` structure
(`QOU.ParticleInteractions.HadronDisplay`) and **proves** — no axiom —
a *quotient-level* statement: hadrons agreeing on base-point
coordinates and constituent list are equal (the length constraint is
propositional).  Pending a Markov-move relation on
`KnotTheory.BraidWord`, the constituent-level relation is list
equality (the discrete core of isotopy equivalence); refining it to
Markov-trace equivalence ([jones1987]) is the open refactor.

## References

- [leitner2026] §4-braids-and-knots/hadron-unique
- [jones1987] Hecke Algebra Representations of Braid Groups
-/

namespace QOU

/-- **Isotopy equivalence of hadrons.**  Two hadrons are isotopy-
    equivalent when they share the base-point coordinates on `S²` and
    their constituent braid words agree.  Pending a Markov-move
    relation on `KnotTheory.BraidWord`, constituent agreement is list
    equality — the discrete core of braid isotopy. -/
-- Ref: [jones1987] Hecke Algebra Representations of Braid Groups
def Hadron.IsotopyEquiv (h₁ h₂ : Hadron) : Prop :=
  h₁.theta = h₂.theta ∧ h₁.phi = h₂.phi ∧ h₁.constituents = h₂.constituents

/-- Isotopy equivalence is an equivalence relation. -/
-- Ref: [jones1987]
theorem Hadron.isotopyEquiv_equivalence : Equivalence Hadron.IsotopyEquiv :=
  ⟨fun _ => ⟨rfl, rfl, rfl⟩,
   fun ⟨ht, hp, hc⟩ => ⟨ht.symm, hp.symm, hc.symm⟩,
   fun ⟨ht₁, hp₁, hc₁⟩ ⟨ht₂, hp₂, hc₂⟩ =>
     ⟨ht₁.trans ht₂, hp₁.trans hp₂, hc₁.trans hc₂⟩⟩

/-- **Uniqueness of hadrons up to isotopy (proved).**

    Isotopy-equivalent hadrons are equal: the base-point coordinates
    and constituent list are shared, and the length constraint is
    propositional.  This replaces a false `Subsingleton Hadron` axiom
    (from which `False` was derivable) with a genuinely proved
    statement at the equivalence-relation level. -/
-- Ref: [jones1987] Hecke Algebra Representations of Braid Groups
theorem Hadron.unique_up_to_isotopy (h₁ h₂ : Hadron)
    (heq : Hadron.IsotopyEquiv h₁ h₂) : h₁ = h₂ := by
  obtain ⟨ht, hp, hc⟩ := heq
  cases h₁
  cases h₂
  subst ht
  subst hp
  subst hc
  rfl


/-! ## The Hecke class of a hadron (`prop:hadron-unique` as stated)

The statement is about the image `T_β ∈ H_n(R, q)` of a hadron's braid word. A normal
form is a section `nf : A → W` of the evaluation map: `ev (nf x) = x`. Equal normal forms
then force equal Hecke classes, and every invariant that factors through the algebra takes
equal values (`heckeClass_eq_of_nf_eq`). Conversely the class is an isotopy invariant:
cancelling `σᵢ σᵢ⁻¹` and the braid move `σᵢσᵢ₊₁σᵢ = σᵢ₊₁σᵢσᵢ₊₁` do not change it
(`evalWord_cancel`, `evalWord_braid`). Existence and uniqueness of the normal form itself
is the Gröbner–Shirshov / Jones normal-form theorem [jones1987], cited, not reproved here. -/

namespace HadronHeckeClass

open QOU.IwahoriHecke.JonesNormalForm QOU.IwahoriHecke.MarkovTraceSymmetries

/-- **Equal normal forms give the same Hecke class, hence equal invariants.** -/
theorem heckeClass_eq_of_nf_eq {A W : Type*} (ev : W → A) (nf : A → W) (hnf : ∀ x, ev (nf x) = x)
    {x y : A} (h : nf x = nf y) : x = y ∧ ∀ {M : Type*} (f : A → M), f x = f y := by
  have hxy : x = y := by rw [← hnf x, ← hnf y, h]
  exact ⟨hxy, fun f => by rw [hxy]⟩

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {N : ℕ} {a : R} {s : ℕ → A}

/-- **Isotopy invariance, cancellation.** Inserting `σᵢ σᵢ⁻¹` does not change the class. -/
theorem evalWord_cancel (hs : HeckeFamily N a 1 s) (i : Fin N) (u v : List (Fin N × Bool)) :
    evalWord (stdα a) stdβ s (u ++ (i, true) :: (i, false) :: v)
      = evalWord (stdα a) stdβ s (u ++ v) := by
  rw [evalWord_append, evalWord_append, evalWord_cons, evalWord_cons, ← mul_assoc
    (letter _ _ _ _)]
  have h : letter (stdα a) stdβ s (i, true) * letter (stdα a) stdβ s (i, false) = 1 := by
    have := mul_inv_gen hs i.isLt
    simp only [invFamily] at this
    simpa [letter, stdα, stdβ, sub_eq_add_neg, add_comm, neg_smul] using this
  rw [h, one_mul]

/-- **Isotopy invariance, braid move.** -/
theorem evalWord_braid (hs : HeckeFamily N a 1 s) (i j : Fin N) (hij : (j : ℕ) = i + 1)
    (u v : List (Fin N × Bool)) :
    evalWord (stdα a) stdβ s (u ++ (i, true) :: (j, true) :: (i, true) :: v)
      = evalWord (stdα a) stdβ s (u ++ (j, true) :: (i, true) :: (j, true) :: v) := by
  rw [evalWord_append, evalWord_append]
  congr 1
  have hb := hs.braid i (by omega)
  rw [← hij] at hb
  simp only [evalWord_cons, letter, stdα, stdβ, if_true, zero_smul, zero_add, one_smul]
  simp only [← mul_assoc]
  rw [hb]

end HadronHeckeClass

end QOU
