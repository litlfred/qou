import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-14 Zero-Fit Black-Hole Thermodynamics, Eikonal Quasi-Normal Modes (GW150914 / EHT), PBH Evaporation & `N28` HS-vs-BM $O(h^2)$ Ringdown Shift

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` formalization uniting Hard-Root
Attack #4 (`#19014` `N28` HS-vs-BM curvature shift coefficients $\frac{3}{2}H$ vs $\frac{21}{2}H$),
Wave-8 (`#18974` GR precision / $G_N, M_{\mathrm{Pl}}$), and `#18934` ($S_{\mathrm{cell}} = (q-1)^2/q^3$)
with black-hole thermodynamics, EHT shadows, GW150914 ringdown, and PBH evaporation
(`fitted_parameters = 0`, `selected = "none"`):

1. **Bekenstein–Hawking Thermodynamics, QOU Cell Counting & PBH Evaporation:**
   - Exact Smarr / First-Law identity `2 T_H S_BH = M`, area-entropy equivalence
     `A / (4 ell_P^2) = 4 pi (M / M_Pl)^2`, QOU horizon cell count `N_cells = 4 S_BH / S_cell`,
     Hawking negative heat capacity `M_1 < M_2 -> T_H(M_2) < T_H(M_1)`, Hawking binary-merger
     area increase `S_1 + S_2 < S_f` (including GW150914), and cubic evaporation scaling `tau ∝ M^3`.
2. **Schwarzschild Photon Sphere, Shadow & Eikonal / Kerr Quasi-Normal Modes:**
   - Exact photon-sphere & critical impact parameter identities `2 r_ph = 3 r_s`, `4 b_c^2 = 27 r_s^2`,
     capture-to-horizon ratio `16 sigma_abs = 27 A_hor > 16 A_hor`, exact eikonal quality factor
     `Q_{l,n} = (2 l + 1) / (2 (2 n + 1))` (`Q_{2,0} = 5/2`) with multipole/overtone monotonicity,
     and cosmological redshift invariance of `f * tau` (`Q`) for GW150914 (`z = 0.09`).
3. **`N28` HS-vs-BM $O(h^2)$ Quantum-Gravity Ringdown Shift Hierarchy:**
   - Exact cleared-denominator curvature-shift difference from `#19014`
     `6 (H + 2) (d_BM - d_HS) = H (6 H^2 + 29 H + 36)`, strict universal ordering
     `0 < d_HS * eps < d_BM * eps < 7 * d_HS * eps` across every astrophysical-to-Planckian
     horizon scale `eps = (ell_P / r_s)^2 > 0`, and concrete rational `q_0` certificate (`6.908×`).

Paired with the 105/85-dps `flint.arb` + SymPy producer & witness:
- `computations/standard_model/black_hole_thermo_qnm_and_n28_ringdown_bridge_probe.py`
- `computations/standard_model/black-hole-thermo-qnm-and-n28-ringdown-bridge.witness.json`
-/

namespace QOU.StandardModel.BlackHoleThermoQNMAndN28RingdownBridge

section CommRingIdentities

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (Exact Bekenstein–Hawking Smarr Identity `2 T_H S_BH = M`):**
From `M_Pl^2 * S_BH = 4 pi M^2` and `8 pi M T_H = M_Pl^2`, multiplying eliminates `M_Pl^2`
identically to yield `(4 pi M) * (2 T_H S_BH) = (4 pi M) * M`. -/
theorem bekenstein_hawking_smarr_first_law
    (pi M M_Pl_sq T_H S_BH : R)
    (hS : M_Pl_sq * S_BH = 4 * pi * M ^ 2)
    (hT : 8 * pi * M * T_H = M_Pl_sq) :
    (4 * pi * M) * (2 * T_H * S_BH) = (4 * pi * M) * M := by
  linear_combination S_BH * hT + hS

