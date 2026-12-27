import QOU.MassTheory.MTower.NucleonColourTowerRecurrence
import HeckeTemperleyLieb.OcneanuTraceThreeStrand
import QOU.MassTheory.MTower.NucleonColouredJones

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

`nucleon_colour_one_from_ocneanu_trace` (2026-12-26) states item (3): the five colour-one polynomials are
the rank-2 Ocneanu–Turaev trace of the lift words, computed in `H₃` by the normal-form lemmas of
`HeckeTemperleyLieb.OcneanuTraceThreeStrand`.

`nucleon_colour_k_extreme_degrees` (2026-12-27, bean `qou-faxu` item 2) defines nothing new here: it
reads the colour-`k` coloured Jones polynomials `colouredJones3 k w` of
`QOU.MassTheory.MTower.NucleonColouredJones` (the `U_q(sl₂)` `R`-matrix quantum trace of the closure)
and states that the extreme-degree laws `pnMinDeg`, `pMaxDeg`, `nMaxDeg` of item (2) hold for the
colours `1 ≤ k ≤ 2`; `colouredJones_one_eq_ocneanu_trace` checks at colour one that this
`R`-matrix definition agrees with the Ocneanu trace of item (3). For `k ≥ 3` the laws stay a
hypothesis. `nucleon_colour_tower_statement` bundles items (1)–(3) and these two facts.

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

open QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
  HeckeTemperleyLieb.OcneanuTraceThreeStrand

section ColourOneFromOcneanuTrace

variable (R : Type*) [CommRing R] (q qi : R)

/-- The lift word `a` = `σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₀σ₁σ₀σ₀` in `H₃` (exponent sum `5`). -/
noncomputable def closureWordA : Hecke R q qi 2 :=
  Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1 * Hecke.σ R q qi 2 0 *
    Hecke.σInv R q qi 2 1 * Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1 *
    Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1 *
    Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 0

/-- The lift word `b` = `σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₀σ₁⁻¹σ₀σ₀` in `H₃` (exponent sum `3`). -/
noncomputable def closureWordB : Hecke R q qi 2 :=
  Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1 * Hecke.σ R q qi 2 0 *
    Hecke.σInv R q qi 2 1 * Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1 *
    Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1 *
    Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 0

/-- The lift word `c` = `σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₀⁻¹σ₁σ₀σ₀` in `H₃` (exponent sum `3`). -/
noncomputable def closureWordC : Hecke R q qi 2 :=
  Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1 * Hecke.σ R q qi 2 0 *
    Hecke.σInv R q qi 2 1 * Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1 *
    Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 0 * Hecke.σ R q qi 2 1 *
    Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 0

/-- The lift word `d` = `σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₀⁻¹σ₁⁻¹σ₀σ₀` in `H₃` (exponent sum `1`). -/
noncomputable def closureWordD : Hecke R q qi 2 :=
  Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1 * Hecke.σ R q qi 2 0 *
    Hecke.σInv R q qi 2 1 * Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1 *
    Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 0 * Hecke.σInv R q qi 2 1 *
    Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 0

/-- The lift word `f` = `σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀σ₁⁻¹σ₀⁻¹σ₀⁻¹σ₁⁻¹σ₀σ₀` in `H₃` (exponent sum `-1`). -/
noncomputable def closureWordF : Hecke R q qi 2 :=
  Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1 * Hecke.σ R q qi 2 0 *
    Hecke.σInv R q qi 2 1 * Hecke.σ R q qi 2 0 * Hecke.σInv R q qi 2 1 *
    Hecke.σInv R q qi 2 0 * Hecke.σInv R q qi 2 0 * Hecke.σInv R q qi 2 1 *
    Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 0

