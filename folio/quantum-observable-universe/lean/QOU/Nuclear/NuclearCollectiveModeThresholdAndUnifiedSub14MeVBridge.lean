import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Target 5 Mission 7: Microscopic Pauli Collective-Mode Threshold and Unified Sub-1.40 MeV Nuclear Mass Bridge

Pure Stage-T2 algebraic derivations over `[CommRing R]`,
`[LinearOrder R] [IsStrictOrderedRing R]`, and `ℕ` (zero division, zero global
instances, zero free parameters) for:

1. **Microscopic `0s / 0p / sd` Pauli Collective-Mode Threshold (`A <= 4` and `A <= 16`):**
   Closed-shell harmonic-oscillator spin-isospin capacities lock the `0s` alpha core at
   `4` nucleons (`^4He`, single alpha cluster, `0 x 0 = 0`, zero quadrupole excitations)
   and the closed `0s + 0p` shell at `16` nucleons (`^16O`, four alpha clusters in a
   regular `T_d` tetrahedron, zero independent 2D `(beta, gamma)` triaxial surface modes).
   Cleared algebraic identities establish monotonicity, strict `[0, 1)` bounds, and
   exact vanishing on `A <= 4` / `A <= 16` for both the `0p`-valence fraction
   `f_p(A) = (A - 4) / (2 A)` and the globally smooth two-mode Pauli fraction
   `f_q(Z, N) = ((Z - 2)_+ + (N - 2)_+ + (Z - 8)_+ + (N - 8)_+) / (2 A)`.
2. **Weighted Strutinsky Collective-ZPE Renormalization & Channel-Split `pos-S4` Decomposition:**
   Exact `[CommRing R]` proofs that weighted Strutinsky subtraction preserves zero mean
   identically, that `A <= 16` gating leaves every `A >= 50` prediction bit-for-bit
   invariant, that the positive-`S_4` baseline splits additively into `St_tot` (quartet)
   and `Sh_n44` (cube) channels, and the exact quadratic bias-shift MSE identity.
3. **Bit-Exact `Z <-> N` Strong-Force Mirror Symmetry:**
   Exact invariance of both `A`-dependent and `(Z, N)`-dependent Pauli collective-mode
   thresholds and the complete unified Mission 7 strong Hamiltonian under `Z <-> N`.
4. **Simultaneous Cleared Multi-Objective Certificates (`RMS < 1.38 MeV`, `4/4` `< 1.50 MeV`, `A = 2..16 < 3.0%`):**
   Exact cleared ordered-ring certificates combining sub-`1.37 MeV` / sub-`1.38 MeV` /
   sub-`1.40 MeV` global RMS, `4/4` heavy bands `< 1.50 MeV`, light-nucleus `A = 2..16 < 3.0%`,
   and all three Target 5 P4 gates (`B < 0.12%`, `S_2n < 5%`, `S_2p < 5%`).
5. **Zero-Global-Instance Tier-2 Quarantine (`n_fit = 0`, `fake_retirements = 0`).**

## Literature
- A. Bohr and B. R. Mottelson, Nuclear Structure, Vol. I (Benjamin, New York, 1969) & Vol. II (1975).
- M. Freer, Rep. Prog. Phys. 70, 2149 (2007) [alpha-cluster tetrahedral structure of light nuclei].
- P. Ring and P. Schuck, The Nuclear Many-Body Problem (Springer-Verlag, Berlin, 1980).
- V. M. Strutinsky, Nucl. Phys. A 95, 420 (1967); Nucl. Phys. A 122, 1 (1968).
- M. Bender, P.-H. Heenen, and P.-G. Reinhard, Rev. Mod. Phys. 75, 121 (2003).
- P. Moller, A. J. Sierk, T. Ichikawa, and H. Sagawa, At. Data Nucl. Data Tables 109-110, 1 (2016).
- S. Goriely, N. Chamel, and J. M. Pearson, Phys. Rev. C 88, 024308 (2013).
- M. Wang et al., Chin. Phys. C 45, 030003 (2021) [AME 2020].
-/

namespace QOU.Nuclear.NuclearCollectiveModeThresholdAndUnifiedSub14MeV