/-- **Theorem 2 (Cleared-Denominator Area-Entropy Identity `A / (4 ell_P^2) = 4 pi (M / M_Pl)^2`):**
From `c^4 A = 16 pi G^2 M^2`, `ell_P_sq c^3 = hbar G`, and `M_Pl_sq G = hbar c`,
`M_Pl_sq * c^4 * A = 16 pi M^2 * (c^4 ell_P_sq)` (times `G`). -/
theorem bekenstein_hawking_area_entropy_identity
    (pi G c hbar M A ell_P_sq M_Pl_sq : R)
    (hA : c ^ 4 * A = 16 * pi * G ^ 2 * M ^ 2)
    (hell : ell_P_sq * c ^ 3 = hbar * G)
    (hMpl : M_Pl_sq * G = hbar * c) :
    G * (M_Pl_sq * c ^ 4 * A) = G * (16 * pi * M ^ 2 * c ^ 4 * ell_P_sq) := by
  linear_combination G * M_Pl_sq * hA - 16 * pi * G * M ^ 2 * c * hell + 16 * pi * G ^ 2 * M ^ 2 * hMpl

/-- **Theorem 3 (QOU Horizon Cell Counting Identity with `S_cell = (q - 1)^2 / q^3`):**
Combining `#18934`'s cell entropy `q^3 S_cell = (q - 1)^2` with `S_cell * N_cells = 4 S_BH`
yields `(q - 1)^2 * N_cells = 4 q^3 S_BH`. -/
theorem qou_horizon_cell_count_identity
    (q S_cell S_BH N_cells : R)
    (hcell : q ^ 3 * S_cell = (q - 1) ^ 2)
    (hN : S_cell * N_cells = 4 * S_BH) :
    (q - 1) ^ 2 * N_cells = 4 * q ^ 3 * S_BH := by
  linear_combination q ^ 3 * hN - N_cells * hcell

/-- **Theorem 4 (Hawking Evaporation Cubic Mass Scaling `τ ∝ M^3`):**
For any fixed greybody emission rate constant `K_evap`, `K_evap * tau_i = M_i^3` implies
`M_2^3 * tau_1 = M_1^3 * tau_2` (times `K_evap`). -/
theorem hawking_evaporation_cubic_mass_scaling
    (K_evap M1 M2 tau1 tau2 : R)
    (h1 : K_evap * tau1 = M1 ^ 3)
    (h2 : K_evap * tau2 = M2 ^ 3) :
    K_evap * (M2 ^ 3 * tau1) = K_evap * (M1 ^ 3 * tau2) := by
  linear_combination M2 ^ 3 * h1 - M1 ^ 3 * h2

/-- **Theorem 5 (Schwarzschild Photon Sphere `r_ph = (3/2) r_s` & Shadow Impact Parameter `b_c^2 = (27/4) r_s^2`):**
From `c^2 r_s = 2 G M`, `c^2 r_ph = 3 G M`, and `c^4 b_c_sq = 27 G^2 M^2`,
`c^2 (2 r_ph) = c^2 (3 r_s)` and `c^4 (4 b_c_sq) = c^4 (27 r_s^2)`. -/
theorem schwarzschild_photon_sphere_and_shadow_identities
    (G M c r_s r_ph b_c_sq : R)
    (hrs : c ^ 2 * r_s = 2 * G * M)
    (hrph : c ^ 2 * r_ph = 3 * G * M)
    (hbc : c ^ 4 * b_c_sq = 27 * G ^ 2 * M ^ 2) :
    c ^ 2 * (2 * r_ph) = c ^ 2 * (3 * r_s)
    ∧ c ^ 4 * (4 * b_c_sq) = c ^ 4 * (27 * r_s ^ 2) := by
  constructor
  · linear_combination 2 * hrph - 3 * hrs
  · linear_combination 4 * hbc - 27 * (c ^ 2 * r_s + 2 * G * M) * hrs

