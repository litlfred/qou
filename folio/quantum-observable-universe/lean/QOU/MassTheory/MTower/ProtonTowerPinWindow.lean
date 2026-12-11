import QOU.MassTheory.MTower.ProtonTowerBound

/-!
# Which observables can pin `q₀` through the ruled tower (no-go window, scope b)

Structural gap 2 (audit 2026-12-07): `q₀` is pinned by the proton identity, which is not a value of
the ruled tower (`ProtonTowerPoleOrder.identity_ne_tower_mass`). The owner's gate (2026-08-02,
clarified 2026-11-29) allows `q₀` to be read from one measured observable through a relation; it
never allows computing `q₀` from structure alone. So "the tower fixes `q₀`" can only mean: a ratio
`r = m/m_e` that is a tower rest mass at `q`, read backwards.

This file proves which ratios can do that on the window `11/10 ≤ q ≤ 3/2`, in both ruled units
(the bare unit `U·f_U = m_e` and the tower-summed unit `U·f_U·(1 − ħ_q²) = m_e`, owner 2026-12-04):

* `pin_window_lt_forty` : on the window, the cleared tower bound with the factor `1 − ħ_q²`,
  `r · q²(q² − 1)(1 − ħ_q²) ≤ ([2]² − 1)(q⁴ + 1)`, forces `r < 40`;
* `tower_ratio_lt_forty` : a ruled-tower rest mass `m = U·|M|` with `U·f_U·(1 − ħ_q²) = m_e`
  (any word, any truncation) has `m < 40 m_e` on the window;
* `bare_tower_ratio_lt_forty` : the same for the bare unit `U·f_U = m_e`.

Read backwards: a ratio `r ≥ 40` that is a tower rest mass forces `q < 11/10` or `q > 3/2`.
Comparing with measured values happens outside the proof: every hadron and the muon (`r ≈ 206.8`)
lie above 40, so only MeV-scale observables (nuclear binding, splittings) can pin `q₀` through the
tower anywhere near the window. `q⁻¹` is a witness `qi` (`q·qi = 1`), `ħ_q = 1 − qi`; generic
strict ordered commutative ring; no measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.ProtonTowerPinWindow

open QOU.MassTheory.MTower.ProtonTowerBound QOU.MTower.ColourTailBound Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The polynomial core: on `11/10 ≤ q ≤ 3/2`,
`(q⁴ + q² + 1)(q⁴ + 1) < 40 q²(q² − 1)(2q − 1)`. -/
theorem poly_core {q : K} (h1 : 11 ≤ 10 * q) (h2 : 2 * q ≤ 3) :
    (q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1) < 40 * (q ^ 2 * (q ^ 2 - 1) * (2 * q - 1)) := by
  have ha : 0 ≤ 10 * q - 11 := by linarith
  have hb : 0 ≤ 3 - 2 * q := by linarith
  have hq : 0 < q := by linarith
  nlinarith [mul_nonneg ha hb, mul_nonneg (mul_nonneg ha hb) hq.le, mul_nonneg ha hq.le,
    mul_nonneg (mul_nonneg ha hq.le) hq.le, mul_nonneg (mul_nonneg ha ha) hq.le,
    mul_nonneg (mul_nonneg (mul_nonneg ha hq.le) hq.le) hq.le, pow_pos hq 3, pow_pos hq 4,
    mul_nonneg (mul_nonneg hb hq.le) hq.le, mul_nonneg (mul_nonneg (mul_nonneg hb hq.le) hq.le) hq.le]

/-- **Window bound.** On `11/10 ≤ q ≤ 3/2`, the cleared tower bound with the tower factor
`1 − ħ_q²`, `m · q²(q² − 1)(1 − ħ_q²) ≤ m_e ([2]² − 1)(q⁴ + 1)`, forces `m < 40 m_e`. -/
theorem pin_window_lt_forty {q qi m me : K} (hqi : q * qi = 1) (h1 : 11 ≤ 10 * q)
    (h2 : 2 * q ≤ 3) (hme : 0 < me)
    (hb : m * (q ^ 2 * (q ^ 2 - 1)) * (1 - (1 - qi) ^ 2) ≤
      me * (((q + qi) ^ 2 - 1) * (q ^ 4 + 1))) :
    m < 40 * me := by
  have hq : 0 < q := by linarith
  have hq2 : 0 < q ^ 2 := by positivity
  -- multiply through by q²: q²((q + qi)² − 1) = q⁴ + q² + 1 and q²(1 − ħ²) = 2q − 1 (q qi = 1)
  have e1 : q ^ 2 * (me * (((q + qi) ^ 2 - 1) * (q ^ 4 + 1))) =
      me * ((q ^ 4 + q ^ 2 + 1) * (q ^ 4 + 1)) := by
    linear_combination me * (q ^ 4 + 1) * (2 * q ^ 2 + q * qi + 1) * hqi
  have e2 : q ^ 2 * (m * (q ^ 2 * (q ^ 2 - 1)) * (1 - (1 - qi) ^ 2)) =
      m * (q ^ 2 * (q ^ 2 - 1) * (2 * q - 1)) := by
    linear_combination m * (q ^ 2 * (q ^ 2 - 1)) * (2 * q - q * qi - 1) * hqi
  have hb' := mul_le_mul_of_nonneg_left hb hq2.le
  rw [e1, e2] at hb'
  have hc := mul_lt_mul_of_pos_left (poly_core h1 h2) hme
  have hpos : 0 < q ^ 2 * (q ^ 2 - 1) * (2 * q - 1) := by
    have h3 : 0 < q ^ 2 - 1 := by nlinarith
    have h4 : 0 < 2 * q - 1 := by linarith
    positivity
  by_contra hr
  push_neg at hr
  have h5 : 40 * me * (q ^ 2 * (q ^ 2 - 1) * (2 * q - 1)) ≤
      m * (q ^ 2 * (q ^ 2 - 1) * (2 * q - 1)) :=
    mul_le_mul_of_nonneg_right hr hpos.le
  nlinarith

