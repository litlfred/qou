import BraidKnotOctonion.JonesMarkovCommRing

/-!
# QOU.Braiding.JonesMobiusDiagonal — Jones polynomial as the Möbius contact term

LaTeX label: `lem:jones-mobius-diagonal`.

The lemma is conditional on two explicit hypotheses about elements `contact`, `mobiusEnergy` and
`twoPointReg` of the coefficient ring:

1. `contact_is_markov` — the contact hypothesis: the diagonal contact coefficient `C(ϱ)` of the
   categorical Möbius kernel is the fundamental Markov trace `tr_M(ρ(β_K))` of a braid word `β_K`;
2. `renormalization` — the Hadamard finite-part decomposition `E_cat = T_reg − C`.

* `markov_eq_mobius_contact`: over any additive group, the two hypotheses give
  `tr_M(ρ(β_K)) = T_reg − E_cat` (a rearrangement).
* `jones_eq_mobius_contact`: composing with the Jones–Markov theorem over a commutative ring
  (`QOU.SchurWeyl.JonesMarkovCommRing.jones_markov_trace_commRing`: uniqueness of the Markov trace
  family at `z = q³/(q² + 1)`, and `V(β̂) = [2]^{n-1} q^{-2w} tr_M(β)` for every invariant `V` with the
  Jones skein relation), the Jones polynomial of the closure is
  `J_K = [2]_q^{n-1} q^{-2e} (T_reg − E_cat)`, with `n = m + 1` strands and writhe `e` the exponent sum
  of the word. The hypotheses on the ring are those of the Jones–Markov theorem: `q + q⁻¹` a unit and
  `q − q⁻¹` not a zero divisor.

The contact hypothesis itself — that the Hadamard residue of the kernel is the Markov trace — is a
hypothesis of the lemma, not a theorem here (`HeckeTemperleyLieb/MarkovUniqueness.lean` reduces it to
checking that the residue is a Markov functional).

The context class of the earlier version is in the Recycle Bin
(`fsh-guts/retired-lean/climax-volume-mass/BraidKnotOctonion/JonesMobiusDiagonal.lean`).

## References

- [freedman1994] https://doi.org/10.2307/2946626
- [jones1987] Jones, Hecke algebra representations of braid groups and link polynomials,
  Ann. of Math. 126 (1987) 335-388.
- [leitner2026] climax-volume-mass/jones-mobius-diagonal
-/

set_option autoImplicit false

namespace QOU.Braiding.JonesMobiusDiagonal

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.JonesMarkovCommRing
open QOU.SchurWeyl.JonesPolynomialClosure PLDiagram
open QOU.Torsion.MassTraceMarkov (signedLength)
open scoped nonZeroDivisors

/-- **The rearrangement.** Over any additive group, the contact hypothesis `C = tr_M` and the
finite-part decomposition `E_cat = T_reg − C` give `tr_M = T_reg − E_cat`. -/
theorem markov_eq_mobius_contact {A : Type*} [AddCommGroup A]
    {markovTrace contact mobiusEnergy twoPointReg : A}
    (contact_is_markov : contact = markovTrace)
    (renormalization : mobiusEnergy = twoPointReg - contact) :
    markovTrace = twoPointReg - mobiusEnergy := by
  rw [renormalization, contact_is_markov, sub_sub_cancel]

/-- **Lemma (`lem:jones-mobius-diagonal`).** Let `R` be a commutative ring and `q ∈ Rˣ` with
`q + q⁻¹` a unit and `q − q⁻¹` not a zero divisor. Let `S` be a Markov trace family on the Hecke
algebras at `z = q³/(q² + 1)`, `V` a link invariant with the Jones skein relation and value `1` on
the unknot, and `w` a braid word on `m + 1` strands. If the contact coefficient is the Markov trace
of `w` and the Möbius energy is the regularised two-point value minus the contact coefficient, then
`V(ŵ) = [2]^m q^{-2e(w)} (T_reg − E_cat)`. -/
theorem jones_eq_mobius_contact {R : Type*} [CommRing R] {q : Rˣ}
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R)))
    (hu : (q : R) - ((q⁻¹ : Rˣ) : R) ∈ R⁰)
    (S : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R)
      ((q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1)))
    {V : Bundled.{0} → R} (hV : IsJones q V)
    {m : ℕ} (w : List (Fin m × Bool)) {contact mobiusEnergy twoPointReg : R}
    (contact_is_markov : contact = S.tr m (heckeWord (q : R) ((q⁻¹ : Rˣ) : R) w))
    (renormalization : mobiusEnergy = twoPointReg - contact) :
    V (bc w) = ((q : R) + ((q⁻¹ : Rˣ) : R)) ^ m * ((q ^ (-(2 * signedLength w)) : Rˣ) : R)
      * (twoPointReg - mobiusEnergy) := by
  obtain ⟨T, huniq, -, -, -, -, -, -, hjones⟩ := jones_markov_trace_commRing h2
  rw [hjones hu V hV m w, ← huniq S m, markov_eq_mobius_contact contact_is_markov renormalization]

end QOU.Braiding.JonesMobiusDiagonal