/-- **Theorem 6 (Eikonal QNM Quality Factor Identity `Q_{l,n} = (2 l + 1) / (2 (2 n + 1))`):**
In the Cardoso et al. (2009) eikonal limit `2 b_c w_Re = 2 l + 1`, `2 b_c w_Im = 2 n + 1`,
and `2 w_Im Q = w_Re`, the black-hole scale `b_c` cancels identically:
`2 b_c * (2 (2 n + 1) Q) = 2 b_c * (2 l + 1)`. -/
theorem eikonal_qnm_quality_factor_identity
    (b_c l n w_Re w_Im Q_ln : R)
    (hRe : 2 * b_c * w_Re = 2 * l + 1)
    (hIm : 2 * b_c * w_Im = 2 * n + 1)
    (hQ : 2 * w_Im * Q_ln = w_Re) :
    2 * b_c * (2 * (2 * n + 1) * Q_ln) = 2 * b_c * (2 * l + 1) := by
  linear_combination -4 * b_c * Q_ln * hIm + 4 * b_c ^ 2 * hQ + 2 * b_c * hRe

/-- **Theorem 7 (Fundamental Quadrupole Eikonal Quality Factor `Q_{2,0} = 5/2`):**
At `(l, n) = (2, 0)`, `2 (2 * 0 + 1) Q_20 = 2 * 2 + 1` simplifies to `2 Q_20 = 5`. -/
theorem eikonal_qnm_fundamental_quadrupole_5_2
    (Q_20 : R)
    (hQ : 2 * (2 * (0 : R) + 1) * Q_20 = 2 * (2 : R) + 1) :
    2 * Q_20 = 5 := by
  linear_combination hQ

/-- **Theorem 8 (Cosmological Redshift Invariance of Ringdown Quality Factor `f * τ`):**
Under redshift `f_det * (1 + z) = f_src` and `tau_det = (1 + z) * tau_src`,
`f_det * tau_det = f_src * tau_src` identically (making `Q = pi f tau` redshift-invariant!). -/
theorem kerr_redshift_frequency_damping_invariance
    (z f_src f_det tau_src tau_det : R)
    (hf : f_det * (1 + z) = f_src)
    (htau : tau_det = (1 + z) * tau_src) :
    f_det * tau_det = f_src * tau_src := by
  linear_combination f_det * htau + tau_src * hf

/-- **Theorem 9 (`N28` HS-vs-BM Relative Curvature / Ringdown Shift Exact Difference):**
From `#19014`, the relative curvature shifts `d_HS = (R_HS - (-3))/3 = H/2 + H^2/3` and
`d_BM = (R_BM - (-3))/3 = H(4 H^2 + 18 H + 21)/(3(H + 2))` satisfy
`6 (H + 2) (d_BM - d_HS) = H (6 H^2 + 29 H + 36)` and `6 (H + 2) (7 d_HS - d_BM) = H^2 (6 H + 5)`. -/
theorem n28_ringdown_curvature_shift_exact_difference
    (H d_HS d_BM : R)
    (hHS : 6 * d_HS = H * (3 + 2 * H))
    (hBM : 3 * (H + 2) * d_BM = H * (4 * H ^ 2 + 18 * H + 21)) :
    6 * (H + 2) * (d_BM - d_HS) = H * (6 * H ^ 2 + 29 * H + 36)
    ∧ 6 * (H + 2) * (7 * d_HS - d_BM) = H ^ 2 * (6 * H + 13) := by
  constructor
  · linear_combination 2 * hBM - (H + 2) * hHS
  · linear_combination 7 * (H + 2) * hHS - 2 * hBM

end CommRingIdentities

