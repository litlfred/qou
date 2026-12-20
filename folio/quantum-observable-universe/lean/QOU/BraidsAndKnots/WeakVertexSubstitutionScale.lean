import QOU.BraidsAndKnots.WeakVertexT35TraceClosedForm

/-!
# The `s² → |W|²` substitution is not a small correction

`prf:hadron-half-life` (item 1) and `rem:hadron-half-life-fermi` (open
computation 2) prescribe replacing the single-crossing coupling
`s² = (q^{1/2} − q^{-1/2})² = (q − 1)²/q` in the decay rate by the full
weak-vertex form factor `|W(q)|²`, with
`W(q) = tr_M((σ₀σ₁)⁵) = q²(q¹² + q⁸ − 1)/(q² + 1)²`
(`WeakVertexT35TraceClosedForm`). The rate scales by `|W|²/s²` under that
substitution, so the half-lives scale by `s²/|W|²`.

Evaluated at the input `q₀` (an evaluation, with no Lean: owner card
2026-12-11), the factor lies between `129` and `130`: the
substitution shortens every predicted half-life by two orders of magnitude.
It therefore cannot be the `10–17 %` correction the corpus attributed to it.
This is a scope-(a) negative about the *prescribed substitution*, not about
`W`: the closed form is correct, the coupling it was to replace is a
different normalisation. Bean `qou-ix74`.

> **🛑 THE POWER WAS WRONG UNTIL 2026-09-05 — this file said `s⁴` and `10⁴`
> (bean `qou-xql6`).** `substitutionRateFactor` was defined as
> `(weakVertexTrace q)^2 / (sSq q)^2`, and **`sSq` is already `s²`**
> (`sSq q = (√q − 1/√q)²`, and `sSq_eq` says `q + q⁻¹ − 2`), so squaring it
> gave `s⁴`. A name reading *"s, squared"* was consumed as *"s"*.
>
> The rate carries `s²` exactly once. `prf:trace-ratio-observable` states it:
> `|ℳ_q|² = |skein_amp|²·|tr(par)/tr(dau)|²` with
> `skein_amp = q^{1/2} − q^{−1/2}`, *"the Skein amplitude at the beta-decay
> vertex"*. Nothing else in the rate carries an `s` — `[2]_q` is full-scale,
> the pair-Skein denominator is the half-scale **sum** `q^{1/2} + q^{−1/2}`,
> and `Q ∝ q − q⁻¹` is full-scale.
>
> So `11875.4418937` becomes **`129.405107404`**, high by `1/s² = 91.77×`.
> **The scope-(a) negative SURVIVES** — 129× still cannot be a 10–17 %
> correction — but "four orders of magnitude" is withdrawn in favour of two.
> Producer `beta_rate_skein_power_audit.py` (9/9); witness
> `beta-rate-skein-power-audit.witness.json`.

Ground ring `ℝ` (archimedean evaluation at `q₀`); the identities are stated
over a field. Verified `lean`-direct.
-/

namespace QOU.Braiding.WeakVertexT35

section RingForms

variable {R : Type*} [CommRing R]

/-- Ring form of `sSq`: `s² = (q − 1)² q⁻¹`. -/
noncomputable def sSqR (q : R) : R := (q - 1) ^ 2 * Ring.inverse q

/-- `s² = q + q⁻¹ − 2` over a commutative ring. -/
theorem sSqR_eq (q : R) (hq : IsUnit q) : sSqR q = q + Ring.inverse q - 2 := by
  have e := Ring.mul_inverse_cancel q hq
  unfold sSqR
  linear_combination (q - 2) * e

/-- Ring form of `substitutionRateFactor`, `|W|² s⁻²`. -/
noncomputable def substitutionRateFactorR (q : R) : R :=
  (weakVertexTraceR q) ^ 2 * Ring.inverse (sSqR q)

