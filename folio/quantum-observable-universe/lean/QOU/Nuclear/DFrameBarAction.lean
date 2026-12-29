/-
# The bar action on the Q_β traced volume: affine under C, multiplicative under D

Formalises bean `qou-cds1` Steps 6-8 (PRs #6149, #6172), established symbolically in
`computations/qbeta/qbeta_d_frame_bridge_generic_z.py` and
`computations/qbeta/qbeta_d_frame_bar_action_on_traced_volume.py`.

The content: the Q_β bridge phase `α = (z-1)h/2` is a re-centring of the Markov
traced volume `V̂ = z·h + 1`, and the bar involution `q ↦ q⁻¹` acts on `V̂` as an
**affine reflection** in convention C but as a **multiplicative scaling** in
convention D. That difference — not any change in the phase formula — is why the
cos-resummation of `prop:q-beta-cos-resummation` is convention-C-specific: its
stated justification is that bar sends `α ↦ -α`, which holds under C and fails
under D.

**Readout note (owner ruling 2026-12-11).** `tracedVolume = z·h + 1` below is the
first-column readout `z·M₁₁ + M₂₁` of `T_pp`, which counts one crossing too many. The
second-row readout `z·M₂₁ + M₂₂` of `prop:skein-polynomial-transfer-matrix` gives
`V̂(pp) = z`, `V̂(nn) = z − h`, so `V_pp/V_nn = q⁴` and `conj:q-beta-spectral-bridge` is
refuted as stated (`QOU.Interactions.CorrectedReadout.bridge_refuted`). The theorems in
this file remain true algebra about `z·h + 1` and `(z-1)h/2`; they no longer describe the
Q_β Form B.

Everything is algebraic: stated over a commutative ring `K` per AGENTS.md §7c
(`x⁻¹` read as `Ring.inverse x`), with
no `ℝ` and no `Real.sqrt`. Convention C is carried in the square-root variable
`u` (so `q = u^2`), which keeps it in the same generic setting.

The hypotheses are genuine, not bookkeeping. `q` and `q^2 + 1` units are both
needed — over a field where `-1` is a square (`ℂ` at `q = i`) the denominators
vanish — and `2` a unit is needed where the phase divides by `2`. Over a field these
are `q ≠ 0`, `q^2 + 1 ≠ 0` and `(2 : K) ≠ 0`.
-/
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.CharZero.Defs
import QOU.Core.QStep

namespace QOU.QBeta.DFrame

variable {K : Type*} [CommRing K]

local notation "ri" => Ring.inverse

/-- `h = q - q⁻¹`, the substrate difference. Convention-free. -/
noncomputable def hq (q : K) : K := QStep.stepTwo q (ri q)
/-- The convention-D Markov parameter `z_D = q³/(q²+1)` (owner ruling 2026-08-15 R1). -/
noncomputable def zD (q : K) : K := q ^ 3 * ri (q ^ 2 + 1)

/-- The convention-C Markov parameter in the square-root variable `u`, where
`q = u^2`: `z_C = √q/(q+1) = u/(u²+1)`. Carried in `u` so the statement stays
algebraic — no `Real.sqrt`, no `ℝ`. -/
noncomputable def zC (u : K) : K := u * ri (u ^ 2 + 1)

/-- `h` in the square-root variable: `h = q - q⁻¹ = u² - (u²)⁻¹`. -/
noncomputable def hu (u : K) : K := u ^ 2 - ri (u ^ 2)

/-- RETIRED first-column readout (see the module note). The Markov traced volume of the pp transfer matrix, `V̂ = z·h + 1`
(`beta-decay-transfer-matrix-proof.md`: `V̂ = z·M₁₁ + M₂₁` with `T_pp = [[h,1],[1,0]]`).
Carried with `z` FREE — a convention enters only when `z` is instantiated. -/
def tracedVolume (z h : K) : K := z * h + 1

/-- The Q_β bridge phase `α = (z-1)h/2`, again with `z` free. It belongs to the
refuted bridge (module note): the second-row readout has no such phase. -/
noncomputable def bridgePhase (z h : K) : K := (z - 1) * h * ri 2

/-- `(1 + q²) ≠ 0` from `(q² + 1) ≠ 0`. -/
theorem comm_ne_zero {q : K} (h2 : q ^ 2 + 1 ≠ 0) : (1 : K) + q ^ 2 ≠ 0 := by
  rwa [add_comm] at h2

/-- `2 ≠ 0` in characteristic zero. -/
theorem two_ne_zero_cz [CharZero K] : (2 : K) ≠ 0 := by
  norm_num

/-- `Ring.inverse a = b` from `a * b = 1`. -/
theorem inverse_eq_of_mul_eq_one {a b : K} (h : a * b = 1) : ri a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc ri a = ri a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

theorem inverse_inverse_of_isUnit {q : K} (hq0 : IsUnit q) : ri (ri q) = q :=
  inverse_eq_of_mul_eq_one (by rw [mul_comm]; exact Ring.mul_inverse_cancel q hq0)

/-- `(q⁻¹)² + 1 = (q² + 1)/q²`, so it is a unit with inverse `q²/(q² + 1)`. -/
theorem inverse_inv_sq_add_one {q : K} (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ri (ri q ^ 2 + 1) = q ^ 2 * ri (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq0
  have e2 := Ring.mul_inverse_cancel _ h2
  exact inverse_eq_of_mul_eq_one
    (by linear_combination (norm := ring1) (q * ri q + 1) * ri (q ^ 2 + 1) * e + e2)

theorem isUnit_inv_sq_add_one {q : K} (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    IsUnit (ri q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq0
  have e2 := Ring.mul_inverse_cancel _ h2
  exact IsUnit.of_mul_eq_one (q ^ 2 * ri (q ^ 2 + 1))
    (by linear_combination (norm := ring1) (q * ri q + 1) * ri (q ^ 2 + 1) * e + e2)

/-! ## Step 6 — the phase is a re-centred traced volume, generically in `z` -/

/-- `α = (V̂ - 1 - h)/2`. A ring identity holding for EVERY `z`: the phase is the
traced volume re-centred on `1` and shifted by `h`. No hypothesis on `z` is used,
which is exactly why the phase FORMULA is convention-independent. -/
theorem bridgePhase_eq_recentred_tracedVolume (z h : K) :
    bridgePhase z h = (tracedVolume z h - 1 - h) * ri 2 := by
  unfold bridgePhase tracedVolume; ring

/-! ## The bar involution `q ↦ q⁻¹` on the pieces -/

/-- `h` is bar-ODD: `h(q⁻¹) = -h(q)`. Over a field the hypothesis is automatic. -/
theorem hq_bar (q : K) (hq0 : IsUnit q ∨ q = 0) : hq (ri q) = - hq q := by
  unfold hq QStep.stepTwo
  rcases hq0 with hu | rfl
  · rw [inverse_inverse_of_isUnit hu]; ring
  · simp

/-- `z_D` is a bar-EIGENVECTOR of weight `-4`: `z_D(q⁻¹) = z_D(q)/q⁴`. -/
theorem zD_bar (q : K) (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    zD (ri q) = zD q * ri (q ^ 4) := by
  have e := Ring.mul_inverse_cancel q hq0
  unfold zD
  rw [inverse_inv_sq_add_one hq0 h2, ← Ring.inverse_pow]
  · linear_combination (-(ri q)^3*q^2*(ri (q ^ 2 + 1))) * e

/-! ## Step 7 — the two conventions give two DIFFERENT group actions -/

/-- Convention D, closed form: `V̂_D = (q⁴+1)/(q²+1)`. -/
theorem tracedVolume_D (q : K) (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    tracedVolume (zD q) (hq q) = (q ^ 4 + 1) * ri (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq0
  have e2 := Ring.mul_inverse_cancel _ h2
  unfold tracedVolume zD hq QStep.stepTwo
  · linear_combination (-q^2*(ri (q ^ 2 + 1))) * e + (-1) * e2

/-- **Convention D: the bar action is MULTIPLICATIVE**, a weight `-2` eigenvector:
`V̂(q⁻¹) = V̂(q)/q²`. Bar SCALES the traced volume; it has no fixed point. -/
theorem tracedVolume_D_bar (q : K) (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    tracedVolume (zD (ri q)) (hq (ri q)) = tracedVolume (zD q) (hq q) * ri (q ^ 2) := by
  have e := Ring.mul_inverse_cancel q hq0
  have e2 := Ring.mul_inverse_cancel _ h2
  rw [tracedVolume_D q hq0 h2,
    tracedVolume_D (ri q) hq0.ringInverse (isUnit_inv_sq_add_one hq0 h2),
    inverse_inv_sq_add_one hq0 h2, ← Ring.inverse_pow]
  · linear_combination ((ri (q ^ 2 + 1))*((ri q) - q)*((ri q) + q)*((ri q)*q + 1)) * e

/-- **Convention C: the bar action is an AFFINE REFLECTION** with fixed point `1`:
`V̂(u⁻¹) = 2 - V̂(u)`. Contrast `tracedVolume_D_bar` — the same object, a different
group action. That contrast is the whole content of Step 7. -/
theorem tracedVolume_C_bar (u : K) (hu0 : IsUnit u) (h2 : IsUnit (u ^ 2 + 1)) :
    tracedVolume (zC (ri u)) (hu (ri u)) = 2 - tracedVolume (zC u) (hu u) := by
  have e := Ring.mul_inverse_cancel u hu0
  have e2 := Ring.mul_inverse_cancel _ h2
  unfold tracedVolume zC hu
  rw [inverse_inv_sq_add_one hu0 h2, ← Ring.inverse_pow, ← Ring.inverse_pow,
    inverse_inverse_of_isUnit hu0]
  · linear_combination (u*(ri (u ^ 2 + 1))*((ri u) - u)*((ri u) + u)) * e

/-! ## Step 8 — what each action's INVARIANT is -/

/-- **The convention-D bar-invariant is `V̂/q`** — the unique `q`-power rescaling
fixed by bar, since the action carries weight `-2`. -/
theorem tracedVolume_D_invariant (q : K) (hq0 : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    tracedVolume (zD (ri q)) (hq (ri q)) * ri (ri q) = tracedVolume (zD q) (hq q) * ri q := by
  have e := Ring.mul_inverse_cancel q hq0
  rw [tracedVolume_D_bar q hq0 h2, inverse_inverse_of_isUnit hq0, ← Ring.inverse_pow]
  linear_combination (tracedVolume (zD q) (hq q)) * ri q * e

/-- Closed form for the D invariant:
`V̂_D/q = ([2]_q + h²·z_D/q²)/2`, with `[2]_q = q + q⁻¹` the quantum integer.
It is manifestly **not constant in `q`** — the content of Step 8: under D there
is no fixed centre for a resummation to be built around. -/
theorem tracedVolume_D_invariant_closed_form (h2u : IsUnit (2 : K)) (q : K) (hq0 : IsUnit q)
    (h2 : IsUnit (q ^ 2 + 1)) :
    tracedVolume (zD q) (hq q) * ri q
      = ((q + ri q) + (hq q) ^ 2 * zD q * ri (q ^ 2)) * ri 2 := by
  have e := Ring.mul_inverse_cancel q hq0
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h2u
  rw [tracedVolume_D q hq0 h2]
  unfold hq zD QStep.stepTwo
  rw [← Ring.inverse_pow]
  have key : q + ri q + (q - ri q) ^ 2 * (q ^ 3 * ri (q ^ 2 + 1)) * ri q ^ 2 = 2 * ((q ^ 4 + 1) * ri (q ^ 2 + 1) * ri q) := by
    linear_combination (ri (q ^ 2 + 1) * q + ri (q ^ 2 + 1) * (ri q - 2 * q) + (q - ri q) ^ 2 * ri (q ^ 2 + 1) * q * (2 + (q * ri q - 1))
      - 2 * ri (q ^ 2 + 1) * q ^ 3) * e + (-(q + ri q)) * e2
  rw [key]
  linear_combination (-((q ^ 4 + 1) * ri (q ^ 2 + 1) * ri q)) * e3

/-! ## The consequence for the resummation -/

/-- **Convention C: the phase is bar-ODD**, `α(u⁻¹) + α(u) = 0`. This is precisely
the hypothesis `prop:q-beta-cos-resummation` states as its justification — "the bar
involution maps `α ↦ -α`, so the resummation must be even in `α`". -/
theorem bridgePhase_C_bar_odd (u : K) (hu0 : IsUnit u) (h2 : IsUnit (u ^ 2 + 1)) :
    bridgePhase (zC (ri u)) (hu (ri u)) + bridgePhase (zC u) (hu u) = 0 := by
  have e := Ring.mul_inverse_cancel u hu0
  have e2 := Ring.mul_inverse_cancel _ h2
  unfold bridgePhase zC hu
  rw [inverse_inv_sq_add_one hu0 h2, ← Ring.inverse_pow, ← Ring.inverse_pow,
    inverse_inverse_of_isUnit hu0]
  · linear_combination (u*(ri (u ^ 2 + 1))*(ri 2)*((ri u) - u)*((ri u) + u)) * e

/-- **Convention D: the phase is NOT bar-odd.** The defect is exactly
`(q-1)²(q+1)²/(2q²)`. -/
theorem bridgePhase_D_bar_defect (h2u : IsUnit (2 : K)) (q : K) (hq0 : IsUnit q)
    (h2 : IsUnit (q ^ 2 + 1)) :
    bridgePhase (zD (ri q)) (hq (ri q)) + bridgePhase (zD q) (hq q)
      = (q - 1) ^ 2 * (q + 1) ^ 2 * ri (2 * q ^ 2) := by
  have e := Ring.mul_inverse_cancel q hq0
  have e2 := Ring.mul_inverse_cancel _ h2
  unfold bridgePhase zD hq QStep.stepTwo
  rw [inverse_inv_sq_add_one hq0 h2, inverse_inverse_of_isUnit hq0, Ring.mul_inverse_rev,
    ← Ring.inverse_pow]
  linear_combination ri 2 * (ri q * ri (q ^ 2 + 1) * (2 + (q * ri q - 1)) * (ri q - q) - (q - ri q) * ri (q ^ 2 + 1) * q ^ 3 + q ^ 2 - 3 - (q * ri q - 1) - (2 + (q * ri q - 1)) * (q ^ 2 - 2)) * e + ri 2 * ((q - ri q) * ri q * (q ^ 2 - 1)) * e2

/-- The defect vanishes only at `q = ±1`, never on the substrate where `q > 1`.
So the bar-oddness convention C enjoys is genuinely **unavailable** under D — not
merely unproved — and the cos-resummation's stated justification fails with it. -/
theorem bridgePhase_D_not_bar_odd [IsDomain K] (h2u : IsUnit (2 : K)) (q : K) (hq0 : IsUnit q)
    (h2 : IsUnit (q ^ 2 + 1)) (h1 : q - 1 ≠ 0) (h1' : q + 1 ≠ 0) :
    bridgePhase (zD (ri q)) (hq (ri q)) + bridgePhase (zD q) (hq q) ≠ 0 := by
  rw [bridgePhase_D_bar_defect h2u q hq0 h2]
  exact mul_ne_zero (mul_ne_zero (pow_ne_zero 2 h1) (pow_ne_zero 2 h1'))
    (h2u.mul (hq0.pow 2)).ringInverse.ne_zero

end QOU.QBeta.DFrame