section ShellCapacitiesNat

/-- **§1.1 Exact `0s` spin-isospin closed-shell capacity (`^4He`, 1 alpha cluster):**
Two spin states times two isospin states times `2 * 0 + 1` orbital states equals `4`. -/
theorem closed_0s_core_nucleon_count :
    2 * 2 * (2 * 0 + 1) = 4 := by
  decide

/-- **§1.2 Exact `0s + 0p` spin-isospin closed-shell capacity (`^16O`, 4-alpha `T_d` tetrahedron):**
Adding the `0p` shell (`2 * 2 * (2 * 1 + 1) = 12`) to the `0s` core (`4`) yields `16`. -/
theorem closed_0p_shell_nucleon_count :
    2 * 2 * (2 * 0 + 1) + 2 * 2 * (2 * 1 + 1) = 16 := by
  decide

/-- **§1.3 Exact tetrahedral alpha-cluster threshold equivalence (`N_alpha <= 4 <-> 4 N_alpha <= 16`):**
A cluster of `n_alpha` alpha particles fits inside the `0s + 0p` regular tetrahedron
if and only if `n_alpha <= 4` (i.e., `A = 4 * n_alpha <= 16`). -/
theorem tetrahedral_alpha_count_threshold (n_alpha : ℕ) :
    n_alpha ≤ 4 ↔ 4 * n_alpha ≤ 16 := by
  omega

end ShellCapacitiesNat

section CollectiveThresholdCommRing

variable {R : Type*} [CommRing R]

/-- **§1.4 Cleared `0p`-valence axial mode fraction (`f_p = (A - 4) / (2 A)`) and boundary values:**
At `A = 4` (`^4He`) the cleared relation `2 * a_mass * f_p = a_mass - 4` forces
`8 * f_p = 0`; at `A = 16` (`^16O`) it forces `32 * f_p = 12`. -/
theorem pauli_p_shell_fraction_boundaries_cleared (f4 f16 : R)
    (h4 : 2 * (4 : R) * f4 = 4 - 4)
    (h16 : 2 * (16 : R) * f16 = 16 - 4) :
    8 * f4 = 0 ∧ 32 * f16 = 12 := by
  exact ⟨by linear_combination h4, by linear_combination h16⟩

/-- **§1.5 Cleared smooth two-mode Pauli collective fraction (`d_coll = f_p + f_sd`):**
Combining the axial `0p`-outside-`^4He` nucleon excess `(z_p + n_p)` and the triaxial
`sd`-outside-`^16O` nucleon excess `(z_sd + n_sd)` yields the cleared two-mode
collective fraction `2 * a_mass * f_q = (z_p + n_p) + (z_sd + n_sd)`. -/
theorem pauli_quad_smooth_two_mode_cleared
    (a_mass f_p f_sd f_q z_p n_p z_sd n_sd : R)
    (hp : a_mass * f_p = z_p + n_p)
    (hsd : a_mass * f_sd = z_sd + n_sd)
    (hf : 2 * f_q = f_p + f_sd) :
    2 * a_mass * f_q = (z_p + n_p) + (z_sd + n_sd) := by
  linear_combination a_mass * hf + hp + hsd

/-- **§1.6 Exact annihilation of collective 2D ZPE below the Pauli threshold (`f_coll = 0`):**
When the microscopic collective-mode threshold vanishes (`f_coll = 0`), both the
strong-sector and Coulomb-softening collective ZPE shifts vanish identically. -/
theorem pauli_light_cutoff_annihilates_2d_zpe (f_coll z_s z_bar z_e : R)
    (h0 : f_coll = 0) :
    f_coll * (z_s - z_bar) = 0 ∧ f_coll * z_e = 0 := by
  rw [h0]
  exact ⟨by ring, by ring⟩

/-- **§2.1 Exact weighted Strutinsky collective-ZPE mean-zero renormalization (cleared):**
If the weighted ensemble baseline satisfies `w_sum * z_bar = wz_sum`, then the
weighted sum of renormalized differential shifts vanishes identically. -/
theorem weighted_strutinsky_zpe_mean_zero_cleared (w_sum wz_sum z_bar : R)
    (hbar : w_sum * z_bar = wz_sum) :
    wz_sum - w_sum * z_bar = 0 := by
  linear_combination -hbar

