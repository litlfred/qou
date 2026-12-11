import QOU.MassTheory.MTower.NucleonColourTowerRecurrence

/-!
# `prop:mtower-nucleon-colour-recurrence-and-jtp` — bundled statement

LaTeX label: `prop:mtower-nucleon-colour-recurrence-and-jtp`

`nucleon_colour_recurrence_items` (2026-12-11) states items (1) and (2) of the proposition
together, over any commutative ring `R` and unit `q`, from the lemmas of
`QOU.MassTheory.MTower.NucleonColourTowerRecurrence`:

* (1) the cleared three-term identity, the companion step, the unknot character identities,
  the Hopf closed form and order-2 annihilator, and the Hahn–Exton index contiguity relation
  (with its non-vacuity witness);
* (2) under the stated extreme-degree laws (`pMaxDeg`, `nMaxDeg`, `pnMinDeg`): the outer slopes,
  the spans `11k² + 15k`, `13k² + 17k`, their second differences `22`, `26`, framing-twist
  invariance, and the exclusion of every span curvature `≤ 6`.

No `sorry`, no axiom beyond the standard three.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.NucleonColourTowerRecurrence

open PowerSeries

theorem nucleon_colour_recurrence_items {R : Type*} [CommRing R] (q : Rˣ) :
    -- (1) ladder, companion step, unknot, Hopf, Hahn–Exton
    (∀ (J A B C : ℕ → R) (k : ℕ), C k * J (k + 2) = A k * J (k + 1) - B k * J k →
        C k * J k * J (k + 2) = A k * J k * J (k + 1) - B k * J k ^ 2) ∧
    (∀ (J : ℕ → R) (r : ℕ) (A : ℕ → Fin (r + 1) → R) (k : ℕ),
        J (k + (r + 1)) = ∑ j : Fin (r + 1), A k j * J (k + j.1) →
        companionStep A k (companionState J r k) = companionState J r (k + 1)) ∧
    (∀ k : ℕ, ((q : R) - ((q⁻¹ : Rˣ) : R)) * unknotColouredJones q k =
        (q : R) ^ (k + 1) - ((q⁻¹ : Rˣ) : R) ^ (k + 1)) ∧
    (∀ k : ℕ, unknotColouredJones q (k + 2) =
        ((q : R) + ((q⁻¹ : Rˣ) : R)) * unknotColouredJones q (k + 1) - unknotColouredJones q k) ∧
    (∀ k : ℕ, ((q : R) - ((q⁻¹ : Rˣ) : R)) * hopfColouredJones q k =
        (q : R) - ((q⁻¹ : Rˣ) : R) ^ (2 * k ^ 2 + 4 * k + 1)) ∧
    (∀ k : ℕ, ((q : R) ^ 10 * ((q : R) ^ k) ^ 4 * ((q : R) ^ 6 * ((q : R) ^ k) ^ 4 - 1)) *
        (hopfColouredJones q (k + 2) - hopfColouredJones q (k + 1)) =
      ((q : R) ^ 10 * ((q : R) ^ k) ^ 4 - 1) *
        (hopfColouredJones q (k + 1) - hopfColouredJones q k)) ∧
    (∀ (Q : R) (c : ℕ → ℕ → R),
        (∀ k m : ℕ, c k m = (1 - Q ^ (k + m + 1)) * c (k + 1) m) →
        (∀ k m : ℕ, (1 - Q ^ (m + 1)) * c k (m + 1) = -Q ^ (m + 1) * c (k + 1) m) →
        ∀ k : ℕ, X * hahnExtonSeries c (k + 2) + X * hahnExtonSeries c k =
          (C (1 - Q ^ (k + 1)) + X ^ 2) * hahnExtonSeries c (k + 1)) ∧
    (∀ k : ℕ, coeff k (hahnExtonSeries (fun _ m => if m = 0 then (1 : R) else 0) k) = 1) ∧
    -- (2) degree spans under the stated extreme-degree laws
    (∀ k : ℤ, secondDiff pMaxDeg k = 8 ∧ -secondDiff pnMinDeg k = 14 ∧
        degSpan pMaxDeg pnMinDeg k = 11 * k ^ 2 + 15 * k ∧
        secondDiff (degSpan pMaxDeg pnMinDeg) k = 22 ∧ secondDiff nMaxDeg k = 12 ∧
        degSpan nMaxDeg pnMinDeg k = 13 * k ^ 2 + 17 * k ∧
        secondDiff (degSpan nMaxDeg pnMinDeg) k = 26) ∧
    (∀ dMax dMin τ : ℤ → ℤ,
        degSpan (fun k => dMax k + τ k) (fun k => dMin k + τ k) = degSpan dMax dMin) ∧
    (∀ (τ : ℤ → ℤ) (k sRef : ℤ), sRef ≤ 6 →
        secondDiff (degSpan (fun m => pMaxDeg m + τ m) (fun m => pnMinDeg m + τ m)) k ≠ sRef ∧
        secondDiff (degSpan (fun m => nMaxDeg m + τ m) (fun m => pnMinDeg m + τ m)) k ≠ sRef) :=
  ⟨fun J A B C k h => cleared_three_term_ratio_identity J A B C k h,
    fun J _ A k h => companionStep_state J A k h,
    unknotColouredJones_mul_h q, unknotColouredJones_three_term q,
    hopfColouredJones_mul_h q, hopfColouredJones_order_two_qholonomic q,
    fun Q c h1 h2 k => hahnExtonSeries_three_term_recurrence Q c h1 h2 k,
    fun k => (hahnExton_zero_base_witness (R := R) k).1,
    nucleon_slopes_and_framing_invariant_spans,
    fun dMax dMin τ => (framing_twist_span_invariant dMax dMin τ).1,
    fun τ k sRef hs => nucleon_not_qAskey_or_torus_span τ k sRef hs⟩