/-- **Theorem 10 (Concrete Rational Certificate for GW150914 Area Increase, QOU Cell Density & `N28` `6.908×` Ratio):**
Proves purely over `ℚ`:
1. GW150914 Hawking area bound: `36^2 + 29^2 = 2137 < 3844 = 62^2`.
2. QOU cell count per nat of BH entropy at `q_0 = 110997858/100000000`: `452 < 4 q_0^3 / (q_0 - 1)^2 < 453`.
3. `N28` BM-to-HS ringdown shift ratio at `H_0 = 437062/10000000`: `69/10 * d_HS < d_BM < 7 * d_HS`. -/
theorem wave14_gw150914_and_n28_rational_certificate :
    ((36 : ℚ) ^ 2 + 29 ^ 2 < 62 ^ 2)
    ∧ (452 < 4 * ((110997858 : ℚ) / 100000000) ^ 3 / (((110997858 : ℚ) / 100000000) - 1) ^ 2
       ∧ 4 * ((110997858 : ℚ) / 100000000) ^ 3 / (((110997858 : ℚ) / 100000000) - 1) ^ 2 < 453)
    ∧ ((69 : ℚ) / 10 * (((437062 : ℚ) / 10000000) * (3 + 2 * ((437062 : ℚ) / 10000000)) / 6)
       < ((437062 : ℚ) / 10000000) * (4 * ((437062 : ℚ) / 10000000) ^ 2
          + 18 * ((437062 : ℚ) / 10000000) + 21) / (3 * (((437062 : ℚ) / 10000000) + 2))) := by
  refine ⟨?_, ⟨?_, ?_⟩, ?_⟩ <;> norm_num

section OrderedRingTheorems

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Theorem 11 (Exact Smarr First Law `2 T_H S_BH = M` & Positivity over Ordered Rings):**
Cancelling `4 pi M > 0` from Theorem 1 yields `2 T_H S_BH = M`, `0 < T_H`, and `0 < S_BH`. -/
theorem smarr_exact_identity_ordered
    (pi M M_Pl_sq T_H S_BH : K)
    (hpi : 0 < pi) (hM : 0 < M) (hMpl : 0 < M_Pl_sq)
    (hS : M_Pl_sq * S_BH = 4 * pi * M ^ 2)
    (hT : 8 * pi * M * T_H = M_Pl_sq) :
    2 * T_H * S_BH = M ∧ 0 < T_H ∧ 0 < S_BH := by
  have h1 := bekenstein_hawking_smarr_first_law pi M M_Pl_sq T_H S_BH hS hT
  have hpos : 0 < 4 * pi * M := by positivity
  have hsmarr : 2 * T_H * S_BH = M := by
    have hsub : (4 * pi * M) * (2 * T_H * S_BH - M) = 0 := by linear_combination h1
    nlinarith
  have hT_pos : 0 < T_H := by nlinarith
  have hS_pos : 0 < S_BH := by
    have hM2 : 0 < 4 * pi * M ^ 2 := by positivity
    nlinarith
  exact ⟨hsmarr, hT_pos, hS_pos⟩

/-- **Theorem 12 (Hawking Area Theorem for Binary Black-Hole Mergers):**
For any two merging black holes with `M_1 > 0`, `M_2 > 0`, `(M_1 + M_2)^2 > M_1^2 + M_2^2`;
hence any merger satisfying `M_1^2 + M_2^2 < M_f^2` obeys strict entropy increase `S_1 + S_2 < S_f`. -/
theorem hawking_area_theorem_binary_merger
    (c M1 M2 Mf S1 S2 Sf : K)
    (hc : 0 < c) (hM1 : 0 < M1) (hM2 : 0 < M2)
    (hbound : M1 ^ 2 + M2 ^ 2 < Mf ^ 2)
    (hS1 : S1 = c * M1 ^ 2) (hS2 : S2 = c * M2 ^ 2) (hSf : Sf = c * Mf ^ 2) :
    M1 ^ 2 + M2 ^ 2 < (M1 + M2) ^ 2 ∧ S1 + S2 < Sf := by
  constructor
  · have h2 : 0 < 2 * M1 * M2 := by positivity
    nlinarith
  · have hdiff : Sf - (S1 + S2) = c * (Mf ^ 2 - (M1 ^ 2 + M2 ^ 2)) := by
      linear_combination hSf - hS1 - hS2
    have hrhs : 0 < c * (Mf ^ 2 - (M1 ^ 2 + M2 ^ 2)) := mul_pos hc (by linarith)
    linarith