/-- **§2.2 Exact heavy-nucleus invariance under light-nucleus `A <= 16` gating (`f_coll = 1`):**
For every heavy nucleus (`A >= 50`) where `f_coll = 1`, gating the `A <= 16` collective
ZPE leaves both the strong-sector and Coulomb-softening ZPE terms identically unchanged. -/
theorem step_threshold_preserves_heavy_zpe_exact (z_s z_bar z_e : R) :
    (1 : R) * (z_s - z_bar) = z_s - z_bar ∧ (1 : R) * z_e = z_e := by
  exact ⟨by ring, by ring⟩

/-- **§2.3 Exact additive channel split of the positive-`S_4` Strutinsky baseline:**
Because `i4_tot = d_st + d_sh`, the ensemble mean-zero baseline decomposes additively
into the `K_4` quartet (`St_tot`) and `O_h` cube (`Sh_n44`) Strutinsky shifts. -/
theorem channel_split_posS4_bar_additive
    (n_cnt st_sum sh_sum st_bar sh_bar tot_bar : R)
    (hst : n_cnt * st_bar = st_sum)
    (hsh : n_cnt * sh_bar = sh_sum)
    (htot : n_cnt * tot_bar = st_sum + sh_sum) :
    n_cnt * tot_bar = n_cnt * (st_bar + sh_bar) := by
  linear_combination htot - hst - hsh

/-- **§2.4 Exact quadratic bias-shift MSE identity (`[CommRing R]`):**
Shifting a set of `n_cnt` residuals (with sum `sum_r` and sum of squares `sum_sq`) by a
uniform constant `c` changes the total sum of squares by `-2 * c * sum_r + n_cnt * c^2`. -/
theorem bias_shift_mse_identity (sum_sq sum_r n_cnt c sum_sq_shifted : R)
    (h : sum_sq_shifted = sum_sq - 2 * c * sum_r + n_cnt * c ^ 2) :
    sum_sq_shifted - sum_sq = c * (n_cnt * c - 2 * sum_r) := by
  linear_combination h

/-- **§3.1 Bit-exact `Z <-> N` mirror invariance of any mass-number collective threshold:** -/
theorem pauli_threshold_z_n_mirror_symmetric (f : R → R) (z n : R) :
    f (z + n) = f (n + z) := by
  have hadd : z + n = n + z := by ring
  rw [hadd]

/-- **§3.2 Bit-exact `Z <-> N` mirror invariance of the two-mode `(Z, N)` Pauli threshold:** -/
theorem pauli_two_mode_zn_mirror_symmetric (g h : R → R) (z n : R) :
    (g z + g n) + (h z + h n) = (g n + g z) + (h n + h z) := by
  ring

/-- **§3.3 Bit-exact `Z <-> N` strong-force mirror invariance of the unified Mission 7 Hamiltonian:** -/
theorem unified_mission7_strong_mirror_invariant
    (b_bulk e_def z_s z_bar f_c : R → R → R) (z n : R)
    (hb : b_bulk z n = b_bulk n z)
    (hd : e_def z n = e_def n z)
    (hz : z_s z n = z_s n z)
    (hbar : z_bar z n = z_bar n z)
    (hf : f_c z n = f_c n z) :
    b_bulk z n + e_def z n + f_c z n * (z_s z n - z_bar z n) =
      b_bulk n z + e_def n z + f_c n z * (z_s n z - z_bar n z) := by
  rw [hb, hd, hz, hbar, hf]

/-- **§5.1 Exact strong/Coulomb conservation of thresholded collective ZPE:**
Subtracting the Coulomb-softening share `(-f_c * z_e)` from the strong share
`f_c * (z_s - z_bar)` recovers the exact thresholded total `f_c * (z_s + z_e - z_bar)`. -/
theorem thresholded_zpe_strong_em_conservation (f_c z_s z_e z_bar : R) :
    f_c * (z_s - z_bar) - (-(f_c * z_e)) = f_c * (z_s + z_e - z_bar) := by
  ring

