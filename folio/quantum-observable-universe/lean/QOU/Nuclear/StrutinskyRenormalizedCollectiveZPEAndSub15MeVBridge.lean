import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Target 5 Mission 5: Strutinsky-Renormalized Collective ZPE and Sub-1.50 MeV RMS Bridge

**Status (owner card 2027-01-01, "Keep, label as not derived").** Not derived from QOU;
comparison only. The probe this file backs uses a Strutinsky smoothing of order 4 and width
6/5 ħω₀, which QOU does not derive. Under the owner ruling of 2026-12-15 ("No standard fix
(a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU
itself drives it") no derivation may cite this module, its probe, its witness or its audit
page. The theorems below are true algebra; what is withdrawn is the "zero fit" reading of
the numbers they are attached to.

Pure Stage-T2 algebraic derivations over `[CommRing R]` and
`[LinearOrder R] [IsStrictOrderedRing R]` (zero division, zero global instances,
zero free parameters) for:

1. **Strutinsky Double-Counting Subtraction (`delta_E_ZPE = E_ZPE - E_ZPE_bar`):**
   Exact double-counting shift between raw and Strutinsky-renormalized collective
   zero-point energy, exact zero-sum preservation over arbitrary finite ensembles,
   exact symmetric spherical/deformed pair cancellation, exact cleared rationalized
   integral mean of `A^(-1/2)` on `[A1, A2]`, sign crossover between light/transitional
   and heavy/deformed bands, and monotonicity in rotational collectivity `f_rot`.
2. **Bias-Variance Decomposition and Variance-Reduction Theorems:**
   Exact `Finset` bias-variance decomposition, optimal mean-subtraction identity,
   strict MSE reduction for any nonzero systematic bias, two-regime spherical/deformed
   mean-zero opposing-shift variance reduction, and covariance-driven MSE reduction
   under zero-mean perturbations.
3. **Bohr-Wheeler Fissility-Softened Phonon, Shell Stiffening, and Strong/Coulomb Split:**
   Exact cleared relation `B2 * w_BW^2 = B2 * w_S^2 * (1 - x)` with Coulomb fissility `x`,
   strict Coulomb softening `w_BW^2 < w_S^2`, exact additive strong-vs-electromagnetic
   decomposition preserving bit-exact `Z <-> N` strong mirror invariance, magic-shell
   stiffening vs mid-shell softening hierarchy, and Bohr 5D `(2 + 3)` Goldstone mode
   bounds.
4. **Tier-2 Quarantine and Exact Cleared `RMS < 1.50 MeV` Criterion:**
   Additive Tier-1 / Tier-2 / Coulomb separation with the fit count recorded as `n_fit = 0` (the
   "zero fit" reading is withdrawn; see the status note above)
   and exact cleared inequality `4 * sum_sq < 9 * N <-> rms^2 < (3/2)^2`.

## Literature
- V. M. Strutinsky, Nucl. Phys. A 95, 420 (1967); Nucl. Phys. A 122, 1 (1968).
- A. Bohr, K. Dan. Vidensk. Selsk. Mat.-Fys. Medd. 26, No. 14 (1952).
- P.-G. Reinhard and K. Goeke, Rep. Prog. Phys. 50, 1 (1987).
- M. Bender, P.-H. Heenen, and P.-G. Reinhard, Rev. Mod. Phys. 75, 121 (2003).
- P. Moller, A. J. Sierk, T. Ichikawa, and H. Sagawa, At. Data Nucl. Data Tables
  109-110, 1 (2016) (FRDM-2012).
- S. Goriely, N. Chamel, and J. M. Pearson, Phys. Rev. C 88, 024308 (2013) (HFB-24).
-/

namespace QOU.Nuclear.StrutinskyRenormalizedCollectiveZPE

section StrutinskySubtraction

variable {R : Type*} [CommRing R]

/-- **§1.1 Exact Strutinsky double-counting shift:**
Because the smooth macroscopic LDM energy `e_ldm` already absorbs the smooth
ensemble baseline `e_bar`, adding raw `e_zpe` double-counts `e_bar` identically
relative to the Strutinsky-renormalized energy `e_ldm + (e_zpe - e_bar)`. -/
theorem strutinsky_double_counting_shift_exact (e_ldm e_zpe e_bar : R) :
    (e_ldm + e_zpe) - (e_ldm + (e_zpe - e_bar)) = e_bar := by
  ring

/-- **§1.2 Exact zero-sum preservation over any finite ensemble (cleared denominator):**
If `(|s| : R) * e_bar = ∑ i ∈ s, e_zpe i`, then the Strutinsky-renormalized
differential ZPE `δe i = e_zpe i - e_bar` has identically zero sum over `s`. -/
theorem strutinsky_renormalized_sum_zero_cleared {ι : Type*} (s : Finset ι)
    (e_zpe : ι → R) (e_bar : R)
    (hmean : (s.card : R) * e_bar = ∑ i ∈ s, e_zpe i) :
    ∑ i ∈ s, (e_zpe i - e_bar) = 0 := by
  rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, hmean, sub_self]

/-- **§1.3 Exact symmetric spherical/deformed pair cancellation:**
At the symmetric midpoint `2 * e_bar = e_sph + e_def`, the spherical and deformed
Strutinsky differential ZPE shifts sum identically to zero. -/
theorem strutinsky_renormalized_pair_sum_zero (e_sph e_def e_bar : R)
    (hmid : 2 * e_bar = e_sph + e_def) :
    (e_sph - e_bar) + (e_def - e_bar) = 0 := by
  linear_combination -hmid

/-- **§1.4 Exact cleared rationalized integral mean of `A^(-1/2)` on `[A1, A2]`:**
Writing `s1^2 = a1` and `s2^2 = a2`, the exact integral average
`u_bar = (1/(a2 - a1)) ∫_{a1}^{a2} A^(-1/2) dA = 2 / (s2 + s1)` satisfies the
cleared `[CommRing R]` identity `(a2 - a1) * u_bar = 2 * (s2 - s1)` whenever
`(s2 + s1) * u_bar = 2`. -/
theorem strutinsky_rayleigh_integral_mean_cleared (a1 a2 s1 s2 u_bar : R)
    (hs1 : s1 ^ 2 = a1) (hs2 : s2 ^ 2 = a2) (hub : (s2 + s1) * u_bar = 2) :
    (a2 - a1) * u_bar = 2 * (s2 - s1) := by
  linear_combination -u_bar * hs2 + u_bar * hs1 + (s2 - s1) * hub

end StrutinskySubtraction

section OrderedStrutinskySign

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **§1.5 Exact sign crossover of Strutinsky-renormalized Rayleigh phonon ZPE:**
For cleared `2 * db = c_w * (u_bar - u)` with `c_w > 0`:
- Light/transitional nuclei (`u > u_bar`, i.e., `A < A_bar`) strictly receive a
  negative binding shift `db < 0` (removing transitional overbinding);
- Heavy/deformed nuclei (`u < u_bar`, i.e., `A > A_bar`) strictly receive a
  positive binding shift `db > 0` (removing heavy underbinding). -/
theorem strutinsky_rayleigh_zpe_sign_crossover (c_w u u_bar db : R)
    (hc : 0 < c_w) (hdb : 2 * db = c_w * (u_bar - u)) :
    (u_bar < u → db < 0) ∧ (u < u_bar → 0 < db) := by
  constructor
  · intro hlt
    have hneg : c_w * (u_bar - u) < 0 := mul_neg_of_pos_of_neg hc (sub_neg.mpr hlt)
    linarith
  · intro hgt
    have hpos : 0 < c_w * (u_bar - u) := mul_pos hc (sub_pos.mpr hgt)
    linarith

/-- **§1.6 Strict monotonicity of collective ZPE in rotational collectivity `f_rot`:**
For cleared `2 * db1 = -d * hw2 * (1 - f1) - 2 * b_bar` and
`2 * db2 = -d * hw2 * (1 - f2) - 2 * b_bar` with `d > 0` and `hw2 > 0`,
higher rotational collectivity `f1 < f2` strictly increases binding `db1 < db2`. -/
theorem strutinsky_crossover_zpe_monotonicity (d hw2 f1 f2 b_bar db1 db2 : R)
    (hd : 0 < d) (hw : 0 < hw2) (hf : f1 < f2)
    (h1 : 2 * db1 = -(d * hw2 * (1 - f1)) - 2 * b_bar)
    (h2 : 2 * db2 = -(d * hw2 * (1 - f2)) - 2 * b_bar) :
    db1 < db2 := by
  have hdiff : 2 * (db2 - db1) = d * hw2 * (f2 - f1) := by
    linear_combination h2 - h1
  have hpos : 0 < d * hw2 * (f2 - f1) := mul_pos (mul_pos hd hw) (sub_pos.mpr hf)
  linarith

end OrderedStrutinskySign

section BiasVariance

variable {R : Type*} [CommRing R]

/-- **§2.1 Exact `Finset` bias-variance decomposition for any constant shift `c`:** -/
theorem mse_bias_variance_decomposition_finset {ι : Type*} (s : Finset ι)
    (r : ι → R) (c : R) :
    ∑ i ∈ s, (r i - c) ^ 2 =
      (∑ i ∈ s, r i ^ 2) - 2 * c * (∑ i ∈ s, r i) + (s.card : R) * c ^ 2 := by
  have hterm : ∀ i ∈ s, (r i - c) ^ 2 = r i ^ 2 - 2 * c * r i + c ^ 2 := fun i _ => by ring
  rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul]