/-- **Resolving declaration of `prop:mtower-nucleon-colour-recurrence-and-jtp` (2026-12-11,
owner card "All 9").** Items (1) and (2) as in `nucleon_colour_recurrence_items`, together with
the colour-one nucleon polynomials computed from the five eleven-letter braid closures:
the representation `heckeGenMat` of `B₃` on the multiplicity space of `V_{1/2}` in `V^{⊗3}`
satisfies the inverse relations, the braid relation and the Hecke quadratic relation; the
closure value `closureJones3` (framing-corrected quantum trace over the two channels of
`V^{⊗3}`) is invariant under conjugation of the braid word; and the cleared sums
`q¹⁸(J(a)+J(b)+J(c)+J(d))` and `q¹⁸(J(b)+2J(d)+J(f))` are the stated polynomials, with every
pure closure equal to `4` at `q = 1`. That this trace agrees with the Markov trace across strand
numbers (so that it is a link invariant) is cited (Jones 1987), not proved here. -/
theorem nucleon_colour_recurrence_with_braid_closures {R : Type*} [CommRing R] (q : Rˣ) :
    type_of% (nucleon_colour_recurrence_items q) ∧
    (∀ i : Fin 2,
      heckeGenMat (q : R) ((q⁻¹ : Rˣ) : R) (i, true) *
          heckeGenMat (q : R) ((q⁻¹ : Rˣ) : R) (i, false) = 1 ∧
        heckeGenMat (q : R) ((q⁻¹ : Rˣ) : R) (i, false) *
          heckeGenMat (q : R) ((q⁻¹ : Rˣ) : R) (i, true) = 1) ∧
    heckeGenMat (q : R) ((q⁻¹ : Rˣ) : R) (0, true) * heckeGenMat (q : R) ((q⁻¹ : Rˣ) : R) (1, true) *
        heckeGenMat (q : R) ((q⁻¹ : Rˣ) : R) (0, true) =
      heckeGenMat (q : R) ((q⁻¹ : Rˣ) : R) (1, true) * heckeGenMat (q : R) ((q⁻¹ : Rˣ) : R) (0, true) *
        heckeGenMat (q : R) ((q⁻¹ : Rˣ) : R) (1, true) ∧
    (∀ i : Fin 2, (heckeGenMat (q : R) ((q⁻¹ : Rˣ) : R) (i, true) - (q : R) • 1) *
        (heckeGenMat (q : R) ((q⁻¹ : Rˣ) : R) (i, true) + ((q⁻¹ : Rˣ) : R) • 1) = 0) ∧
    (∀ w v : List BraidLetter, closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) (w ++ v) =
        closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) (v ++ w)) ∧
    ((q : R) ^ 18 * (closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordA +
          closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordB +
          closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordC +
          closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordD) =
        (q : R) ^ 26 - (q : R) ^ 24 - (q : R) ^ 22 + 3 * (q : R) ^ 20 - 2 * (q : R) ^ 18 +
          9 * (q : R) ^ 16 - 3 * (q : R) ^ 14 + 7 * (q : R) ^ 12 + 2 * (q : R) ^ 10 -
          2 * (q : R) ^ 8 + 6 * (q : R) ^ 6 - 6 * (q : R) ^ 4 + 5 * (q : R) ^ 2 - 2 ∧
      (q : R) ^ 18 * (closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordB +
          2 * closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordD +
          closureJones3 (q : R) ((q⁻¹ : Rˣ) : R) nucleonWordF) =
        (q : R) ^ 30 - (q : R) ^ 28 + 2 * (q : R) ^ 26 - 4 * (q : R) ^ 24 + 2 * (q : R) ^ 22 +
          (q : R) ^ 20 + (q : R) ^ 18 + 9 * (q : R) ^ 16 - 2 * (q : R) ^ 14 +
          8 * (q : R) ^ 12 - 2 * (q : R) ^ 10 + 3 * (q : R) ^ 6 - 4 * (q : R) ^ 4 +
          3 * (q : R) ^ 2 - 1 ∧
      (closureJones3 (1 : ℤ) 1 nucleonWordA = 4 ∧ closureJones3 (1 : ℤ) 1 nucleonWordB = 4 ∧
        closureJones3 (1 : ℤ) 1 nucleonWordC = 4 ∧ closureJones3 (1 : ℤ) 1 nucleonWordD = 4 ∧
        closureJones3 (1 : ℤ) 1 nucleonWordF = 4)) := by
  have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  exact ⟨nucleon_colour_recurrence_items q, fun i => heckeGenMat_inv _ _ h i,
    heckeGenMat_braid _ _ h, fun i => heckeGenMat_quadratic _ _ i,
    fun w v => closureJones3_conj _ _ w v,
    (mtower_nucleon_colour_recurrence_and_jtp q 0 (fun _ => 0) 0 0 (by norm_num)).2.1⟩

end QOU.MassTheory.MTower.NucleonColourTowerRecurrence
