import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

set_option autoImplicit false

/-!
# The "q-Planck" and resolvent readings of `E₀ = m_e/(q(q−1))`

Issue #11264, beans `qou-b7w0`, `qou-y3bm`. Preregistration:
`docs/audits/2026-12-04-e0-scale-preregistration.md`; results:
`docs/audits/2026-12-04-e0-scale-derivation.md`.

`rem:energy-scale-planck` reads `E₀ = m_e·c_q²·ℏ_q` as "the electron's rest energy per Planck
time". This file checks that reading and one alternative.

## What is proved (no measured value enters)

1. **Dimensions** (`Dim = ℤ³`, exponents of mass, length, time). If `c_q`, `ℏ_q`, `G_q`, `t_P`
   carry the dimensions their names claim, then
   * `e0_not_energy`: `m_e c² ℏ` is not an energy;
   * `inv_hbar_not_time`: `t_P = 1/ℏ_q` is not dimensionally a time;
   * `energy_monomial_unique`: the only energy `m_e c^a ℏ^b G^c` (integer exponents) is
     `a = 2, b = c = 0`, that is `m_e c_q²`.
   So under that reading the factor `ℏ_q` in E₀ is not forced. Scope (b) relative to the
   dimension assignment; the assignment itself is a reading.
2. **Two Planck times.** With `G_q = c_q²/ℏ_q²` (the corpus' `G_q(ℏ_q/c_q)² = 1`),
   `planckTime_sq_grav`: `ℏ_q G_q / c_q⁵ = q(q−1)²`; and `planck_times_differ`: on `1 < q < 3/2`
   this square is below `1` while the information-theory Planck time `q/(q−1)` used for E₀ has
   square above `1`. The two corpus Planck times are different numbers.
3. **Resolvent reading.** `e0_resolvent`: `Σ_{k≥0} (q⁻¹)^(k+2) = 1/(q(q−1))` for `q > 1`: E₀/m_e is
   the sum over the powers `σ^{-k}`, `k ≥ 2` (the powers the Hecke relation rewrites) of the
   eigenvalue `q⁻¹`. `other_channels_differ`: the five other convergent single-channel sums
   (eigenvalue `q⁻¹` from `k = 0, 1`; eigenvalue `−q⁻¹` of `σ` from `k = 0, 1, 2`) differ from
   `1/(q(q−1))` at `q = 2`, so none is the same function. This is a Reading: nothing here says
   why `m_e` is the weight per rewritten word.

**Ground ring**: `ℤ` for dimensions; `ℝ` for items 2–3 (ordering, `tsum`).

Dimensional analysis: E. Buckingham, Phys. Rev. 4 (1914) 345, doi:10.1103/PhysRev.4.345.
-- Ref: [leitner2026] nuclear-interactions/energy-scale-planck (rem:energy-scale-planck)
-/

namespace QOU.Transcendental.Observations.E0PlanckReading

/-! ## 1. Dimensions as exponent vectors (M, L, T) -/

/-- A physical dimension, as integer exponents of mass, length and time. -/
abbrev Dim := ℤ × ℤ × ℤ

def dMass : Dim := (1, 0, 0)
def dSpeed : Dim := (0, 1, -1)
def dAction : Dim := (1, 2, -1)
def dNewton : Dim := (-1, 3, -2)
def dTime : Dim := (0, 0, 1)
def dEnergy : Dim := (1, 2, -2)

/-- `m_e · c² · ℏ` has dimension `M² L⁴ T⁻³`, not an energy. -/
theorem e0_not_energy : dMass + 2 • dSpeed + dAction ≠ dEnergy := by decide

/-- `1/ℏ` has dimension `M⁻¹ L⁻² T`, not a time. -/
theorem inv_hbar_not_time : -dAction ≠ dTime := by decide

/-- The only monomial `m_e c^a ℏ^b G^c` with the dimension of an energy is `m_e c²`. -/
theorem energy_monomial_unique (a b c : ℤ)
    (h : dMass + a • dSpeed + b • dAction + c • dNewton = dEnergy) :
    a = 2 ∧ b = 0 ∧ c = 0 := by
  simp only [dMass, dSpeed, dAction, dNewton, dEnergy, Prod.ext_iff, Prod.fst_add,
    Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at h
  omega

/-! ## 2. The two Planck times -/

/-- With `c = 1/(q−1)`, `ℏ = (q−1)/q` and `G = c²/ℏ²`, `ℏG/c⁵ = q(q−1)²`. -/
theorem planckTime_sq_grav {q : ℝ} (hq : 1 < q) :
    let c := 1 / (q - 1); let hb := (q - 1) / q; let G := c ^ 2 / hb ^ 2
    hb * G / c ^ 5 = q * (q - 1) ^ 2 := by
  intro c hb G
  have h1 : q - 1 ≠ 0 := by linarith
  have h0 : q ≠ 0 := by linarith
  simp only [c, hb, G]
  field_simp

/-- On `1 < q < 3/2` the gravitational Planck time squared, `q(q−1)²`, is below `1`, and the
information-theory Planck time squared, `(q/(q−1))²`, is above `1`. -/
theorem planck_times_differ {q : ℝ} (h1 : 1 < q) (h2 : q < 3 / 2) :
    q * (q - 1) ^ 2 < 1 ∧ 1 < (q / (q - 1)) ^ 2 := by
  have hp : 0 < q - 1 := by linarith
  refine ⟨by nlinarith, ?_⟩
  have : 1 < q / (q - 1) := by rw [lt_div_iff₀ hp]; linarith
  nlinarith

/-! ## 3. The resolvent reading -/

/-- `Σ_{k≥0} (q⁻¹)^(k+2) = 1/(q(q−1))` for `q > 1`. -/
theorem e0_resolvent {q : ℝ} (hq : 1 < q) :
    HasSum (fun k : ℕ => (q⁻¹) ^ (k + 2)) (1 / (q * (q - 1))) := by
  have hq0 : 0 < q := by linarith
  have hr0 : 0 ≤ q⁻¹ := inv_nonneg.mpr hq0.le
  have hr1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hg := (hasSum_geometric_of_lt_one hr0 hr1).mul_left ((q⁻¹) ^ 2)
  have hfun : (fun k : ℕ => (q⁻¹) ^ (k + 2)) = fun k => (q⁻¹) ^ 2 * (q⁻¹) ^ k := by
    funext k; ring
  rw [hfun]
  convert hg using 1
  have h1 : q - 1 ≠ 0 := by linarith
  field_simp

/-- The other convergent single-channel sums differ from `1/(q(q−1))` at `q = 2`. -/
theorem other_channels_differ :
    let t : ℝ := 1 / (2 * (2 - 1))
    (2 : ℝ) / (2 - 1) ≠ t ∧ 1 / ((2 : ℝ) - 1) ≠ t ∧
      (2 : ℝ) / (2 + 1) ≠ t ∧ -1 / ((2 : ℝ) + 1) ≠ t ∧ 1 / ((2 : ℝ) * (2 + 1)) ≠ t := by
  norm_num

end QOU.Transcendental.Observations.E0PlanckReading