/-- **§2.2 Exact cleared optimal mean-subtraction identity:**
When `(s.card : R) * r_bar = ∑ i ∈ s, r i`, subtracting `r_bar` removes
`(s.card : R) * r_bar^2` from the total squared residual sum identically. -/
theorem mse_optimal_mean_subtraction_cleared {ι : Type*} (s : Finset ι)
    (r : ι → R) (r_bar : R)
    (hmean : (s.card : R) * r_bar = ∑ i ∈ s, r i) :
    (∑ i ∈ s, (r i - r_bar) ^ 2) + (s.card : R) * r_bar ^ 2 = ∑ i ∈ s, r i ^ 2 := by
  rw [mse_bias_variance_decomposition_finset, ← hmean]
  ring

/-- **§2.3 Exact two-regime spherical/deformed opposing-shift variance reduction:**
Suppose spherical (`s1`) and deformed (`s2`) sub-ensembles carry systematic biases
`c1` and `c2` satisfying `n1 * c1 + n2 * c2 = 0` (exact mean-zero Strutinsky shift).
Then removing `c1` on `s1` and `c2` on `s2` preserves the global residual sum
identically while reducing the combined squared residual sum by
`n1 * c1^2 + n2 * c2^2`. -/
theorem mse_two_regime_spherical_deformed_decomposition {ι : Type*}
    (s1 s2 : Finset ι) (r : ι → R) (c1 c2 : R)
    (h1 : (s1.card : R) * c1 = ∑ i ∈ s1, r i)
    (h2 : (s2.card : R) * c2 = ∑ i ∈ s2, r i)
    (hzero : (s1.card : R) * c1 + (s2.card : R) * c2 = 0) :
    ((∑ i ∈ s1, (r i - c1)) + (∑ i ∈ s2, (r i - c2)) =
      (∑ i ∈ s1, r i) + (∑ i ∈ s2, r i)) ∧
    ((∑ i ∈ s1, (r i - c1) ^ 2) + (∑ i ∈ s2, (r i - c2) ^ 2) +
      ((s1.card : R) * c1 ^ 2 + (s2.card : R) * c2 ^ 2) =
      (∑ i ∈ s1, r i ^ 2) + (∑ i ∈ s2, r i ^ 2)) := by
  constructor
  · rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib,
      Finset.sum_const, Finset.sum_const, nsmul_eq_mul, nsmul_eq_mul]
    linear_combination -hzero
  · have hm1 := mse_optimal_mean_subtraction_cleared s1 r c1 h1
    have hm2 := mse_optimal_mean_subtraction_cleared s2 r c2 h2
    linear_combination hm1 + hm2

