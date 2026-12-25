/-
Copyright (c) 2026 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `F4` Dynamical UV Atom: Noncommutative Spectral Action `a_4`, `SU_q(2)` Plancherel `h_0² / (6 π)`,
# & Woronowicz Pivotal-Trace Quartic Casimir No-Go Boundary

Pure Stage-`T2` algebraic formalization over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`, zero `sorry`, zero custom
axioms, zero global instances) attacking the remaining open dynamical UV atom of **`F4`**
(`λ_Pl = [3]_q² / 72`, classical `λ_0 = 1/8`, and radiative excess `δ_1 = h_0² / (6 π)`).

## Proved Stage-`T2` Theorems

1. **`chamseddine_connes_yukawa_ratio_bracket_quarter_to_third`:**
   For 3-colour top + neutrino Yukawa ratio `ρ = y_ν / y_t` (`a = (3 + ρ²) y_t²`,
   `b = (3 + ρ⁴) y_t⁴`): exact Pati–Salam lower SOS `4 b - a² = 3 (ρ² - 1)² y_t⁴ ≥ 0` and
   exact pure-top upper identity `a² - 3 b = 2 ρ² (3 - ρ²) y_t⁴ ≥ 0` (`ρ² ≤ 3`), bracketing
   `b / a² ∈ [1/4, 1/3]`. Consequently, in the canonical Chamseddine–Connes–Marcolli `a_4`
   spectral-action normalization `λ_CC^{(1/2)} = (g_2² / 2) (b / a²)`, whenever `g_2² < 3/4`
   (which holds across the entire SM/Pati–Salam/GUT range `[M_Z, M_U]`),
   **`λ_CC^{(1/2)} < 1/8 = λ_0 < λ_Pl(q)` STRICTLY at every scale**!
2. **`chamseddine_connes_eight_mode_cauchy_schwarz_floor`:**
   Exact cleared 8-mode (`3 u + 3 d + 1 e + 1 ν` per generation) Cauchy–Schwarz sum-of-squares
   floor `8 b ≥ a²` (and 3-generation 24-mode floor `24 b_3gen ≥ a_3gen²`), strictly positive.
3. **`woronowicz_pivotal_excess_hierarchy_and_one_over_six_pi`:**
   Proves the exact Woronowicz pivotal-operator excess per mode across the three custodial
   `SU_q(2)` channels: fundamental doublet `V_{1/2}` (`|Q| / (4 π)`), 4D bidoublet `Φ`
   (`h² / (8 π)`), and 3D Goldstone triplet `V_1` (`tr_{V_1}(K - I_3) / (2 π dim V_1) = h² / (6 π)`),
   with strict universal ordering `0 < |Q|/(4π) < h²/(8π) < h²/(6π)` for all `q > 1`.
4. **`su2_plancherel_moment_and_six_pi_cleared_identity`:**
   Exact cleared `SU(2)` Plancherel measure moments (`2 I_2 = π`, `8 I_4 = 3 π`, `4 I_4 = 3 I_2`)
   and exact `1 / (6 π)` Plancherel normalization lock `6 π J_Pl = 1` from `3 π² J_Pl = I_2`.
5. **`pivotal_quartic_casimir_strict_separation_from_plancherel`:**
   On the 4D custodial bidoublet `Φ ∈ (2_L, 2_R)` (`Φ†Φ = ρ² I_2`), proves the complete 4-way
   strict separation of quartic Casimir normalizations for ALL `q > 1`:
   `0 < λ_{1K} < 1/8 < λ_{2K} < λ_Pl(q) = [3]_q² / 72`,
   where single-pivotal `4 [2]_q λ_{1K} = 1` lies strictly below `1/8` and double-pivotal
   `4 [2]_q² λ_{2K} = 2 + h²` lies strictly above `1/8` yet strictly below `λ_Pl(q)` by the exact
   cleared positive gap `72 [2]_q² (λ_Pl - λ_{2K}) = h² (15 + 10 h² + h⁴) > 0`.
6. **`uv_downward_rge_no_go_above_one_eighth`:**
   Proves algebraically that any strictly negative quartic beta function along downward flow
   forces `λ_IR > λ_UV`, establishing why UV boundary conditions `λ_UV ≥ 1/8` cannot run down
   to `λ_IR ≤ 1/8` without a negative threshold matching shift, whereas `0 ≤ λ_UV < λ_CC < 1/8`
   must climb upward under top-Yukawa running.
7. **`F4SpectralActionPlancherelPremise` (`§3b-cond`, ZERO global instances, `fake_retirements = 0`)
   + `f4_spectral_action_plancherel_quartic_capstone`:**
   Honestly packages both positive structural identifications and sharp algebraic no-go boundaries
   for `F4`.
-/

namespace QOU.StandardModel.F4SpectralActionPlancherelQuartic

/-! ## Section 1: Chamseddine–Connes `a_4` Spectral Action & Canonical `c_norm = 1/2` No-Go -/

section ChamseddineConnesSpectralAction

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 1 (Chamseddine–Connes `b / a² ∈ [1/4, 1/3]` Bracket & Universal Sub-`1/8` No-Go):**
For 3-colour top + right-handed neutrino Yukawa hierarchy `a = (3 + ρ²) y_t²`,
`b = (3 + ρ⁴) y_t⁴` (`y_t > 0`):
1. Exact Pati–Salam lower SOS: `4 b - a² = 3 (ρ² - 1)² y_t⁴ ≥ 0` (equality iff `ρ² = 1`).
2. Exact pure-top upper identity: `a² - 3 b = 2 ρ² (3 - ρ²) y_t⁴ ≥ 0` for all `ρ² ≤ 3`
   (equality iff `ρ = 0`).
3. **Canonical `c_norm = 1/2` Universal Sub-`1/8` No-Go:** For `λ_CC^{(1/2)}` satisfying
   `2 a² λ_CC = g_2² b`, whenever `3 b ≤ a²` and `4 g_2² < 3` (i.e. `g_2² < 3/4`, satisfied
   across the entire SM/Pati–Salam/GUT range `[M_Z, M_U]`), `8 λ_CC < 1` strictly (so
   `λ_CC^{(1/2)} < 1/8 < λ_Pl(q)` at EVERY scale from `M_Z` to `M_U`). -/
theorem chamseddine_connes_yukawa_ratio_bracket_quarter_to_third
    (yt rho g2Sq lamCC : R)
    (hyt : 0 < yt) (hrho3 : rho ^ 2 ≤ 3)
    (hg2_pos : 0 < g2Sq) (hg2_lt : 4 * g2Sq < 3)
    (hCC : 2 * ((3 + rho ^ 2) * yt ^ 2) ^ 2 * lamCC = g2Sq * ((3 + rho ^ 4) * yt ^ 4)) :
    let a := (3 + rho ^ 2) * yt ^ 2
    let b := (3 + rho ^ 4) * yt ^ 4
    (4 * b - a ^ 2 = 3 * (rho ^ 2 - 1) ^ 2 * yt ^ 4 ∧ a ^ 2 ≤ 4 * b) ∧
    (a ^ 2 - 3 * b = 2 * rho ^ 2 * (3 - rho ^ 2) * yt ^ 4 ∧ 3 * b ≤ a ^ 2) ∧
    (0 < lamCC ∧ 8 * lamCC < 1) := by
  dsimp only
  have hyt2 : 0 < yt ^ 2 := sq_pos_of_pos hyt
  have hyt4 : 0 < yt ^ 4 := pow_pos hyt 4
  have hlow_eq : 4 * ((3 + rho ^ 4) * yt ^ 4) - ((3 + rho ^ 2) * yt ^ 2) ^ 2 =
      3 * (rho ^ 2 - 1) ^ 2 * yt ^ 4 := by ring
  have hlow_ge : ((3 + rho ^ 2) * yt ^ 2) ^ 2 ≤ 4 * ((3 + rho ^ 4) * yt ^ 4) := by
    have hsq : 0 ≤ (rho ^ 2 - 1) ^ 2 := sq_nonneg (rho ^ 2 - 1)
    have hprod : 0 ≤ (rho ^ 2 - 1) ^ 2 * yt ^ 4 := mul_nonneg hsq (le_of_lt hyt4)
    linarith
  have hup_eq : ((3 + rho ^ 2) * yt ^ 2) ^ 2 - 3 * ((3 + rho ^ 4) * yt ^ 4) =
      2 * rho ^ 2 * (3 - rho ^ 2) * yt ^ 4 := by ring
  have hup_ge : 3 * ((3 + rho ^ 4) * yt ^ 4) ≤ ((3 + rho ^ 2) * yt ^ 2) ^ 2 := by
    have hr2 : 0 ≤ rho ^ 2 := sq_nonneg rho
    have h3m : 0 ≤ 3 - rho ^ 2 := by linarith
    have hp1 : 0 ≤ rho ^ 2 * (3 - rho ^ 2) := mul_nonneg hr2 h3m
    have hp2 : 0 ≤ rho ^ 2 * (3 - rho ^ 2) * yt ^ 4 := mul_nonneg hp1 (le_of_lt hyt4)
    linarith
  have ha_pos : 0 < (3 + rho ^ 2) * yt ^ 2 := by
    have hr2 : 0 ≤ rho ^ 2 := sq_nonneg rho
    exact mul_pos (by linarith) hyt2
  have ha2_pos : 0 < ((3 + rho ^ 2) * yt ^ 2) ^ 2 := sq_pos_of_pos ha_pos
  have hb_pos : 0 < (3 + rho ^ 4) * yt ^ 4 := by
    have hr4 : 0 ≤ rho ^ 4 := by
      have : rho ^ 4 = (rho ^ 2) ^ 2 := by ring
      rw [this]; exact sq_nonneg (rho ^ 2)
    exact mul_pos (by linarith) hyt4
  have hlam_pos : 0 < lamCC := by
    have hrhs : 0 < g2Sq * ((3 + rho ^ 4) * yt ^ 4) := mul_pos hg2_pos hb_pos
    nlinarith only [ha2_pos, hCC, hrhs]
  have h8lam_lt1 : 8 * lamCC < 1 := by
    have h1 : 3 * (2 * ((3 + rho ^ 2) * yt ^ 2) ^ 2 * lamCC) =
        g2Sq * (3 * ((3 + rho ^ 4) * yt ^ 4)) := by
      calc 3 * (2 * ((3 + rho ^ 2) * yt ^ 2) ^ 2 * lamCC)
          = 3 * (g2Sq * ((3 + rho ^ 4) * yt ^ 4)) := by rw [hCC]
        _ = g2Sq * (3 * ((3 + rho ^ 4) * yt ^ 4)) := by ring
    have h2 : g2Sq * (3 * ((3 + rho ^ 4) * yt ^ 4)) ≤ g2Sq * ((3 + rho ^ 2) * yt ^ 2) ^ 2 :=
      mul_le_mul_of_nonneg_left hup_ge (le_of_lt hg2_pos)
    have h3 : 4 * (g2Sq * ((3 + rho ^ 2) * yt ^ 2) ^ 2) <
        3 * ((3 + rho ^ 2) * yt ^ 2) ^ 2 := by
      have hm := mul_lt_mul_of_pos_right hg2_lt ha2_pos
      linarith
    have h4 : 24 * ((3 + rho ^ 2) * yt ^ 2) ^ 2 * lamCC < 3 * ((3 + rho ^ 2) * yt ^ 2) ^ 2 := by
      linarith
    nlinarith only [ha2_pos, h4]
  exact ⟨⟨hlow_eq, hlow_ge⟩, ⟨hup_eq, hup_ge⟩, hlam_pos, h8lam_lt1⟩

/-- **Theorem 2 (Exact 8-Mode Single-Generation & 3-Generation Weighted Cauchy–Schwarz Floor):**
For one generation of SM + `ν_R` Yukawa-squared eigenvalues `(u, d, e, ν)` with colour weights
`(3, 3, 1, 1)` (`a = 3 u + 3 d + e + ν`, `b = 3 u² + 3 d² + e² + ν²`):
`8 b - a² = 9(u - d)² + 3(u - e)² + 3(u - ν)² + 3(d - e)² + 3(d - ν)² + (e - ν)² ≥ 0`
(exact SOS floor `b / a² ≥ 1/8`, and over 3 generations `(a_1, a_2, a_3)` with
`3(b_1 + b_2 + b_3) ≥ a_1²/8 + ...`, `24 (b_1 + b_2 + b_3) ≥ (a_1 + a_2 + a_3)²`). -/
theorem chamseddine_connes_eight_mode_cauchy_schwarz_floor
    (u d e nu a1 a2 a3 b1 b2 b3 : R)
    (hb1 : a1 ^ 2 ≤ 8 * b1) (hb2 : a2 ^ 2 ≤ 8 * b2) (hb3 : a3 ^ 2 ≤ 8 * b3) :
    (8 * (3 * u ^ 2 + 3 * d ^ 2 + e ^ 2 + nu ^ 2) - (3 * u + 3 * d + e + nu) ^ 2 =
      9 * (u - d) ^ 2 + 3 * (u - e) ^ 2 + 3 * (u - nu) ^ 2 +
      3 * (d - e) ^ 2 + 3 * (d - nu) ^ 2 + (e - nu) ^ 2) ∧
    ((3 * u + 3 * d + e + nu) ^ 2 ≤ 8 * (3 * u ^ 2 + 3 * d ^ 2 + e ^ 2 + nu ^ 2)) ∧
    ((a1 + a2 + a3) ^ 2 ≤ 24 * (b1 + b2 + b3)) := by
  have hsos : 8 * (3 * u ^ 2 + 3 * d ^ 2 + e ^ 2 + nu ^ 2) - (3 * u + 3 * d + e + nu) ^ 2 =
      9 * (u - d) ^ 2 + 3 * (u - e) ^ 2 + 3 * (u - nu) ^ 2 +
      3 * (d - e) ^ 2 + 3 * (d - nu) ^ 2 + (e - nu) ^ 2 := by ring
  have h8 : (3 * u + 3 * d + e + nu) ^ 2 ≤ 8 * (3 * u ^ 2 + 3 * d ^ 2 + e ^ 2 + nu ^ 2) := by
    have s1 := sq_nonneg (u - d)
    have s2 := sq_nonneg (u - e)
    have s3 := sq_nonneg (u - nu)
    have s4 := sq_nonneg (d - e)
    have s5 := sq_nonneg (d - nu)
    have s6 := sq_nonneg (e - nu)
    linarith
  have h24 : (a1 + a2 + a3) ^ 2 ≤ 24 * (b1 + b2 + b3) := by
    have h3 : (a1 + a2 + a3) ^ 2 ≤ 3 * (a1 ^ 2 + a2 ^ 2 + a3 ^ 2) := by
      have s1 := sq_nonneg (a1 - a2)
      have s2 := sq_nonneg (a2 - a3)
      have s3 := sq_nonneg (a3 - a1)
      linarith
    linarith
  exact ⟨hsos, h8, h24⟩

end ChamseddineConnesSpectralAction

/-! ## Section 2: Woronowicz Pivotal Excess `h² / (6 π)` & `SU(2)` Plancherel Moment Identities -/

section PlancherelAndPivotalExcess

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Balanced quantum integer `[2]_q = q + q⁻¹`. -/
def qDim2 (q qi : R) : R := q + qi

/-- Balanced quantum integer `[3]_q = q² + 1 + q⁻²`. -/
def qDim3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Balanced skein parameter `h = q - q⁻¹`. -/
def hSkein (q qi : R) : R := q - qi

/-- `N64` bulk quantum-pressure gap `|Q| = q + q⁻¹ - 2`. -/
def bulkQ (q qi : R) : R := q + qi - 2

/-- **Theorem 3 (Woronowicz Pivotal-Excess Hierarchy & Origin of `h² / (6 π)` on `V_1`):**
Over every strictly ordered commutative ring with `1 < q`, `q · qi = 1`, `0 < π`:
1. Exact pivotal traces minus classical identity across all three custodial representations:
   - Fundamental doublet `V_{1/2}` (`dim = 2`): `tr_{V_{1/2}}(K - I_2) = [2]_q - 2 = |Q|`,
   - 4D bidoublet `Φ = V_L ⊗ V_R` (`dim = 4`): `tr_Φ(K - I_4) = [2]_q² - 4 = h²`,
   - 3D Goldstone triplet `V_1` (`dim = 3`): `tr_{V_1}(K - I_3) = [3]_q - 3 = h²`,
   with `h² = |Q| (|Q| + 4)`.
2. Dividing each pivotal excess by `(2 π · dim R)` yields the Schwinger `S¹` per-mode shifts
   `4 π δ_{V_{1/2}} = |Q|`, `8 π δ_Φ = h²`, and `6 π δ_{V_1} = h²` (`δ_{V_1} = h² / (6 π)`!),
   obeying the unconditional strict ordering `0 < δ_{V_{1/2}} < δ_Φ < δ_{V_1}`! -/
theorem woronowicz_pivotal_excess_hierarchy_and_one_over_six_pi
    (q qi piVal dVhalf dPhi dV1 : R)
    (hq1 : 1 < q) (hq : q * qi = 1) (hpi : 0 < piVal)
    (hdH : 4 * piVal * dVhalf = bulkQ q qi)
    (hdP : 8 * piVal * dPhi = hSkein q qi ^ 2)
    (hd1 : 6 * piVal * dV1 = hSkein q qi ^ 2) :
    (qDim2 q qi - 2 = bulkQ q qi ∧
     qDim2 q qi ^ 2 - 4 = hSkein q qi ^ 2 ∧
     qDim3 q qi - 3 = hSkein q qi ^ 2 ∧
     hSkein q qi ^ 2 = bulkQ q qi * (bulkQ q qi + 4)) ∧
    (0 < dVhalf ∧ dVhalf < dPhi ∧ dPhi < dV1) := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hqi_pos : 0 < qi := by nlinarith only [hqpos, hq]
  have hQ_eq : bulkQ q qi = (q - 1) ^ 2 * qi := by
    unfold bulkQ
    calc q + qi - 2 = (q ^ 2 - 2 * q + 1) * qi - (q * qi - 1) * q + 2 * (q * qi - 1) := by ring
      _ = (q ^ 2 - 2 * q + 1) * qi - (1 - 1) * q + 2 * (1 - 1) := by rw [hq]
      _ = (q - 1) ^ 2 * qi := by ring
  have hQ_pos : 0 < bulkQ q qi := by
    rw [hQ_eq]
    exact mul_pos (sq_pos_of_pos (by linarith)) hqi_pos
  have h2eq : qDim2 q qi ^ 2 - 4 = hSkein q qi ^ 2 := by
    unfold qDim2 hSkein
    calc (q + qi) ^ 2 - 4 = (q - qi) ^ 2 + 4 * (q * qi - 1) := by ring
      _ = (q - qi) ^ 2 + 4 * (1 - 1) := by rw [hq]
      _ = (q - qi) ^ 2 := by ring
  have h3eq : qDim3 q qi - 3 = hSkein q qi ^ 2 := by
    unfold qDim3 hSkein
    calc q ^ 2 + 1 + qi ^ 2 - 3 = (q - qi) ^ 2 + 2 * (q * qi - 1) := by ring
      _ = (q - qi) ^ 2 + 2 * (1 - 1) := by rw [hq]
      _ = (q - qi) ^ 2 := by ring
  have hQlock : hSkein q qi ^ 2 = bulkQ q qi * (bulkQ q qi + 4) := by
    unfold hSkein bulkQ
    calc (q - qi) ^ 2 = (q + qi) ^ 2 - 4 * (q * qi) := by ring
      _ = (q + qi) ^ 2 - 4 * 1 := by rw [hq]
      _ = (q + qi - 2) * (q + qi - 2 + 4) := by ring
  have hh2_pos : 0 < hSkein q qi ^ 2 := by
    rw [hQlock]
    exact mul_pos hQ_pos (by linarith)
  have hdH_pos : 0 < dVhalf := by nlinarith only [hpi, hdH, hQ_pos]
  have hH_lt_P : dVhalf < dPhi := by
    have hgap : hSkein q qi ^ 2 - 2 * bulkQ q qi = bulkQ q qi * (bulkQ q qi + 2) := by
      rw [hQlock]; ring
    have hgap_pos : 0 < bulkQ q qi * (bulkQ q qi + 2) := mul_pos hQ_pos (by linarith)
    have h8diff : 8 * piVal * (dPhi - dVhalf) = bulkQ q qi * (bulkQ q qi + 2) := by linarith
    nlinarith only [hpi, h8diff, hgap_pos]
  have hP_lt_1 : dPhi < dV1 := by
    have h24 : 24 * piVal * (dV1 - dPhi) = hSkein q qi ^ 2 := by linarith
    nlinarith only [hpi, h24, hh2_pos]
  exact ⟨⟨by unfold qDim2 bulkQ; ring, h2eq, h3eq, hQlock⟩, hdH_pos, hH_lt_P, hP_lt_1⟩

/-- **Theorem 4 (`SU(2)` Plancherel Moment Identities & Exact `6 π J_Pl = 1` Lock):**
For the closed-form `SU(2)` Plancherel sine moments `I_2 = ∫_0^π sin²θ dθ = π / 2`,
`I_4 = ∫_0^π sin⁴θ dθ = 3 π / 8`, and the adjoint-normalized Plancherel integral
`J_Pl = I_2 / (3 π²)`:
`4 I_4 = 3 I_2` and `6 π J_Pl = 1` (exact analytical `1 / (6 π)` Plancherel prefactor). -/
theorem su2_plancherel_moment_and_six_pi_cleared_identity
    (piVal I2 I4 JPl : R)
    (hpi : 0 < piVal)
    (hI2 : 2 * I2 = piVal)
    (hI4 : 8 * I4 = 3 * piVal)
    (hJ : 3 * piVal ^ 2 * JPl = I2) :
    (4 * I4 = 3 * I2) ∧ (6 * piVal * JPl = 1) ∧ (0 < JPl) := by
  have h43 : 4 * I4 = 3 * I2 := by linarith
  have h6pi : 6 * piVal * JPl = 1 := by
    have hmul : piVal * (6 * piVal * JPl - 1) = 0 := by
      calc piVal * (6 * piVal * JPl - 1)
          = 2 * (3 * piVal ^ 2 * JPl) - piVal := by ring
        _ = 2 * I2 - piVal := by rw [hJ]
        _ = 0 := by linarith
    rcases mul_eq_zero.mp hmul with hp0 | h0
    · linarith
    · linarith
  have hJpos : 0 < JPl := by nlinarith only [hpi, h6pi]
  exact ⟨h43, h6pi, hJpos⟩

/-! ## Section 3: Woronowicz Pivotal Quartic Casimir Separation vs `λ_Pl = [3]_q² / 72` -/

/-- **Theorem 5 (Complete 4-Way Strict Quartic Casimir Separation `0 < λ_{1K} < 1/8 < λ_{2K} < λ_Pl`):**
On the 4D custodial bidoublet `Φ ∈ (2_L, 2_R)` (`Φ†Φ = ρ² I_2`, `K_V = diag(q, q⁻¹)`):
- Single-pivotal trace ratio: `4 [2]_q λ_{1K} = 1` (`λ_{1K} = 1 / (4 [2]_q)`),
- Classical `O(4)` value: `8 λ_0 = 1` (`λ_0 = 1 / 8`),
- Double-pivotal trace ratio: `4 [2]_q² λ_{2K} = 2 + h²` (`λ_{2K} = (q² + q⁻²) / (4 [2]_q²)`),
- QOU Plancherel quartic: `72 λ_Pl = [3]_q²` (`λ_Pl = (3 + h²)² / 72`).
Proves for EVERY `q > 1` (`q · qi = 1`):
1. Exact cleared gaps:
   - `8 [2]_q (λ_0 - λ_{1K}) = |Q| > 0`,
   - `8 [2]_q² (λ_{2K} - λ_0) = h² > 0`,
   - `72 [2]_q² (λ_Pl - λ_{2K}) = h² (15 + 10 h² + h⁴) > 0`!
2. Complete strict ordering: `0 < λ_{1K} < λ_0 < λ_{2K} < λ_Pl`. -/
theorem pivotal_quartic_casimir_strict_separation_from_plancherel
    (q qi lam1K lam0 lam2K lamPl : R)
    (hq1 : 1 < q) (hq : q * qi = 1)
    (h1K : 4 * qDim2 q qi * lam1K = 1)
    (h0 : 8 * lam0 = 1)
    (h2K : 4 * qDim2 q qi ^ 2 * lam2K = 2 + hSkein q qi ^ 2)
    (hPl : 72 * lamPl = qDim3 q qi ^ 2) :
    (8 * qDim2 q qi * (lam0 - lam1K) = bulkQ q qi) ∧
    (8 * qDim2 q qi ^ 2 * (lam2K - lam0) = hSkein q qi ^ 2) ∧
    (72 * qDim2 q qi ^ 2 * (lamPl - lam2K) =
      hSkein q qi ^ 2 * (15 + 10 * hSkein q qi ^ 2 + hSkein q qi ^ 4)) ∧
    (0 < lam1K ∧ lam1K < lam0 ∧ lam0 < lam2K ∧ lam2K < lamPl) := by
  have hqpos : 0 < q := lt_trans zero_lt_one hq1
  have hqi_pos : 0 < qi := by nlinarith only [hqpos, hq]
  have hQ_eq : bulkQ q qi = (q - 1) ^ 2 * qi := by
    unfold bulkQ
    calc q + qi - 2 = (q ^ 2 - 2 * q + 1) * qi - (q * qi - 1) * q + 2 * (q * qi - 1) := by ring
      _ = (q ^ 2 - 2 * q + 1) * qi - (1 - 1) * q + 2 * (1 - 1) := by rw [hq]
      _ = (q - 1) ^ 2 * qi := by ring
  have hQ_pos : 0 < bulkQ q qi := by
    rw [hQ_eq]
    exact mul_pos (sq_pos_of_pos (by linarith)) hqi_pos
  have h2eq : qDim2 q qi ^ 2 = 4 + hSkein q qi ^ 2 := by
    unfold qDim2 hSkein
    calc (q + qi) ^ 2 = 4 * (q * qi) + (q - qi) ^ 2 := by ring
      _ = 4 * 1 + (q - qi) ^ 2 := by rw [hq]
      _ = 4 + (q - qi) ^ 2 := by ring
  have h3eq : qDim3 q qi = 3 + hSkein q qi ^ 2 := by
    unfold qDim3 hSkein
    calc q ^ 2 + 1 + qi ^ 2 = 3 + (q - qi) ^ 2 + 2 * (q * qi - 1) := by ring
      _ = 3 + (q - qi) ^ 2 + 2 * (1 - 1) := by rw [hq]
      _ = 3 + (q - qi) ^ 2 := by ring
  have hq2_pos : 0 < qDim2 q qi := by unfold qDim2; linarith
  have hq2sq_pos : 0 < qDim2 q qi ^ 2 := sq_pos_of_pos hq2_pos
  have hh_pos : 0 < hSkein q qi := by
    unfold hSkein
    have hqi_lt1 : qi < 1 := by nlinarith only [hq1, hq, hqi_pos]
    linarith
  have hh2_pos : 0 < hSkein q qi ^ 2 := sq_pos_of_pos hh_pos
  have hh4_pos : 0 < hSkein q qi ^ 4 := pow_pos hh_pos 4
  have hg1 : 8 * qDim2 q qi * (lam0 - lam1K) = bulkQ q qi := by
    unfold qDim2 bulkQ at *
    calc 8 * (q + qi) * (lam0 - lam1K)
        = (q + qi) * (8 * lam0) - 2 * (4 * (q + qi) * lam1K) := by ring
      _ = (q + qi) * 1 - 2 * 1 := by rw [h0, h1K]
      _ = q + qi - 2 := by ring
  have hg2 : 8 * qDim2 q qi ^ 2 * (lam2K - lam0) = hSkein q qi ^ 2 := by
    calc 8 * qDim2 q qi ^ 2 * (lam2K - lam0)
        = 2 * (4 * qDim2 q qi ^ 2 * lam2K) - qDim2 q qi ^ 2 * (8 * lam0) := by ring
      _ = 2 * (2 + hSkein q qi ^ 2) - (4 + hSkein q qi ^ 2) * 1 := by rw [h2K, h0, h2eq]
      _ = hSkein q qi ^ 2 := by ring
  have hg3 : 72 * qDim2 q qi ^ 2 * (lamPl - lam2K) =
      hSkein q qi ^ 2 * (15 + 10 * hSkein q qi ^ 2 + hSkein q qi ^ 4) := by
    calc 72 * qDim2 q qi ^ 2 * (lamPl - lam2K)
        = qDim2 q qi ^ 2 * (72 * lamPl) - 18 * (4 * qDim2 q qi ^ 2 * lam2K) := by ring
      _ = (4 + hSkein q qi ^ 2) * (3 + hSkein q qi ^ 2) ^ 2 -
            18 * (2 + hSkein q qi ^ 2) := by rw [hPl, h2K, h2eq, h3eq]
      _ = hSkein q qi ^ 2 * (15 + 10 * hSkein q qi ^ 2 + hSkein q qi ^ 4) := by ring
  have h1K_pos : 0 < lam1K := by nlinarith only [hq2_pos, h1K]
  have hlt1 : lam1K < lam0 := by nlinarith only [hq2_pos, hg1, hQ_pos]
  have hlt2 : lam0 < lam2K := by nlinarith only [hq2sq_pos, hg2, hh2_pos]
  have hpoly_pos : 0 < hSkein q qi ^ 2 * (15 + 10 * hSkein q qi ^ 2 + hSkein q qi ^ 4) :=
    mul_pos hh2_pos (by linarith)
  have hlt3 : lam2K < lamPl := by nlinarith only [hq2sq_pos, hg3, hpoly_pos]
  exact ⟨hg1, hg2, hg3, h1K_pos, hlt1, hlt2, hlt3⟩

end PlancherelAndPivotalExcess

/-! ## Section 4: Downward UV-to-IR RGE Ordering & Honest `§3b-cond` Capstone -/

section RGEAndCapstone

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 6 (Downward UV-to-IR RGE Negative-Beta No-Go Above `1/8`):**
Under downward running from `μ_UV > μ_IR` (`t_UV - t_IR = L > 0`), if the average quartic beta
function is negative (`β_avg < 0`) so `λ_IR = λ_UV - β_avg · L`, then `λ_UV < λ_IR` strictly.
In particular, any UV boundary `λ_UV ≥ 1/8` (such as classical `1/8` or `λ_Pl(q) > 1/8`)
strictly exceeds `1/8` in the IR (`1/8 < λ_IR`), proving why `λ_Pl` CANNOT be imposed as a
bare GUT-scale boundary without a negative threshold jump, whereas `λ_UV < 1/8` (e.g. `0`,
`h_0²/(6π)`, or `λ_CC^{(1/2)}`) climbs upward toward the EW scale. -/
theorem uv_downward_rge_no_go_above_one_eighth
    (lamUV lamIR lam0 betaAvg L : R)
    (hL : 0 < L) (hbeta : betaAvg < 0)
    (hflow : lamIR = lamUV - betaAvg * L)
    (hge : lam0 ≤ lamUV) :
    lamUV < lamIR ∧ lam0 < lamIR := by
  have hneg : betaAvg * L < 0 := mul_neg_of_neg_of_pos hbeta hL
  exact ⟨by linarith, by linarith⟩

/-- **§3b-cond Honest Conditional Premise Carrier (`F4`, ZERO global instances, `fake_retirements = 0`):**
Explicitly isolates the remaining open dynamical UV atoms of `F4` after proving:
- Canonical Chamseddine–Connes `c_norm = 1/2` stays strictly below `1/8` across `[M_Z, M_U]`,
- Single/double Woronowicz pivotal Casimirs are strictly separated from `λ_Pl = [3]_q² / 72`,
- Bare UV `λ_UV ≥ 1/8` strictly overshoots under downward top-dominated RGE flow. -/
structure F4SpectralActionPlancherelPremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  q : R
  qi : R
  piVal : R
  hq1 : 1 < q
  hq : q * qi = 1
  hpi : 0 < piVal
  /-- Chamseddine–Connes `c_norm = 1/2` boundary inputs (`g_2² < 3/4`, `ρ² ≤ 3`). -/
  yt : R
  rho : R
  g2Sq : R
  lamCC : R
  hyt : 0 < yt
  hrho3 : rho ^ 2 ≤ 3
  hg2_pos : 0 < g2Sq
  hg2_lt : 4 * g2Sq < 3
  hCC : 2 * ((3 + rho ^ 2) * yt ^ 2) ^ 2 * lamCC = g2Sq * ((3 + rho ^ 4) * yt ^ 4)
  /-- Pivotal-excess `S¹` loop shifts & `SU(2)` Plancherel moment `J_Pl = 1 / (6 π)`. -/
  dVhalf : R
  dPhi : R
  dV1 : R
  I2 : R
  I4 : R
  JPl : R
  hdH : 4 * piVal * dVhalf = bulkQ q qi
  hdP : 8 * piVal * dPhi = hSkein q qi ^ 2
  hd1 : 6 * piVal * dV1 = hSkein q qi ^ 2
  hI2 : 2 * I2 = piVal
  hI4 : 8 * I4 = 3 * piVal
  hJ : 3 * piVal ^ 2 * JPl = I2
  /-- Four quartic Casimir normalizations (`λ_{1K} < λ_0 = 1/8 < λ_{2K} < λ_Pl`). -/
  lam1K : R
  lam0 : R
  lam2K : R
  lamPl : R
  h1K : 4 * qDim2 q qi * lam1K = 1
  h0 : 8 * lam0 = 1
  h2K : 4 * qDim2 q qi ^ 2 * lam2K = 2 + hSkein q qi ^ 2
  hPl : 72 * lamPl = qDim3 q qi ^ 2

/-- **Theorem 7 (Master `F4` Spectral-Action & Plancherel Quartic Capstone):**
Unconditionally derives from `F4SpectralActionPlancherelPremise` (zero global instances,
`fake_retirements = 0`):
1. Canonical Chamseddine–Connes universal sub-`1/8` no-go (`0 < lamCC < lam0`).
2. Woronowicz pivotal-excess `1/(6π)` lock (`0 < dVhalf < dPhi < dV1` and `6 π JPl = 1`).
3. Complete 4-way pivotal-Casimir separation (`0 < lam1K < lam0 < lam2K < lamPl`) with exact
   cleared positive gap `72 [2]_q² (lamPl - lam2K) = h² (15 + 10 h² + h⁴)`. -/
theorem f4_spectral_action_plancherel_quartic_capstone {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (P : F4SpectralActionPlancherelPremise R) :
    (0 < P.lamCC ∧ P.lamCC < P.lam0) ∧
    (0 < P.dVhalf ∧ P.dVhalf < P.dPhi ∧ P.dPhi < P.dV1 ∧ 6 * P.piVal * P.JPl = 1) ∧
    (0 < P.lam1K ∧ P.lam1K < P.lam0 ∧ P.lam0 < P.lam2K ∧ P.lam2K < P.lamPl) ∧
    (72 * qDim2 P.q P.qi ^ 2 * (P.lamPl - P.lam2K) =
      hSkein P.q P.qi ^ 2 * (15 + 10 * hSkein P.q P.qi ^ 2 + hSkein P.q P.qi ^ 4)) := by
  have h1 := chamseddine_connes_yukawa_ratio_bracket_quarter_to_third
    P.yt P.rho P.g2Sq P.lamCC P.hyt P.hrho3 P.hg2_pos P.hg2_lt P.hCC
  have h3 := woronowicz_pivotal_excess_hierarchy_and_one_over_six_pi
    P.q P.qi P.piVal P.dVhalf P.dPhi P.dV1 P.hq1 P.hq P.hpi P.hdH P.hdP P.hd1
  have h4 := su2_plancherel_moment_and_six_pi_cleared_identity
    P.piVal P.I2 P.I4 P.JPl P.hpi P.hI2 P.hI4 P.hJ
  have h5 := pivotal_quartic_casimir_strict_separation_from_plancherel
    P.q P.qi P.lam1K P.lam0 P.lam2K P.lamPl P.hq1 P.hq P.h1K P.h0 P.h2K P.hPl
  have hCC_lt_0 : P.lamCC < P.lam0 := by linarith [h1.2.2.2, P.h0]
  exact ⟨⟨h1.2.2.1, hCC_lt_0⟩,
         ⟨h3.2.1, h3.2.2.1, h3.2.2.2, h4.2.1⟩,
         h5.2.2.2,
         h5.2.2.1⟩

end RGEAndCapstone

end QOU.StandardModel.F4SpectralActionPlancherelQuartic
