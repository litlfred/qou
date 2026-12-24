/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.TwistKnotGenus
import QOU.BraidsAndKnots.GenBraid.MirrorWord

set_option autoImplicit false

/-!
# The trefoil is a prime knot, and so is every twist knot

A knot is prime if it is not trivial and in each decomposition `K = K₁ # K₂` one of `K₁`, `K₂` is trivial.

* `twistKnot_prime` : **every twist knot is prime**, and so is its mirror image,
* `trefoil_prime` : the closures of `σ₀³` and of `σ₀⁻³` are prime knots,
* `figureEight_prime`, `fiveTwo_prime` : the knots `4₁` and `5₂`.

These knots have genus one, and every knot of genus one is prime.

-- Ref: [rolfsen] D. Rolfsen, Knots and Links, Publish or Perish 1976, Chapter 5.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.LinkCarrier hiding conway
open QOU.BraidKnot QOU.Knot.BraidClosure

/-- A knot type is prime if a knot of this type is; then all of them are (`IsPrimeKnot.congr`). -/
def LinkClass.IsPrime (c : LinkClass) : Prop := ∃ K, IsPrimeKnot K ∧ (⟦K⟧ : LinkClass) = c

/-- **Every twist knot is prime**, and so is its mirror image. -/
theorem twistKnot_prime (j : ℕ) :
    (IsPrimeKnot (closureLink (Band.words (bandsA 2 j))) ∧ IsPrimeKnot (closureLink (Band.words (bandsB 1 j)))) ∧
      IsPrimeKnot (closureLink (mirrorWord (Band.words (bandsA 2 j)))) ∧ IsPrimeKnot (closureLink (mirrorWord (Band.words (bandsB 1 j)))) := by
  obtain ⟨⟨a1, a2, -⟩, ⟨b1, b2, -⟩⟩ := twistKnot_genus j
  have a := isPrimeKnot_of_genus_one a1 a2
  have b := isPrimeKnot_of_genus_one b1 b2
  exact ⟨⟨a, b⟩, (isPrimeKnot_mirror _).2 a, (isPrimeKnot_mirror _).2 b⟩

/-- **The trefoil is a prime knot**, for each of its two hands: the closures of `σ₀³` and of `σ₀⁻³`. -/
theorem trefoil_prime : IsPrimeKnot (closureLink (toBraidWord (List.replicate 3 ((0 : Fin 1), true)))) ∧
    IsPrimeKnot (closureLink (toBraidWord (List.replicate 3 ((0 : Fin 1), false)))) := by
  obtain ⟨h1, h2⟩ := seifertGenus_two_strand_odd 1
  have e : pos (torusWord 1 (2 * 1 + 1)) = List.replicate 3 ((0 : Fin 1), true) := by decide
  have e' : mirrorWord (toBraidWord (List.replicate 3 ((0 : Fin 1), true))) = toBraidWord (List.replicate 3 ((0 : Fin 1), false)) := by
    simp only [mirrorWord, toBraidWord, List.map_replicate]
    exact congrArg _ (letter_not 0 true).symm
  rw [e] at h1 h2
  have h := isPrimeKnot_of_genus_one h1 h2
  exact ⟨h, e' ▸ (isPrimeKnot_mirror _).2 h⟩

/-- **The figure-eight knot is prime.** -/
theorem figureEight_prime : LinkClass.IsPrime (threeType fourOne) := by
  have e : threeType fourOne = ⟦closureLink (Band.words (bandsB 1 0))⟧ := braidLink_wordBraid _
  exact ⟨_, (twistKnot_prime 0).1.2, e.symm⟩

/-- **The knot `5₂` is prime.** -/
theorem fiveTwo_prime : LinkClass.IsPrime (threeType fiveTwo) := by
  have e : threeType fiveTwo = ⟦closureLink (Band.words (bandsA 2 1))⟧ := braidLink_wordBraid _
  exact ⟨_, (twistKnot_prime 1).1.1, e.symm⟩

end QOU.MathlibExt.PL.GeomBraid