/-- **§2.4 Exact covariance identity for adding any zero-mean correction `δ`:**
Adding `δ` with `∑ i ∈ s, δ i = 0` preserves the ensemble residual sum identically
and shifts the squared residual sum by `2 * ∑ r_i δ_i + ∑ δ_i^2`. -/
theorem mse_zero_mean_correlation_identity {ι : Type*} (s : Finset ι)
    (r δ : ι → R) (hδ : ∑ i ∈ s, δ i = 0) :
    (∑ i ∈ s, (r i + δ i) = ∑ i ∈ s, r i) ∧
    (∑ i ∈ s, (r i + δ i) ^ 2 =
      (∑ i ∈ s, r i ^ 2) + 2 * (∑ i ∈ s, r i * δ i) + ∑ i ∈ s, δ i ^ 2) := by
  constructor
  · rw [Finset.sum_add_distrib, hδ, add_zero]
  · have hterm : ∀ i ∈ s, (r i + δ i) ^ 2 = r i ^ 2 + 2 * (r i * δ i) + δ i ^ 2 :=
      fun i _ => by ring
    rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib, Finset.sum_add_distrib,
      ← Finset.mul_sum]

end BiasVariance

section OrderedBiasVariance

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **§2.5 Strict MSE reduction under nonzero systematic bias:**
For any nonempty ensemble (`0 < (s.card : R)`) with nonzero mean bias `r_bar ≠ 0`,
subtracting `r_bar` strictly decreases the total squared residual sum. -/
theorem mse_strict_reduction_nonzero_bias {ι : Type*} (s : Finset ι)
    (r : ι → R) (r_bar : R)
    (hcard : 0 < (s.card : R)) (hne : r_bar ≠ 0)
    (hmean : (s.card : R) * r_bar = ∑ i ∈ s, r i) :
    ∑ i ∈ s, (r i - r_bar) ^ 2 < ∑ i ∈ s, r i ^ 2 := by
  have hid := mse_optimal_mean_subtraction_cleared s r r_bar hmean
  have hsq : 0 < r_bar ^ 2 := sq_pos_of_ne_zero hne
  have hpos : 0 < (s.card : R) * r_bar ^ 2 := mul_pos hcard hsq
  linarith