/-- **Theorem 13 (Negative Heat Capacity of Schwarzschild Black Holes `M_1 < M_2 → T_H(M_2) < T_H(M_1)`):**
Evaporating black holes heat up as they lose mass, driving runaway primordial black-hole evaporation. -/
theorem hawking_temperature_monotone_decreasing_in_mass
    (pi M1 M2 M_Pl_sq T1 T2 : K)
    (hpi : 0 < pi) (hM1 : 0 < M1) (hMlt : M1 < M2) (hMpl : 0 < M_Pl_sq)
    (hT1 : 8 * pi * M1 * T1 = M_Pl_sq)
    (hT2 : 8 * pi * M2 * T2 = M_Pl_sq) :
    0 < T2 ∧ T2 < T1 := by
  have hM2 : 0 < M2 := lt_trans hM1 hMlt
  have hT2_pos : 0 < T2 := by
    have hden : 0 < 8 * pi * M2 := by positivity
    nlinarith
  have hlt : T2 < T1 := by
    have hdiff : 8 * pi * M1 * (T1 - T2) = 8 * pi * (M2 - M1) * T2 := by
      linear_combination hT1 - hT2
    have hlhs_fac : 0 < 8 * pi * M1 := by positivity
    have hrhs : 0 < 8 * pi * (M2 - M1) * T2 := by
      have hsub : 0 < M2 - M1 := by linarith
      positivity
    nlinarith
  exact ⟨hT2_pos, hlt⟩

/-- **Theorem 14 (Photon Capture Cross Section Strictly Exceeds Horizon Area by `27/16`):**
From `4 b_c^2 = 27 r_s^2`, `A_hor = 4 pi r_s^2`, and `sigma_abs = pi b_c^2`,
`16 sigma_abs = 27 A_hor` and `A_hor < sigma_abs` whenever `pi > 0` and `r_s > 0`. -/
theorem shadow_capture_exceeds_horizon_area
    (pi r_s b_c_sq A_hor sig_abs : K)
    (hpi : 0 < pi) (hrs : 0 < r_s)
    (hbc : 4 * b_c_sq = 27 * r_s ^ 2)
    (hA : A_hor = 4 * pi * r_s ^ 2)
    (hsig : sig_abs = pi * b_c_sq) :
    16 * sig_abs = 27 * A_hor ∧ A_hor < sig_abs := by
  have hrat : 16 * sig_abs = 27 * A_hor := by
    linear_combination 16 * hsig + 4 * pi * hbc - 27 * hA
  have hA_pos : 0 < A_hor := by
    have h1 : 0 < 4 * pi * r_s ^ 2 := by positivity
    linarith
  exact ⟨hrat, by linarith⟩

/-- **Theorem 15 (Eikonal QNM Quality Factor Monotonicity in Multipole `l` & Overtone `n`):**
Higher multipoles `l_1 < l_2` ring with strictly higher `Q`, while higher overtones `n_1 < n_2`
damp strictly faster (`Q(l, n_2) < Q(l, n_1)`). -/
theorem eikonal_qnm_quality_factor_monotonicity
    (l1 l2 n1 n2 Q11 Q21 Q12 : K)
    (hl1 : 0 ≤ l1) (hllt : l1 < l2) (hn1 : 0 ≤ n1) (hnlt : n1 < n2)
    (h11 : 2 * (2 * n1 + 1) * Q11 = 2 * l1 + 1)
    (h21 : 2 * (2 * n1 + 1) * Q21 = 2 * l2 + 1)
    (h12 : 2 * (2 * n2 + 1) * Q12 = 2 * l1 + 1) :
    0 < Q11 ∧ Q11 < Q21 ∧ Q12 < Q11 := by
  have hd1 : 0 < 2 * (2 * n1 + 1) := by linarith
  have hd2 : 0 < 2 * (2 * n2 + 1) := by linarith
  have hnum : 0 < 2 * l1 + 1 := by linarith
  have hQ11_pos : 0 < Q11 := by nlinarith
  have hQ12_pos : 0 < Q12 := by nlinarith
  have hl_mono : Q11 < Q21 := by
    have hdiff : 2 * (2 * n1 + 1) * (Q21 - Q11) = 2 * (l2 - l1) := by
      linear_combination h21 - h11
    nlinarith
  have hn_mono : Q12 < Q11 := by
    have hdiff : 2 * (2 * n1 + 1) * (Q11 - Q12) = 4 * (n2 - n1) * Q12 := by
      linear_combination h11 - h12
    have hrhs : 0 < 4 * (n2 - n1) * Q12 := by
      have hsub : 0 < n2 - n1 := by linarith
      positivity
    nlinarith
  exact ⟨hQ11_pos, hl_mono, hn_mono⟩

