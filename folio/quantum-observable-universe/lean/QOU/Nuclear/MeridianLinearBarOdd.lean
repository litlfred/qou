import Mathlib.Tactic

/-!
# The bar-odd linear meridian term: `Im S(u) ⊃ π·u` and its growth-rate response

PR #3691 measured, on the deformed figure-eight ladder at the substrate
meridian, that the real growth rate `Re α(u)` exceeds the pure-volume
prediction `2π·Vol(u)/(u² + 4π²)` by

    resid(u) = (1/2)·u + b·u² + O(u³),   a = 0.4999985 (≈ 1/2 to 5 digits).

This file formalizes the ALGEBRAIC layer of that finding — the exact response
model and its parity. If the deformed action carries the linear meridian term
`Im S(u) = Vol(u) + π·u + O(u²)`, then the induced growth-rate residual is
exactly

    meridianLinearResponse u = 2π²·u / (u² + 4π²),

which (i) is an ODD function of `u` — the bar involution acts as `u ↦ −u`
(`σ : q ↦ q⁻¹`, `u = 2 log q`), so this is a **bar-odd channel**, in contrast
to the bar-even volume channel (`Vol` even in `u` by amphichirality of 4₁);
(ii) equals `u/2` up to the exact remainder `u³/(2(u²+4π²))`, bounded by
`|u|³/(8π²)` — which is why the measured linear coefficient reads `1/2`.

Honest scope: the numerical extraction (that the 4₁ asymptotic really contains
`π·u`) is the witness's empirical content
(`qbeta-ohtsuki-deformed-meridian-rungs.witness.json`); the Lean proves the
exact response algebra and parity, NOT the analytic asymptotics of `J_N`.

`π` enters only as a positive magnitude, so it is the symbol `p` (`0 < p`) over
any ordered field: every identity below is rational in `p` and `u`, and the bound
uses only the ordering. Instantiating `p := Real.pi` recovers the stated `ℝ`
forms (bean `qou-dk7p`). No `sorry`.

-- Ref: [ohtsuki-takata-2015] deformed 4₁ asymptotic (theorem-grade regime)
--   (repointed from the dead key `murakami2013`, 2026-09-03. Evidence is in
--    this file: the witness it names is
--    `qbeta-ohtsuki-deformed-meridian-rungs.witness.json`, and
--    [ohtsuki-takata-2015] is the theorem-grade asymptotic for two-bridge
--    knots, of which 4₁ is one. The 2013 Murakami work the original key
--    named is not in `references.ts` nor in `library/`, `ocr/` tier
--    included. Inferred repoint, not a recovered citation.)
-- Ref: [leitner2026] docs/audits/2026-07-12-bar-odd-s-three-routes.md
-/

namespace QOU.QBeta

variable {K : Type*} [CommRing K]

/-- Growth-rate residual produced by a linear meridian term `π·u` in `Im S(u)`:
    `2π²·u · d⁻¹` where `d : Kˣ` witnesses `u² + 4π²` and `π` is `p : Kˣ`. -/
def meridianLinearResponse (p d : Kˣ) (u : K) : K :=
  2 * (p : K) ^ 2 * u * (↑d⁻¹ : K)

/-- **The response of an `Im S(u) ⊃ π·u` term is exactly
    `meridianLinearResponse`.** Adding `π·u` to the volume in the growth-rate
    formula `2π·(…)·d⁻¹` shifts it by exactly the response model. -/
theorem alpha_resid_of_meridian_term (p d : Kˣ) (Vol : K → K) (u : K) :
    2 * (p : K) * (Vol u + (p : K) * u) * (↑d⁻¹ : K)
      - 2 * (p : K) * Vol u * (↑d⁻¹ : K) = meridianLinearResponse p d u := by
  unfold meridianLinearResponse
  ring

/-- **Bar-odd parity.** The bar involution `σ : q ↦ q⁻¹` acts on the meridian
    as `u ↦ −u`; since `(-u)² + 4p² = u² + 4p² = d`, the linear-meridian
    response is an odd function of `u` — a bar-ODD channel. -/
theorem meridianLinearResponse_odd (p d : Kˣ) (u : K) :
    meridianLinearResponse p d (-u) = -meridianLinearResponse p d u := by
  unfold meridianLinearResponse
  ring

/-- **The bar-even volume channel, for contrast.** For an even volume function
    (4₁ is amphichiral: `Vol(−u) = Vol(u)`), the volume term of the growth
    rate is even in `u` — the bar-EVEN channel. -/
theorem volChannel_even (p d : Kˣ) (Vol : K → K) (hV : ∀ u, Vol (-u) = Vol u) (u : K) :
    2 * (p : K) * Vol (-u) * (↑d⁻¹ : K) = 2 * (p : K) * Vol u * (↑d⁻¹ : K) := by
  rw [hV]

/-- **Exact `u/2` deficit identity.** The response equals `u/2` minus an
    explicit cubic remainder: `u·⅟2 − resp(u) = u³ · ⅟2 · d⁻¹`. -/
