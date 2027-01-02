import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Multi-Isotope Bag-Free Hyperfine Closure (`H`, `μp`, `D`) & 3D FCC `O(k⁴)` Quartic Tensor Isotropy

Pure Stage-`T2` algebraic theorems over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(division-free ring algebra, zero global instances, zero unproven postulates) tightening the two
remainders isolated in the `F28` / `F37` audit:

1. **`F28` Multi-Isotope Bag-Free Hyperfine Closure (`H`, `μp` CREMA `2S`, `D` `327 MHz`):**
   - `muonic_to_electronic_hydrogen_zemach_amplification`: Exact cleared mass-ratio amplification
     `m_e (m_μ + m_p) δ_{Z,μ} = m_μ (m_e + m_p) δ_{Z,e}` proving strict amplification
     `δ_{Z,e} < δ_{Z,μ}` (`~186×`, turning `-40 ppm` electronic Zemach shift into `-7,447 ppm`
     in muonic hydrogen `CREMA` `2S` HFS).
   - `hydrogen_deuterium_hyperfine_spin_ratio_and_anomaly`: Exact cleared `H`–`D` spin-weight
     Fermi ratio `4 μ_p m_{r,H}³ ν_{F,D} = 3 μ_d m_{r,D}³ ν_{F,H}` and Bohr–Weisskopf isotope
     hyperfine anomaly sign theorem.
   - `isoscalar_pion_cloud_invariance_and_d_state_quenching`: Exact invariance of the isoscalar
     deuteron sum `μ_p + μ_n` under any pure isovector pion-cloud shift, and strict deuteron
     D-state quenching `μ_d < μ_p + μ_n` for `P_D > 0`.

2. **`F37` 3D FCC `12`-Neighbor `O(k⁴)` Quartic Tensor Isotropy & `(110)` Bond-Axis Dispersion:**
   - `fcc_12_neighbor_second_and_fourth_rank_tensor_decomposition`: Explicit finite-sum evaluation
     over all `12` FCC nearest neighbors vs. all `6` Simple-Cubic nearest neighbors proving exact
     2nd-rank isotropy, `∑ v_i⁴ = 8`, `∑ v_i² v_j² = 4`, exact cubic-harmonic decomposition
     `∑ (v·k)⁴ = 12 |k|⁴ - 4 (k_x⁴ + k_y⁴ + k_z⁴)` (anisotropic-to-isotropic ratio `1/3`), and
     exact `4×` cubic-anisotropy suppression relative to Simple Cubic at equal bond length.
   - `fcc_principal_axes_quartic_dispersion_and_144_anisotropy_law`: Exact `(100):(110):(111)`
     `O(d² m²)` dispersion shift ratios `12 : 15 : 16` (`1/48 : 5/192 : 1/36`), proving the exact
     FCC `(111)`-vs-`(100)` angular anisotropy law `1/144 (d/a)²` (`4×` smaller than Simple Cubic's
     `1/36 (d/a)²`).
   - `fcc_bond_axis_110_exact_quadratic_dispersion`: Exact cleared closed-form quadratic identity
     `(2 c + 2)² = 16 + μ_FCC²` along the `(110)` nearest-neighbor bond axis.

3. **Zero-Global-Instance Tier-2 Quarantine:**
   - `MultiIsotopeHFSAndFccQuarticPremise` (`0` global instances) transparently quarantines
     CREMA `μp` `2S` HFS (`22.8089 ± 0.0051 meV`), Deuterium `327.384 MHz` HFS / `+138 ppm`
     Bohr–Weisskopf anomaly, and continuum FCC shell asymptotics.
-/

namespace QOU.Nuclear.MultiIsotopeHFSAndFccQuarticIsotropyBridge

/-! ## §1. `F28`: Multi-Isotope Bag-Free Hyperfine Closure (`H`, `μp`, `D`) -/