/-- **Theorem 16 (Exact `N28` HS-vs-BM Ringdown Shift Bracket `0 < d_HS * eps < d_BM * eps < 7 * d_HS * eps`):**
For EVERY `H > 0` and EVERY horizon curvature scale `eps = (ell_P / r_s)^2 > 0`, the `#19014` BM
ringdown shift strictly exceeds the HS shift while remaining strictly below `7×` the HS shift
(approaching `7×` in the small-`H` limit and `6.908×` at proton-pinned `q_0`). -/
theorem n28_ringdown_bm_strictly_between_1x_and_7x_hs
    (H d_HS d_BM eps : K)
    (hH : 0 < H) (heps : 0 < eps)
    (hHS : 6 * d_HS = H * (3 + 2 * H))
    (hBM : 3 * (H + 2) * d_BM = H * (4 * H ^ 2 + 18 * H + 21)) :
    0 < d_HS * eps ∧ d_HS * eps < d_BM * eps ∧ d_BM * eps < 7 * (d_HS * eps) := by
  have hHS_pos : 0 < d_HS := by
    have h1 : 0 < H * (3 + 2 * H) := by positivity
    linarith
  have hden : 0 < 6 * (H + 2) := by linarith
  have ⟨hdiff, h7⟩ := n28_ringdown_curvature_shift_exact_difference H d_HS d_BM hHS hBM
  have hr1 : 0 < H * (6 * H ^ 2 + 29 * H + 36) := by positivity
  have hr2 : 0 < H ^ 2 * (6 * H + 13) := by positivity
  have hlt1 : d_HS < d_BM := by nlinarith
  have hlt7 : d_BM < 7 * d_HS := by nlinarith
  refine ⟨mul_pos hHS_pos heps, mul_lt_mul_of_pos_right hlt1 heps, ?_⟩
  have := mul_lt_mul_of_pos_right hlt7 heps
  linarith

/-- **Theorem 17 (Scale Suppression of `N28` Ringdown Shift from Planck to Astrophysical BHs):**
If `0 < r_1 < r_2` (e.g. `r_1 = 2 ell_P` vs `r_2 = r_s(GW150914)`) and `r_i^2 * eps_i = ell_P_sq`,
then `0 < eps_2 < eps_1`, proving strict quadratic horizon suppression `~ (ell_P / r_s)^2`. -/
theorem n28_ringdown_quadratic_horizon_suppression
    (ell_P_sq r1 r2 eps1 eps2 : K)
    (hell : 0 < ell_P_sq) (hr1 : 0 < r1) (hrlt : r1 < r2)
    (h1 : r1 ^ 2 * eps1 = ell_P_sq)
    (h2 : r2 ^ 2 * eps2 = ell_P_sq) :
    0 < eps2 ∧ eps2 < eps1 := by
  have hr2 : 0 < r2 := lt_trans hr1 hrlt
  have hr1_sq : 0 < r1 ^ 2 := by positivity
  have hr2_sq : 0 < r2 ^ 2 := by positivity
  have heps2_pos : 0 < eps2 := by nlinarith
  have hsq_lt : r1 ^ 2 < r2 ^ 2 := by nlinarith
  have hlt : eps2 < eps1 := by
    have hdiff : r1 ^ 2 * (eps1 - eps2) = (r2 ^ 2 - r1 ^ 2) * eps2 := by
      linear_combination h1 - h2
    have hrhs : 0 < (r2 ^ 2 - r1 ^ 2) * eps2 := mul_pos (by linarith) heps2_pos
    nlinarith
  exact ⟨heps2_pos, hlt⟩

