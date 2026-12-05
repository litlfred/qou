import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Tactic.NormNum

/-!
# Two open conjectures read off the braid–modular dictionary (named, never assumed)

Archimedean step: T3 QOU.Transcendental.Zeta.SelbergQuarterConjecture

**Human-readable statement** (semantic equivalent, owner ruling 2026-11-28):

> *Selberg's eigenvalue conjecture.* For every level `N ≥ 1`, the smallest non-zero
> eigenvalue `λ₁` of the hyperbolic Laplacian on `Γ(N)\ℍ` satisfies `λ₁ ≥ 1/4`.
> Selberg (1965) proved `λ₁ ≥ 3/16`; the best known bound is Kim–Sarnak's
> `λ₁ ≥ 975/4096` (J. Amer. Math. Soc. 16 (2003), appendix to Kim).
>
> *Ihara's question.* The outer Galois action `Gal(ℚ̄/ℚ) → ĜT` into the
> Grothendieck–Teichmüller group is surjective. Injectivity is a theorem, a
> consequence of Belyi (1979).

**What is proved here.** Only implications between the named statements: Selberg's
conjecture implies the Kim–Sarnak bound, which implies Selberg's 3/16 bound
(`3/16 = 768/4096 < 975/4096 < 1024/4096 = 1/4`), and Belyi injectivity together with
Ihara surjectivity make the Galois map bijective.

**What is abstract.** Mathlib has neither the Laplace spectrum of `Γ(N)\ℍ` nor
`ĜT`. So `λ₁` is the field `lam1` of `CongruenceSpectrum`, a sequence of reals given as
data, and the Galois map is any monoid hom `ρ : Gal →* GT` between abstract groups.
The statements are therefore templates: they say what the conjectures assert about
such data, and nothing here constructs the data or proves either conjecture. Both
conjectures are open. The algebraic side of the braid–modular dictionary (`B₃ ↠ SL₂(ℤ)`,
period relations as cocycle conditions, the Lewis–Zagier three-term equation) is proved
in `MathlibExt/BraidModular.lean`; this file is behind the transcendental boundary
because `λ₁` is an archimedean spectral quantity.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta

/-- Abstract spectral data: `lam1 N` stands for the smallest non-zero eigenvalue of the
hyperbolic Laplacian on `Γ(N)\ℍ`. Given as data; not constructed in Mathlib. -/
structure CongruenceSpectrum where
  /-- `λ₁(Γ(N)\ℍ)`. -/
  lam1 : ℕ → ℝ

/-- **Selberg's eigenvalue conjecture** (Selberg 1965). Open. Named, never assumed. -/
def SelbergQuarterConjecture (D : CongruenceSpectrum) : Prop :=
  ∀ N : ℕ, 1 ≤ N → (1 : ℝ) / 4 ≤ D.lam1 N

/-- **Kim–Sarnak bound** `λ₁ ≥ 975/4096` (JAMS 2003). A cited theorem about the true
spectrum; here only a named `Prop` on abstract data. -/
def KimSarnakBound (D : CongruenceSpectrum) : Prop :=
  ∀ N : ℕ, 1 ≤ N → (975 : ℝ) / 4096 ≤ D.lam1 N

/-- **Selberg's bound** `λ₁ ≥ 3/16` (Selberg 1965). Cited, named. -/
def SelbergThreeSixteenthsBound (D : CongruenceSpectrum) : Prop :=
  ∀ N : ℕ, 1 ≤ N → (3 : ℝ) / 16 ≤ D.lam1 N

/-- The conjecture implies the Kim–Sarnak bound. -/
theorem kimSarnak_of_selberg {D : CongruenceSpectrum} (h : SelbergQuarterConjecture D) :
    KimSarnakBound D := fun N hN =>
  le_trans (by norm_num) (h N hN)

/-- Kim–Sarnak implies Selberg's `3/16`. -/
theorem selberg316_of_kimSarnak {D : CongruenceSpectrum} (h : KimSarnakBound D) :
    SelbergThreeSixteenthsBound D := fun N hN =>
  le_trans (by norm_num) (h N hN)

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