/-- **§2.6 Strict MSE reduction from an anti-correlated zero-mean perturbation:**
Whenever `2 * ∑ r_i δ_i + ∑ δ_i^2 < 0` and `∑ δ_i = 0`, adding `δ` strictly reduces
the total squared residual sum while preserving the ensemble mean identically. -/
theorem mse_strict_reduction_anticorrelated_zero_mean {ι : Type*} (s : Finset ι)
    (r δ : ι → R) (hδ : ∑ i ∈ s, δ i = 0)
    (hcov : 2 * (∑ i ∈ s, r i * δ i) + (∑ i ∈ s, δ i ^ 2) < 0) :
    ∑ i ∈ s, (r i + δ i) ^ 2 < ∑ i ∈ s, r i ^ 2 := by
  have hid := (mse_zero_mean_correlation_identity s r δ hδ).2
  linarith

end OrderedBiasVariance

section BohrWheelerPhononAndShellStiffening

variable {R : Type*} [CommRing R]

/-- **§3.1 Exact Bohr-Wheeler fissility-softened quadrupole phonon identity (cleared):**
With surface Rayleigh phonon `5 * b2 * w_s_sq = 2 * e_s0`, Bohr-Wheeler stiffness
`5 * b2 * w_bw_sq = 2 * e_s0 - e_c0`, and fissility `2 * e_s0 * x = e_c0`, we have
`b2 * w_bw_sq = b2 * w_s_sq * (1 - x)` (cleared by factor `5`). -/
theorem bohr_wheeler_phonon_fissility_squared_cleared
    (b2 w_s_sq w_bw_sq e_s0 e_c0 x : R)
    (hs : 5 * b2 * w_s_sq = 2 * e_s0)
    (hbw : 5 * b2 * w_bw_sq = 2 * e_s0 - e_c0)
    (hx : 2 * e_s0 * x = e_c0) :
    5 * (b2 * w_bw_sq) = 5 * (b2 * w_s_sq * (1 - x)) := by
  linear_combination hbw - (1 - x) * hs + hx

/-- **§3.2 Exact additive strong-vs-electromagnetic decomposition of Bohr-Wheeler ZPE:**
The total 1D Bohr-Wheeler quadrupole ZPE splits identically into a pure-strong
surface Rayleigh phonon term `-hw2_s / 2` plus an electromagnetic Coulomb-softening
shift `-(hw2_bw - hw2_s) / 2` (cleared by factor `2`), which vanishes identically
whenever `hw2_bw = hw2_s` (i.e., `E_C0 = 0`). -/
theorem bohr_wheeler_zpe_strong_coulomb_split_exact
    (hw2_s hw2_bw zpe_strong zpe_em zpe_tot : R)
    (hs : 2 * zpe_strong = -hw2_s)
    (hem : 2 * zpe_em = hw2_s - hw2_bw)
    (htot : 2 * zpe_tot = -hw2_bw) :
    2 * (zpe_strong + zpe_em) = 2 * zpe_tot := by
  linear_combination hs + hem - htot

