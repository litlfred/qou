import QOU.Core.Basic
import QOU.Confinement.HadronDisplay
import HeckeTemperleyLieb.BraidGroup
import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import HeckeTemperleyLieb.MarkovTraceUnique


/-!
# Uniqueness of hadrons up to Hecke class

`QOU.HadronUnique.hadron_unique_hecke` (the backing of `prop:hadron-unique`): isotopic linking
braids give the same Hecke class, and two hadrons whose Hecke classes have the same normal form
define the same element of `H_n(q)`, so every linear functional on `H_n(q)`, every Markov trace
on the Hecke tower included, agrees on them. Neither equality of the hadrons as composites nor
braid isotopy is concluded.

`Hadron.unique_up_to_isotopy` below is the record-level step: hadrons whose base point and
constituent words agree are equal (`Hadron.IsotopyEquiv` is that field-wise agreement).

LaTeX: `\label{prop:hadron-unique}`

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

end QOU

/-!
## The Hecke model: hadrons with the same Hecke normal form

A hadron composite carries, besides its base point and constituents, the braid of its linking.
Its Hecke class is the image of that braid in `H_n(q)` under the quotient map
`B_{n+1} → H_n(q)ˣ`, `σ_i ↦ σ_i` (`heckeRep`; restated here because content-block siblings
cannot import each other). Braid isotopy, that is equality in the braid group, preserves the Hecke
class by construction. A Hecke normal form is a choice of representative word for each element:
a map `nf : H_n(q) → K⟨σ_0, …, σ_{n-1}⟩` with `mk (nf x) = x`. Two hadrons with the same normal
form therefore have the same Hecke class, and every invariant that factors through `H_n(q)`, in
particular every Markov trace on the Hecke tower, takes equal values on them. Nothing here goes
back from equal Hecke classes to isotopic braids.
-/

namespace QOU.HadronUnique

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset

variable (K : Type*) [CommRing K] (q qi : K) (n : ℕ)

/-- The Artin relators hold among the Hecke generators viewed as units. -/
theorem heckeUnit_relators (hqi : q * qi = 1) :
    ∀ r ∈ braidRelators n, FreeGroup.lift (Hecke.σUnit K q qi n hqi) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
  · have hc : Hecke.σUnit K q qi n hqi i * Hecke.σUnit K q qi n hqi j =
        Hecke.σUnit K q qi n hqi j * Hecke.σUnit K q qi n hqi i :=
      Units.ext (Hecke.σ_commute K q qi n j i hij).symm
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [hc]; group
  · have hb : Hecke.σUnit K q qi n hqi i * Hecke.σUnit K q qi n hqi ⟨(i : ℕ) + 1, h⟩ *
          Hecke.σUnit K q qi n hqi i =
        Hecke.σUnit K q qi n hqi ⟨(i : ℕ) + 1, h⟩ * Hecke.σUnit K q qi n hqi i *
          Hecke.σUnit K q qi n hqi ⟨(i : ℕ) + 1, h⟩ :=
      Units.ext (Hecke.σ_braid K q qi n i h)
    simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [hb, mul_inv_cancel]

/-- The quotient map `B_{n+1} → H_n(q)ˣ`, `σ_i ↦ σ_i`. -/
noncomputable def heckeRep (hqi : q * qi = 1) : BraidGroup n →* (Hecke K q qi n)ˣ :=
  PresentedGroup.toGroup (heckeUnit_relators K q qi n hqi)

/-- A hadron composite in the Hecke model: base point and constituents (`Hadron`) and the
braid word of its linking, a word in the Artin generators `σ_i^{±1}`. -/
structure HeckeHadron where
  /-- Base point and constituents (crossing partition). -/
  hadron : Hadron
  /-- The linking braid word. -/
  linking : FreeGroup (Fin n)

/-- The braid of a hadron: its linking word read in the braid group, i.e. up to isotopy. -/
def HeckeHadron.braid {n : ℕ} (H : HeckeHadron n) : BraidGroup n :=
  PresentedGroup.mk (braidRelators n) H.linking

/-- The Hecke class `T_β ∈ H_n(q)` of a hadron. -/
noncomputable def heckeClass (hqi : q * qi = 1) (H : HeckeHadron n) : Hecke K q qi n :=
  (heckeRep K q qi n hqi H.braid : Hecke K q qi n)

/-- **Braid isotopy preserves the Hecke class**: linking words that are equal in the braid
group (related by the braid and far-commutation relations) give the same element of `H_n(q)`. -/
theorem heckeClass_eq_of_braid_eq (hqi : q * qi = 1) {H₁ H₂ : HeckeHadron n}
    (h : H₁.braid = H₂.braid) : heckeClass K q qi n hqi H₁ = heckeClass K q qi n hqi H₂ := by
  unfold heckeClass; rw [h]

/-- **`prop:hadron-unique`.** Let `nf` be a Hecke normal form: a representative word
`nf x` in the free algebra on the generators with `mk (nf x) = x` (any section of the quotient
map; no particular normal form is constructed). For two hadrons in the Hecke model:
1. if their linking braids are equal in the braid group (isotopic), their Hecke classes are equal;
2. if their Hecke classes have the same normal form, the classes are the same element of
   `H_n(q)`, and every linear functional on `H_n(q)`, in particular every Markov trace on the
   Hecke tower, takes equal values on them.
Nothing is concluded about the base points or constituents of the two hadrons, nor about
isotopy of the linking braids. -/
theorem hadron_unique_hecke (hqi : q * qi = 1)
    (nf : Hecke K q qi n → FreeAlgebra K (Fin n)) (hnf : ∀ x, Hecke.mk K q qi n (nf x) = x)
    (H₁ H₂ : HeckeHadron n) :
    (H₁.braid = H₂.braid → heckeClass K q qi n hqi H₁ = heckeClass K q qi n hqi H₂) ∧
    (nf (heckeClass K q qi n hqi H₁) = nf (heckeClass K q qi n hqi H₂) →
      heckeClass K q qi n hqi H₁ = heckeClass K q qi n hqi H₂ ∧
      (∀ τ : Hecke K q qi n →ₗ[K] K,
        τ (heckeClass K q qi n hqi H₁) = τ (heckeClass K q qi n hqi H₂)) ∧
      (∀ (z : K) (T : MarkovTraceFamily K q qi z),
        T.tr n (heckeClass K q qi n hqi H₁) = T.tr n (heckeClass K q qi n hqi H₂))) := by
  refine ⟨heckeClass_eq_of_braid_eq K q qi n hqi, fun hNF => ?_⟩
  have hT : heckeClass K q qi n hqi H₁ = heckeClass K q qi n hqi H₂ := by
    rw [← hnf (heckeClass K q qi n hqi H₁), ← hnf (heckeClass K q qi n hqi H₂), hNF]
  exact ⟨hT, fun τ => by rw [hT], fun z T => by rw [hT]⟩

end QOU.HadronUnique
