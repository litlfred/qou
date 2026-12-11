import QOU.Confinement.AtomKnot
import QOU.BraidsAndKnots.IsotopeKnot

/-!
# QOU.BraidsAndKnots.IsotopeKnot.equivalence — the isotope relation is an equivalence

Content block: `prop:isotope-knot-equivalence`
(`knots-particles-confinement/isotope-knot-equivalence.md`), on the atom-knots
`QOU.BraidKnot.AtomKnot` of `def:atom-knot`.

Two atom-knots are isotopes (`def:isotope-knot`) when they have the same proton
count `Z` and the same proton-quark block. That is the relation "`f K₁ = f K₂`"
for the feature map `f K = (K.Z, K.protonBlock)`, so it is the isotope
equivalence `IsoEquiv` of the carrier `QOU.BraidKnot.IsotopeKnot` with invariant
`f` (`isIsotope_iff_isoEquiv`), and `QOU.BraidKnot.IsotopeKnot.isoEquiv_equivalence`
makes it an equivalence. At fixed `Z` the relation is agreement of the
proton-quark blocks alone, again an equivalence (`equivalence_fixedZ`).

LaTeX: `\label{prop:isotope-knot-equivalence}`
-/

namespace QOU.BraidsAndKnots.IsotopeKnot

open QOU.BraidKnot

/-- The isotope relation on atom-knots: same proton count and same
proton-quark block (`def:isotope-knot`). -/
def isIsotope (K₁ K₂ : AtomKnot) : Prop :=
  K₁.Z = K₂.Z ∧ K₁.protonBlock = K₂.protonBlock

/-- The proton-block invariant `K ↦ (Z, w_{q^Z})` as an isotope carrier. -/
def protonInvariant : QOU.BraidKnot.IsotopeKnot AtomKnot (ℕ × List ℕ) :=
  ⟨fun K => (K.Z, K.protonBlock)⟩

/-- Being isotopes is equality of the proton-block invariant. -/
theorem isIsotope_iff_isoEquiv (K₁ K₂ : AtomKnot) :
    isIsotope K₁ K₂ ↔ protonInvariant.IsoEquiv K₁ K₂ := by
  simp [isIsotope, protonInvariant, QOU.BraidKnot.IsotopeKnot.IsoEquiv, Prod.ext_iff]

/-- At fixed `Z`, two atom-knots of that proton count are isotopes exactly when their
proton-quark blocks agree. -/
theorem isIsotope_iff_of_Z {Z : ℕ} (K₁ K₂ : {K : AtomKnot // K.Z = Z}) :
    isIsotope K₁.1 K₂.1 ↔ K₁.1.protonBlock = K₂.1.protonBlock := by
  simp [isIsotope, K₁.2, K₂.2]

/-- **The isotope relation is an equivalence relation** (the statement of
`prop:isotope-knot-equivalence`): on all atom-knots, and, for each `Z`, on the
atom-knots of proton count `Z`, where it is agreement of the proton-quark blocks. -/
theorem equivalence :
    Equivalence isIsotope ∧
      ∀ Z : ℕ, Equivalence (fun K₁ K₂ : {K : AtomKnot // K.Z = Z} =>
        K₁.1.protonBlock = K₂.1.protonBlock) := by
  have hiso : Equivalence isIsotope := by
    have e := protonInvariant.isoEquiv_equivalence
    exact ⟨fun K => (isIsotope_iff_isoEquiv K K).2 (e.refl K),
      fun h => (isIsotope_iff_isoEquiv _ _).2 (e.symm ((isIsotope_iff_isoEquiv _ _).1 h)),
      fun h₁ h₂ => (isIsotope_iff_isoEquiv _ _).2
        (e.trans ((isIsotope_iff_isoEquiv _ _).1 h₁) ((isIsotope_iff_isoEquiv _ _).1 h₂))⟩
  refine ⟨hiso, fun Z => ⟨fun K => ?_, fun {K₁ K₂} h => ?_, fun {K₁ K₂ K₃} h₁ h₂ => ?_⟩⟩
  · exact (isIsotope_iff_of_Z K K).1 (hiso.refl K.1)
  · exact (isIsotope_iff_of_Z K₂ K₁).1 (hiso.symm ((isIsotope_iff_of_Z K₁ K₂).2 h))
  · exact (isIsotope_iff_of_Z K₁ K₃).1
      (hiso.trans ((isIsotope_iff_of_Z K₁ K₂).2 h₁) ((isIsotope_iff_of_Z K₂ K₃).2 h₂))

end QOU.BraidsAndKnots.IsotopeKnot
