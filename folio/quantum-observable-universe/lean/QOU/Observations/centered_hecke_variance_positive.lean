import Mathlib.Tactic
import HeckeTemperleyLieb.HeckeH2AlgebraInstance

/-!
# QOU.Observations.centered_hecke_variance_positive

**Canonical declaration** for content block
[`prop:centered-hecke-variance-positive`](../../../quantum-observable-universe/mass-theory/centered-hecke-variance-positive.md): *the centred Hecke generator has strictly positive variance*.

## Base ring (§7c)

Under **convention D** (`z = q³/(q²+1)`, owner ruling 2026-08-09) the Markov
parameter is a rational function of `q`: no radical is taken anywhere in this
file, so every statement below is ordered-ring algebra: the scalars are a generic
`R` with `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, inverses are `Ring.inverse`,
and the denominators `q² + 1` and `2` are assumed to be units (over an ordered field they
always are; `q ≠ 0` becomes `IsUnit q`, and the statements that held at every `q` hold for
`q` a unit or `0`). The
substrate evaluation `Var(σ_i) ≈ 0.75270211325196540159` at `q₀ ≈ 1.10998` is
the instantiation `R := ℝ` and lives on the archimedean side of the wall.

## Convention-D rewrite (2026-08-29)

This module previously stated the block's **convention-C** form
`z = 1/(q^{1/2} + q^{-1/2})` and quoted `Var ≈ 0.855` at `q₀` — a figure the
`.md` explicitly **withdrew** on 2026-08-09 when the block was corrected to
convention D. The module was not imported by `QOU.lean` at the time, so it was
never compiled and the drift was never surfaced (it is imported now).

The rewrite is also a **strengthening**, and the reason is worth recording. The
old encoding was `§3b`-conditional: it carried

    term1_pos : 0 < (q - q⁻¹) * z
    term2_pos : 0 < 1 - z ^ 2

as context-class axioms and obtained positivity by `linarith` from them. Under
convention D those two hypotheses are **not** jointly satisfiable on the domain
the `.md` claims. `term1_pos` forces `q > 1`; `term2_pos` is `z < 1`, i.e.
`q³ < q² + 1`, forcing `q < ψ` where `ψ = 1.465571231876768…` is the
supergolden ratio. So the class was inhabited only on `q ∈ (1, ψ)` — a fact
stated nowhere — while the `.md` claims positivity for **every** `q > 0`. The
substrate `q₀ ≈ 1.10998` sits inside that window, which is why the restriction
went unnoticed.

Worse for the block's two headline claims: `q = 1` is *excluded* (there
`q - q⁻¹ = 0`, so `term1_pos` fails), and `q = 1` is exactly where the `.md`
now says the minimum `3/4` is **attained**. The old encoding could not express
the strengthening its own `.md` had just made.

Splitting `Var` into two separately-positive pieces is therefore the wrong
decomposition under D. The closed form `(q⁴ + q² + 1)/(q² + 1)²` is a ratio of
manifestly positive polynomials, so positivity needs no hypothesis beyond
`q ≠ 0`, and the minimum falls out of the exact identity
`Var - 3/4 = (q² - 1)²/(4(q² + 1)²)`. Everything below is unconditional and
sorry-free; there is no context class and no axiom.
-/

namespace QOU.Observations

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The ring inverse of a positive unit is positive. -/
private theorem inverse_pos_of_unit {x : R} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  by_contra hneg
  push_neg at hneg
  have h := mul_nonpos_of_nonneg_of_nonpos hx.le hneg
  rw [Ring.mul_inverse_cancel _ hu] at h
  exact absurd h (not_le.mpr zero_lt_one)

/-- Markov parameter in **convention D**: `z = q³/(q² + 1)`
(owner ruling 2026-08-09; convention C `z = 1/(q^{1/2} + q^{-1/2})` excised). -/
noncomputable def markovZD (q : R) : R := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- The centred Hecke generator is `σ̃ᵢ := σᵢ - z · 1`; its variance under the
Markov trace is `Var(σᵢ) = tr_M(σ̃ᵢ²) = (q - q⁻¹) z + 1 - z²`. -/
noncomputable def centeredVariance (q : R) : R :=
  (q - Ring.inverse q) * markovZD q + 1 - markovZD q ^ 2

/-- `q² + 1` is strictly positive in any strict ordered ring, so it is a
legitimate denominator once it is a unit. -/
theorem sq_add_one_pos (q : R) : 0 < q ^ 2 + 1 := by positivity

/-- **Closed form.** `Var(σᵢ) = (q⁴ + q² + 1)/(q² + 1)²`.

This is the identity the block's `.md` states under convention D. It holds for `q` a unit
and at `q = 0` (where `q⁻¹ = 0` and both sides are `1`). -/
theorem centeredVariance_closed_form (q : R) (hq : IsUnit q ∨ q = 0)
    (hu : IsUnit (q ^ 2 + 1)) :
    centeredVariance q = (q ^ 4 + q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2 := by
  have e := Ring.mul_inverse_cancel _ hu
  unfold centeredVariance markovZD
  rcases hq with hq | rfl
  · have eq := Ring.mul_inverse_cancel _ hq
    grind
  · simp only [Ring.inverse_zero]
    grind

/-- **Positivity.** `0 < Var(σᵢ)`, for `q` a unit or `0`.

No regime hypothesis is needed: under convention D the closed form is a ratio of
manifestly positive polynomials. In particular positivity holds at `q = 1` and
for all `q < 1`, both of which the previous class-axiomatised encoding excluded. -/
theorem centeredVariance_pos (q : R) (hq : IsUnit q ∨ q = 0) (hu : IsUnit (q ^ 2 + 1)) :
    0 < centeredVariance q := by
  rw [centeredVariance_closed_form q hq hu]
  have hnum : (0 : R) < q ^ 4 + q ^ 2 + 1 := by positivity
  have hr := inverse_pos_of_unit (sq_add_one_pos q) hu
  positivity

/-- **Exact gap to the minimum.** `Var(σᵢ) - 3/4 = (q² - 1)²/(4(q² + 1)²)`. -/
theorem centeredVariance_sub_three_quarters (q : R) (hq : IsUnit q ∨ q = 0)
    (hu : IsUnit (q ^ 2 + 1)) (h2 : IsUnit (2 : R)) :
    centeredVariance q - 3 * Ring.inverse 4 =
      (q ^ 2 - 1) ^ 2 * Ring.inverse (4 * (q ^ 2 + 1) ^ 2) := by
  have e := Ring.mul_inverse_cancel _ hu
  have h4 : IsUnit (4 : R) := by
    rw [show (4 : R) = 2 * 2 by norm_num]; exact h2.mul h2
  have e4 := Ring.mul_inverse_cancel _ h4
  rw [centeredVariance_closed_form q hq hu, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  grind

/-- **Lower bound.** `3/4 ≤ Var(σᵢ)`. -/
theorem three_quarters_le_centeredVariance (q : R) (hq : IsUnit q ∨ q = 0)
    (hu : IsUnit (q ^ 2 + 1)) (h2 : IsUnit (2 : R)) :
    3 * Ring.inverse 4 ≤ centeredVariance q := by
  have h := centeredVariance_sub_three_quarters q hq hu h2
  have h4 : IsUnit (4 * (q ^ 2 + 1) ^ 2 : R) := by
    rw [show (4 : R) = 2 * 2 by norm_num]; exact (h2.mul h2).mul (hu.pow 2)
  have hr := inverse_pos_of_unit (by positivity : (0 : R) < 4 * (q ^ 2 + 1) ^ 2) h4
  have hgap : (0 : R) ≤ (q ^ 2 - 1) ^ 2 * Ring.inverse (4 * (q ^ 2 + 1) ^ 2) := by positivity
  linarith [h, hgap]

/-- **The minimum is attained exactly at `q = 1`.**
`Var(σᵢ) = 3/4 ↔ q² = 1`.

Over `ℝ` with `q > 0` this is `q = 1` and only there — the `.md`'s claim, which
the previous encoding could not state because its `term1_pos` axiom fails
precisely at `q = 1`. -/
theorem centeredVariance_eq_three_quarters_iff (q : R) (hq : IsUnit q ∨ q = 0)
    (hu : IsUnit (q ^ 2 + 1)) (h2 : IsUnit (2 : R)) :
    centeredVariance q = 3 * Ring.inverse 4 ↔ q ^ 2 = 1 := by
  have h := centeredVariance_sub_three_quarters q hq hu h2
  have h4 : IsUnit (4 * (q ^ 2 + 1) ^ 2 : R) := by
    rw [show (4 : R) = 2 * 2 by norm_num]; exact (h2.mul h2).mul (hu.pow 2)
  constructor
  · intro hv
    rw [hv, sub_self] at h
    have h1 : (q ^ 2 - 1) ^ 2 = 0 :=
      (h4.ringInverse.mul_left_eq_zero).mp h.symm
    have hq1 : q ^ 2 - 1 = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h1
    linear_combination hq1
  · intro hq1
    rw [hq1, sub_self, zero_pow two_ne_zero, zero_mul] at h
    exact sub_eq_zero.mp h

/-- **The old convention-C decomposition is not available under D.**
The discarded hypothesis `0 < (q - q⁻¹) * z` forces `1 < q`: it is false at
`q = 1`, where the variance nevertheless attains its minimum `3/4 > 0`.

This is the concrete witness that the previous encoding's domain was strictly
smaller than the `.md`'s. Stated over `ℚ` so it is a closed arithmetic fact. -/
theorem old_term1_pos_fails_at_one :
    ¬ (0 : ℚ) < (1 - (1 : ℚ)⁻¹) * markovZD (1 : ℚ) ∧
      centeredVariance (1 : ℚ) = 3 / 4 := by
  constructor
  · unfold markovZD; simp only [Ring.inverse_eq_inv']; norm_num
  · unfold centeredVariance markovZD; simp only [Ring.inverse_eq_inv']; norm_num

/-- **Exact gap to the upper end.** `1 − Var(σᵢ) = q²/(q² + 1)²`; so
`Var(σᵢ) < 1` for `q` a unit, and `Var(σᵢ) → 1` as `q → 0⁺` and as `q → ∞`. -/
theorem one_sub_centeredVariance (q : R) (hq : IsUnit q ∨ q = 0) (hu : IsUnit (q ^ 2 + 1)) :
    1 - centeredVariance q = q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 := by
  have e := Ring.mul_inverse_cancel _ hu
  rw [centeredVariance_closed_form q hq hu]
  grind

/-- **Upper bound.** `Var(σᵢ) < 1` for every unit `q`. -/
theorem centeredVariance_lt_one (q : R) (hq : IsUnit q) (hu : IsUnit (q ^ 2 + 1)) :
    centeredVariance q < 1 := by
  have h := one_sub_centeredVariance q (Or.inl hq) hu
  have hq0 : q ≠ 0 := hq.ne_zero
  have hr := inverse_pos_of_unit (sq_add_one_pos q) hu
  have hpos : (0 : R) < q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 := by positivity
  linarith

/-- **Wenzl-weight identity, ring form.** Over any commutative ring, for `q` with
inverse `qi`, write `[2]_q = q + qi` and `[4]_q = q³ + q + qi + qi³`. Then
`(q⁴ + q² + 1)·[2]_q³ = (q² + 1)²·([4]_q + [2]_q)`: cleared of denominators, the
closed form `(q⁴ + q² + 1)/(q² + 1)²` equals `[4]_q/[2]_q³ + 1/[2]_q²`. -/
theorem wenzl_triplet_cleared {S : Type*} [CommRing S] (q qi : S) (h : q * qi = 1) :
    (q ^ 4 + q ^ 2 + 1) * (q + qi) ^ 3 =
      (q ^ 2 + 1) ^ 2 * ((q ^ 3 + q + qi + qi ^ 3) + (q + qi)) := by
  linear_combination
    (3 * q ^ 5 + 3 * q ^ 4 * qi + 4 * q ^ 3 + 3 * q ^ 2 * qi - q * qi ^ 2 + 2 * q + 2 * qi) * h

/-- **Wenzl-weight identification.** For `q` a unit, `Var(σᵢ)·[2]_q³ = [4]_q + [2]_q`,
i.e. `Var(σᵢ) = [4]_q/[2]_q³ + 1/[2]_q²`, the isospin-triplet weight
`μ₊ = y_(3) + y_(2,1)` the block names. -/
theorem centeredVariance_mul_wenzl (q : R) (hq : IsUnit q) (hu : IsUnit (q ^ 2 + 1)) :
    centeredVariance q * (q + Ring.inverse q) ^ 3 =
      (q ^ 3 + q + Ring.inverse q + Ring.inverse q ^ 3) + (q + Ring.inverse q) := by
  have e := Ring.mul_inverse_cancel _ hu
  have w := wenzl_triplet_cleared q (Ring.inverse q) (Ring.mul_inverse_cancel _ hq)
  rw [centeredVariance_closed_form q (Or.inl hq) hu]
  linear_combination Ring.inverse (q ^ 2 + 1) ^ 2 * w +
    ((q ^ 3 + q + Ring.inverse q + Ring.inverse q ^ 3) + (q + Ring.inverse q)) *
      (Ring.inverse (q ^ 2 + 1) * (q ^ 2 + 1) + 1) * e

open QOU.Machinery.H3 in
/-- **The variance is the Markov trace of `σ̃²`, over any commutative ring.** In
the rank-two Hecke algebra `H₂` with `σ² = hσ + 1` and Markov trace
`tr(a + bσ) = a + z b`, the centred generator `σ̃ = σ − z` has
`tr(σ̃²) = h z + 1 − z²`. Only the quadratic relation and `tr σ = z` are used. -/
theorem trace_centered_sq {S : Type*} [CommRing S] (h z : S) :
    H2A.trace₂ (h := h) z ((⟨-z, 1⟩ : H2A S h) * ⟨-z, 1⟩) = h * z + 1 - z ^ 2 := by
  simp [H2A.trace₂]
  ring

open QOU.Machinery.H3 in
/-- At `h = q − q⁻¹` and `z = q³/(q² + 1)` this is `centeredVariance`. -/
theorem centeredVariance_eq_trace (q : R) :
    centeredVariance q =
      H2A.trace₂ (h := q - Ring.inverse q) (markovZD q)
        ((⟨-markovZD q, 1⟩ : H2A R (q - Ring.inverse q)) * ⟨-markovZD q, 1⟩) := by
  rw [trace_centered_sq]; rfl

/-- **`prop:centered-hecke-variance-positive`, bundled.** The variance
`tr_M(σ̃²)` equals `(q⁴ + q² + 1)/(q² + 1)²`, is strictly positive, lies in
`[3/4, 1)` for `q` a unit, equals `3/4` exactly when `q² = 1`, and differs from
`1` by `q²/(q² + 1)²`, and times `[2]_q³` equals `[4]_q + [2]_q` (the Wenzl triplet weight
`[4]_q/[2]_q³ + 1/[2]_q²`). Over an ordered field the unit hypotheses are `q ≠ 0` alone. -/
theorem centered_hecke_variance_positive (q : R) (hq : IsUnit q) (hu : IsUnit (q ^ 2 + 1))
    (h2 : IsUnit (2 : R)) :
    centeredVariance q = (q ^ 4 + q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2 ∧
    0 < centeredVariance q ∧
    3 * Ring.inverse 4 ≤ centeredVariance q ∧ centeredVariance q < 1 ∧
    (centeredVariance q = 3 * Ring.inverse 4 ↔ q ^ 2 = 1) ∧
    1 - centeredVariance q = q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 ∧
    centeredVariance q * (q + Ring.inverse q) ^ 3 =
      (q ^ 3 + q + Ring.inverse q + Ring.inverse q ^ 3) + (q + Ring.inverse q) :=
  ⟨centeredVariance_closed_form q (Or.inl hq) hu, centeredVariance_pos q (Or.inl hq) hu,
    three_quarters_le_centeredVariance q (Or.inl hq) hu h2, centeredVariance_lt_one q hq hu,
    centeredVariance_eq_three_quarters_iff q (Or.inl hq) hu h2,
    one_sub_centeredVariance q (Or.inl hq) hu, centeredVariance_mul_wenzl q hq hu⟩

end QOU.Observations
