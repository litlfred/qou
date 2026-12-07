import QOU.Core.Basic
import QOU.Confinement.AtomKnot


/-!
# QOU.BraidsAndKnots.IsotopeKnot.equivalence — isotope is an equivalence relation

LaTeX: `\label{prop:isotope-knot-equivalence}`
-/

namespace QOU.BraidKnot

/-- **Isotope relation** on atom-knots: same proton count and proton-quark
    block.  Faithful copy of `AtomKnot.isIsotope` from the sibling content
    block `def:isotope-knot` (`isotope-knot.lean`), inlined here so this
    equivalence proof verifies standalone (the sibling has no library module
    to import). -/
def AtomKnot.isIsotope (K₁ K₂ : AtomKnot) : Prop :=
  K₁.Z = K₂.Z ∧ K₁.protonBlock = K₂.protonBlock

/-- **Isotope relation is reflexive.** -/
theorem AtomKnot.isIsotope_refl (K : AtomKnot) : K.isIsotope K :=
  ⟨rfl, rfl⟩

/-- **Isotope relation is symmetric.** -/
theorem AtomKnot.isIsotope_symm (K₁ K₂ : AtomKnot)
    (h : K₁.isIsotope K₂) : K₂.isIsotope K₁ :=
  ⟨h.1.symm, h.2.symm⟩

/-- **Isotope relation is transitive.** -/
theorem AtomKnot.isIsotope_trans (K₁ K₂ K₃ : AtomKnot)
    (h₁₂ : K₁.isIsotope K₂) (h₂₃ : K₂.isIsotope K₃) :
    K₁.isIsotope K₃ :=
  ⟨h₁₂.1.trans h₂₃.1, h₁₂.2.trans h₂₃.2⟩

/-- **`prop:isotope-knot-equivalence`.** The isotope relation is an equivalence
    relation on atom-knots, so the quotient by it (the element classes) is defined. -/
theorem AtomKnot.isIsotope_equivalence : Equivalence AtomKnot.isIsotope :=
  ⟨AtomKnot.isIsotope_refl, fun h => AtomKnot.isIsotope_symm _ _ h,
    fun h₁₂ h₂₃ => AtomKnot.isIsotope_trans _ _ _ h₁₂ h₂₃⟩

end QOU.BraidKnot
