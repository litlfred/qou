import HeckeTemperleyLieb.OcneanuTrace
import QOU.BraidsAndKnots.KnotTheory

/-!
# QOU.Interactions.TrefoilWordMarkovTrace — the trefoil braid word under a Markov trace

`QOU.Interactions.TrefoilCanonicalMassUnit.TrefoilElectronMassConj` takes a Hecke element
`T : HeckeElement 2` that nothing ties to the trefoil: `HeckeElement 2` is a bare Euclidean
space with no generators (bean `qou-k7rb` item 5).  This file supplies the braid side of
that tie on a carrier that has generators: the Ocneanu/Markov trace axioms of
`QOU.MathlibExt.OcneanuTrace.MarkovTrace`, over any commutative ring.

* `letterImage T l` sends a braid letter `σ_i^{±1}` to the generator `T.g i` or its
  inverse `T.ginv i`; `wordImage T β` is the product over the letters of `β`.
* `wordImage_trefoil`: the corpus's trefoil word `QOU.KnotTheory.trefoil = σ₀³` goes to
  `g₀ g₀ g₀`.
* `tr_wordImage_trefoil`: when the generator satisfies a quadratic relation
  `g₀² = h·g₀ + 1` (the Iwahori–Hecke relation, `h = q − q⁻¹`), the trace of the
  trefoil is `(h² + 1)·z + h`, with `z` the Markov parameter.

## What this does not do

It states no mass.  The corpus's mass functional is the two-term Lagrangian trace
`τ(𝒟²) + τ(ψ*𝒟ψ)` (`QOU.CategoricalLagrangianTwoTermBridge`, bean `qou-7xl8`); the
value above is at most the braid (`𝒟²`) term for the trefoil, and the matter term of
a lepton is not defined in the corpus.  Porting `TrefoilElectronMassConj` onto this
carrier, as a two-term statement like `HopfElectronTwoTermMass.HopfElectronTwoTermMassConj`,
is left to the author.

## References

- V. F. R. Jones, *Hecke algebra representations of braid groups and link polynomials*,
  Ann. of Math. 126 (1987) 335–388, §5 (the Ocneanu trace and its Markov property).
-/

namespace QOU.Interactions.TrefoilWordMarkovTrace

open QOU.MathlibExt.OcneanuTrace QOU.KnotTheory

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The image of one braid letter: `σ_i ↦ g i`, `σ_i⁻¹ ↦ ginv i`. -/
def letterImage (T : MarkovTrace R A) (l : BraidLetter) : A :=
  match l.sign with
  | .positive => T.g l.index
  | .negative => T.ginv l.index

/-- The image of a braid word: the product of its letters, left to right. -/
def wordImage (T : MarkovTrace R A) (β : BraidWord) : A :=
  (β.letters.map (letterImage T)).prod

/-- The corpus's trefoil word `σ₀³` goes to `g₀ g₀ g₀`. -/
theorem wordImage_trefoil (T : MarkovTrace R A) :
    wordImage T trefoil = T.g 0 * T.g 0 * T.g 0 := by
  simp [wordImage, trefoil, letterImage, mul_assoc]

/-- Under the quadratic relation `g₀² = h·g₀ + 1`, `g₀³ = (h² + 1)·g₀ + h·1`. -/
theorem gen_cube_of_quadratic (T : MarkovTrace R A) (h : R)
    (hq : T.g 0 * T.g 0 = h • T.g 0 + 1) :
    T.g 0 * T.g 0 * T.g 0 = (h ^ 2 + 1) • T.g 0 + h • (1 : A) := by
  rw [hq, add_mul, one_mul, smul_mul_assoc, hq, smul_add, smul_smul, add_smul, one_smul]
  rw [sq]
  abel

/-- **The Markov trace of the trefoil word.**  For any Markov trace whose degree-0
generator satisfies `g₀² = h·g₀ + 1`: `tr(σ₀³) = (h² + 1)·z + h`.  Over a commutative
ring; no division, no order. -/
-- Ref: [jones1987] https://doi.org/10.2307/1971403 §5
theorem tr_wordImage_trefoil (T : MarkovTrace R A) (h : R)
    (hq : T.g 0 * T.g 0 = h • T.g 0 + 1) :
    T.tr (wordImage T trefoil) = (h ^ 2 + 1) * T.z + h := by
  rw [wordImage_trefoil, gen_cube_of_quadratic T h hq, map_add, map_smul, map_smul,
    T.tr_gen 0, T.tr_one, smul_eq_mul, smul_eq_mul, mul_one]

end QOU.Interactions.TrefoilWordMarkovTrace