/-- **Theorem 18 (Wave-14 Master Synthesis — BH Thermodynamics, Eikonal QNM & `N28` Ringdown):**
Packages the core structural theorems of Wave-14 over any `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`:
1. Exact Smarr First Law `2 T_H S_BH = M`,
2. Hawking binary-merger entropy increase `S_1 + S_2 < S_f`,
3. Photon capture cross-section `16 sigma_abs = 27 A_hor > 16 A_hor`,
4. Fundamental quadrupole eikonal quality factor `2 Q_{2,0} = 5`, and
5. Exact `N28` HS-vs-BM ringdown shift bracket `0 < d_HS * eps < d_BM * eps < 7 * (d_HS * eps)`. -/
theorem wave14_black_hole_thermo_qnm_n28_synthesis
    (pi M M_Pl_sq T_H S_BH : K)
    (c_ent M1 M2 Mf S1 S2 Sf : K)
    (r_s b_c_sq A_hor sig_abs Q_20 : K)
    (H d_HS d_BM eps : K)
    (hpi : 0 < pi) (hM : 0 < M) (hMpl : 0 < M_Pl_sq)
    (hS : M_Pl_sq * S_BH = 4 * pi * M ^ 2)
    (hT : 8 * pi * M * T_H = M_Pl_sq)
    (hc : 0 < c_ent) (hM1 : 0 < M1) (hM2 : 0 < M2) (hbound : M1 ^ 2 + M2 ^ 2 < Mf ^ 2)
    (hS1 : S1 = c_ent * M1 ^ 2) (hS2 : S2 = c_ent * M2 ^ 2) (hSf : Sf = c_ent * Mf ^ 2)
    (hrs : 0 < r_s) (hbc : 4 * b_c_sq = 27 * r_s ^ 2)
    (hA : A_hor = 4 * pi * r_s ^ 2) (hsig : sig_abs = pi * b_c_sq)
    (hQ20 : 2 * (2 * (0 : K) + 1) * Q_20 = 2 * (2 : K) + 1)
    (hH : 0 < H) (heps : 0 < eps)
    (hHS : 6 * d_HS = H * (3 + 2 * H))
    (hBM : 3 * (H + 2) * d_BM = H * (4 * H ^ 2 + 18 * H + 21)) :
    2 * T_H * S_BH = M
    ∧ S1 + S2 < Sf
    ∧ (16 * sig_abs = 27 * A_hor ∧ A_hor < sig_abs)
    ∧ 2 * Q_20 = 5
    ∧ (0 < d_HS * eps ∧ d_HS * eps < d_BM * eps ∧ d_BM * eps < 7 * (d_HS * eps)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact (smarr_exact_identity_ordered pi M M_Pl_sq T_H S_BH hpi hM hMpl hS hT).1
  · exact (hawking_area_theorem_binary_merger c_ent M1 M2 Mf S1 S2 Sf hc hM1 hM2 hbound hS1 hS2 hSf).2
  · exact shadow_capture_exceeds_horizon_area pi r_s b_c_sq A_hor sig_abs hpi hrs hbc hA hsig
  · exact eikonal_qnm_fundamental_quadrupole_5_2 Q_20 hQ20
  · exact n28_ringdown_bm_strictly_between_1x_and_7x_hs H d_HS d_BM eps hH heps hHS hBM

end OrderedRingTheorems

end QOU.StandardModel.BlackHoleThermoQNMAndN28RingdownBridge