theorem half_u_sub_response [Invertible (2 : K)] (p d : Kˣ) (u : K)
    (hd : (d : K) = u ^ 2 + 4 * (p : K) ^ 2) :
    u * ⅟(2 : K) - meridianLinearResponse p d u =
      u ^ 3 * (⅟(2 : K) * (↑d⁻¹ : K)) := by
  unfold meridianLinearResponse
  calc u * ⅟(2 : K) - 2 * (p : K) ^ 2 * u * (↑d⁻¹ : K)
      = u * ⅟(2 : K) * ((d : K) * (↑d⁻¹ : K)) -
          ((2 : K) * ⅟(2 : K)) * (2 * (p : K) ^ 2 * u * (↑d⁻¹ : K)) := by
        rw [d.mul_inv, mul_invOf_self, mul_one, one_mul]
    _ = u ^ 3 * (⅟(2 : K) * (↑d⁻¹ : K)) := by
        rw [hd]
        ring

/-- **Why the measured coefficient reads `1/2`.** Over any strictly ordered
    commutative ring with `2` invertible, the response deviates from `u·⅟2` by
    at most `|u|³ · ⅟2³ · p⁻²`. -/
theorem meridianLinearResponse_near_half_u [LinearOrder K] [IsStrictOrderedRing K]
    [Invertible (2 : K)] (p d : Kˣ) (hp : (0 : K) < (p : K)) (u : K)
    (hd : (d : K) = u ^ 2 + 4 * (p : K) ^ 2) :
    |u * ⅟(2 : K) - meridianLinearResponse p d u| ≤
      |u| ^ 3 * (⅟(2 : K) ^ 3 * (↑p⁻¹ : K) ^ 2) := by
  have hinv2_pos : (0 : K) < ⅟(2 : K) := by
    by_contra hle
    push_neg at hle
    have hnp : (2 : K) * ⅟(2 : K) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by norm_num) hle
    rw [mul_invOf_self] at hnp
    exact not_lt_of_ge hnp zero_lt_one
  have hd_pos : (0 : K) < (d : K) := by rw [hd]; positivity
  have hdinv_pos : (0 : K) < (↑d⁻¹ : K) := by
    by_contra hle
    push_neg at hle
    have hnp : (d : K) * (↑d⁻¹ : K) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hd_pos.le hle
    rw [d.mul_inv] at hnp
    exact not_lt_of_ge hnp zero_lt_one
  have hpinv_pos : (0 : K) < (↑p⁻¹ : K) := by
    by_contra hle
    push_neg at hle
    have hnp : (p : K) * (↑p⁻¹ : K) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hp.le hle
    rw [p.mul_inv] at hnp
    exact not_lt_of_ge hnp zero_lt_one
  have hbound : 4 * (p : K) ^ 2 ≤ (d : K) := by rw [hd]; nlinarith [sq_nonneg u]
  have hc_pos : (0 : K) ≤ (↑d⁻¹ : K) * (⅟(2 : K) ^ 2 * (↑p⁻¹ : K) ^ 2) := by positivity
  have hinv_le : (↑d⁻¹ : K) ≤ ⅟(2 : K) ^ 2 * (↑p⁻¹ : K) ^ 2 := by
    have hmul := mul_le_mul_of_nonneg_right hbound hc_pos
    have hlhs : 4 * (p : K) ^ 2 * ((↑d⁻¹ : K) * (⅟(2 : K) ^ 2 * (↑p⁻¹ : K) ^ 2)) =
        (↑d⁻¹ : K) := by
      calc 4 * (p : K) ^ 2 * ((↑d⁻¹ : K) * (⅟(2 : K) ^ 2 * (↑p⁻¹ : K) ^ 2))
          = (((2 : K) * ⅟(2 : K)) ^ 2) * (((p : K) * (↑p⁻¹ : K)) ^ 2) * (↑d⁻¹ : K) := by ring
        _ = (↑d⁻¹ : K) := by rw [mul_invOf_self, p.mul_inv, one_pow, one_mul, one_mul]
    have hrhs : (d : K) * ((↑d⁻¹ : K) * (⅟(2 : K) ^ 2 * (↑p⁻¹ : K) ^ 2)) =
        ⅟(2 : K) ^ 2 * (↑p⁻¹ : K) ^ 2 := by
      calc (d : K) * ((↑d⁻¹ : K) * (⅟(2 : K) ^ 2 * (↑p⁻¹ : K) ^ 2))
          = ((d : K) * (↑d⁻¹ : K)) * (⅟(2 : K) ^ 2 * (↑p⁻¹ : K) ^ 2) := by ring
        _ = ⅟(2 : K) ^ 2 * (↑p⁻¹ : K) ^ 2 := by rw [d.mul_inv, one_mul]
    rwa [hlhs, hrhs] at hmul
  rw [half_u_sub_response p d u hd, abs_mul, abs_pow,
    abs_of_pos (mul_pos hinv2_pos hdinv_pos)]
  have hscale : (0 : K) ≤ |u| ^ 3 * ⅟(2 : K) := by positivity
  calc |u| ^ 3 * (⅟(2 : K) * (↑d⁻¹ : K))
      = (|u| ^ 3 * ⅟(2 : K)) * (↑d⁻¹ : K) := by ring
    _ ≤ (|u| ^ 3 * ⅟(2 : K)) * (⅟(2 : K) ^ 2 * (↑p⁻¹ : K) ^ 2) :=
        mul_le_mul_of_nonneg_left hinv_le hscale
    _ = |u| ^ 3 * (⅟(2 : K) ^ 3 * (↑p⁻¹ : K) ^ 2) := by ring

end QOU.QBeta