/-- **Tower-summed unit.** A ruled-tower rest mass `m = U·|M|` in the unit with the tower factor,
`U·f_U·(1 − ħ_q²) = m_e`, has `m < 40 m_e` on `11/10 ≤ q ≤ 3/2`, for every word and truncation. -/
theorem tower_ratio_lt_forty {q qi C U me m : K} (hqi : q * qi = 1) (h1 : 11 ≤ 10 * q)
    (h2 : 2 * q ≤ 3) (hme : 0 < me) (hm : IsUnit (q ^ 2 - 1)) (hp : IsUnit (q ^ 2 + 1))
    (hC1 : C ≤ 1) (s : ℕ → K) (hlo : ∀ k, -C ≤ s k) (hhi : ∀ k, s k ≤ 0) (n : ℕ) (hU0 : 0 ≤ U)
    (hU : U * (q ^ 2 * (q ^ 2 - 1)) * (1 - (1 - qi) ^ 2) = me * (q ^ 4 + 1))
    (hmass : m = U * |∑ k ∈ range n, tau q (k + 1) * s (k + 1)|) :
    m < 40 * me := by
  have hq : 1 < q := by linarith
  have hu : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hinv : Ring.inverse q = qi := by
    have h := Ring.inverse_mul_cancel q hu
    calc Ring.inverse q = Ring.inverse q * (q * qi) := by rw [hqi, mul_one]
      _ = qi := by rw [← mul_assoc, h, one_mul]
  have hqi0 : 0 < qi := by
    by_contra h; push_neg at h; nlinarith
  have hqi1 : qi < 1 := by
    by_contra h; push_neg at h; nlinarith
  have hfac : 0 ≤ 1 - (1 - qi) ^ 2 := by nlinarith
  -- the bare unit of the same mass: U' = U(1 − ħ²), and m(1 − ħ²) = U'|M|
  have hbare := mass_ratio_le (U := U * (1 - (1 - qi) ^ 2)) (m := m * (1 - (1 - qi) ^ 2))
    (me := me) hq hu hm hp hC1 s hlo hhi n (mul_nonneg hU0 hfac)
    (by rw [← hU]; ring) (by rw [hmass]; ring)
  rw [hinv] at hbare
  exact pin_window_lt_forty hqi h1 h2 hme (by nlinarith [hbare])

/-- **Bare unit.** The same window bound for the bare unit `U·f_U = m_e`
(`ProtonTowerBound.mass_ratio_le`): since `1 − ħ_q² ≤ 1`, the bare bound implies the one above. -/
theorem bare_tower_ratio_lt_forty {q qi C U me m : K} (hqi : q * qi = 1) (h1 : 11 ≤ 10 * q)
    (h2 : 2 * q ≤ 3) (hme : 0 < me) (hm : IsUnit (q ^ 2 - 1)) (hp : IsUnit (q ^ 2 + 1))
    (hC1 : C ≤ 1) (s : ℕ → K) (hlo : ∀ k, -C ≤ s k) (hhi : ∀ k, s k ≤ 0) (n : ℕ) (hU0 : 0 ≤ U)
    (hU : U * (q ^ 2 * (q ^ 2 - 1)) = me * (q ^ 4 + 1))
    (hmass : m = U * |∑ k ∈ range n, tau q (k + 1) * s (k + 1)|) :
    m < 40 * me := by
  have hq : 1 < q := by linarith
  have hu : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hinv : Ring.inverse q = qi := by
    have h := Ring.inverse_mul_cancel q hu
    calc Ring.inverse q = Ring.inverse q * (q * qi) := by rw [hqi, mul_one]
      _ = qi := by rw [← mul_assoc, h, one_mul]
  have hqi0 : 0 < qi := by
    by_contra h; push_neg at h; nlinarith
  have hqi1 : qi < 1 := by
    by_contra h; push_neg at h; nlinarith
  have hb := mass_ratio_le hq hu hm hp hC1 s hlo hhi n hU0 hU hmass
  rw [hinv] at hb
  have hm0 : 0 ≤ m := by rw [hmass]; exact mul_nonneg hU0 (abs_nonneg _)
  have hX : 0 ≤ q ^ 2 * (q ^ 2 - 1) := by
    have : 1 < q ^ 2 := by nlinarith
    exact mul_nonneg (by positivity) (by linarith)
  have hle : m * (q ^ 2 * (q ^ 2 - 1)) * (1 - (1 - qi) ^ 2) ≤ m * (q ^ 2 * (q ^ 2 - 1)) := by
    have : 0 ≤ m * (q ^ 2 * (q ^ 2 - 1)) := mul_nonneg hm0 hX
    nlinarith [sq_nonneg (1 - qi)]
  exact pin_window_lt_forty hqi h1 h2 hme (le_trans hle hb)

end QOU.MassTheory.MTower.ProtonTowerPinWindow