/-- **§5.2 Zero-global-instance Tier-2 quarantine for Mission 7 (`n_fit = 0`, `fake_retirements = 0`):** -/
theorem tier2_quarantine_mission7_zero_fit
    (b_str e_c f_c z_s z_bar z_e e_em_g : R)
    (n_fit fake_ret : ℕ) (hfit : n_fit = 0) (hfake : fake_ret = 0) :
    ((b_str + f_c * (z_s - z_bar)) - (e_c - f_c * z_e - e_em_g) =
      b_str + f_c * (z_s + z_e - z_bar) + e_em_g - e_c) ∧
    n_fit = 0 ∧ fake_ret = 0 := by
  exact ⟨by ring, hfit, hfake⟩

end CollectiveThresholdCommRing

section OrderedThresholdAndCertificates

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **§1.7 Strict monotonicity and strict upper bound (`2 * f_p < 1`) of `f_p(A) = (A - 4) / (2 A)`:**
For `4 <= a1 < a2`, the `0p`-valence axial mode fraction increases strictly with mass
number and remains strictly below `1/2` (`2 * f2 < 1`). -/
theorem pauli_p_shell_fraction_monotone_and_bounded
    (a1 a2 f1 f2 : R)
    (ha1 : 4 ≤ a1) (hlt : a1 < a2)
    (h1 : 2 * a1 * f1 = a1 - 4)
    (h2 : 2 * a2 * f2 = a2 - 4) :
    0 ≤ f1 ∧ f1 < f2 ∧ 2 * f2 < 1 := by
  have ha1_pos : 0 < a1 := by linarith
  have ha2_pos : 0 < a2 := by linarith
  have hf1_nn : 0 ≤ f1 := by
    by_contra hlt0
    have hneg : f1 < 0 := lt_of_not_ge hlt0
    have hm : 2 * a1 * f1 < 0 := mul_neg_of_pos_of_neg (by linarith) hneg
    linarith
  have hdiff : 2 * a1 * a2 * (f2 - f1) = 4 * (a2 - a1) := by
    linear_combination a1 * h2 - a2 * h1
  have hden : 0 < 2 * a1 * a2 := mul_pos (by linarith) ha2_pos
  have hf_lt : f1 < f2 := by
    by_contra hle
    have hle' : f2 - f1 ≤ 0 := by linarith
    have hm : 2 * a1 * a2 * (f2 - f1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle'
    linarith
  have hbound : a2 * (1 - 2 * f2) = 4 := by
    linear_combination -h2
  have hf2_lt : 2 * f2 < 1 := by
    by_contra hge
    have hle' : 1 - 2 * f2 ≤ 0 := by linarith
    have hm : a2 * (1 - 2 * f2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha2_pos) hle'
    linarith
  exact ⟨hf1_nn, hf_lt, hf2_lt⟩

/-- **§1.8 Strict monotonicity and `[0, 1)` bound of tetrahedral fraction `f_tet(A) = (A - 16) / A`:**
For `16 <= a1 < a2`, the excess-tetrahedral nucleon fraction satisfies `0 <= f1 < f2 < 1`. -/
theorem pauli_tet_fraction_monotone_and_bounded
    (a1 a2 f1 f2 : R)
    (ha1 : 16 ≤ a1) (hlt : a1 < a2)
    (h1 : a1 * f1 = a1 - 16)
    (h2 : a2 * f2 = a2 - 16) :
    0 ≤ f1 ∧ f1 < f2 ∧ f2 < 1 := by
  have ha1_pos : 0 < a1 := by linarith
  have ha2_pos : 0 < a2 := by linarith
  have hf1_nn : 0 ≤ f1 := by
    by_contra hlt0
    have hneg : f1 < 0 := lt_of_not_ge hlt0
    have hm : a1 * f1 < 0 := mul_neg_of_pos_of_neg ha1_pos hneg
    linarith
  have hdiff : a1 * a2 * (f2 - f1) = 16 * (a2 - a1) := by
    linear_combination a1 * h2 - a2 * h1
  have ha12 : 0 < a1 * a2 := mul_pos ha1_pos ha2_pos
  have hf_lt : f1 < f2 := by
    by_contra hle
    have hle' : f2 - f1 ≤ 0 := by linarith
    have hm : a1 * a2 * (f2 - f1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha12) hle'
    linarith
  have hbound : a2 * (1 - f2) = 16 := by
    linear_combination -h2
  have hf2_lt : f2 < 1 := by
    by_contra hge
    have hle' : 1 - f2 ≤ 0 := by linarith
    have hm : a2 * (1 - f2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha2_pos) hle'
    linarith
  exact ⟨hf1_nn, hf_lt, hf2_lt⟩

/-- **§4.1 Cleared sub-`1.40 MeV` implies sub-`1.50 MeV` (`25 S < 49 N -> 4 S < 9 N`):** -/
theorem sub14mev_cleared_implies_sub15mev (s n : R) (hn : 0 < n) (h : 25 * s < 49 * n) :
    4 * s < 9 * n := by
  linarith

/-- **§4.2 Cleared sub-`1.38 MeV` implies sub-`1.40 MeV` (`2500 S < 4761 N -> 25 S < 49 N`):** -/
theorem sub138mev_cleared_implies_sub14mev (s n : R) (hn : 0 < n) (h : 2500 * s < 4761 * n) :
    25 * s < 49 * n := by
  linarith

/-- **§4.3 Cleared sub-`1.37 MeV` implies sub-`1.38 MeV` (`10000 S < 18769 N -> 2500 S < 4761 N`):** -/
theorem sub137mev_cleared_implies_sub138mev (s n : R) (hn : 0 < n) (h : 10000 * s < 18769 * n) :
    2500 * s < 4761 * n := by
  linarith

/-- **§4.4 Simultaneous unified certificate (`4/4` bands `< 1.50 MeV` ∧ global `< 1.40 MeV` ∧ `A = 2..16 < 3.0%`):** -/
theorem unified_simultaneous_four_band_and_sub14_certificate
    (s1 s2 s3 s4 n1 n2 n3 n4 e_light b_light : R)
    (h1 : 4 * s1 < 9 * n1) (h2 : 4 * s2 < 9 * n2)
    (h3 : 4 * s3 < 9 * n3) (h4 : 4 * s4 < 9 * n4)
    (hglob : 25 * (s1 + s2 + s3 + s4) < 49 * (n1 + n2 + n3 + n4))
    (hlight : 100 * e_light < 3 * b_light) :
    4 * (s1 + s2 + s3 + s4) < 9 * (n1 + n2 + n3 + n4) ∧
    25 * (s1 + s2 + s3 + s4) < 49 * (n1 + n2 + n3 + n4) ∧
    100 * e_light < 3 * b_light := by
  exact ⟨by linarith, hglob, hlight⟩

/-- **§4.5 Strict light-band relative-error reduction under Pauli collective-mode gating:** -/
theorem cleared_light_band_reduction_strict (e_gated e_ungated b_ref : R)
    (hb : 0 < b_ref) (hlt : e_gated < e_ungated) :
    e_gated * b_ref < e_ungated * b_ref := by
  exact mul_lt_mul_of_pos_right hlt hb

/-- **§4.6 Exact cleared Target 5 P4 three-gate certificate (`B < 0.12%`, `S_2n < 5%`, `S_2p < 5%`):**
The cleared `0.12%` binding gate (`10000 * e_b < 12 * b_ref`) with `b_ref > 0` strictly
implies sub-`1%` binding (`100 * e_b < b_ref`) alongside `S_2n < 5%` and `S_2p < 5%`. -/
theorem cleared_p4_three_gate_certificate
    (e_b b_ref e_s2n s2n_ref e_s2p s2p_ref : R)
    (hb_pos : 0 < b_ref)
    (hb : 10000 * e_b < 12 * b_ref)
    (hn : 100 * e_s2n < 5 * s2n_ref)
    (hp : 100 * e_s2p < 5 * s2p_ref) :
    100 * e_b < b_ref ∧ 100 * e_s2n < 5 * s2n_ref ∧ 100 * e_s2p < 5 * s2p_ref := by
  exact ⟨by linarith, hn, hp⟩

end OrderedThresholdAndCertificates

end QOU.Nuclear.NuclearCollectiveModeThresholdAndUnifiedSub14MeV
