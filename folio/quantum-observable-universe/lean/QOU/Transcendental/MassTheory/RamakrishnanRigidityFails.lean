import QOU.Transcendental.MassTheory.RamakrishnanRigidityFails.ExistsKernelClass

/-!
# The class `RamakrishnanRigidity` is false: the volume map alone is not injective on `B(ℚ̄)`

`Fig8RamakrishnanRigidity` states, as the named class `RamakrishnanRigidity`, that every class
of the algebraic Bloch group `algBloch ⊂ P(ℂ)` on which the Bloch–Wigner regulator
`D` vanishes is torsion. That statement is false (`not_ramakrishnanRigidity`).

**Counterexample.** Let `r ∈ (0, 1)` be the real root of the `5₂` cubic
`y³ − 2y² + 3y − 1` (intermediate values). Then:

1. `3[r]` lies in the Bloch group, by the same algebra that puts the `5₂` shape class `3[y]`
   there (`FiveTwoShapeBloch.fiveTwoClass_mem_blochGroup`, over every commutative ring), and
   `r` is algebraic, so `3[r] ∈ algBloch`.
2. `D(3[r]) = 3·D(r) = 0`, because `D` vanishes on the real line (`blochD_ofReal`).
3. `3[r]` has infinite order. The cubic is irreducible over `ℚ`
   (`FiveTwoCubicRational.irreducible_fiveTwoCubic`), so a field automorphism `σ` of
   `ℂ` sends `r` to the complex root `y` with `Im y > 0` (Steinitz; Mathlib
   `IsAlgClosed.equivOfTranscendenceBasis`). `σ` acts on `P(ℂ)`
   (`PreBlochRingEquivMap.preBlochMap`) and sends `3[r]` to `3[y]`, whose regulator is
   `Vol(5₂) > 0` (`FiveTwoShapeRegulator.regulator_fiveTwoClass`). A torsion class cannot map
   to a class with non-zero regulator.

**What the conjecture actually says.** Ramakrishnan's conjecture, as stated by Neumann and
Yang (§4 of the reference below), concerns the full Bloch map `B(F) ⊗ ℚ → ℂ/ℚ(2)` for every
subfield `F ⊂ ℂ`, whose imaginary part is `D` and whose real part is the Rogers dilogarithm
(Cheeger–Chern–Simons). The class `3[r]` comes from the real field `ℚ(r)`; there the imaginary
part is `0` and only the real part can detect it. So the counterexample refutes only the
version that keeps the imaginary part `D` and drops the real part. It says nothing about the
conjecture itself, which stays open.

The conditional theorems of `Fig8RamakrishnanRigidity` (`sub_isOfFinAddOrder_of_regulator_rel`,
`fig8_rel_isOfFinAddOrder`) are therefore vacuous as stated: their hypothesis
`[RamakrishnanRigidity]` cannot be met.

This also settles the question that `BlochGroupComplex` leaves open: the Bloch–Wigner
regulator does not have torsion kernel on the Bloch group `B(ℂ)` either, since `3[r]` lies in
`B(ℂ)`.

-- Ref: [ramakrishnan1989] D. Ramakrishnan, Regulators, algebraic cycles, and values of
--   L-functions, Contemp. Math. 83 (1989) 183–310.
-- Ref: [neumann-yang1999] W. D. Neumann, J. Yang, Bloch invariants of hyperbolic 3-manifolds,
--   Duke Math. J. 96 (1999) 29–59, arXiv:math/9712225, §4 ("Ramakrishnan's Conjecture").
-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183.

Archimedean step: T3 not_ramakrishnanRigidity
-/

namespace QOU.Archimedean.RamakrishnanRigidityFails

open QOU.Archimedean.Fig8Motive

/-- **`RamakrishnanRigidity` (the volume map `D` alone, injective modulo torsion on the
algebraic Bloch group) is false.** -/
theorem not_ramakrishnanRigidity : ¬ RamakrishnanRigidity := by
  intro h
  obtain ⟨ξ, hξ, h0, hnt⟩ := exists_mem_algBloch_regulator_eq_zero
  exact hnt (h.torsion_of_regulator_eq_zero ξ hξ h0)

end QOU.Archimedean.RamakrishnanRigidityFails