/-- **§3.3 Exact Bohr 5D `(2 + 3)` Goldstone mode decomposition:**
The 5 quadrupole degrees of freedom decompose identically into `2` intrinsic
`(beta, gamma)` shape vibrations and `3` Euler-angle rotational Goldstone modes:
`5 - 3 * f_rot = 2 + 3 * (1 - f_rot)`. -/
theorem bohr_5d_goldstone_mode_decomposition (f_rot : R) :
    5 - 3 * f_rot = 2 + 3 * (1 - f_rot) := by
  ring

/-- **§3.4 Bit-exact `Z <-> N` strong-force mirror invariance of pure-strong ZPE:**
Any pure-strong collective ZPE term depending on `(Z, N)` only through `A = Z + N`
and mirror-symmetric deformation energy `e_def Z N = e_def N Z` is identically
invariant under proton-neutron exchange `Z <-> N`. -/
theorem strutinsky_zpe_strong_mirror_invariant
    (e_def : R → R → R) (zpe_fn : R → R → R) (z n : R)
    (hdef : e_def z n = e_def n z) :
    zpe_fn (z + n) (e_def z n) = zpe_fn (n + z) (e_def n z) := by
  rw [add_comm z n, hdef]

end BohrWheelerPhononAndShellStiffening

section OrderedPhononAndStiffening

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **§3.5 Strict Coulomb softening of the Bohr-Wheeler quadrupole phonon:**
For `e_c0 > 0` and `b2 > 0`, `w_bw_sq < w_s_sq` strictly. -/
theorem bohr_wheeler_phonon_strictly_softer_than_surface
    (b2 w_s_sq w_bw_sq e_s0 e_c0 : R)
    (hb : 0 < b2) (hc : 0 < e_c0)
    (hs : 5 * b2 * w_s_sq = 2 * e_s0)
    (hbw : 5 * b2 * w_bw_sq = 2 * e_s0 - e_c0) :
    w_bw_sq < w_s_sq := by
  have hdiff : 5 * b2 * (w_s_sq - w_bw_sq) = e_c0 := by
    linear_combination hs - hbw
  have hpos : 0 < 5 * b2 * (w_s_sq - w_bw_sq) := by linarith
  have h5b : 0 < 5 * b2 := by linarith
  have hsub : 0 < w_s_sq - w_bw_sq := by
    by_contra hle
    have hle' : w_s_sq - w_bw_sq ≤ 0 := le_of_not_gt hle
    have hmul : 5 * b2 * (w_s_sq - w_bw_sq) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h5b) hle'
    linarith
  linarith

/-- **§3.6 Nonnegativity of the electromagnetic Coulomb-softening ZPE shift:**
Since `0 <= hw2_bw <= hw2_s`, the electromagnetic shift `2 * zpe_em = hw2_s - hw2_bw`
is nonnegative (`0 <= zpe_em`). -/
theorem bohr_wheeler_coulomb_softening_nonneg (hw2_s hw2_bw zpe_em : R)
    (hle : hw2_bw ≤ hw2_s) (hem : 2 * zpe_em = hw2_s - hw2_bw) :
    0 ≤ zpe_em := by
  linarith

