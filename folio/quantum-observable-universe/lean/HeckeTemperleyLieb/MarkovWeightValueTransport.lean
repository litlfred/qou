/-
# T4 — weight-value transport: (¾, ¼) derived, the anchor forced, the monodromy point singular

F-construction T4 (milestone `qou-a46k`; T1 cover #4039, T2 Burau-at-i
#4040, T3 deck reality merged; T5 assembly open): the canonical H₂
Jones–Markov weight VALUES are derived from the T1 Chevalley–Weil dims,
sorry-free.

The canonical Jones–Markov H₂ weights in convention D, the registry
convention (corpus `wedderburn_jones_markov.y_lambda_at`, symbolically
matched in
`computations/alpha_em/alpha_em_f_t4_weight_value_transport_probe.py`):

    y₂(q)  = (q⁴+q²+1) / (q²+1)²,
    y₁₁(q) = q² / (q²+1)².

Three facts, each proved below:

1. **Value identity** — `4·y₂ 1 = 3`, `4·y₁₁ 1 = 1` (`2` a unit), and `y₂ + y₁₁ = 1`
   identically (`q² + 1` a unit): at the classical point the canonical weight equals the
   normalized T1 isotypic projector trace, (moving, invariant)/g = (3,1)/4.
2. **The anchor is forced** — `anchor_forced`: for `q > 0`,
   `4·y₂ q = 3 ↔ q = 1`, via the exact identity
   `4·num − 3·den = (q−1)²(q+1)²`. The transport point is derived, not
   chosen — no dictionary freedom.
3. **The monodromy point is singular** — the weight denominator
   `q⁴+2q²+1 = (q²+1)²` (over any commutative ring, §7c-generic) vanishes
   at the T2 Hecke evaluation `q = i`. Value transport is anchored at
   `q = 1`; module structure lives at `q = i`; the two legs are
   complementary, never interchangeable.

Scope guard (STRICT, §Axiomatization is NOT a Proof): T4 only. Nothing here
inhabits `ArchimedeanTauRealization` with functorial provenance — T5
(assembly + F = framework-τ residual) remains THE open wall. Nothing wired;
`1/(8π)` stays phase-4.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

namespace QOU.Archimedean.MarkovWeightValueTransport

section Ring

variable {R : Type*} [CommRing R]

/-- Canonical H₂ Jones–Markov weight of the symmetric channel `λ = [2]`
(convention D). -/
noncomputable def y2 (q : R) : R := (q ^ 4 + q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2

/-- Canonical H₂ Jones–Markov weight of the antisymmetric channel `λ = [1,1]`
(convention D). -/
noncomputable def y11 (q : R) : R := q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2

/-- The weights are normalized: `y₂ + y₁₁ = 1` wherever `q² + 1` is a unit. -/
theorem weights_normalized (q : R) (h : IsUnit (q ^ 2 + 1)) : y2 q + y11 q = 1 := by
  have e := Ring.mul_inverse_cancel _ h
  unfold y2 y11
  linear_combination ((q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) + 1) * e

/-- Value identity, symmetric channel: `4·y₂(1) = 3` — the T1 Chevalley–Weil
moving dimension 3 over the genus g = 4.  Only `2` has to be a unit. -/
theorem four_mul_y2_at_one (h : IsUnit (2 : R)) : 4 * y2 (1 : R) = 3 := by
  have e := Ring.mul_inverse_cancel _ h
  unfold y2
  rw [show (1 : R) ^ 2 + 1 = 2 by norm_num]
  linear_combination 3 * (2 * Ring.inverse (2 : R) + 1) * e

/-- Value identity, antisymmetric channel: `4·y₁₁(1) = 1` — the T1 invariant
dimension 1 over the genus g = 4. -/
theorem four_mul_y11_at_one (h : IsUnit (2 : R)) : 4 * y11 (1 : R) = 1 := by
  have e := Ring.mul_inverse_cancel _ h
  unfold y11
  rw [show (1 : R) ^ 2 + 1 = 2 by norm_num]
  linear_combination (2 * Ring.inverse (2 : R) + 1) * e

/-- The exact identity behind the forced anchor, over any commutative ring:
`4·num − 3·den = (q−1)²(q+1)²`. -/
theorem matching_factorization {R : Type*} [CommRing R] (q : R) :
    4 * (q ^ 4 + q ^ 2 + 1) - 3 * (q ^ 2 + 1) ^ 2 = (q - 1) ^ 2 * (q + 1) ^ 2 := by
  ring

/-- **The matching defect** over any commutative ring in which `q² + 1` is a unit:
`y₂(q) = 3/4` (written `4·y₂(q) = 3`) holds exactly when `(q−1)²(q+1)² = 0`. -/
theorem matching_iff (q : R) (h : IsUnit (q ^ 2 + 1)) :
    4 * y2 q = 3 ↔ (q - 1) ^ 2 * (q + 1) ^ 2 = 0 := by
  have e := Ring.mul_inverse_cancel _ h
  rw [← matching_factorization q]
  unfold y2
  generalize Ring.inverse (q ^ 2 + 1) = w at *
  constructor <;> intro H
  · linear_combination (q ^ 2 + 1) ^ 2 * H
      - 4 * (q ^ 4 + q ^ 2 + 1) * ((q ^ 2 + 1) * w + 1) * e
  · linear_combination w ^ 2 * H + 3 * ((q ^ 2 + 1) * w + 1) * e

end Ring

/-- **The anchor is forced**: on `q > 0`, the canonical weight matches the
Chevalley–Weil dimension fraction `3/4` exactly at `q = 1` and nowhere else, over any
ordered commutative ring in which `q² + 1` is a unit.
The transport point is derived, not chosen. -/
theorem anchor_forced {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) (h : IsUnit (q ^ 2 + 1)) : 4 * y2 q = 3 ↔ q = 1 := by
  rw [matching_iff q h]
  constructor
  · intro H
    have h2 : (q + 1) ^ 2 ≠ 0 := by positivity
    exact sub_eq_zero.mp ((pow_eq_zero_iff two_ne_zero).mp ((mul_eq_zero.mp H).resolve_right h2))
  · rintro rfl
    simp

/-- The weight denominator is a square, over ANY commutative ring
(§7c-generic): `q⁴+2q²+1 = (q²+1)²`. -/
theorem denominator_factors {R : Type*} [CommRing R] (q : R) :
    q ^ 4 + 2 * q ^ 2 + 1 = (q ^ 2 + 1) ^ 2 := by ring

/-- **The monodromy point is singular**: the weight denominator vanishes at
the T2 Hecke evaluation `q = i`. The Markov weights have a genuine (double)
pole at the monodromy point — value transport is anchored at `q = 1`, module
structure at `q = i`; complementary, never interchangeable. -/
theorem weight_denominator_vanishes_at_monodromy :
    (Complex.I ^ 2 + 1) ^ 2 = 0 := by
  rw [Complex.I_sq]; ring

end QOU.Archimedean.MarkovWeightValueTransport
