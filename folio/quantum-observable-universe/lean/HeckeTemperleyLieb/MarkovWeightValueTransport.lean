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

1. **Value identity** — `y₂ 1 = 3/4`, `y₁₁ 1 = 1/4`, and `y₂ + y₁₁ = 1`
   identically: at the classical point the canonical weight equals the
   normalized T1 isotypic projector trace, (moving, invariant)/g = (3,1)/4.
2. **The anchor is forced** — `anchor_forced`: for `q > 0`,
   `y₂ q = 3/4 ↔ q = 1`, via the exact identity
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
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

namespace QOU.Archimedean.MarkovWeightValueTransport

/-- Canonical H₂ Jones–Markov weight of the symmetric channel `λ = [2]`
(convention D). -/
noncomputable def y2 (q : ℝ) : ℝ := (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2

/-- Canonical H₂ Jones–Markov weight of the antisymmetric channel `λ = [1,1]`
(convention D). -/
noncomputable def y11 (q : ℝ) : ℝ := q ^ 2 / (q ^ 2 + 1) ^ 2

lemma den_pos (q : ℝ) : 0 < (q ^ 2 + 1) ^ 2 := by positivity

/-- The weights are normalized: `y₂ + y₁₁ = 1` identically. -/
theorem weights_normalized (q : ℝ) : y2 q + y11 q = 1 := by
  unfold y2 y11
  have h : (q ^ 2 + 1) ^ 2 ≠ 0 := (den_pos q).ne'
  field_simp
  ring

/-- Value identity, symmetric channel: `y₂(1) = 3/4` — the T1 Chevalley–Weil
moving dimension 3 over the genus g = 4. -/
theorem y2_at_one : y2 1 = 3 / 4 := by norm_num [y2]

/-- Value identity, antisymmetric channel: `y₁₁(1) = 1/4` — the T1 invariant
dimension 1 over the genus g = 4. -/
theorem y11_at_one : y11 1 = 1 / 4 := by norm_num [y11]

/-- The exact identity behind the forced anchor, over any commutative ring:
`4·num − 3·den = (q−1)²(q+1)²`. -/
theorem matching_factorization {R : Type*} [CommRing R] (q : R) :
    4 * (q ^ 4 + q ^ 2 + 1) - 3 * (q ^ 2 + 1) ^ 2 = (q - 1) ^ 2 * (q + 1) ^ 2 := by
  ring

/-- **The anchor is forced**: on `q > 0`, the canonical weight matches the
Chevalley–Weil dimension fraction `3/4` exactly at `q = 1` and nowhere else.
The transport point is derived, not chosen. -/
theorem anchor_forced {q : ℝ} (hq : 0 < q) : y2 q = 3 / 4 ↔ q = 1 := by
  constructor
  · intro h
    have hden : (q ^ 2 + 1) ^ 2 ≠ 0 := (den_pos q).ne'
    rw [y2, div_eq_iff hden] at h
    have hzero : (q - 1) ^ 2 * (q + 1) ^ 2 = 0 := by
      rw [← matching_factorization q]
      linarith
    rcases mul_eq_zero.mp hzero with h1 | h2
    · have : q - 1 = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp h1
      linarith
    · have : q + 1 = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp h2
      linarith
  · rintro rfl
    exact y2_at_one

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
