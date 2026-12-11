import Mathlib.Algebra.Group.Hom.Defs

/-!
# Belyi injectivity plus Ihara surjectivity give bijectivity

Moved out of `QOU.Transcendental.Zeta.BraidSpectralConjectures` by the per-theorem strangler
(names and namespace unchanged): an implication between two named statements about an abstract
monoid hom of groups. Both statements stay named, never assumed.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta

section Ihara

variable {Gal GT : Type*} [Group Gal] [Group GT]

/-- **Ihara's question** (Ihara 1990; Drinfeld 1990 defines `ĜT`): the outer Galois
action `ρ : Gal(ℚ̄/ℚ) → ĜT` is surjective. Open. Named, never assumed. -/
def IharaGTQuestion (ρ : Gal →* GT) : Prop := Function.Surjective ρ

/-- **Belyi injectivity** (Belyi 1979): `ρ` is injective. A cited theorem about the true
map; here a named `Prop` on an abstract hom. -/
def BelyiInjective (ρ : Gal →* GT) : Prop := Function.Injective ρ

/-- Belyi plus a positive answer to Ihara's question give `Gal(ℚ̄/ℚ) ≅ ĜT`. -/
theorem bijective_of_belyi_ihara {ρ : Gal →* GT} (hB : BelyiInjective ρ)
    (hI : IharaGTQuestion ρ) : Function.Bijective ρ :=
  ⟨hB, hI⟩

end Ihara

end QOU.Transcendental.Zeta
