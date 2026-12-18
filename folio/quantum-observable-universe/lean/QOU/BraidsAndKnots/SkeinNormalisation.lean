import QOU.BraidsAndKnots.WeakVertexCouplingNormalisation
import QOU.Core.QStep

/-!
# Two Skein normalisations are live in this corpus, and they are not rescalings

`AGENTS.md` §7a states the Skein relation as **STRICT**:

    (H)   L₊ − L₋  =  (q − q⁻¹) · L₀            bridge  h₁ = q − q⁻¹

Eight live content blocks in five chapters state it differently:

    (J)   q[L₊] − q⁻¹[L₋]  =  (q^{1/2} − q^{-1/2})[L₀]   bridge  s = q^{1/2} − q^{-1/2}

The natural first reading — *"one relation, two normalisations of the
bracket"* — is **wrong**, and `no_rescaling_of_skein_weights` is why: the
weight *ratio* on `(L₊ : L₋)` is `1` in (H) and `q²` in (J), and a rescaling
`[L] ↦ c[L]` leaves that ratio fixed. So the only `q` at which a constant
carries (H) to (J) is `q² = 1`, i.e. the classical point where both bridges
vanish. The two conventions are genuinely different relations.

## How the two bridges are related

`hOne_eq_sSqrt_mul_barEven` gives the factorisation in the square-root
variable `u` (`q = u²`, so no `Real.sqrt` is needed and the file stays over a
generic commutative ring):

    h₁(u²) = s(u) · (u + u⁻¹)

and squaring removes the square root entirely:

    hOneSq_eq_twoQ_sq_sub_four        h₁² = [2]_q² − 4
    hOneSq_eq_sSq_mul_twoQ_add_two    h₁² = s² · ([2]_q + 2)

The second is the one that matters downstream, because `s²` — not `s` — is
what the decay-coupling rate carries (`sSq`, and `sSq_eq_twoQ_sub_two`).
So converting a rate between the two conventions is multiplication by
`[2]_q + 2`, which is `4.01089686671` at the proton pin.

## Why the split survived undetected

`barEven_bar_invariant` and `sJ_bar_antiinvariant`: the bridge *ratio*
`[2]_q + 2` is **bar-even** (invariant under `q ↦ q⁻¹`) while `s` itself is
**bar-odd**. A bar-parity argument — the corpus's usual separator — therefore
cannot distinguish the two conventions, because the factor between them is
even.

## What is NOT decided here

Whether the rate is restated in (H) to match §7a, or §7a is amended to record
(J) as the physics-sector convention, is an author decision: it touches a
STRICT rule and eight blocks in five chapters, and nothing proved here forces
either reading. This file measures the split; it does not pick a side.
Bean `qou-8bxv`.

Ground ring: **generic commutative ring `K`** (AGENTS.md §7c) — every
statement here is an algebraic identity, so no archimedean construct appears
and there is no `ℝ` companion. The numeric evaluation at the proton pin lives
in `computations/skein-normalisation-two-conventions.witness.json`.
Verified `lean`-direct, sorry-free.
-/

namespace QOU.Braiding.SkeinNormalisation

open QOU.Braiding.WeakVertexT35

section RingForms

variable {K : Type*} [CommRing K]

/-- `(u⁻¹)⁻¹ = u` for a unit `u`. -/
theorem inverse_inverse_of_isUnit (u : K) (hu : IsUnit u) : Ring.inverse (Ring.inverse u) = u := by
  have e := Ring.mul_inverse_cancel u hu
  have et := Ring.mul_inverse_cancel _ (isUnit_ringInverse.2 hu)
  linear_combination (-Ring.inverse (Ring.inverse u)) * e + u * et

/-- The **(H)** bridge of `AGENTS.md` §7a: `h₁ = q − q⁻¹`. -/
noncomputable def hOne (q : K) : K := QStep.stepTwo q (Ring.inverse q)
/-- The **(J)** bridge `s = q^{1/2} − q^{-1/2}`, written in the square-root
variable `u` (so `sJ u` is `s` at `q = u²`). Stating it this way keeps the
file over a generic commutative ring: no `Real.sqrt`, no ordering hypothesis. -/
noncomputable def sJ (u : K) : K := u - Ring.inverse u

/-- The bar-even cofactor `u + u⁻¹` separating the two bridges. -/
noncomputable def barEven (u : K) : K := u + Ring.inverse u

/-! ### The two conventions are not related by a rescaling -/

/-- **No rescaling of the bracket carries (H) to (J).**  (H) weights the two
crossings `(L₊, L₋)` as `(1, −1)`; (J) weights them `(q, −q⁻¹)`.  If a single
constant `c` reproduced both weights, then `q = q⁻¹` — so the conventions
agree only at `q² = 1`, the classical point where both bridges vanish.

This is the structural content of the finding: the two relations are not two
spellings of one relation, and no normalisation constant reconciles them. -/
theorem no_rescaling_of_skein_weights (q c : K) (hq : IsUnit q)
    (hplus : c * 1 = q) (hminus : c * (-1) = -Ring.inverse q) : q ^ 2 = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  linear_combination e - q * hplus - q * hminus