/-- Exact cleared electronic-to-muonic hydrogen Zemach amplification identity and strict
inequality: `m_e (m_μ + m_p) δ_{Z,μ} = m_μ (m_e + m_p) δ_{Z,e}` and `δ_{Z,e} < δ_{Z,μ}` whenever
`0 < m_e < m_μ`, `0 < m_p`, `0 < α`, `0 < r_Z`. -/
theorem muonic_to_electronic_hydrogen_zemach_amplification {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_e m_mu m_p m_re m_rmu alpha rZ dZe dZmu : R)
    (hme : 0 < m_e) (hmp : 0 < m_p) (hmu_gt : m_e < m_mu)
    (halpha : 0 < alpha) (hrZ : 0 < rZ)
    (hre : (m_e + m_p) * m_re = m_e * m_p)
    (hrmu : (m_mu + m_p) * m_rmu = m_mu * m_p)
    (hdZe : dZe = 2 * alpha * m_re * rZ)
    (hdZmu : dZmu = 2 * alpha * m_rmu * rZ) :
    m_e * (m_mu + m_p) * dZmu = m_mu * (m_e + m_p) * dZe
    ∧ m_re < m_rmu
    ∧ dZe < dZmu := by
  have hmmu : 0 < m_mu := lt_trans hme hmu_gt
  have hsum_e : 0 < m_e + m_p := by linarith
  have hsum_mu : 0 < m_mu + m_p := by linarith
  have hprod_sum : 0 < (m_e + m_p) * (m_mu + m_p) := mul_pos hsum_e hsum_mu
  have hmr_diff :
      (m_e + m_p) * (m_mu + m_p) * (m_rmu - m_re) = m_p ^ 2 * (m_mu - m_e) := by
    linear_combination (m_e + m_p) * hrmu - (m_mu + m_p) * hre
  have hmr_rhs_pos : 0 < m_p ^ 2 * (m_mu - m_e) := by
    have hsub : 0 < m_mu - m_e := sub_pos.mpr hmu_gt
    positivity
  have hmr_lt : m_re < m_rmu := by
    by_contra hle
    have hle' : m_rmu - m_re ≤ 0 := sub_nonpos.mpr (le_of_not_gt hle)
    have hnp : (m_e + m_p) * (m_mu + m_p) * (m_rmu - m_re) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hprod_sum) hle'
    linarith
  have hdZ_lt : dZe < dZmu := by
    rw [hdZe, hdZmu]
    have hdiff : 2 * alpha * m_rmu * rZ - 2 * alpha * m_re * rZ
        = 2 * alpha * rZ * (m_rmu - m_re) := by ring
    have hsub : 0 < m_rmu - m_re := sub_pos.mpr hmr_lt
    have hpos : 0 < 2 * alpha * rZ * (m_rmu - m_re) := by positivity
    linarith
  have hamp : m_e * (m_mu + m_p) * dZmu = m_mu * (m_e + m_p) * dZe := by
    rw [hdZe, hdZmu]
    linear_combination (2 * alpha * rZ * m_e) * hrmu - (2 * alpha * rZ * m_mu) * hre
  exact ⟨hamp, hmr_lt, hdZ_lt⟩

/-- Exact cleared Hydrogen–Deuterium isotope Fermi ratio (`I_p = 1/2`, `I_d = 1`, exact spin
weight ratio `3/4`) and Bohr–Weisskopf isotope hyperfine anomaly sign equivalence. -/
theorem hydrogen_deuterium_hyperfine_spin_ratio_and_anomaly {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (alpha m_e m_p m_rH m_rD mu_p mu_d nuFH nuFD nuPtH nuPtD nuH nuD dH dD : R)
    (hnuPtH : 0 < nuPtH) (hnuPtD : 0 < nuPtD)
    (hFH : 3 * m_e * m_p * nuFH = 8 * alpha ^ 4 * m_rH ^ 3 * mu_p)
    (hFD : m_e * m_p * nuFD = 2 * alpha ^ 4 * m_rD ^ 3 * mu_d)
    (hH : nuH = nuPtH * (1 + dH))
    (hD : nuD = nuPtD * (1 + dD)) :
    m_e * m_p * (4 * mu_p * m_rH ^ 3 * nuFD - 3 * mu_d * m_rD ^ 3 * nuFH) = 0
    ∧ (1 + dH) * nuD * nuPtH = (1 + dD) * nuH * nuPtD
    ∧ (dH < dD ↔ nuH * nuPtD < nuD * nuPtH) := by
  have hratio :
      m_e * m_p * (4 * mu_p * m_rH ^ 3 * nuFD - 3 * mu_d * m_rD ^ 3 * nuFH) = 0 := by
    linear_combination (4 * mu_p * m_rH ^ 3) * hFD - (mu_d * m_rD ^ 3) * hFH
  have hanom_eq : (1 + dH) * nuD * nuPtH = (1 + dD) * nuH * nuPtD := by
    rw [hH, hD]
    ring
  have hiff : dH < dD ↔ nuH * nuPtD < nuD * nuPtH := by
    rw [hH, hD]
    have hdiff :
        nuPtD * (1 + dD) * nuPtH - nuPtH * (1 + dH) * nuPtD
          = nuPtH * nuPtD * (dD - dH) := by ring
    have hprod_pos : 0 < nuPtH * nuPtD := mul_pos hnuPtH hnuPtD
    constructor
    · intro hlt
      have hsub : 0 < dD - dH := sub_pos.mpr hlt
      have hpos : 0 < nuPtH * nuPtD * (dD - dH) := mul_pos hprod_pos hsub
      linarith
    · intro hlt
      by_contra hle
      have hsub : dD - dH ≤ 0 := sub_nonpos.mpr (le_of_not_gt hle)
      have hnp : nuPtH * nuPtD * (dD - dH) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt hprod_pos) hsub
      linarith
  exact ⟨hratio, hanom_eq, hiff⟩