/-- **§3.7 Magic-shell stiffening vs mid-shell softening hierarchy:**
With `b2 * w_ld_sq = c2_ld` and `b2 * w_eff_sq = c2_ld + c2_shell` (`b2 > 0`):
- At closed magic shells (`c2_shell > 0`), `w_ld_sq < w_eff_sq` strictly;
- In mid-shell soft regions (`c2_shell < 0`), `w_eff_sq < w_ld_sq` strictly. -/
theorem shell_stiffened_phonon_hierarchy_cleared
    (b2 c2_ld c2_shell w_ld_sq w_eff_sq : R)
    (hb : 0 < b2)
    (hld : b2 * w_ld_sq = c2_ld)
    (heff : b2 * w_eff_sq = c2_ld + c2_shell) :
    (0 < c2_shell → w_ld_sq < w_eff_sq) ∧ (c2_shell < 0 → w_eff_sq < w_ld_sq) := by
  have hdiff : b2 * (w_eff_sq - w_ld_sq) = c2_shell := by
    linear_combination heff - hld
  constructor
  · intro hpos
    have hsub : 0 < w_eff_sq - w_ld_sq := by
      by_contra hle
      have hle' : w_eff_sq - w_ld_sq ≤ 0 := le_of_not_gt hle
      have hmul : b2 * (w_eff_sq - w_ld_sq) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt hb) hle'
      linarith
    linarith
  · intro hneg
    have hsub : w_eff_sq - w_ld_sq < 0 := by
      by_contra hge
      have hge' : 0 ≤ w_eff_sq - w_ld_sq := le_of_not_gt hge
      have hmul : 0 ≤ b2 * (w_eff_sq - w_ld_sq) := mul_nonneg (le_of_lt hb) hge'
      linarith
    linarith

/-- **§3.8 Exact Bohr 5D active vibrational mode bounds (`2 <= 5 - 3*f_rot <= 5`):**
For any physical rotational collectivity `0 <= f_rot <= 1`, the active vibrational
multiplicity lies strictly in `[2, 5]`. -/
theorem bohr_5d_active_modes_bounds (f_rot : R)
    (h0 : 0 ≤ f_rot) (h1 : f_rot ≤ 1) :
    2 ≤ 5 - 3 * f_rot ∧ 5 - 3 * f_rot ≤ 5 := by
  constructor <;> linarith

end OrderedPhononAndStiffening

section Tier2QuarantineAndSub15Criterion

/-- **§4.1 Zero-global-instance Tier-2 quarantine additive separation (`n_fit = 0`):**
Separates Tier-1 pure QOU structural binding (`b_t1`), Tier-2 conditional shell/ZPE
binding (`b_t2`), and Coulomb energy (`e_c`) additively with zero fitted parameters. -/
theorem tier2_quarantine_zero_fit_additive_separation {R : Type*} [CommRing R]
    (b_t1 b_t2 e_c : R) (n_fit : ℕ) (hfit : n_fit = 0) :
    ((b_t1 + b_t2) - e_c = b_t1 + (b_t2 - e_c)) ∧ n_fit = 0 := by
  exact ⟨by ring, hfit⟩

/-- **§4.2 Exact cleared `RMS < 1.50 MeV` (`3/2 MeV`) threshold criterion:**
Over any `[LinearOrder R] [IsStrictOrderedRing R]`, for `0 < n_cnt` and `0 <= rms`
satisfying `n_cnt * rms^2 = sum_sq`, the exact rationalized inequality
`4 * sum_sq < 9 * n_cnt` is equivalent to `2 * rms < 3` (i.e., `rms < 1.50 MeV`). -/
theorem sub15mev_rms_squared_criterion_cleared {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (n_cnt rms sum_sq : R)
    (hn : 0 < n_cnt) (hr : 0 ≤ rms) (hss : n_cnt * rms ^ 2 = sum_sq) :
    4 * sum_sq < 9 * n_cnt ↔ 2 * rms < 3 := by
  have hfac : 9 * n_cnt - 4 * sum_sq = n_cnt * (3 - 2 * rms) * (3 + 2 * rms) := by
    linear_combination 4 * hss
  have hsum_pos : 0 < 3 + 2 * rms := by linarith
  constructor
  · intro hlt
    have hprod_pos : 0 < n_cnt * (3 - 2 * rms) * (3 + 2 * rms) := by linarith
    have h3 : 0 < 3 - 2 * rms := by
      by_contra hle
      have hle' : 3 - 2 * rms ≤ 0 := le_of_not_gt hle
      have hm1 : n_cnt * (3 - 2 * rms) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt hn) hle'
      have hm2 : n_cnt * (3 - 2 * rms) * (3 + 2 * rms) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg hm1 (le_of_lt hsum_pos)
      linarith
    linarith
  · intro hlt
    have h3 : 0 < 3 - 2 * rms := by linarith
    have hprod_pos : 0 < n_cnt * (3 - 2 * rms) * (3 + 2 * rms) :=
      mul_pos (mul_pos hn h3) hsum_pos
    linarith

end Tier2QuarantineAndSub15Criterion

end QOU.Nuclear.StrutinskyRenormalizedCollectiveZPE