/-- Closed form of the ring rate factor: `q⁵ (q¹² + q⁸ − 1)² ((q² + 1)⁴ (q − 1)²)⁻¹`. -/
theorem substitutionRateFactorR_eq (q : R) (hq0 : IsUnit q) (hq1 : IsUnit (q - 1))
    (h2 : IsUnit (q ^ 2 + 1)) :
    substitutionRateFactorR q =
      q ^ 5 * (q ^ 12 + q ^ 8 - 1) ^ 2 * Ring.inverse ((q ^ 2 + 1) ^ 4 * (q - 1) ^ 2) := by
  have e := Ring.mul_inverse_cancel q hq0
  have e1 := Ring.mul_inverse_cancel _ hq1
  have es := Ring.mul_inverse_cancel _ h2
  have hinv : Ring.inverse (sSqR q) = q * Ring.inverse (q - 1) ^ 2 := by
    have hu : IsUnit (sSqR q) := (hq1.pow 2).mul (isUnit_ringInverse.2 hq0)
    have et := Ring.inverse_mul_cancel _ hu
    have h1 : sSqR q * (q * Ring.inverse (q - 1) ^ 2) = 1 := by
      unfold sSqR
      linear_combination ((q - 1) * Ring.inverse (q - 1)) ^ 2 * e +
        ((q - 1) * Ring.inverse (q - 1) + 1) * e1
    linear_combination (-Ring.inverse (sSqR q)) * h1 + (q * Ring.inverse (q - 1) ^ 2) * et
  unfold substitutionRateFactorR weakVertexTraceR
  rw [hinv]
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  · ring

end RingForms

variable {K : Type*} [Field K]


/-- The single-crossing coupling `s² = (q^{1/2} − q^{-1/2})² = q + q⁻¹ − 2 = (q − 1)²/q`,
written without the square root. -/
noncomputable def sSq (q : K) : K := (q - 1) ^ 2 / q

theorem sSq_eq_R (q : K) : sSq q = sSqR q := by
  simp only [sSq, sSqR, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- `s² = q + q⁻¹ − 2`: the square-root form and the rational form agree. -/
theorem sSq_eq (q : K) (hq : q ≠ 0) : sSq q = q + q⁻¹ - 2 := by
  simpa [sSq_eq_R, Ring.inverse_eq_inv'] using sSqR_eq q hq.isUnit

/-- The rate-scaling factor of the prescribed substitution, `|W|²/s²`, as a rational
function of `q`. **One** power of `sSq`: the rate carries the single-crossing amplitude
squared exactly once, and `sSq` *is* that square (see the corrected note above). -/
noncomputable def substitutionRateFactor (q : K) : K :=
  (weakVertexTrace q) ^ 2 / sSq q

/-- Closed form of the factor: `q⁵ (q¹² + q⁸ − 1)² / ((q² + 1)⁴ (q − 1)²)`. -/
theorem substitutionRateFactor_eq (q : K) (hq0 : q ≠ 0) (hq1 : q ≠ 1) (h2 : q ^ 2 + 1 ≠ 0) :
    substitutionRateFactor q =
      q ^ 5 * (q ^ 12 + q ^ 8 - 1) ^ 2 / ((q ^ 2 + 1) ^ 4 * (q - 1) ^ 2) := by
  have hq1' : q - 1 ≠ 0 := sub_ne_zero.mpr hq1
  have := substitutionRateFactorR_eq q hq0.isUnit hq1'.isUnit h2.isUnit
  simpa [substitutionRateFactor, substitutionRateFactorR, weakVertexTrace_eq_R, sSq_eq_R,
    Ring.inverse_eq_inv', div_eq_mul_inv] using this

/-- **Why the factor has no classical limit** — the fact that retired the "order derived"
bridge of bean `qou-q2l7`. At `q = 1` the denominator vanishes while the numerator does
not: `s²(1) = 0` but `W(1)² = 1/16`. So `|W|²/s^k` diverges as `q → 1` for every `k ≥ 1`,
and no finite constant is its leading value — in particular the `−96` of
`couplingRatio_one` is the leading value of `(J − 1)/s²`, a *different* ratio, whose
numerator vanishes because `V_K(1) = 1` for every knot. -/
theorem substitutionRateFactor_denominator_vanishes_numerator_does_not :
    sSq (1 : ℝ) = 0 ∧ weakVertexTrace (1 : ℝ) ^ 2 = 1 / 16 := by
  refine ⟨by simp [sSq], ?_⟩
  rw [weakVertexTrace_one]
  norm_num

end QOU.Braiding.WeakVertexT35