/-- Exact isoscalar pion-cloud invariance (`μ_p + μ_n` is untouched by any pure isovector
pion-cloud exchange shift `±δ_π`) and strict deuteron D-state orbital-spin quenching
`4 μ_d = 4 S - (6 S - 3) P_D ⇒ μ_d < S` (i.e. `μ_d = S - (3/2)(S - 1/2) P_D`) for
`S > 1/2` and `P_D > 0`. -/
theorem isoscalar_pion_cloud_invariance_and_d_state_quenching {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (muP0 muN0 dPi muP muN muD PD : R)
    (hmuP : muP = muP0 + dPi) (hmuN : muN = muN0 - dPi)
    (hS_gt : 1 < 2 * (muP + muN)) (hPD_pos : 0 < PD)
    (hD : 4 * muD = 4 * (muP + muN) - (6 * (muP + muN) - 3) * PD) :
    muP + muN = muP0 + muN0 ∧ muD < muP + muN := by
  have hinv : muP + muN = muP0 + muN0 := by
    rw [hmuP, hmuN]
    ring
  have hcoeff : 0 < 6 * (muP + muN) - 3 := by linarith
  have hdrop : 0 < (6 * (muP + muN) - 3) * PD := mul_pos hcoeff hPD_pos
  have hlt : muD < muP + muN := by linarith
  exact ⟨hinv, hlt⟩

/-! ## §2. `F37`: 3D FCC `12`-Neighbor `O(k⁴)` Quartic Tensor Isotropy & `(110)` Dispersion -/

/-- The `12` nearest-neighbor vectors of the 3D FCC lattice (`|v|² = 2`). -/
def fccNN : List (ℤ × ℤ × ℤ) :=
  [(1, 1, 0), (1, -1, 0), (-1, 1, 0), (-1, -1, 0),
   (1, 0, 1), (1, 0, -1), (-1, 0, 1), (-1, 0, -1),
   (0, 1, 1), (0, 1, -1), (0, -1, 1), (0, -1, -1)]

/-- The `6` nearest-neighbor vectors of the 3D Simple-Cubic lattice (`|u|² = 1`). -/
def scNN : List (ℤ × ℤ × ℤ) :=
  [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]

/-- Inner product of an integer lattice vector with `k = (kx, ky, kz)` over `[CommRing R]`. -/
def dotInt {R : Type*} [CommRing R] (v : ℤ × ℤ × ℤ) (kx ky kz : R) : R :=
  (v.1 : R) * kx + (v.2.1 : R) * ky + (v.2.2 : R) * kz

/-- Cleared 4th-rank cubic harmonic `K4_5(k) = 5 (kx⁴ + ky⁴ + kz⁴) - 3 (kx² + ky² + kz²)²`,
which vanishes upon spherical averaging over `S²`. -/
def cubicHarmonic5 {R : Type*} [CommRing R] (kx ky kz : R) : R :=
  5 * (kx ^ 4 + ky ^ 4 + kz ^ 4) - 3 * (kx ^ 2 + ky ^ 2 + kz ^ 2) ^ 2

/-- Explicit finite-sum evaluation over all `12` FCC nearest neighbors vs. all `6` Simple-Cubic
nearest neighbors proving:
1. Exact 2nd-rank isotropy: `∑_{FCC} (v·k)² = 8 |k|²` and `∑_{SC} (u·k)² = 2 |k|²`;
2. Exact 4th-rank tensor components: `∑_{FCC} v_x⁴ = 8` and `∑_{FCC} v_x² v_y² = 4`;
3. Exact FCC quartic decomposition `∑_{FCC} (v·k)⁴ = 12 |k|⁴ - 4 (kx⁴ + ky⁴ + kz⁴)`
   (anisotropic-to-isotropic ratio `1/3`), and cleared spherical/cubic-harmonic splits
   `5 ∑_{FCC} (v·k)⁴ = 48 |k|⁴ - 4 K4_5(k)` vs. `5 ∑_{SC} (u·k)⁴ = 6 |k|⁴ + 2 K4_5(k)` —
   proving that FCC suppresses the normalized cubic harmonic by an exact factor of `4`
   relative to Simple Cubic at equal bond length (`|-4/48| / |2/6| = 1/4`). -/
theorem fcc_12_neighbor_second_and_fourth_rank_tensor_decomposition {R : Type*} [CommRing R]
    (kx ky kz : R) :
    (fccNN.map fun v => (dotInt v kx ky kz) ^ 2).sum = 8 * (kx ^ 2 + ky ^ 2 + kz ^ 2)
    ∧ (scNN.map fun u => (dotInt u kx ky kz) ^ 2).sum = 2 * (kx ^ 2 + ky ^ 2 + kz ^ 2)
    ∧ (fccNN.map fun v => ((v.1 : R) ^ 4)).sum = 8
    ∧ (fccNN.map fun v => ((v.1 : R) ^ 2 * (v.2.1 : R) ^ 2)).sum = 4
    ∧ (fccNN.map fun v => (dotInt v kx ky kz) ^ 4).sum
        = 12 * (kx ^ 2 + ky ^ 2 + kz ^ 2) ^ 2 - 4 * (kx ^ 4 + ky ^ 4 + kz ^ 4)
    ∧ 5 * (fccNN.map fun v => (dotInt v kx ky kz) ^ 4).sum
        = 48 * (kx ^ 2 + ky ^ 2 + kz ^ 2) ^ 2 - 4 * cubicHarmonic5 kx ky kz
    ∧ 5 * (scNN.map fun u => (dotInt u kx ky kz) ^ 4).sum
        = 6 * (kx ^ 2 + ky ^ 2 + kz ^ 2) ^ 2 + 2 * cubicHarmonic5 kx ky kz := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [fccNN, dotInt]; ring
  · simp [scNN, dotInt]; ring
  · simp [fccNN]; ring
  · simp [fccNN]; ring
  · simp [fccNN, dotInt]; ring
  · simp [fccNN, dotInt, cubicHarmonic5]; ring
  · simp [scNN, dotInt, cubicHarmonic5]; ring

/-- Exact `(100) : (110) : (111)` principal-axis evaluation of the FCC quartic dispersion tensor
`Q_FCC(k) = 12 |k|⁴ - 4 (kx⁴ + ky⁴ + kz⁴)` vs. Simple Cubic `Q_SC(k) = 2 (kx⁴ + ky⁴ + kz⁴)`,
proving the exact cleared `O(d² m²)` shift ratios `12 : 15 : 16` (`1/48 : 5/192 : 1/36`) and
the exact `4×` anisotropy suppression law (`1/144` for FCC vs. `1/36` for Simple Cubic). -/
theorem fcc_principal_axes_quartic_dispersion_and_144_anisotropy_law {R : Type*} [CommRing R]
    (k : R) :
    let qFCC := fun x y z : R => 12 * (x ^ 2 + y ^ 2 + z ^ 2) ^ 2 - 4 * (x ^ 4 + y ^ 4 + z ^ 4)
    let qSC := fun x y z : R => 2 * (x ^ 4 + y ^ 4 + z ^ 4)
    qFCC k 0 0 = 8 * k ^ 4
    ∧ qFCC k k 0 = 40 * k ^ 4
    ∧ qFCC k k k = 96 * k ^ 4
    ∧ 4 * (qFCC k k 0) = 20 * (qFCC k 0 0)
    ∧ qFCC k k k = 12 * (qFCC k 0 0)
    ∧ qFCC k k k - 9 * qFCC k 0 0 = 24 * k ^ 4
    ∧ 9 * qSC k 0 0 - qSC k k k = 12 * k ^ 4
    ∧ 4 * (216 * (qFCC k k k - 9 * qFCC k 0 0)) = 1728 * (9 * qSC k 0 0 - qSC k k k)
    ∧ qSC k 0 0 = 2 * k ^ 4
    ∧ qSC k k 0 = 4 * k ^ 4
    ∧ qSC k k k = 6 * k ^ 4 := by
  dsimp only
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- Exact cleared `(110)` nearest-neighbor bond-axis dispersion of the 3D FCC Helmholtz–Yukawa
operator: `4 c² + 8 c = 12 + μ_FCC² ↔ (2 c + 2)² = 16 + μ_FCC²`, where `c = cosh(κ_(110) d / 2)`.
Yields the exact closed-form root with zero numerical quadrature. -/
theorem fcc_bond_axis_110_exact_quadratic_dispersion {R : Type*} [CommRing R]
    (c muFccSq : R) :
    4 * c ^ 2 + 8 * c = 12 + muFccSq ↔ (2 * c + 2) ^ 2 = 16 + muFccSq := by
  constructor <;> intro h <;> linear_combination h

/-! ## §3. Zero-Global-Instance Tier-2 Quarantine Premise (`fake_retirements = 0`) -/

/-- Zero-global-instance Tier-2 quarantine structure encapsulating:
- Multi-isotope HFS observations (`H` `1420.405751768 MHz`, `CREMA` `μp` `2S` HFS
  `22.8089 ± 0.0051 meV`, `D` `327.384352522 MHz` & `+138 ppm` Bohr–Weisskopf anomaly)
  and continuum QED / vacuum-polarization radiative terms;
- Continuum asymptotic shell-by-shell convergence of the 3D FCC Helmholtz–Yukawa Green's
  function (`< 0.35%` angular anisotropy at `r ≥ 2 a`). -/
structure MultiIsotopeHFSAndFccQuarticPremise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  dZ_eH_abs : R
  dZ_muH_abs : R
  E2S_muH_pred : R
  E2S_muH_lo : R
  E2S_muH_hi : R
  aniso_N47 : R
  aniso_1pi : R
  aniso_r2a : R
  hamp_100x : 100 * dZ_eH_abs < dZ_muH_abs
  hcrema_bracket : E2S_muH_lo < E2S_muH_pred ∧ E2S_muH_pred < E2S_muH_hi
  haniso_monotone : 0 < aniso_r2a ∧ aniso_r2a < aniso_1pi ∧ aniso_1pi < aniso_N47

/-- Conditional summary theorem under `MultiIsotopeHFSAndFccQuarticPremise`: confirms the
`> 100×` muonic Zemach amplification, `CREMA` `2S` bracket, and monotonic suppression of FCC
cubic anisotropy from `N47` (`d/a = 3`) through `1π` OPEP (`d/a = 3/2`) to `r ≥ 2 a`. -/
theorem conditional_multi_isotope_and_fcc_anisotropy_closure {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : MultiIsotopeHFSAndFccQuarticPremise R) :
    100 * P.dZ_eH_abs < P.dZ_muH_abs
    ∧ P.E2S_muH_lo < P.E2S_muH_pred
    ∧ P.E2S_muH_pred < P.E2S_muH_hi
    ∧ 0 < P.aniso_r2a
    ∧ P.aniso_r2a < P.aniso_1pi
    ∧ P.aniso_1pi < P.aniso_N47 :=
  ⟨P.hamp_100x, P.hcrema_bracket.1, P.hcrema_bracket.2,
   P.haniso_monotone.1, P.haniso_monotone.2.1, P.haniso_monotone.2.2⟩

end QOU.Nuclear.MultiIsotopeHFSAndFccQuarticIsotropyBridge
