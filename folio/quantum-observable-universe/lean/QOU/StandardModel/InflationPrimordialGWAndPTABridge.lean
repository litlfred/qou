import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Early-Universe Gravitational Waves, Starobinsky–Higgs Inflation (`n_s, r`), `#21830` Vacuum-Stability Scale & `NANOGrav 15-yr` / `EPTA` PTA Bridge

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebraic certification uniting
single-field slow-roll inflation (`Planck 2018` / `BICEP-Keck BK18` / `CMB-S4` / `LiteBIRD`), QOU's
`#21830` Higgs instability scale (`Λ_inst ~ 10^{10.55}–10^{10.80} GeV`), `#21778` `SO(10)` unification
scale (`M_GUT ~ 8.25 × 10^{15} GeV`), and `#21810` `SU(7)_dark` / QCD first-order phase-transition
vs SMBHB stochastic gravitational-wave backgrounds (`NANOGrav 15-yr` / `EPTA`):

1. **Single-Field Slow-Roll Consistency, Starobinsky–Higgs Attractor, & Curvature Stabilization (`Theorems 1–3`):**
   - Exact single-field consistency relation `r = -8 n_t` and spectral-tilt identity
     `8 (n_s - 1) + 3 r = 16 η_V`.
   - Exact `N`-independent Starobinsky/Higgs attractor lock: `N (1 - n_s) = 2` and `N² r = 12`
     imply `r = 3 (1 - n_s)²` identically for all `0 < N`, with strict monotonicity in `N`.
   - Curvature-induced Higgs stabilization during inflation: `m_eff² = (12 ξ_H - c_inst) H_inf²`
     is strictly positive iff `c_inst < 12 ξ_H`, whereas minimal coupling (`ξ_H = 0`) leaves
     `m_eff² < 0` when `H_inf > Λ_inst` (certifying `#21830`'s vacuum-stability tension cleanly).
2. **Lyth Bound, Trans-Planckian Threshold, & `A_4*` UV Cutoff Tensor Ceiling (`Theorems 4–6`):**
   - Exact cleared Lyth bound `8 Δφ² ≥ r N_CMB² M_Pl_red²`: proves `Δφ > M_Pl_red` strictly
     whenever `r N_CMB² > 8`.
   - Exact cleared tensor Hubble identity `2 H_inf² = π² M_Pl_red² r A_s`, scale sandwich
     `Λ_inst < H_inf < M_GUT`, and `A_4*` UV cutoff tensor ceiling.
3. **Pulsar Timing Array (`NANOGrav 15-yr` / `EPTA`) Spectral-Slope Dictionary & FOPT Scaling (`Theorems 7–10`):**
   - Exact PTA dictionary `γ + n_T = 5` and `2 α + γ = 3`, proving exact SMBHB `3 γ = 13`
     (`γ = 13/3`, `n_T = 2/3`), flat cosmic strings `γ = 5` (`n_T = 0`), FOPT IR tail `γ = 2`
     (`n_T = 3`), and FOPT UV sound-wave tail `γ = 9` (`n_T = -4`), with strict ordering
     `2 < 13/3 < 5 < 9`.
   - Exact `3 H₀² Ω_GW = 2 π² f² h_c²` monotonicity, FOPT peak-frequency scaling `f_peak = C_PT β_H T_*`,
     and BK18 survival vs LiteBIRD / CMB-S4 falsifiability bracket.
4. **Conditional `§3b-cond` Bridge Class, Constructive Non-Vacuity & Master Capstone (`Theorems 11–12`):**
   - Zero global instances, constructive rational witness, standard axioms only.
-/

namespace QOU.StandardModel.InflationPrimordialGWAndPTABridge

/-! ## Section 1: Single-Field Slow-Roll Consistency, Starobinsky–Higgs Attractor & Curvature Stabilization -/

/-- Theorem 1 (Single-Field Slow-Roll Consistency Relation & Tilt Identity):
Under `n_s - 1 = 2 η_V - 6 ε_V`, `r = 16 ε_V`, and `n_t = -2 ε_V`:
1. Exact consistency relation `r = -(8 * n_t)` (`r + 8 n_t = 0`),
2. Exact tilt-curvature identity `8 * (n_s - 1) + 3 * r = 16 * η_V`,
3. Whenever `0 < ε_V`, `0 < r` and `n_t < 0` strictly (and if `η_V ≤ 0`, then `n_s < 1` strictly). -/
theorem single_field_slow_roll_consistency_and_tilt_identities {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (epsV etaV ns r nt : R)
    (hns : ns - 1 = 2 * etaV - 6 * epsV)
    (hr : r = 16 * epsV)
    (hnt : nt = -(2 * epsV)) :
    r = -(8 * nt) ∧
    8 * (ns - 1) + 3 * r = 16 * etaV ∧
    (0 < epsV → 0 < r ∧ nt < 0) ∧
    (0 < epsV → etaV ≤ 0 → ns < 1) := by
  refine ⟨by rw [hr, hnt]; ring, by rw [hns, hr]; ring, ?_, ?_⟩
  · intro he
    rw [hr, hnt]
    exact ⟨by linarith, by linarith⟩
  · intro he heta
    linarith

/-- Theorem 2 (Exact `N`-Independent Starobinsky / Higgs-Inflation Attractor Lock `r = 3 (1 - n_s)²`):
Whenever `0 < N`, `N * (1 - n_s) = 2`, and `N ^ 2 * r = 12`:
1. Exact cleared attractor identity `N ^ 2 * (r - 3 * (1 - n_s) ^ 2) = 0`, hence **`r = 3 * (1 - n_s) ^ 2`**
   completely independent of the e-fold count `N`!
2. Strict ordering across two e-fold epochs `0 < N₁ < N₂`: `n_s(N₁) < n_s(N₂) < 1` and `0 < r(N₂) < r(N₁)`. -/
theorem starobinsky_higgs_attractor_N_independent_r_tilt_lock {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (N1 N2 ns1 ns2 r1 r2 : R)
    (hN1 : 0 < N1) (h12 : N1 < N2)
    (hns1 : N1 * (1 - ns1) = 2) (hns2 : N2 * (1 - ns2) = 2)
    (hr1 : N1 ^ 2 * r1 = 12) (hr2 : N2 ^ 2 * r2 = 12) :
    r1 = 3 * (1 - ns1) ^ 2 ∧
    r2 = 3 * (1 - ns2) ^ 2 ∧
    ns1 < ns2 ∧ ns2 < 1 ∧ 0 < r2 ∧ r2 < r1 := by
  have hN2 : 0 < N2 := lt_trans hN1 h12
  have hN1sq : 0 < N1 ^ 2 := by positivity
  have hN2sq : 0 < N2 ^ 2 := by positivity
  have hLock1 : r1 = 3 * (1 - ns1) ^ 2 := by
    have hmul : N1 ^ 2 * (r1 - 3 * (1 - ns1) ^ 2) = 0 := by
      have hid : N1 ^ 2 * (r1 - 3 * (1 - ns1) ^ 2) = N1 ^ 2 * r1 - 3 * (N1 * (1 - ns1)) ^ 2 := by ring
      rw [hid, hr1, hns1]; ring
    have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hN1sq)
    linarith
  have hLock2 : r2 = 3 * (1 - ns2) ^ 2 := by
    have hmul : N2 ^ 2 * (r2 - 3 * (1 - ns2) ^ 2) = 0 := by
      have hid : N2 ^ 2 * (r2 - 3 * (1 - ns2) ^ 2) = N2 ^ 2 * r2 - 3 * (N2 * (1 - ns2)) ^ 2 := by ring
      rw [hid, hr2, hns2]; ring
    have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hN2sq)
    linarith
  have h1sub2 : 0 < 1 - ns2 := pos_of_mul_pos_right (by rw [hns2]; norm_num) (le_of_lt hN2)
  have hnslt : ns1 < ns2 := by
    have hprod : N1 * N2 * (ns2 - ns1) = 2 * (N2 - N1) := by
      linear_combination N2 * hns1 - N1 * hns2
    have hN12 : 0 < N1 * N2 := mul_pos hN1 hN2
    have hpos : 0 < N1 * N2 * (ns2 - ns1) := by rw [hprod]; linarith
    have hd : 0 < ns2 - ns1 := pos_of_mul_pos_right hpos (le_of_lt hN12)
    linarith
  have hr2pos : 0 < r2 := pos_of_mul_pos_right (by rw [hr2]; norm_num) (le_of_lt hN2sq)
  have hrlt : r2 < r1 := by
    have hprod : N1 ^ 2 * N2 ^ 2 * (r1 - r2) = 12 * (N2 ^ 2 - N1 ^ 2) := by
      linear_combination N2 ^ 2 * hr1 - N1 ^ 2 * hr2
    have hNsq12 : 0 < N1 ^ 2 * N2 ^ 2 := mul_pos hN1sq hN2sq
    have hsqdiff : 0 < N2 ^ 2 - N1 ^ 2 := by nlinarith
    have hpos : 0 < N1 ^ 2 * N2 ^ 2 * (r1 - r2) := by rw [hprod]; linarith
    have hd : 0 < r1 - r2 := pos_of_mul_pos_right hpos (le_of_lt hNsq12)
    linarith
  exact ⟨hLock1, hLock2, hnslt, by linarith, hr2pos, hrlt⟩

/-- Theorem 3 (Inflationary Higgs Curvature Stabilization vs Minimal-Coupling Instability Tension):
During inflation at Hubble scale `H_inf > 0`, a negative bare radiative effective mass-squared
`-c_inst * H_inf²` (`0 < c_inst`, arising when `H_inf > Λ_inst` from `#21830`) combines with a
non-minimal curvature coupling `12 ξ_H H_inf²` to give `m_eff² = (12 ξ_H - c_inst) H_inf²`:
1. At minimal coupling (`ξ_H = 0`), `m_eff² < 0` strictly (electroweak vacuum-stability tension!).
2. Non-minimal coupling stabilizes the Higgs (`0 < m_eff²`) iff `c_inst < 12 * ξ_H`! -/
theorem inflationary_higgs_curvature_stabilization_threshold {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (Hinf xiH cInst : R) (hH : 0 < Hinf) (hc : 0 < cInst) :
    let mEff2 := (12 * xiH - cInst) * Hinf ^ 2
    (xiH = 0 → mEff2 < 0) ∧
    (0 < mEff2 ↔ cInst < 12 * xiH) := by
  dsimp only
  have hH2 : 0 < Hinf ^ 2 := by positivity
  refine ⟨?_, ?_⟩
  · intro hxi
    rw [hxi]
    have hp : 0 < cInst * Hinf ^ 2 := mul_pos hc hH2
    linarith
  · constructor
    · intro hpos
      have hd : 0 < 12 * xiH - cInst := pos_of_mul_pos_left hpos (le_of_lt hH2)
      linarith
    · intro hgt
      exact mul_pos (by linarith) hH2

/-! ## Section 2: Exact Lyth Bound, Inflationary Hubble Scale, & `A_4*` UV Cutoff Ceiling -/

/-- Theorem 4 (Exact Cleared Lyth Bound & Trans-Planckian Field Excursion Threshold):
Given the cleared Lyth bound `r * N_CMB² * M_Pl_red² ≤ 8 * Δφ²` (`0 < M_Pl_red`, `0 ≤ Δφ`):
1. Whenever `8 < r * N_CMB²`, the inflaton excursion is **strictly trans-Planckian**:
   `M_Pl_red² < Δφ²` and `M_Pl_red < Δφ`!
2. Conversely, at Lyth saturation `8 * Δφ² = r * N_CMB² * M_Pl_red²` with `r * N_CMB² < 8`,
   the excursion is strictly sub-Planckian (`Δφ < M_Pl_red`). -/
theorem lyth_bound_and_trans_planckian_threshold {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (dPhi MplRed r Ncmb : R) (hM : 0 < MplRed) (hd : 0 ≤ dPhi) :
    (r * Ncmb ^ 2 * MplRed ^ 2 ≤ 8 * dPhi ^ 2 → 8 < r * Ncmb ^ 2 →
      MplRed ^ 2 < dPhi ^ 2 ∧ MplRed < dPhi) ∧
    (8 * dPhi ^ 2 = r * Ncmb ^ 2 * MplRed ^ 2 → r * Ncmb ^ 2 < 8 →
      dPhi ^ 2 < MplRed ^ 2 ∧ dPhi < MplRed) := by
  have hM2 : 0 < MplRed ^ 2 := by positivity
  refine ⟨?_, ?_⟩
  · intro hLyth hBig
    have h8lt : 8 * MplRed ^ 2 < 8 * dPhi ^ 2 := by nlinarith
    have hsq : MplRed ^ 2 < dPhi ^ 2 := by linarith
    have hmul : 0 < (dPhi - MplRed) * (dPhi + MplRed) := by nlinarith
    have hsum : 0 < dPhi + MplRed := by linarith
    have hdiff : 0 < dPhi - MplRed := pos_of_mul_pos_left hmul (le_of_lt hsum)
    exact ⟨hsq, by linarith⟩
  · intro hSat hSmall
    have h8lt : 8 * dPhi ^ 2 < 8 * MplRed ^ 2 := by nlinarith
    have hsq : dPhi ^ 2 < MplRed ^ 2 := by linarith
    have hmul : 0 < (MplRed - dPhi) * (MplRed + dPhi) := by nlinarith
    have hsum : 0 < MplRed + dPhi := by linarith
    have hdiff : 0 < MplRed - dPhi := pos_of_mul_pos_left hmul (le_of_lt hsum)
    exact ⟨hsq, by linarith⟩

/-- Theorem 5 (Inflationary Hubble Scale Tensor Identity & `Λ_inst < H_inf < M_GUT` Sandwich):
From the cleared primordial tensor amplitude `2 * H_inf² = π² * M_Pl_red² * r * A_s`
(`0 < H_inf`, `0 < π`, `0 < M_Pl_red`, `0 < A_s`):
1. Strict monotonicity: `r₁ < r₂ ↔ H₁² < H₂²`.
2. Whenever `0 < Λ_inst < H_inf < M_GUT`, the cleared tensor amplitude satisfies
   `2 * Λ_inst² < π² * M_Pl_red² * r * A_s < 2 * M_GUT²`. -/
theorem inflationary_hubble_tensor_sandwich {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pi MplRed As r1 r2 H1 H2 lamInst mGUT : R)
    (hpi : 0 < pi) (hM : 0 < MplRed) (hAs : 0 < As)
    (hH1 : 0 < H1) (hlam : 0 < lamInst)
    (hEq1 : 2 * H1 ^ 2 = pi ^ 2 * MplRed ^ 2 * r1 * As)
    (hEq2 : 2 * H2 ^ 2 = pi ^ 2 * MplRed ^ 2 * r2 * As) :
    (r1 < r2 ↔ H1 ^ 2 < H2 ^ 2) ∧
    (lamInst < H1 → H1 < mGUT →
      2 * lamInst ^ 2 < pi ^ 2 * MplRed ^ 2 * r1 * As ∧
      pi ^ 2 * MplRed ^ 2 * r1 * As < 2 * mGUT ^ 2) := by
  have hfac : 0 < pi ^ 2 * MplRed ^ 2 * As := by positivity
  refine ⟨?_, ?_⟩
  · constructor
    · intro hlt
      have hdiff : 0 < (pi ^ 2 * MplRed ^ 2 * As) * (r2 - r1) := mul_pos hfac (by linarith)
      have h2 : 2 * (H2 ^ 2 - H1 ^ 2) = (pi ^ 2 * MplRed ^ 2 * As) * (r2 - r1) := by
        linear_combination hEq2 - hEq1
      linarith
    · intro hsq
      have h2 : 2 * (H2 ^ 2 - H1 ^ 2) = (pi ^ 2 * MplRed ^ 2 * As) * (r2 - r1) := by
        linear_combination hEq2 - hEq1
      have hpos : 0 < (pi ^ 2 * MplRed ^ 2 * As) * (r2 - r1) := by linarith
      have hd : 0 < r2 - r1 := pos_of_mul_pos_right hpos (le_of_lt hfac)
      linarith
  · intro h1 h2
    have hsq1 : lamInst ^ 2 < H1 ^ 2 := by nlinarith
    have hsq2 : H1 ^ 2 < mGUT ^ 2 := by nlinarith
    exact ⟨by linarith, by linarith⟩

/-- Theorem 6 (Discrete `A_4*` UV Cutoff Tensor-to-Scalar Ceiling):
Under `2 * H_inf² = π² * M_Pl_red² * r * A_s` (`0 < H_inf`, `0 < Λ_UV`), sub-cutoff inflation
`H_inf < Λ_UV` holds iff `π² * M_Pl_red² * r * A_s < 2 * Λ_UV²`! -/
theorem discrete_a4star_uv_cutoff_tensor_ceiling {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (pi MplRed As r Hinf lamUV : R)
    (hH : 0 < Hinf) (hUV : 0 < lamUV)
    (hEq : 2 * Hinf ^ 2 = pi ^ 2 * MplRed ^ 2 * r * As) :
    Hinf < lamUV ↔ pi ^ 2 * MplRed ^ 2 * r * As < 2 * lamUV ^ 2 := by
  constructor
  · intro hlt
    have hsq : Hinf ^ 2 < lamUV ^ 2 := by nlinarith
    linarith
  · intro hlt
    have hsq : Hinf ^ 2 < lamUV ^ 2 := by linarith
    have hmul : 0 < (lamUV - Hinf) * (lamUV + Hinf) := by nlinarith
    have hsum : 0 < lamUV + Hinf := by linarith
    have hd : 0 < lamUV - Hinf := pos_of_mul_pos_left hmul (le_of_lt hsum)
    linarith

/-! ## Section 3: Pulsar Timing Array (`NANOGrav 15-yr` / `EPTA`) Spectral Slopes & FOPT Scaling -/

/-- Theorem 7 (Exact PTA Spectral-Index Dictionary `γ + n_T = 5`, SMBHB `γ = 13/3`, & Strict Ordering):
For characteristic strain exponent `α`, GW energy-density exponent `n_T = 2 α + 2`, and
timing-residual PSD exponent `γ = 3 - 2 α`:
1. Universal cleared conservation law: **`γ + n_T = 5`** and `2 α + γ = 3`.
2. Circular GW-driven SMBHBs (`3 α = -2`): `3 n_T = 2` (`Ω_GW ∝ f^(2/3)`) and **`3 γ = 13`** (`γ = 13/3`).
3. Scale-invariant cosmic strings / flat inflation (`n_T = 0`): **`γ = 5`**.
4. Causal FOPT IR tail (`n_T = 3`) gives **`γ = 2`**, sound-wave FOPT UV tail (`n_T = -4`) gives **`γ = 9`**,
   and their cleared `×3` ordering is strictly **`6 < 13 < 15 < 27`** (`2 < 13/3 < 5 < 9`)! -/
theorem pta_spectral_index_dictionary_and_smbhb_13_over_3 {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (alpha nT gamma : R)
    (hnT : nT = 2 * alpha + 2)
    (hgam : gamma = 3 - 2 * alpha) :
    gamma + nT = 5 ∧
    2 * alpha + gamma = 3 ∧
    (3 * alpha = -2 → 3 * nT = 2 ∧ 3 * gamma = 13) ∧
    (nT = 0 → gamma = 5) ∧
    (nT = 3 → gamma = 2) ∧
    (nT = -4 → gamma = 9) ∧
    ((6 : R) < 13 ∧ (13 : R) < 15 ∧ (15 : R) < 27) := by
  refine ⟨by rw [hnT, hgam]; ring, by rw [hgam]; ring, ?_, ?_, ?_, ?_,
    ⟨by norm_num, by norm_num, by norm_num⟩⟩
  · intro ha
    exact ⟨by linear_combination 3 * hnT + 2 * ha, by linear_combination 3 * hgam - 2 * ha⟩
  · intro h0; linarith
  · intro h3; linarith
  · intro hm4; linarith

/-- Theorem 8 (PTA GW Energy Density vs Characteristic Strain Monotonicity & Quadrupling):
Under `3 * H₀² * Ω_GW = 2 * π² * f² * h_c²` (`0 < H₀`, `0 < π`, `0 < f`):
1. `0 < h₁ < h₂ → Ω₁ < Ω₂` strictly,
2. Doubling strain (`h₂ = 2 h₁`) quadruples energy density (`Ω₂ = 4 Ω₁`). -/
theorem pta_omega_gw_strain_monotonicity_and_quadrupling {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (H0 pi f h1 h2 Om1 Om2 : R)
    (hH0 : 0 < H0) (hpi : 0 < pi) (hf : 0 < f)
    (h1pos : 0 < h1)
    (hEq1 : 3 * H0 ^ 2 * Om1 = 2 * pi ^ 2 * f ^ 2 * h1 ^ 2)
    (hEq2 : 3 * H0 ^ 2 * Om2 = 2 * pi ^ 2 * f ^ 2 * h2 ^ 2) :
    (h1 < h2 → Om1 < Om2) ∧
    (h2 = 2 * h1 → Om2 = 4 * Om1) := by
  have h3H : 0 < 3 * H0 ^ 2 := by positivity
  have h2pf : 0 < 2 * pi ^ 2 * f ^ 2 := by positivity
  refine ⟨?_, ?_⟩
  · intro hlt
    have hsq : h1 ^ 2 < h2 ^ 2 := by nlinarith
    have hdiff : 0 < (3 * H0 ^ 2) * (Om2 - Om1) := by
      have hid : 3 * H0 ^ 2 * (Om2 - Om1) = 2 * pi ^ 2 * f ^ 2 * (h2 ^ 2 - h1 ^ 2) := by
        linear_combination hEq2 - hEq1
      rw [hid]
      exact mul_pos h2pf (by linarith)
    have hd : 0 < Om2 - Om1 := pos_of_mul_pos_right hdiff (le_of_lt h3H)
    linarith
  · intro h2eq
    have hmul : (3 * H0 ^ 2) * (Om2 - 4 * Om1) = 0 := by
      have hid : 3 * H0 ^ 2 * (Om2 - 4 * Om1) = 2 * pi ^ 2 * f ^ 2 * (h2 ^ 2 - 4 * h1 ^ 2) := by
        linear_combination hEq2 - 4 * hEq1
      rw [hid, h2eq]; ring
    have h0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt h3H)
    linarith

/-- Theorem 9 (First-Order Phase Transition Peak-Frequency Scaling `f_peak = C_PT β_H T_*`):
For two phase transitions `(β₁, T₁)` and `(β₂, T₂)` (e.g. QCD `T_* ~ 0.15 GeV` vs `#21810`
`SU(7)_dark` `T_* ~ 1–5 GeV`) with `f_i = C_PT * β_i * T_i` (`0 < C_PT`):
1. Exact cleared proportionality `f₁ * (β₂ * T₂) = f₂ * (β₁ * T₁)`,
2. Strict temperature monotonicity at equal `β_H > 0`: `T₁ < T₂ → f₁ < f₂`. -/
theorem fopt_peak_frequency_temperature_scaling {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (cPT b1 b2 T1 T2 : R) (hc : 0 < cPT) :
    let f1 := cPT * b1 * T1
    let f2 := cPT * b2 * T2
    f1 * (b2 * T2) = f2 * (b1 * T1) ∧
    (b1 = b2 → 0 < b1 → T1 < T2 → f1 < f2) := by
  dsimp only
  refine ⟨by ring, ?_⟩
  intro hb hbpos hT
  rw [hb]
  have hfac : 0 < cPT * b2 := mul_pos hc (by linarith)
  have hdiff : 0 < (cPT * b2) * (T2 - T1) := mul_pos hfac (by linarith)
  linarith

/-- Theorem 10 (BK18 Survival & LiteBIRD / CMB-S4 Falsifiability Bracket):
Whenever `0 < r_sens < r_Star < r_BK18`, the Starobinsky/Higgs attractor simultaneously survives
BICEP-Keck BK18 (`0 < r_BK18 - r_Star`) and is strictly detectable / falsifiable by LiteBIRD and
CMB-S4 (`0 < r_Star - r_sens`). -/
theorem bk18_survival_and_litebird_cmbs4_falsifiability {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (rSens rStar rBK18 : R) (hs : 0 < rSens) (h1 : rSens < rStar) (h2 : rStar < rBK18) :
    0 < rStar ∧ 0 < rBK18 - rStar ∧ 0 < rStar - rSens := by
  exact ⟨lt_trans hs h1, by linarith, by linarith⟩

/-! ## Section 4: Conditional `§3b-cond` Bridge Class, Constructive Non-Vacuity & Master Capstone -/

/-- Conditional `§3b-cond` Stage-T2 bridge class (zero global instances — passed explicitly as a
hypothesis in downstream theorems). -/
class InflationPrimordialGWPTAPremise (R : Type*) [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] where
  N1 : R
  N2 : R
  ns1 : R
  ns2 : R
  r1 : R
  r2 : R
  rSens : R
  rBK18 : R
  xiH : R
  cInst : R
  Hinf : R
  lamInst : R
  mGUT : R
  pi : R
  MplRed : R
  As : R
  dPhi : R
  Ncmb : R
  hN1 : 0 < N1
  h12 : N1 < N2
  hns1 : N1 * (1 - ns1) = 2
  hns2 : N2 * (1 - ns2) = 2
  hr1 : N1 ^ 2 * r1 = 12
  hr2 : N2 ^ 2 * r2 = 12
  hrSens : 0 < rSens
  hSensLt : rSens < r2
  hLtBK : r1 < rBK18
  hH : 0 < Hinf
  hcInst : 0 < cInst
  hStab : cInst < 12 * xiH
  hlam : 0 < lamInst
  hlamH : lamInst < Hinf
  hHGUT : Hinf < mGUT
  hpi : 0 < pi
  hM : 0 < MplRed
  hAs : 0 < As
  hEqH : 2 * Hinf ^ 2 = pi ^ 2 * MplRed ^ 2 * r1 * As
  hdPhi : 0 ≤ dPhi
  hLyth : r1 * Ncmb ^ 2 * MplRed ^ 2 ≤ 8 * dPhi ^ 2
  hBigN : 8 < r1 * Ncmb ^ 2

/-- Theorem 11 (Constructive Non-Vacuity of `InflationPrimordialGWPTAPremise`):
In ANY commutative strictly ordered ring `R` containing `1/3` and `1/5` (e.g. `ℚ`, `ℝ`),
every hypothesis of `InflationPrimordialGWPTAPremise R` is simultaneously satisfiable by an
explicit rational witness (`N₁ = 5, N₂ = 6, r₁ = 12/25, r₂ = 1/3, H_inf = 12, M_GUT = 20`, etc.). -/
theorem inflation_primordial_gw_pta_premise_nonvacuous {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (inv3 inv5 : R)
    (h3 : 3 * inv3 = 1) (h5 : 5 * inv5 = 1) :
    Nonempty (InflationPrimordialGWPTAPremise R) := by
  have hi3 : 0 < inv3 := pos_of_mul_pos_right (by linarith : 0 < (3 : R) * inv3) (by norm_num)
  have hi5 : 0 < inv5 := pos_of_mul_pos_right (by linarith : 0 < (5 : R) * inv5) (by norm_num)
  have h25 : (25 : R) * inv5 ^ 2 = 1 := by
    have hsq : (5 * inv5) ^ 2 = 1 := by rw [h5]; ring
    linear_combination hsq
  exact ⟨{
    N1 := 5
    N2 := 6
    ns1 := 3 * inv5
    ns2 := 2 * inv3
    r1 := 12 * inv5 ^ 2
    r2 := inv3
    rSens := inv5
    rBK18 := 1
    xiH := 1
    cInst := 1
    Hinf := 12
    lamInst := 1
    mGUT := 20
    pi := 3
    MplRed := 5
    As := 8 * inv3
    dPhi := 10
    Ncmb := 5
    hN1 := by norm_num
    h12 := by norm_num
    hns1 := by
      have hid : 5 * (1 - 3 * inv5) = 5 - 3 * (5 * inv5) := by ring
      rw [hid, h5]; ring
    hns2 := by
      have hid : 6 * (1 - 2 * inv3) = 6 - 4 * (3 * inv3) := by ring
      rw [hid, h3]; ring
    hr1 := by
      have hid : 5 ^ 2 * (12 * inv5 ^ 2) = 12 * (25 * inv5 ^ 2) := by ring
      rw [hid, h25]; ring
    hr2 := by
      have hid : 6 ^ 2 * inv3 = 12 * (3 * inv3) := by ring
      rw [hid, h3]; ring
    hrSens := hi5
    hSensLt := by
      have h15 : (15 : R) * (inv3 - inv5) = 2 := by linear_combination 5 * h3 - 3 * h5
      have hp : 0 < (15 : R) * (inv3 - inv5) := by linarith
      have hd : 0 < inv3 - inv5 := pos_of_mul_pos_right hp (by norm_num)
      linarith
    hLtBK := by
      have hid : (25 : R) * (1 - 12 * inv5 ^ 2) = 13 := by linear_combination -12 * h25
      have hp : 0 < (25 : R) * (1 - 12 * inv5 ^ 2) := by linarith
      have hd : 0 < 1 - 12 * inv5 ^ 2 := pos_of_mul_pos_right hp (by norm_num)
      linarith
    hH := by norm_num
    hcInst := by norm_num
    hStab := by norm_num
    hlam := by norm_num
    hlamH := by norm_num
    hHGUT := by norm_num
    hpi := by norm_num
    hM := by norm_num
    hAs := by positivity
    hEqH := by
      have hid : 3 ^ 2 * 5 ^ 2 * (12 * inv5 ^ 2) * (8 * inv3) =
          288 * (25 * inv5 ^ 2) * (3 * inv3) := by ring
      rw [hid, h25, h3]; ring
    hdPhi := by norm_num
    hLyth := by
      have hid : 12 * inv5 ^ 2 * 5 ^ 2 * 5 ^ 2 = 300 * (25 * inv5 ^ 2) := by ring
      rw [hid, h25]; norm_num
    hBigN := by
      have hid : 12 * inv5 ^ 2 * 5 ^ 2 = 12 * (25 * inv5 ^ 2) := by ring
      rw [hid, h25]; norm_num
  }⟩

/-- Theorem 12 (Master Capstone — Starobinsky–Higgs Inflation, Vacuum Stability, Lyth Bound & PTA Bridge):
Unifies over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with
`[P : InflationPrimordialGWPTAPremise R]`:
1. Exact Starobinsky/Higgs attractor lock `r₁ = 3 (1 - n_s₁)²` and `r₂ = 3 (1 - n_s₂)²`,
2. Curvature stabilization (`0 < (12 ξ_H - c_inst) H_inf²`) vs minimal-coupling instability (`< 0`),
3. Trans-Planckian Lyth excursion `P.MplRed < P.dPhi`,
4. Scale sandwich `2 Λ_inst² < π² M_Pl_red² r₁ A_s < 2 M_GUT²`,
5. Exact BK18 survival & LiteBIRD/CMB-S4 falsifiability (`0 < r_BK18 - r₁` and `0 < r₂ - r_sens`), and
6. Exact PTA spectral-index conservation `γ + n_T = 5` with SMBHB `3 γ = 13`! -/
theorem inflation_primordial_gw_pta_master_capstone {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    [P : InflationPrimordialGWPTAPremise R] (alpha : R) :
    P.r1 = 3 * (1 - P.ns1) ^ 2 ∧
    P.r2 = 3 * (1 - P.ns2) ^ 2 ∧
    0 < (12 * P.xiH - P.cInst) * P.Hinf ^ 2 ∧
    (12 * 0 - P.cInst) * P.Hinf ^ 2 < 0 ∧
    P.MplRed < P.dPhi ∧
    (2 * P.lamInst ^ 2 < P.pi ^ 2 * P.MplRed ^ 2 * P.r1 * P.As ∧
      P.pi ^ 2 * P.MplRed ^ 2 * P.r1 * P.As < 2 * P.mGUT ^ 2) ∧
    (0 < P.rBK18 - P.r1 ∧ 0 < P.r2 - P.rSens) ∧
    ((3 - 2 * alpha) + (2 * alpha + 2) = 5 ∧ (3 * alpha = -2 → 3 * (3 - 2 * alpha) = 13)) := by
  have hStar := starobinsky_higgs_attractor_N_independent_r_tilt_lock
    P.N1 P.N2 P.ns1 P.ns2 P.r1 P.r2 P.hN1 P.h12 P.hns1 P.hns2 P.hr1 P.hr2
  have hStab := inflationary_higgs_curvature_stabilization_threshold P.Hinf P.xiH P.cInst P.hH P.hcInst
  have hUnst := (inflationary_higgs_curvature_stabilization_threshold P.Hinf 0 P.cInst P.hH P.hcInst).1 rfl
  have hLyth := (lyth_bound_and_trans_planckian_threshold P.dPhi P.MplRed P.r1 P.Ncmb P.hM P.hdPhi).1 P.hLyth P.hBigN
  have hSand := (inflationary_hubble_tensor_sandwich P.pi P.MplRed P.As P.r1 P.r1 P.Hinf P.Hinf
    P.lamInst P.mGUT P.hpi P.hM P.hAs P.hH P.hlam P.hEqH P.hEqH).2 P.hlamH P.hHGUT
  have hBK := bk18_survival_and_litebird_cmbs4_falsifiability P.rSens P.r2 P.rBK18
    P.hrSens P.hSensLt (lt_trans hStar.2.2.2.2.2 P.hLtBK)
  have hPTA := pta_spectral_index_dictionary_and_smbhb_13_over_3 alpha (2 * alpha + 2) (3 - 2 * alpha) rfl rfl
  exact ⟨hStar.1, hStar.2.1, hStab.2.mpr P.hStab, hUnst, hLyth.2, hSand,
    ⟨by linarith [P.hLtBK], hBK.2.2⟩, ⟨hPTA.1, fun ha => (hPTA.2.2.1 ha).2⟩⟩

end QOU.StandardModel.InflationPrimordialGWAndPTABridge