/-! ### The exact relation between the two bridges -/

/-- **The (H) bridge factors through the (J) bridge.**
`h₁(u²) = s(u) · (u + u⁻¹)`: the two Skein bridges differ by the bar-even
cofactor `u + u⁻¹`. -/
theorem hOne_eq_sSqrt_mul_barEven (u : K) (_hu : IsUnit u) :
    hOne (u ^ 2) = sJ u * barEven u := by
  unfold hOne sJ barEven
  simp only [QStep.stepTwo, ← Ring.inverse_pow]
  ring

/-- **`h₁² = (q + q⁻¹)² − 4`** (ring form of `hOneSq_eq_twoQ_sq_sub_four`). -/
theorem hOneSq_eq_sum_sq_sub_four (q : K) (hq : IsUnit q) :
    hOne q ^ 2 = (q + Ring.inverse q) ^ 2 - 4 := by
  have e := Ring.mul_inverse_cancel q hq
  unfold hOne
  simp only [QStep.stepTwo]
  linear_combination (-4) * e

/-- **`h₁² = ((q − 1)² q⁻¹) · ((q + q⁻¹) + 2)`** (ring form of
`hOneSq_eq_sSq_mul_twoQ_add_two`). -/
theorem hOneSq_eq_sSqR_mul_sum_add_two (q : K) (hq : IsUnit q) :
    hOne q ^ 2 = (q - 1) ^ 2 * Ring.inverse q * ((q + Ring.inverse q) + 2) := by
  have e := Ring.mul_inverse_cancel q hq
  unfold hOne
  simp only [QStep.stepTwo]
  · linear_combination (-q^2 - q*Ring.inverse q + 2*Ring.inverse q) * e

/-! ### Why bar parity cannot separate the two conventions -/

/-- The cofactor between the bridges is **bar-even**: invariant under
`u ↦ u⁻¹`. -/
theorem barEven_bar_invariant (u : K) (hu : IsUnit u) :
    barEven (Ring.inverse u) = barEven u := by
  unfold barEven
  rw [inverse_inverse_of_isUnit u hu]
  ring

/-- The (J) bridge itself is **bar-odd**: `s(u⁻¹) = −s(u)`. -/
theorem sJ_bar_antiinvariant (u : K) (hu : IsUnit u) :
    sJ (Ring.inverse u) = -sJ u := by
  unfold sJ
  rw [inverse_inverse_of_isUnit u hu]
  ring

/-- `(q⁻¹ + q) + 2 = (q + q⁻¹) + 2` (ring form of `twoQ_add_two_bar_invariant`). -/
theorem sum_add_two_bar_invariant (q : K) (hq : IsUnit q) :
    (Ring.inverse q + Ring.inverse (Ring.inverse q)) + 2 = (q + Ring.inverse q) + 2 := by
  rw [inverse_inverse_of_isUnit q hq]
  ring

end RingForms

/-! ### Field forms through `twoQ` and `sSq` -/

variable {K : Type*} [Field K]

/-- **`h₁² = [2]_q² − 4`.**  The (H) bridge squared is the fundamental
quantum dimension squared minus its classical value squared — the
square-root-free form of the factorisation above. -/
theorem hOneSq_eq_twoQ_sq_sub_four (q : K) (hq : q ≠ 0) :
    hOne q ^ 2 = twoQ q ^ 2 - 4 := by
  rw [hOneSq_eq_sum_sq_sub_four q hq.isUnit, twoQ, Ring.inverse_eq_inv']

/-- **`h₁² = s² · ([2]_q + 2)`** — the conversion factor between the two
conventions, at the power the decay rate actually carries.

`sSq` is `s²` (`WeakVertexSubstitutionScale.sSq`), and the decay-coupling rate
carries it once, so converting a rate from (J) to (H) multiplies by
`[2]_q + 2`.  That factor is `4.01089686671` at the proton pin. -/
theorem hOneSq_eq_sSq_mul_twoQ_add_two (q : K) (hq : q ≠ 0) :
    hOne q ^ 2 = sSq q * (twoQ q + 2) := by
  rw [hOneSq_eq_sSqR_mul_sum_add_two q hq.isUnit, sSq, twoQ, Ring.inverse_eq_inv',
    div_eq_mul_inv]

/-- The bridge-squared ratio `[2]_q + 2` is **bar-even**, so a bar-parity
argument cannot tell the two conventions apart: the factor between them
carries no sign under `q ↦ q⁻¹`. -/
theorem twoQ_add_two_bar_invariant (q : K) (hq : q ≠ 0) :
    twoQ q⁻¹ + 2 = twoQ q + 2 := by
  have := sum_add_two_bar_invariant q hq.isUnit
  simpa [twoQ, Ring.inverse_eq_inv'] using this

end QOU.Braiding.SkeinNormalisation
