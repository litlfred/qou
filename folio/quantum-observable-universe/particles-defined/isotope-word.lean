import QOU.Core.Basic
import QOU.Confinement.AtomWord


/-!
# QOU.BraidKnot.IsotopeWord — isotope as knot variant of fixed proton block

Two atom words are isotopes iff their NF block decompositions agree
on the proton-quark block.

LaTeX: `\label{def:isotope-word}`
-/

namespace QOU.BraidKnot

/-- **Isotope relation** on atom words: same proton-quark block. -/
def AtomWord.isIsotope (K₁ K₂ : AtomWord) : Prop :=
  K₁.Z = K₂.Z ∧ K₁.protonBlock = K₂.protonBlock

end QOU.BraidKnot
