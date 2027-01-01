import QOU.Core.Basic
import QOU.Confinement.AtomWord


/-!
# QOU.BraidsAndKnots.IsotopeWord.equivalence — isotope is an equivalence relation

LaTeX: `\label{prop:isotope-word-equivalence}`
-/

namespace QOU.BraidKnot

/-- **Isotope relation** on atom words: same proton count and proton-quark
    block.  Faithful copy of `AtomWord.isIsotope` from the sibling content
    block `def:isotope-word` (`isotope-word.lean`), inlined here so this
    equivalence proof verifies standalone (the sibling has no library module
    to import). -/
def AtomWord.isIsotope (K₁ K₂ : AtomWord) : Prop :=
  K₁.Z = K₂.Z ∧ K₁.protonBlock = K₂.protonBlock

/-- **Isotope relation is reflexive.** -/
theorem AtomWord.isIsotope_refl (K : AtomWord) : K.isIsotope K :=
  ⟨rfl, rfl⟩

/-- **Isotope relation is symmetric.** -/
theorem AtomWord.isIsotope_symm (K₁ K₂ : AtomWord)
    (h : K₁.isIsotope K₂) : K₂.isIsotope K₁ :=
  ⟨h.1.symm, h.2.symm⟩

/-- **Isotope relation is transitive.** -/
theorem AtomWord.isIsotope_trans (K₁ K₂ K₃ : AtomWord)
    (h₁₂ : K₁.isIsotope K₂) (h₂₃ : K₂.isIsotope K₃) :
    K₁.isIsotope K₃ :=
  ⟨h₁₂.1.trans h₂₃.1, h₁₂.2.trans h₂₃.2⟩

/-- **The isotope relation is an equivalence relation.** The library form, with the
fixed-`Z` restriction, is `QOU.BraidsAndKnots.IsotopeWord.equivalence`. -/
theorem AtomWord.isIsotope_equivalence : Equivalence AtomWord.isIsotope :=
  ⟨AtomWord.isIsotope_refl, fun h => AtomWord.isIsotope_symm _ _ h,
    fun h₁ h₂ => AtomWord.isIsotope_trans _ _ _ h₁ h₂⟩

end QOU.BraidKnot
