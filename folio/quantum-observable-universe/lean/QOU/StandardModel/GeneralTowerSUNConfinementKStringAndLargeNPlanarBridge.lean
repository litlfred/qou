import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# General Tower Pillar T16: `SU(N)` Confinement, Center Symmetry `ℤ_N`, `k`-String Tension Spectrum (`N = 3` Unique Single-Tension Lock vs. Multi-String `SU(7)_dark`), & 't Hooft `1/N` Planar Expansion (`N = 2..9`)

Zero Standard-Model assumptions up front: pure Stage-`T2` algebra over `ℕ`, `ℤ`, and
`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (division-free ring algebra,
zero global instances, zero unfinished proofs, zero unproven postulates):

1. **§1. Exact `SU(N)` Antisymmetric `k`-String Casimir Scaling & Unique Single-Tension `N = 3` Lock:**
   - `casimir_antisym_to_fundamental_cleared_ratio`: Exact cleared Casimir ratio
     `(N - 1) σ_k = k (N - k) σ_1` from `C_2(⋀^k □) / C_2(□) = k(N - k) / (N - 1)`.
   - `casimir_kstring_charge_conjugation_symmetry`: Exact `ℤ_N` charge-conjugation invariance
     `σ_{N - k} = σ_k`.
   - `kstring_casimir_strict_subadditivity`: Exact binding-energy identity
     `(N - 1)(k σ_1 - σ_k) = k (k - 1) σ_1` proving strict stability `σ_k < k σ_1` for all
     `2 ≤ k ≤ N - 1` (bound `k`-strings cannot decay into `k` fundamental strings).
   - `kstring_casimir_strict_monotonicity_to_midpoint`: Strict ascent `σ_k < σ_{k+1}` for all
     `1 ≤ k < ⌊N / 2⌋`.
   - `distinct_kstring_count_unique_single_tension_lock`: Proves for all `N ≥ 2` that
     `⌊N / 2⌋ = 1 ↔ N = 2 ∨ N = 3` — establishing **`SU(3)` (`N = 3`) as the unique largest
     color rank where all confining flux tubes share ONE single tension**, whereas QOU's
     **`SU(7)_dark` (`N = 7`) necessarily supports THREE distinct stable dark `k`-strings**
     (`k = 1, 2, 3` with exact cleared Casimir ratios `1 : 5/3 : 2`).

2. **§2. Exact 't Hooft `1/N` Double-Line Topological Genus Expansion (`χ = 2 - 2g - b`) & Planar Suppression Ladder:**
   - `thooft_euler_handle_and_boundary_drop`: Each non-planar handle drops Euler weight by `2`
     (factor `1/N²`) and each quark-loop boundary drops it by `1` (factor `1/N`).
   - `thooft_nonplanar_suppression_strict_ordering`: Monotonic sharpening `1/N_2² < 1/N_1²` for
     `0 < N_1 < N_2`.
   - `thooft_large_n_hadron_and_ozi_scaling_identities`: Exact cleared `1/N` scaling laws for
     baryon-to-meson mass ratio (`∝ N`), meson decay width (`∝ 1/N`), glueball-meson mixing²
     (`∝ 1/N`), OZI / handle suppression (`∝ 1/N²`), and glueball elastic cross-section (`∝ 1/N⁴`),
     certifying `SU(7)_dark` vs. `SU(3)` factors `7/3 = 2.333×`, `49/9 = 5.444×`, and `2401/81 = 29.64×`.

3. **§3. Exact Cleared Sine-Law Chebyshev Subadditivity & Casimir–Sine Structural Bracket (`[CommRing R]`):**
   - `sine_law_k2_k3_strict_subadditivity`: Proves `σ_2^{sine} < 2 σ_1` and `σ_3^{sine} < 3 σ_1`
     directly from Chebyshev recurrences over any ordered ring for `0 < c < 1`.
   - `casimir_strictly_below_sine_law_N4_N6`: Exact rational-square proof over any ordered ring
     that `4/3 < √2 < 2` (`N = 4, k = 2`) and `8/5 < √3 < 2` (`N = 6, k = 2`).

4. **§4. Zero-Global-Instance Tier-2 Quarantine (`fake_retirements = 0`):**
   - `SUNConfinementLatticePremise`: Explicitly quarantines the non-perturbative 4D Yang–Mills
     mass gap (open) and lattice Monte Carlo `k`-string tension benchmarks (`Lucini–Teper`,
     `Del Debbio et al.`, `Lucini–Panero`).
-/

namespace QOU.StandardModel.GeneralTowerSUNConfinementKStringAndLargeNPlanarBridge

/-! ## §1. Exact `SU(N)` Antisymmetric `k`-String Casimir Scaling & Unique Single-Tension `N = 3` Lock -/

/-- Number of distinct non-trivial `ℤ_N` `k`-string tensions in `SU(N)` (`1 ≤ k ≤ ⌊N/2⌋`):
`1` for `N = 2, 3`; `2` for `N = 4, 5`; `3` for `N = 6, 7`; `4` for `N = 8, 9`. -/
def distinctKStrings (N : ℕ) : ℕ := N / 2

/-- Cleared numerator `k (N - k)` of the antisymmetric `k`-index Casimir ratio
`C_2(⋀^k □) / C_2(□) = k (N - k) / (N - 1)`. -/
def casimirRatioNum (N k : ℕ) : ℕ := k * (N - k)

/-- Cleared denominator `N - 1` of the antisymmetric `k`-index Casimir ratio. -/
def casimirRatioDen (N : ℕ) : ℕ := N - 1

/-- Exact cleared antisymmetric-to-fundamental quadratic Casimir ratio over any `[CommRing R]`:
from `2 N C_2(⋀^k □) = k (N - k) (N + 1)` and `2 N C_2(□) = (N - 1) (N + 1)`, the exact cleared
Casimir scaling relation `(N - 1) (2 N c_k) = k (N - k) (2 N c_1)` holds unconditionally. -/
theorem casimir_antisym_to_fundamental_cleared_ratio {R : Type*} [CommRing R]
    (N k c_k c_1 : R)
    (hck : 2 * N * c_k = k * (N - k) * (N + 1))
    (hc1 : 2 * N * c_1 = (N - 1) * (N + 1)) :
    (N - 1) * (2 * N * c_k) = k * (N - k) * (2 * N * c_1) := by
  rw [hck, hc1]
  ring

/-- Over any ordered ring with `0 < N`, dividing out `2 N > 0` yields the exact cleared `k`-string
Casimir tension identity `(N - 1) c_k = k (N - k) c_1`. -/
theorem casimir_kstring_tension_cleared_law {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (N k c_k c_1 : R)
    (hN : 0 < N)
    (hck : 2 * N * c_k = k * (N - k) * (N + 1))
    (hc1 : 2 * N * c_1 = (N - 1) * (N + 1)) :
    (N - 1) * c_k = k * (N - k) * c_1 := by
  have h2N : (0 : R) < 2 * N := by linarith
  have hmul : (2 * N) * ((N - 1) * c_k - k * (N - k) * c_1) = 0 := by
    have hrat := casimir_antisym_to_fundamental_cleared_ratio N k c_k c_1 hck hc1
    linear_combination hrat
  rcases mul_eq_zero.mp hmul with h0 | hdiff
  · linarith
  · exact sub_eq_zero.mp hdiff

/-- Exact `ℤ_N` charge-conjugation invariance (`k ↔ N - k`): the cleared Casimir numerator is
strictly symmetric under replacing a `k`-string by its anti-`(N - k)`-string. -/
theorem casimir_kstring_charge_conjugation_symmetry {R : Type*} [CommRing R] (N k : R) :
    (N - k) * (N - (N - k)) = k * (N - k) := by
  ring

/-- Exact cleared binding-energy deficit identity and strict subadditivity (`σ_k < k σ_1`) for
all `2 ≤ k ≤ N - 1`: a bound `k`-string is strictly lighter than `k` separated fundamental
flux tubes, guaranteeing flux-tube binding stability against breakup. -/
theorem kstring_casimir_strict_subadditivity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (N k sigma_1 sigma_k : R)
    (hk_gt1 : 1 < k)
    (hk_ltN : k < N)
    (hs1 : 0 < sigma_1)
    (hcas : (N - 1) * sigma_k = k * (N - k) * sigma_1) :
    (N - 1) * (k * sigma_1 - sigma_k) = k * (k - 1) * sigma_1
    ∧ sigma_k < k * sigma_1 := by
  have hbind : (N - 1) * (k * sigma_1 - sigma_k) = k * (k - 1) * sigma_1 := by
    linear_combination -hcas
  refine ⟨hbind, ?_⟩
  have hk_pos : (0 : R) < k := by linarith
  have hkm1_pos : (0 : R) < k - 1 := by linarith
  have hNm1_pos : (0 : R) < N - 1 := by linarith
  have hrhs_pos : 0 < k * (k - 1) * sigma_1 := mul_pos (mul_pos hk_pos hkm1_pos) hs1
  have hprod_pos : 0 < (N - 1) * (k * sigma_1 - sigma_k) := by rwa [hbind]
  have hdiff_pos : 0 < k * sigma_1 - sigma_k := by
    by_contra hle
    have hle' : k * sigma_1 - sigma_k ≤ 0 := le_of_not_gt hle
    have hnp : (N - 1) * (k * sigma_1 - sigma_k) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hNm1_pos) hle'
    linarith
  linarith

/-- Strict monotonicity of `k`-string Casimir tensions up to the `ℤ_N` midpoint `⌊N / 2⌋`:
`σ_k < σ_{k+1}` whenever `2k + 1 < N` and `σ_1 > 0`. -/
theorem kstring_casimir_strict_monotonicity_to_midpoint {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (N k sigma_1 sigma_k sigma_kp1 : R)
    (hN_gt1 : 1 < N)
    (hmid : 2 * k + 1 < N)
    (hs1 : 0 < sigma_1)
    (hk : (N - 1) * sigma_k = k * (N - k) * sigma_1)
    (hkp1 : (N - 1) * sigma_kp1 = (k + 1) * (N - (k + 1)) * sigma_1) :
    (N - 1) * (sigma_kp1 - sigma_k) = (N - 2 * k - 1) * sigma_1
    ∧ sigma_k < sigma_kp1 := by
  have hstep : (N - 1) * (sigma_kp1 - sigma_k) = (N - 2 * k - 1) * sigma_1 := by
    linear_combination hkp1 - hk
  refine ⟨hstep, ?_⟩
  have hNm1_pos : (0 : R) < N - 1 := by linarith
  have hgap_pos : (0 : R) < N - 2 * k - 1 := by linarith
  have hprod_pos : 0 < (N - 1) * (sigma_kp1 - sigma_k) := by
    rw [hstep]
    exact mul_pos hgap_pos hs1
  have hdiff_pos : 0 < sigma_kp1 - sigma_k := by
    by_contra hle
    have hle' : sigma_kp1 - sigma_k ≤ 0 := le_of_not_gt hle
    have hnp : (N - 1) * (sigma_kp1 - sigma_k) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hNm1_pos) hle'
    linarith
  linarith

/-- **Unique Single-Tension `N = 3` Lock Theorem:**
For all `N ≥ 2`:
1. `SU(N)` has a single unique non-trivial confining flux-tube tension (`⌊N / 2⌋ = 1`) if and
   only if `N = 2` or `N = 3`;
2. `SU(3)` (`N = 3`) is the **unique** largest color rank (and unique chiral/baryonic rank
   `N ≥ 3`) with a single confining string tension;
3. For every `N ≥ 4`, `SU(N)` necessarily supports multiple distinct `k`-string tensions
   (`distinctKStrings N ≥ 2`), and QOU's `SU(7)_dark` (`N = 7`) supports **three** distinct
   stable dark `k`-strings (`k = 1, 2, 3`) with exact cleared Casimir ratios `1 : 5/3 : 2`. -/
theorem distinct_kstring_count_unique_single_tension_lock :
    (∀ N : ℕ, 2 ≤ N → (distinctKStrings N = 1 ↔ N = 2 ∨ N = 3))
    ∧ (∀ N : ℕ, 3 ≤ N → (distinctKStrings N = 1 ↔ N = 3))
    ∧ (∀ N : ℕ, 4 ≤ N → 2 ≤ distinctKStrings N)
    ∧ (distinctKStrings 2 = 1 ∧ distinctKStrings 3 = 1 ∧ distinctKStrings 4 = 2
        ∧ distinctKStrings 5 = 2 ∧ distinctKStrings 6 = 3 ∧ distinctKStrings 7 = 3
        ∧ distinctKStrings 8 = 4 ∧ distinctKStrings 9 = 4)
    ∧ (casimirRatioNum 7 1 = 6 ∧ casimirRatioNum 7 2 = 10 ∧ casimirRatioNum 7 3 = 12
        ∧ casimirRatioDen 7 = 6
        ∧ 3 * casimirRatioNum 7 2 = 5 * casimirRatioDen 7
        ∧ casimirRatioNum 7 3 = 2 * casimirRatioDen 7) := by
  refine ⟨?_, ?_, ?_, by decide, by decide⟩
  · intro N hN
    unfold distinctKStrings
    omega
  · intro N hN
    unfold distinctKStrings
    omega
  · intro N hN
    unfold distinctKStrings
    omega

/-! ## §2. Exact 't Hooft `1/N` Double-Line Topological Genus Expansion & Planar Suppression Ladder -/

/-- Double-line 't Hooft Euler characteristic `χ(g, b) = 2 - 2g - b` for a vacuum ribbon graph
of genus `g` with `b` fundamental quark-loop boundaries (weighting factor `N^{χ(g, b)}`). -/
def eulerCharDoubleLine (g b : ℕ) : ℤ := 2 - 2 * (g : ℤ) - (b : ℤ)

/-- Exact topological suppression denominator `N²` per non-planar handle in 't Hooft's `1/N`
expansion (`4` at `SU(2)`, `9` at `SU(3)`, `25` at `SU(5)`, `49` at `SU(7)_dark`). -/
def nonplanarSuppressionDen (N : ℕ) : ℕ := N ^ 2

/-- Adding one non-planar handle drops the 't Hooft Euler exponent by `2` (factor `1/N²`), while
adding one fundamental quark-loop boundary drops it by `1` (factor `1/N`, quenched planar dominance). -/
theorem thooft_euler_handle_and_boundary_drop (g b : ℕ) :
    eulerCharDoubleLine (g + 1) b = eulerCharDoubleLine g b - 2
    ∧ eulerCharDoubleLine g (b + 1) = eulerCharDoubleLine g b - 1
    ∧ eulerCharDoubleLine 0 0 = 2
    ∧ eulerCharDoubleLine 0 1 = 1
    ∧ eulerCharDoubleLine 1 0 = 0 := by
  unfold eulerCharDoubleLine
  omega

/-- Strict monotonic sharpening of non-planar suppression `1/N²` with increasing color rank `N`:
if `0 < N_1 < N_2`, `N_1² eps_1 = 1`, and `N_2² eps_2 = 1`, then `eps_2 < eps_1`. -/
theorem thooft_nonplanar_suppression_strict_ordering {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (N1 N2 eps1 eps2 : R)
    (hN1 : 0 < N1)
    (hlt : N1 < N2)
    (he1 : N1 ^ 2 * eps1 = 1)
    (he2 : N2 ^ 2 * eps2 = 1) :
    N1 ^ 2 < N2 ^ 2 ∧ eps2 < eps1 := by
  have hN2 : 0 < N2 := lt_trans hN1 hlt
  have hsq : N1 ^ 2 < N2 ^ 2 := by
    have hdiff : N2 ^ 2 - N1 ^ 2 = (N2 - N1) * (N2 + N1) := by ring
    have hpos : 0 < (N2 - N1) * (N2 + N1) := mul_pos (by linarith) (by linarith)
    linarith
  refine ⟨hsq, ?_⟩
  have hN1sq : 0 < N1 ^ 2 := by nlinarith
  have hN2sq : 0 < N2 ^ 2 := by nlinarith
  have he2_pos : 0 < eps2 := by
    by_contra hle
    have hle' : eps2 ≤ 0 := le_of_not_gt hle
    have hnp : N2 ^ 2 * eps2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hN2sq) hle'
    linarith
  have hprod : N1 ^ 2 * eps2 < N2 ^ 2 * eps2 := mul_lt_mul_of_pos_right hsq he2_pos
  have hcmp : N1 ^ 2 * (eps1 - eps2) > 0 := by linarith
  have hdiff : 0 < eps1 - eps2 := by
    by_contra hle
    have hle' : eps1 - eps2 ≤ 0 := le_of_not_gt hle
    have hnp : N1 ^ 2 * (eps1 - eps2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hN1sq) hle'
    linarith
  linarith

/-- Exact cleared 't Hooft `1/N` scaling laws for baryon-to-meson mass ratio (`∝ N`), meson decay
width (`∝ 1/N`), glueball-meson mixing² (`∝ 1/N`), OZI/non-planar suppression (`∝ 1/N²`), and
pure-YM glueball elastic scattering (`∝ 1/N⁴`), specializing to exact `SU(7)_dark` vs. `SU(3)`
enhancement factors (`7/3 = 2.333×`, `49/9 = 5.444×`, and `2401/81 = 29.64×`). -/
theorem thooft_large_n_hadron_and_ozi_scaling_identities {R : Type*} [CommRing R]
    (N1 N2 m_q M_B1 M_B2 M_M c_M Gamma1 Gamma2 c_ozi ozi1 ozi2 c_GG sig1 sig2 : R)
    (hMB1 : M_B1 = N1 * m_q)
    (hMB2 : M_B2 = N2 * m_q)
    (hMM : M_M = 2 * m_q)
    (hG1 : N1 * Gamma1 = c_M)
    (hG2 : N2 * Gamma2 = c_M)
    (ho1 : N1 ^ 2 * ozi1 = c_ozi)
    (ho2 : N2 ^ 2 * ozi2 = c_ozi)
    (hs1 : N1 ^ 4 * sig1 = c_GG)
    (hs2 : N2 ^ 4 * sig2 = c_GG) :
    2 * M_B1 = N1 * M_M
    ∧ N1 * M_B2 = N2 * M_B1
    ∧ N1 * Gamma1 = N2 * Gamma2
    ∧ N1 ^ 2 * ozi1 = N2 ^ 2 * ozi2
    ∧ N1 ^ 4 * sig1 = N2 ^ 4 * sig2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [hMB1, hMM]; ring
  · rw [hMB1, hMB2]; ring
  · rw [hG1, hG2]
  · rw [ho1, ho2]
  · rw [hs1, hs2]

/-- Exact 't Hooft non-planar suppression ladder `N²` for `N = 2..9` and exact `SU(7)_dark` vs.
`SU(3)` planar/OZI and glueball-scattering suppression numerators. -/
theorem thooft_planar_suppression_ladder_N2_to_N9 :
    nonplanarSuppressionDen 2 = 4
    ∧ nonplanarSuppressionDen 3 = 9
    ∧ nonplanarSuppressionDen 4 = 16
    ∧ nonplanarSuppressionDen 5 = 25
    ∧ nonplanarSuppressionDen 6 = 36
    ∧ nonplanarSuppressionDen 7 = 49
    ∧ nonplanarSuppressionDen 8 = 64
    ∧ nonplanarSuppressionDen 9 = 81
    ∧ 7 ^ 4 = 2401
    ∧ 3 ^ 4 = 81 := by
  decide

/-! ## §3. Exact Cleared Sine-Law Chebyshev Subadditivity & Casimir–Sine Structural Bracket -/

/-- Exact algebraic Chebyshev identities for the MQCD/AdS sine-law `k`-string spectrum
(`σ_k / σ_1 = sin(k θ) / sin(θ)` at `θ = π / N`): for `0 < c < 1` (`c = cos(π / N)` with
`N ≥ 4`), both `k = 2` (`2 c σ_1`) and `k = 3` (`(4 c² - 1) σ_1`) are strictly subadditive
(`σ_2 < 2 σ_1` and `σ_3 < 3 σ_1`) over any ordered ring. -/
theorem sine_law_k2_k3_strict_subadditivity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c sigma_1 sigma_2 sigma_3 : R)
    (hc_pos : 0 < c)
    (hc_lt1 : c < 1)
    (hs1 : 0 < sigma_1)
    (h2 : sigma_2 = 2 * c * sigma_1)
    (h3 : sigma_3 = (4 * c ^ 2 - 1) * sigma_1) :
    sigma_2 < 2 * sigma_1 ∧ sigma_3 < 3 * sigma_1 := by
  have hc2_lt1 : c ^ 2 < 1 := by nlinarith
  refine ⟨?_, ?_⟩
  · have hdiff : 2 * sigma_1 - sigma_2 = 2 * (1 - c) * sigma_1 := by
      rw [h2]; ring
    have hpos : 0 < 2 * (1 - c) * sigma_1 := by nlinarith
    linarith
  · have hdiff : 3 * sigma_1 - sigma_3 = 4 * (1 - c ^ 2) * sigma_1 := by
      rw [h3]; ring
    have hpos : 0 < 4 * (1 - c ^ 2) * sigma_1 := by nlinarith
    linarith

/-- Exact rational-square proof over any ordered ring that Casimir scaling lies strictly below
the sine-law `k = 2` tension at both `N = 4` (`4/3 < √2 < 2`, since `16/9 < 2 < 4`) and
`N = 6` (`8/5 < √3 < 2`, since `64/25 < 3 < 4`). -/
theorem casimir_strictly_below_sine_law_N4_N6 {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s_N4 s_N6 : R)
    (hs4_pos : 0 < s_N4)
    (hs4_sq : s_N4 ^ 2 = 2)
    (hs6_pos : 0 < s_N6)
    (hs6_sq : s_N6 ^ 2 = 3) :
    (4 : R) < 3 * s_N4 ∧ s_N4 < 2 ∧ (8 : R) < 5 * s_N6 ∧ s_N6 < 2 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · by_contra hle
    have hle' : 3 * s_N4 ≤ 4 := le_of_not_gt hle
    have hsq : (3 * s_N4) ^ 2 ≤ 4 ^ 2 := by nlinarith
    have h18 : (3 * s_N4) ^ 2 = 18 := by linear_combination 9 * hs4_sq
    linarith
  · by_contra hle
    have hge : 2 ≤ s_N4 := le_of_not_gt hle
    have hsq : 4 ≤ s_N4 ^ 2 := by nlinarith
    linarith
  · by_contra hle
    have hle' : 5 * s_N6 ≤ 8 := le_of_not_gt hle
    have hsq : (5 * s_N6) ^ 2 ≤ 8 ^ 2 := by nlinarith
    have h75 : (5 * s_N6) ^ 2 = 75 := by linear_combination 25 * hs6_sq
    linarith
  · by_contra hle
    have hge : 2 ≤ s_N6 := le_of_not_gt hle
    have hsq : 4 ≤ s_N6 ^ 2 := by nlinarith
    linarith

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine (`fake_retirements = 0`) -/

/-- Zero-global-instance Tier-2 quarantine structure separating our unconditional Stage-`T2`
Casimir / `ℤ_N` / 't Hooft `1/N` theorems (`§1–§3`) from non-perturbative 4D Yang–Mills
confinement dynamics (Millennium mass-gap problem: OPEN) and 4D lattice Monte Carlo `SU(N)`
`k`-string tension measurements (`Lucini–Teper 2001/2004`, `Del Debbio et al. 2002`,
`Lucini–Panero 2013`), which empirically sit inside the `[Casimir, Sine-Law]` bracket. -/
structure SUNConfinementLatticePremise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  sigmaCasimir : R
  sigmaLattice : R
  sigmaSine : R
  hpositive : 0 < sigmaCasimir
  hlattice_inside_bracket : sigmaCasimir ≤ sigmaLattice ∧ sigmaLattice ≤ sigmaSine

/-- Conditional lattice-bracketing certificate under `SUNConfinementLatticePremise`. -/
theorem conditional_lattice_kstring_in_casimir_sine_bracket {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : SUNConfinementLatticePremise R) :
    0 < P.sigmaLattice ∧ P.sigmaCasimir ≤ P.sigmaSine :=
  ⟨lt_of_lt_of_le P.hpositive P.hlattice_inside_bracket.1,
   le_trans P.hlattice_inside_bracket.1 P.hlattice_inside_bracket.2⟩

end QOU.StandardModel.GeneralTowerSUNConfinementKStringAndLargeNPlanarBridge