set_option linter.unusedSimpArgs false in
/-- **Colour-one polynomial of the closure of `a` from the Ocneanu trace:**
`q^{5} τ₂(w) = q^{18} J₁(w)`, with `τ₂ = ocneanuRankTrace R hqi 2 2`. -/
theorem clearedJ1WordA_eq_ocneanuRankTrace {q qi : R} (hqi : q * qi = 1) :
    ocneanuRankTrace R hqi 2 2 (closureWordA R q qi) * q ^ 5 = clearedJ1WordA q := by
  have hq0 := hecke3_quadratic R hqi 0
  have hq1 := hecke3_quadratic R hqi 1
  have hbr := hecke3_braid R (q := q) (qi := qi)
  obtain ⟨t1, t0, t1', t01⟩ := ocneanuRankTrace_three_values R hqi (d := 2) (by norm_num)
  set τ := ocneanuRankTrace R hqi 2 2
  rw [← mul_one (closureWordA R q qi),
    one_eq_nf (R := R) (Hecke.σ R q qi 2 0) (Hecke.σ R q qi 2 1)]
  simp only [closureWordA, Hecke.σInv, mul_assoc, mul_nf_s0 hq0, mul_nf_s1 hq1 hbr,
    mul_nf_s0inv hq0, mul_nf_s1inv hq1 hbr]
  rw [trace_nf hq0 τ (map_add τ) (map_smul τ) (ocneanuRankTrace_symm R hqi 2 2) t1 t0 t1' t01]
  simp only [(conventionD_d2_parameters R q).1, show q ^ (2 * 2 - 1) = q ^ 3 from rfl]
  simp only [traceNF, leftS0, leftS1, unitVec, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
    clearedJ1WordA]
  simp
  linear_combination (-(q^2 + 1)*(q^14 - 5*q^13*qi + 10*q^12*qi^2 + 10*q^12 - 10*q^11*qi^3 - 21*q^11*qi + 5*q^10*qi^4 + 24*q^10*qi^2 - q^9*qi^5 - 16*q^9*qi^3 - 6*q^9*qi + 6*q^8*qi^4 + 9*q^8*qi^2 + 7*q^8 - q^7*qi^5 - 5*q^7*qi^3 - 8*q^7*qi + q^6*qi^4 + 7*q^6*qi^2 - 5*q^6 - 4*q^5*qi^3 + 4*q^5*qi + q^4*qi^4 - 3*q^4*qi^2 + 4*q^4 + q^3*qi^3 - 3*q^3*qi + q^2*qi^2 - 3*q^2 + q*qi + 1)) * hqi

set_option linter.unusedSimpArgs false in
/-- **Colour-one polynomial of the closure of `b` from the Ocneanu trace:**
`q^{9} τ₂(w) = q^{18} J₁(w)`, with `τ₂ = ocneanuRankTrace R hqi 2 2`. -/
theorem clearedJ1WordB_eq_ocneanuRankTrace {q qi : R} (hqi : q * qi = 1) :
    ocneanuRankTrace R hqi 2 2 (closureWordB R q qi) * q ^ 9 = clearedJ1WordB q := by
  have hq0 := hecke3_quadratic R hqi 0
  have hq1 := hecke3_quadratic R hqi 1
  have hbr := hecke3_braid R (q := q) (qi := qi)
  obtain ⟨t1, t0, t1', t01⟩ := ocneanuRankTrace_three_values R hqi (d := 2) (by norm_num)
  set τ := ocneanuRankTrace R hqi 2 2
  rw [← mul_one (closureWordB R q qi),
    one_eq_nf (R := R) (Hecke.σ R q qi 2 0) (Hecke.σ R q qi 2 1)]
  simp only [closureWordB, Hecke.σInv, mul_assoc, mul_nf_s0 hq0, mul_nf_s1 hq1 hbr,
    mul_nf_s0inv hq0, mul_nf_s1inv hq1 hbr]
  rw [trace_nf hq0 τ (map_add τ) (map_smul τ) (ocneanuRankTrace_symm R hqi 2 2) t1 t0 t1' t01]
  simp only [(conventionD_d2_parameters R q).1, show q ^ (2 * 2 - 1) = q ^ 3 from rfl]
  simp only [traceNF, leftS0, leftS1, unitVec, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
    clearedJ1WordB]
  simp
  linear_combination (-(q^2 + 1)*(q^22 - 9*q^21*qi + 36*q^20*qi^2 + 14*q^20 - 84*q^19*qi^3 - 73*q^19*qi + 126*q^18*qi^4 + 204*q^18*qi^2 + 9*q^18 - 126*q^17*qi^5 - 350*q^17*qi^3 - 84*q^17*qi + 84*q^16*qi^6 + 392*q^16*qi^4 + 222*q^16*qi^2 + 25*q^16 - 36*q^15*qi^7 - 294*q^15*qi^5 - 320*q^15*qi^3 - 82*q^15*qi + 9*q^14*qi^8 + 148*q^14*qi^6 + 286*q^14*qi^4 + 164*q^14*qi^2 - 14*q^14 - q^13*qi^9 - 49*q^13*qi^7 - 164*q^13*qi^5 - 200*q^13*qi^3 + q^13*qi + 10*q^12*qi^8 + 59*q^12*qi^6 + 158*q^12*qi^4 + 20*q^12*qi^2 + 18*q^12 - q^11*qi^9 - 12*q^11*qi^7 - 85*q^11*qi^5 - 22*q^11*qi^3 - 19*q^11*qi + q^10*qi^8 + 32*q^10*qi^6 + 7*q^10*qi^4 + 18*q^10*qi^2 - 21*q^10 - 8*q^9*qi^7 + 4*q^9*qi^5 - 13*q^9*qi^3 + 18*q^9*qi + q^8*qi^8 - 4*q^8*qi^6 + 8*q^8*qi^4 - 13*q^8*qi^2 + 17*q^8 + q^7*qi^7 - 4*q^7*qi^5 + 8*q^7*qi^3 - 13*q^7*qi + q^6*qi^6 - 4*q^6*qi^4 + 8*q^6*qi^2 - 13*q^6 + q^5*qi^5 - 4*q^5*qi^3 + 8*q^5*qi + q^4*qi^4 - 4*q^4*qi^2 + 8*q^4 + q^3*qi^3 - 4*q^3*qi + q^2*qi^2 - 4*q^2 + q*qi + 1)) * hqi

set_option linter.unusedSimpArgs false in
/-- **Colour-one polynomial of the closure of `c` from the Ocneanu trace:**
`q^{9} τ₂(w) = q^{18} J₁(w)`, with `τ₂ = ocneanuRankTrace R hqi 2 2`. -/
theorem clearedJ1WordC_eq_ocneanuRankTrace {q qi : R} (hqi : q * qi = 1) :
    ocneanuRankTrace R hqi 2 2 (closureWordC R q qi) * q ^ 9 = clearedJ1WordC q := by
  have hq0 := hecke3_quadratic R hqi 0
  have hq1 := hecke3_quadratic R hqi 1
  have hbr := hecke3_braid R (q := q) (qi := qi)
  obtain ⟨t1, t0, t1', t01⟩ := ocneanuRankTrace_three_values R hqi (d := 2) (by norm_num)
  set τ := ocneanuRankTrace R hqi 2 2
  rw [← mul_one (closureWordC R q qi),
    one_eq_nf (R := R) (Hecke.σ R q qi 2 0) (Hecke.σ R q qi 2 1)]
  simp only [closureWordC, Hecke.σInv, mul_assoc, mul_nf_s0 hq0, mul_nf_s1 hq1 hbr,
    mul_nf_s0inv hq0, mul_nf_s1inv hq1 hbr]
  rw [trace_nf hq0 τ (map_add τ) (map_smul τ) (ocneanuRankTrace_symm R hqi 2 2) t1 t0 t1' t01]
  simp only [(conventionD_d2_parameters R q).1, show q ^ (2 * 2 - 1) = q ^ 3 from rfl]
  simp only [traceNF, leftS0, leftS1, unitVec, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
    clearedJ1WordC]
  simp
  linear_combination (-q^4*(q^2 + 1)*(q^14 - 5*q^13*qi + 10*q^12*qi^2 + 8*q^12 - 10*q^11*qi^3 - 21*q^11*qi + 5*q^10*qi^4 + 26*q^10*qi^2 + 4*q^10 - q^9*qi^5 - 17*q^9*qi^3 - 12*q^9*qi + 6*q^8*qi^4 + 13*q^8*qi^2 + 5*q^8 - q^7*qi^5 - 6*q^7*qi^3 - 9*q^7*qi + q^6*qi^4 + 8*q^6*qi^2 - 3*q^6 - 4*q^5*qi^3 + 2*q^5*qi + q^4*qi^4 - 2*q^4*qi^2 + 2*q^4 + q^3*qi^3 - 2*q^3*qi + q^2*qi^2 - 2*q^2 + q*qi + 1)) * hqi

set_option linter.unusedSimpArgs false in
/-- **Colour-one polynomial of the closure of `d` from the Ocneanu trace:**
`q^{13} τ₂(w) = q^{18} J₁(w)`, with `τ₂ = ocneanuRankTrace R hqi 2 2`. -/
theorem clearedJ1WordD_eq_ocneanuRankTrace {q qi : R} (hqi : q * qi = 1) :
    ocneanuRankTrace R hqi 2 2 (closureWordD R q qi) * q ^ 13 = clearedJ1WordD q := by
  have hq0 := hecke3_quadratic R hqi 0
  have hq1 := hecke3_quadratic R hqi 1
  have hbr := hecke3_braid R (q := q) (qi := qi)
  obtain ⟨t1, t0, t1', t01⟩ := ocneanuRankTrace_three_values R hqi (d := 2) (by norm_num)
  set τ := ocneanuRankTrace R hqi 2 2
  rw [← mul_one (closureWordD R q qi),
    one_eq_nf (R := R) (Hecke.σ R q qi 2 0) (Hecke.σ R q qi 2 1)]
  simp only [closureWordD, Hecke.σInv, mul_assoc, mul_nf_s0 hq0, mul_nf_s1 hq1 hbr,
    mul_nf_s0inv hq0, mul_nf_s1inv hq1 hbr]
  rw [trace_nf hq0 τ (map_add τ) (map_smul τ) (ocneanuRankTrace_symm R hqi 2 2) t1 t0 t1' t01]
  simp only [(conventionD_d2_parameters R q).1, show q ^ (2 * 2 - 1) = q ^ 3 from rfl]
  simp only [traceNF, leftS0, leftS1, unitVec, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
    clearedJ1WordD]
  simp
  linear_combination (-q^6*(q^2 + 1)*(q^18 - 7*q^17*qi + 21*q^16*qi^2 + 11*q^16 - 35*q^15*qi^3 - 43*q^15*qi + 35*q^14*qi^4 + 86*q^14*qi^2 + 6*q^14 - 21*q^13*qi^5 - 100*q^13*qi^3 - 37*q^13*qi + 7*q^12*qi^6 + 71*q^12*qi^4 + 66*q^12*qi^2 + 13*q^12 - q^11*qi^7 - 31*q^11*qi^5 - 61*q^11*qi^3 - 32*q^11*qi + 8*q^10*qi^6 + 32*q^10*qi^4 + 44*q^10*qi^2 - 8*q^10 - q^9*qi^7 - 9*q^9*qi^5 - 35*q^9*qi^3 + 3*q^9*qi + q^8*qi^6 + 18*q^8*qi^4 - q^8*qi^2 + 7*q^8 - 6*q^7*qi^5 + 3*q^7*qi^3 - 7*q^7*qi + q^6*qi^6 - 3*q^6*qi^4 + 5*q^6*qi^2 - 8*q^6 + q^5*qi^5 - 3*q^5*qi^3 + 5*q^5*qi + q^4*qi^4 - 3*q^4*qi^2 + 5*q^4 + q^3*qi^3 - 3*q^3*qi + q^2*qi^2 - 3*q^2 + q*qi + 1)) * hqi

set_option linter.unusedSimpArgs false in
/-- **Colour-one polynomial of the closure of `f` from the Ocneanu trace:**
`q^{17} τ₂(w) = q^{18} J₁(w)`, with `τ₂ = ocneanuRankTrace R hqi 2 2`. -/
theorem clearedJ1WordF_eq_ocneanuRankTrace {q qi : R} (hqi : q * qi = 1) :
    ocneanuRankTrace R hqi 2 2 (closureWordF R q qi) * q ^ 17 = clearedJ1WordF q := by
  have hq0 := hecke3_quadratic R hqi 0
  have hq1 := hecke3_quadratic R hqi 1
  have hbr := hecke3_braid R (q := q) (qi := qi)
  obtain ⟨t1, t0, t1', t01⟩ := ocneanuRankTrace_three_values R hqi (d := 2) (by norm_num)
  set τ := ocneanuRankTrace R hqi 2 2
  rw [← mul_one (closureWordF R q qi),
    one_eq_nf (R := R) (Hecke.σ R q qi 2 0) (Hecke.σ R q qi 2 1)]
  simp only [closureWordF, Hecke.σInv, mul_assoc, mul_nf_s0 hq0, mul_nf_s1 hq1 hbr,
    mul_nf_s0inv hq0, mul_nf_s1inv hq1 hbr]
  rw [trace_nf hq0 τ (map_add τ) (map_smul τ) (ocneanuRankTrace_symm R hqi 2 2) t1 t0 t1' t01]
  simp only [(conventionD_d2_parameters R q).1, show q ^ (2 * 2 - 1) = q ^ 3 from rfl]
  simp only [traceNF, leftS0, leftS1, unitVec, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
    clearedJ1WordF]
  simp
  linear_combination (-q^10*(q^2 + 1)*(q^18 - 7*q^17*qi + 21*q^16*qi^2 + 12*q^16 - 35*q^15*qi^3 - 48*q^15*qi + 35*q^14*qi^4 + 96*q^14*qi^2 + 13*q^14 - 21*q^13*qi^5 - 110*q^13*qi^3 - 55*q^13*qi + 7*q^12*qi^6 + 76*q^12*qi^4 + 89*q^12*qi^2 + 13*q^12 - q^11*qi^7 - 32*q^11*qi^5 - 77*q^11*qi^3 - 39*q^11*qi + 8*q^10*qi^6 + 38*q^10*qi^4 + 53*q^10*qi^2 - 2*q^10 - q^9*qi^7 - 10*q^9*qi^5 - 40*q^9*qi^3 - 5*q^9*qi + q^8*qi^6 + 19*q^8*qi^4 + 6*q^8*qi^2 + 2*q^8 - 6*q^7*qi^5 - q^7*qi^3 - 3*q^7*qi + q^6*qi^6 - 2*q^6*qi^4 + 2*q^6*qi^2 - 4*q^6 + q^5*qi^5 - 2*q^5*qi^3 + 2*q^5*qi + q^4*qi^4 - 2*q^4*qi^2 + 2*q^4 + q^3*qi^3 - 2*q^3*qi + q^2*qi^2 - 2*q^2 + q*qi + 1)) * hqi

/-- **The colour-one nucleon polynomials are Ocneanu traces of the closures.** Over every commutative
ring `R` with `q qi = 1`, with `τ₂ = ocneanuRankTrace R hqi 2 2` the rank-2 Ocneanu–Turaev trace on
`H₃` and `e(w)` the exponent sum of the word: `q^{15 − 2e(w)} τ₂(w)` is the cleared colour-one
polynomial `q^{18} J₁(w)` for each of the five lift words; summing, `4 q^{18} J₁(p)` and
`4 q^{18} J₁(n)` are the displayed polynomials; and for the loop-normalised trace
(`(q² + 1) di = 1`) the same holds after multiplying by `(q² + 1)³`. -/
theorem nucleon_colour_one_from_ocneanu_trace {q qi : R} (hqi : q * qi = 1) :
    ocneanuRankTrace R hqi 2 2 (closureWordA R q qi) * q ^ 5 = clearedJ1WordA q ∧
    ocneanuRankTrace R hqi 2 2 (closureWordB R q qi) * q ^ 9 = clearedJ1WordB q ∧
    ocneanuRankTrace R hqi 2 2 (closureWordC R q qi) * q ^ 9 = clearedJ1WordC q ∧
    ocneanuRankTrace R hqi 2 2 (closureWordD R q qi) * q ^ 13 = clearedJ1WordD q ∧
    ocneanuRankTrace R hqi 2 2 (closureWordF R q qi) * q ^ 17 = clearedJ1WordF q ∧
    ocneanuRankTrace R hqi 2 2 (closureWordA R q qi) * q ^ 5 +
        ocneanuRankTrace R hqi 2 2 (closureWordB R q qi) * q ^ 9 +
        ocneanuRankTrace R hqi 2 2 (closureWordC R q qi) * q ^ 9 +
        ocneanuRankTrace R hqi 2 2 (closureWordD R q qi) * q ^ 13 =
      q ^ 26 - q ^ 24 - q ^ 22 + 3 * q ^ 20 - 2 * q ^ 18 + 9 * q ^ 16 -
        3 * q ^ 14 + 7 * q ^ 12 + 2 * q ^ 10 - 2 * q ^ 8 + 6 * q ^ 6 -
        6 * q ^ 4 + 5 * q ^ 2 - 2 ∧
    ocneanuRankTrace R hqi 2 2 (closureWordB R q qi) * q ^ 9 +
        2 * (ocneanuRankTrace R hqi 2 2 (closureWordD R q qi) * q ^ 13) +
        ocneanuRankTrace R hqi 2 2 (closureWordF R q qi) * q ^ 17 =
      q ^ 30 - q ^ 28 + 2 * q ^ 26 - 4 * q ^ 24 + 2 * q ^ 22 + q ^ 20 + q ^ 18 +
        9 * q ^ 16 - 2 * q ^ 14 + 8 * q ^ 12 - 2 * q ^ 10 + 3 * q ^ 6 -
        4 * q ^ 4 + 3 * q ^ 2 - 1 ∧
    (∀ (di : R) (w : Hecke R q qi 2), (q ^ 2 + 1) * di = 1 →
      (q ^ 2 + 1) ^ 3 * normalizedOcneanuTrace R hqi 2 di 2 w = ocneanuRankTrace R hqi 2 2 w) := by
  have hA := clearedJ1WordA_eq_ocneanuRankTrace R hqi
  have hB := clearedJ1WordB_eq_ocneanuRankTrace R hqi
  have hC := clearedJ1WordC_eq_ocneanuRankTrace R hqi
  have hD := clearedJ1WordD_eq_ocneanuRankTrace R hqi
  have hF := clearedJ1WordF_eq_ocneanuRankTrace R hqi
  refine ⟨hA, hB, hC, hD, hF, ?_, ?_, ?_⟩
  · rw [hA, hB, hC, hD]
    unfold clearedJ1WordA clearedJ1WordB clearedJ1WordC clearedJ1WordD
    ring
  · rw [hB, hD, hF]
    unfold clearedJ1WordB clearedJ1WordD clearedJ1WordF
    ring
  · intro di w hdi
    show (q ^ 2 + 1) ^ 3 * (di ^ (2 + 1) * ocneanuRankTrace R hqi 2 2 w) = _
    linear_combination (((q ^ 2 + 1) * di) ^ 2 + (q ^ 2 + 1) * di + 1) *
      ocneanuRankTrace R hqi 2 2 w * hdi

end ColourOneFromOcneanuTrace

section ColourKDegreeLaws

open QOU.MassTheory.MTower.NucleonColouredJones

/-- **The `R`-matrix colour-one polynomials are the cleared colour-one polynomials.** The quantum
trace `colouredJones3 1 w` of each lift word, multiplied by `q^{18}`, is `clearedJ1Word_w q`. -/
theorem colouredJones_one_cleared {R : Type*} [CommRing R] (q : R) :
    (colouredJones3 1 liftWordA).evalCleared q 18 = clearedJ1WordA q ∧
    (colouredJones3 1 liftWordB).evalCleared q 18 = clearedJ1WordB q ∧
    (colouredJones3 1 liftWordC).evalCleared q 18 = clearedJ1WordC q ∧
    (colouredJones3 1 liftWordD).evalCleared q 18 = clearedJ1WordD q ∧
    (colouredJones3 1 liftWordF).evalCleared q 18 = clearedJ1WordF q := by
  have hA : colouredJones3 1 liftWordA =
      ⟨-18, [-1, 0, 2, 0, -1, 0, 1, 0, 0, 0, 0, 0, 2, 0, -1, 0, 2]⟩ := by decide +kernel
  have hB : colouredJones3 1 liftWordB =
      ⟨-18, [-1, 0, 3, 0, -4, 0, 5, 0, -4, 0, 3, 0, 1, 0, -2, 0, 5, 0, -4, 0, 4, 0, -3, 0, 1]⟩ := by
    decide +kernel
  have hC : colouredJones3 1 liftWordC =
      ⟨-14, [-1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1]⟩ := by decide +kernel
  have hD : colouredJones3 1 liftWordD =
      ⟨-12, [-1, 0, 2, 0, -2, 0, 3, 0, 0, 0, 1, 0, 2, 0, -2, 0, 2, 0, -2, 0, 1]⟩ := by
    decide +kernel
  have hF : colouredJones3 1 liftWordF =
      ⟨-8, [-1, 0, 1, 0, 0, 0, 2, 0, 1, 0, 1, 0, 1, 0, -1, 0, 0, 0, -1, 0, 1]⟩ := by
    decide +kernel
  rw [hA, hB, hC, hD, hF]
  simp only [ZLaurent.evalCleared, ZLaurent.clearAux, clearedJ1WordA, clearedJ1WordB,
    clearedJ1WordC, clearedJ1WordD, clearedJ1WordF]
  norm_num
  simp only [show Int.toNat 4 = 4 from rfl, show Int.toNat 6 = 6 from rfl,
    show Int.toNat 10 = 10 from rfl]
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- **The `R`-matrix definition agrees with the Ocneanu trace at colour one.** With `q qi = 1`, the
quantum trace `colouredJones3 1 w` evaluated at `q` and multiplied by `q^{18}` equals
`q^{15 - 2e(w)} τ₂(w)`, `τ₂` the rank-2 Ocneanu–Turaev trace of item (3). -/
theorem colouredJones_one_eq_ocneanu_trace {R : Type*} [CommRing R] {q qi : R}
    (hqi : q * qi = 1) :
    (colouredJones3 1 liftWordA).eval q qi * q ^ 18 =
      ocneanuRankTrace R hqi 2 2 (closureWordA R q qi) * q ^ 5 ∧
    (colouredJones3 1 liftWordB).eval q qi * q ^ 18 =
      ocneanuRankTrace R hqi 2 2 (closureWordB R q qi) * q ^ 9 ∧
    (colouredJones3 1 liftWordC).eval q qi * q ^ 18 =
      ocneanuRankTrace R hqi 2 2 (closureWordC R q qi) * q ^ 9 ∧
    (colouredJones3 1 liftWordD).eval q qi * q ^ 18 =
      ocneanuRankTrace R hqi 2 2 (closureWordD R q qi) * q ^ 13 ∧
    (colouredJones3 1 liftWordF).eval q qi * q ^ 18 =
      ocneanuRankTrace R hqi 2 2 (closureWordF R q qi) * q ^ 17 := by
  obtain ⟨cA, cB, cC, cD, cF⟩ := colouredJones_one_cleared q
  obtain ⟨tA, tB, tC, tD, tF, -⟩ := nucleon_colour_one_from_ocneanu_trace R hqi
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [ZLaurent.eval_mul_pow hqi 18 _ (by decide +kernel), cA, tA]
  · rw [ZLaurent.eval_mul_pow hqi 18 _ (by decide +kernel), cB, tB]
  · rw [ZLaurent.eval_mul_pow hqi 18 _ (by decide +kernel), cC, tC]
  · rw [ZLaurent.eval_mul_pow hqi 18 _ (by decide +kernel), cD, tD]
  · rw [ZLaurent.eval_mul_pow hqi 18 _ (by decide +kernel), cF, tF]

/-- **The extreme-degree laws of item (2) for the colours `1 ≤ k ≤ 2`.** For the `R`-matrix
coloured Jones polynomials `4 J_k(p)` and `4 J_k(n)` of the lift words: the lowest term of both
is in degree `pnMinDeg k = -7k² - 11k` (coefficients `2(-1)^k` and `(-1)^k`), and the highest
terms are `q^{pMaxDeg k}` and `q^{nMaxDeg k}`. -/
theorem nucleon_colour_k_extreme_degrees (k : ℕ) (h1 : 1 ≤ k) (h2 : k ≤ 2) :
    (fourJonesProton k).IsLowestTerm (pnMinDeg k) (2 * (-1) ^ k) ∧
    (fourJonesProton k).IsHighestTerm (pMaxDeg k) 1 ∧
    (fourJonesNeutron k).IsLowestTerm (pnMinDeg k) ((-1) ^ k) ∧
    (fourJonesNeutron k).IsHighestTerm (nMaxDeg k) 1 :=
  nucleon_extreme_degrees_le_two k h1 h2

end ColourKDegreeLaws


/-- **`prop:mtower-nucleon-colour-recurrence-and-jtp`, complete statement** (resolving declaration):
items (1) and (2) (`nucleon_colour_recurrence_items`, at every unit `q` of every commutative ring) and
item (3), the colour-one polynomials as Ocneanu traces of the closures
(`nucleon_colour_one_from_ocneanu_trace`, at every `q, qi` with `q qi = 1`); the agreement of the
`R`-matrix coloured Jones polynomials with that trace at colour one
(`colouredJones_one_eq_ocneanu_trace`); and the extreme-degree laws `pMaxDeg`, `nMaxDeg`, `pnMinDeg`
for the colours `1 ≤ k ≤ 2` (`nucleon_colour_k_extreme_degrees`). For `k ≥ 3` item (2) remains
conditional on those laws. -/
theorem nucleon_colour_tower_statement {R : Type*} [CommRing R] (q : Rˣ) :
    type_of% (nucleon_colour_recurrence_items q) ∧
    type_of% (nucleon_colour_one_from_ocneanu_trace R (Units.mul_inv q)) ∧
    type_of% (colouredJones_one_eq_ocneanu_trace (Units.mul_inv q)) ∧
    (∀ k : ℕ, type_of% (nucleon_colour_k_extreme_degrees k)) :=
  ⟨nucleon_colour_recurrence_items q, nucleon_colour_one_from_ocneanu_trace R (Units.mul_inv q),
    colouredJones_one_eq_ocneanu_trace (Units.mul_inv q), nucleon_colour_k_extreme_degrees⟩

end QOU.MassTheory.MTower.NucleonColourTowerRecurrence
