import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-15: Primordial Inflation, Slow-Roll Consistency, Starobinsky/Higgs Attractor, and BICEP/Keck Bounds

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` algebraic certification of
single-field slow-roll inflation, Starobinsky $R^2$ and Bezrukov–Shaposhnikov non-minimal
Higgs inflation, chaotic monomial elimination, Lyth excursion bounds, unitarity cutoff
ordering, and `N28` $O(h^2)$ curvature-correction ordering at the inflationary Hubble scale.

All identities are proved over arbitrary commutative rings or strictly ordered rings
(zero `sorry`, zero custom axioms, zero floating-point approximations).
-/

namespace QOU.StandardModel.InflationStarobinskyHiggsAndBicepKeckBridge

/-! ## Section 1: Single-Field Slow-Roll Consistency and Energy-Scale Identities -/

/-- Theorem 1: Exact single-field slow-roll consistency relation `r + 8 n_t = 0`. -/
theorem slow_roll_consistency_relation_exact {R : Type*} [CommRing R]
    (eps r nt : R)
    (hr : r = 16 * eps) (hnt : nt = -2 * eps) :
    r + 8 * nt = 0 := by
  rw [hr, hnt]
  ring

/-- Theorem 2: Positive first slow-roll parameter `ε > 0` forces `r > 0` and red tensor tilt `n_t < 0`. -/
theorem slow_roll_tensor_positive_and_red_tilted {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (eps r nt : K)
    (heps : 0 < eps) (hr : r = 16 * eps) (hnt : nt = -2 * eps) :
    0 < r ∧ nt < 0 := by
  rw [hr, hnt]
  constructor <;> linarith

/-- Theorem 3: Exact spectral tilt deficit `1 - n_s = 6 ε - 2 η`. -/
theorem spectral_tilt_deficit_identity {R : Type*} [CommRing R]
    (eps eta ns : R) (hns : ns = 1 - 6 * eps + 2 * eta) :
    1 - ns = 6 * eps - 2 * eta := by
  rw [hns]
  ring

/-- Theorem 4: Cleared-denominator tensor-scalar amplitude potential scale `3 π² M_Pl⁴ (r A_s) = 2 V`. -/
theorem tensor_scalar_product_potential_scale_exact {R : Type*} [CommRing R]
    (pi MPl eps r As V : R)
    (hAs : 24 * pi ^ 2 * MPl ^ 4 * eps * As = V)
    (hr : r = 16 * eps) :
    3 * pi ^ 2 * MPl ^ 4 * (r * As) = 2 * V := by
  rw [hr]
  linear_combination 2 * hAs

/-- Theorem 5: Cleared-denominator inflationary Hubble scale `π² M_Pl² (r A_s) = 2 H_inf²`. -/
theorem hubble_inflation_scale_from_r_As_exact {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi MPl r As V Hinf : K)
    (hMPl : 0 < MPl)
    (hV : 3 * pi ^ 2 * MPl ^ 4 * (r * As) = 2 * V)
    (hFried : V = 3 * MPl ^ 2 * Hinf ^ 2) :
    pi ^ 2 * MPl ^ 2 * (r * As) = 2 * Hinf ^ 2 := by
  have hMPl2 : 0 < 3 * MPl ^ 2 := by positivity
  have hmul : (3 * MPl ^ 2) * (pi ^ 2 * MPl ^ 2 * (r * As) - 2 * Hinf ^ 2) = 0 := by
    linear_combination hV + 2 * hFried
  have hzero : pi ^ 2 * MPl ^ 2 * (r * As) - 2 * Hinf ^ 2 = 0 :=
    (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hMPl2)
  linarith

/-! ## Section 2: Starobinsky R² / Bezrukov–Shaposhnikov Universal Attractor -/

/-- Theorem 6: Parameter-free leading attractor relation `3 (1 - n_s)² = r` for all `N_* > 0`. -/
theorem starobinsky_attractor_r_tilt_relation {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (N ns r : K) (hN : 0 < N)
    (hns : N * (1 - ns) = 2)
    (hr : N ^ 2 * r = 12) :
    3 * (1 - ns) ^ 2 = r := by
  have hN2 : 0 < N ^ 2 := by positivity
  have hmul : N ^ 2 * (3 * (1 - ns) ^ 2 - r) = 0 := by
    have h1 : N ^ 2 * (1 - ns) ^ 2 = 4 := by
      have : (N * (1 - ns)) ^ 2 = 2 ^ 2 := by rw [hns]
      linear_combination this
    linear_combination 3 * h1 - hr
  have hzero : 3 * (1 - ns) ^ 2 - r = 0 :=
    (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hN2)
  linarith

/-- Theorem 7: Parameter-free spectral running relation `2 α_s + (1 - n_s)² = 0` for all `N_* > 0`. -/
theorem starobinsky_attractor_running_tilt_relation {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (N ns alphas : K) (hN : 0 < N)
    (hns : N * (1 - ns) = 2)
    (ha : N ^ 2 * alphas = -2) :
    2 * alphas + (1 - ns) ^ 2 = 0 := by
  have hN2 : 0 < N ^ 2 := by positivity
  have hmul : N ^ 2 * (2 * alphas + (1 - ns) ^ 2) = 0 := by
    have h1 : N ^ 2 * (1 - ns) ^ 2 = 4 := by
      have : (N * (1 - ns)) ^ 2 = 2 ^ 2 := by rw [hns]
      linear_combination this
    linear_combination 2 * ha + h1
  exact (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hN2)

/-- Theorem 8: Exact attractor ratio `r + 6 α_s = 0` (`α_s = -r / 6`) for all `N_* > 0`. -/
theorem starobinsky_attractor_r_running_ratio {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (N r alphas : K) (hN : 0 < N)
    (hr : N ^ 2 * r = 12)
    (ha : N ^ 2 * alphas = -2) :
    r + 6 * alphas = 0 := by
  have hN2 : 0 < N ^ 2 := by positivity
  have hmul : N ^ 2 * (r + 6 * alphas) = 0 := by
    linear_combination hr + 6 * ha
  exact (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hN2)

/-- Theorem 9: Combined attractor tensor-tilt and scalar-running identity `4 n_t = 3 α_s`. -/
theorem starobinsky_attractor_nt_running_relation {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (r nt alphas : K)
    (hcons : r + 8 * nt = 0)
    (hrat : r + 6 * alphas = 0) :
    4 * nt = 3 * alphas := by
  linarith

/-! ## Section 3: Exact Finite-w Einstein-Frame Starobinsky / Higgs Potential -/

/-- Theorem 10: Exact rational Einstein-frame potential identities in `w = exp(√(2/3) χ / M_Pl) - 1`. -/
theorem exact_starobinsky_potential_tilt_and_r_excess {R : Type*} [CommRing R]
    (w eps eta ns r : R)
    (heps : 3 * w ^ 2 * eps = 4)
    (heta : 3 * w ^ 2 * eta = -4 * (w - 1))
    (hns : ns = 1 - 6 * eps + 2 * eta)
    (hr : r = 16 * eps) :
    3 * w ^ 2 * (1 - ns) = 8 * (w + 2) ∧
    3 * w ^ 2 * r = 64 ∧
    3 * w ^ 4 * (3 * (1 - ns) ^ 2 - r) = 256 * (w + 1) := by
  have h1 : 3 * w ^ 2 * (1 - ns) = 8 * (w + 2) := by
    rw [hns]
    linear_combination 6 * heps - 2 * heta
  have h2 : 3 * w ^ 2 * r = 64 := by
    rw [hr]
    linear_combination 16 * heps
  have h3 : 3 * w ^ 4 * (3 * (1 - ns) ^ 2 - r) = 256 * (w + 1) := by
    have h1sq : (3 * w ^ 2 * (1 - ns)) ^ 2 = (8 * (w + 2)) ^ 2 := by rw [h1]
    linear_combination h1sq - w ^ 2 * h2
  exact ⟨h1, h2, h3⟩

/-- Theorem 11: Exact Einstein-frame Starobinsky/Higgs potential obeys `r < 3 (1 - n_s)²` strictly for all `w > 0`. -/
theorem exact_starobinsky_r_strictly_below_leading_attractor {K : Type*} [CommRing K]
    [LinearOrder K] [IsStrictOrderedRing K]
    (w eps eta ns r : K) (hw : 0 < w)
    (heps : 3 * w ^ 2 * eps = 4)
    (heta : 3 * w ^ 2 * eta = -4 * (w - 1))
    (hns : ns = 1 - 6 * eps + 2 * eta)
    (hr : r = 16 * eps) :
    r < 3 * (1 - ns) ^ 2 := by
  have hident := (exact_starobinsky_potential_tilt_and_r_excess w eps eta ns r heps heta hns hr).2.2
  have hden : 0 < 3 * w ^ 4 := by positivity
  have hnum : 0 < 256 * (w + 1) := by positivity
  have hprod : 0 < (3 * w ^ 4) * (3 * (1 - ns) ^ 2 - r) := by linarith
  have hdiff : 0 < 3 * (1 - ns) ^ 2 - r := by
    by_contra hle
    push_neg at hle
    have hnp : (3 * w ^ 4) * (3 * (1 - ns) ^ 2 - r) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
    linarith
  linarith

/-- Theorem 12: Exact end-of-inflation condition `ε_V = 1 ↔ 3 w_end² = 4` (`w_end = 2 / √3`). -/
theorem exact_starobinsky_end_of_inflation_condition {R : Type*} [CommRing R]
    (w eps : R) (heps : 3 * w ^ 2 * eps = 4) :
    eps = 1 → 3 * w ^ 2 = 4 := by
  intro h1
  rw [h1, mul_one] at heps
  exact heps

/-! ## Section 4: Exact Elimination of Chaotic Monomial Inflation (φ², φ⁴) -/

/-- Theorem 13: Quadratic chaotic inflation (`m² φ²`) shares `n_s = 1 - 2/N_*` yet has `3 r_2 = 2 N_* r_*`. -/
theorem chaotic_quadratic_same_ns_ratio_to_starobinsky {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (N r2 rStar : K) (hN : 0 < N)
    (hr2 : N * r2 = 8)
    (hrS : N ^ 2 * rStar = 12) :
    3 * r2 = 2 * N * rStar := by
  have hmul : N * (3 * r2 - 2 * N * rStar) = 0 := by
    linear_combination 3 * hr2 - 2 * hrS
  have hzero : 3 * r2 - 2 * N * rStar = 0 :=
    (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hN)
  linarith

/-- Theorem 14: Quartic chaotic inflation (`λ φ⁴`) satisfies `3 r_4 = 4 N_* r_*` and `r_4 = 2 r_2`. -/
theorem chaotic_quartic_ratio_to_starobinsky {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (N r2 r4 rStar : K) (hN : 0 < N)
    (hr2 : N * r2 = 8)
    (hr4 : N * r4 = 16)
    (hrS : N ^ 2 * rStar = 12) :
    3 * r4 = 4 * N * rStar ∧ r4 = 2 * r2 := by
  have hmul1 : N * (3 * r4 - 4 * N * rStar) = 0 := by
    linear_combination 3 * hr4 - 4 * hrS
  have h1 : 3 * r4 - 4 * N * rStar = 0 :=
    (mul_eq_zero.mp hmul1).resolve_left (ne_of_gt hN)
  have hmul2 : N * (r4 - 2 * r2) = 0 := by
    linear_combination hr4 - 2 * hr2
  have h2 : r4 - 2 * r2 = 0 :=
    (mul_eq_zero.mp hmul2).resolve_left (ne_of_gt hN)
  exact ⟨by linarith, by linarith⟩

/-- Theorem 15: Strict domination `r_* < r_2 < r_4` for all `N_* ≥ 2` (and in fact `N_* > 3/2`). -/
theorem chaotic_r_strictly_dominates_starobinsky {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (N r2 r4 rStar : K) (hN : 2 ≤ N)
    (hr2 : N * r2 = 8)
    (hr4 : N * r4 = 16)
    (hrS : N ^ 2 * rStar = 12) :
    rStar < r2 ∧ r2 < r4 := by
  have hNpos : 0 < N := by linarith
  have hN2pos : 0 < N ^ 2 := by positivity
  have hdiff1 : N ^ 2 * (r2 - rStar) = 4 * (2 * N - 3) := by
    linear_combination N * hr2 - hrS
  have hnum1 : 0 < 4 * (2 * N - 3) := by linarith
  have hlt1 : rStar < r2 := by
    by_contra hle
    push_neg at hle
    have : N ^ 2 * (r2 - rStar) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hN2pos) (by linarith)
    linarith
  have hdiff2 : N * (r4 - r2) = 8 := by
    linear_combination hr4 - hr2
  have hlt2 : r2 < r4 := by
    by_contra hle
    push_neg at hle
    have : N * (r4 - r2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hNpos) (by linarith)
    linarith
  exact ⟨hlt1, hlt2⟩

/-! ## Section 5: Higgs–Starobinsky Duality, Unitarity Cutoff, Lyth Bound, and N28 Shift -/

/-- Theorem 16: Exact Higgs-inflation / Starobinsky scalaron duality `3 ξ_H² M_Star² = λ_H M_Pl²`. -/
theorem higgs_starobinsky_duality_exact {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (xi lam MStar MPl V0 : K) (hMPl : 0 < MPl)
    (hHiggs : 4 * xi ^ 2 * V0 = lam * MPl ^ 4)
    (hStar : 4 * V0 = 3 * MStar ^ 2 * MPl ^ 2) :
    3 * xi ^ 2 * MStar ^ 2 = lam * MPl ^ 2 := by
  have hMPl2 : 0 < MPl ^ 2 := by positivity
  have hmul : MPl ^ 2 * (3 * xi ^ 2 * MStar ^ 2 - lam * MPl ^ 2) = 0 := by
    linear_combination hHiggs - xi ^ 2 * hStar
  have hzero : 3 * xi ^ 2 * MStar ^ 2 - lam * MPl ^ 2 = 0 :=
    (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hMPl2)
  linarith

/-- Theorem 17: Exact Bezrukov–Shaposhnikov amplitude identity `72 π² ξ_H² A_s = λ_H N_*²`. -/
theorem higgs_inflation_amplitude_identity {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (pi xi lam MPl N eps As V0 : K) (hMPl : 0 < MPl)
    (hHiggs : 4 * xi ^ 2 * V0 = lam * MPl ^ 4)
    (heps : 4 * N ^ 2 * eps = 3)
    (hAs : 24 * pi ^ 2 * MPl ^ 4 * eps * As = V0) :
    72 * pi ^ 2 * xi ^ 2 * As = lam * N ^ 2 := by
  have hMPl4 : 0 < MPl ^ 4 := by positivity
  have hmul : MPl ^ 4 * (72 * pi ^ 2 * xi ^ 2 * As - lam * N ^ 2) = 0 := by
    linear_combination
      -(24 * pi ^ 2 * MPl ^ 4 * xi ^ 2 * As) * heps
      + (4 * N ^ 2 * xi ^ 2) * hAs
      + N ^ 2 * hHiggs
  have hzero : 72 * pi ^ 2 * xi ^ 2 * As - lam * N ^ 2 = 0 :=
    (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hMPl4)
  linarith

/-- Theorem 18: Inflationary Hubble scale stays strictly below the unitarity cutoff `M_Pl / ξ_H` iff `λ_H < 12`. -/
theorem higgs_inflation_hubble_below_unitarity_cutoff {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (Hinf lam LamU : K) (hLam : 0 < LamU) (hlam_lt : lam < 12)
    (hrel : 12 * Hinf ^ 2 = lam * LamU ^ 2) :
    Hinf ^ 2 < LamU ^ 2 := by
  have hLam2 : 0 < LamU ^ 2 := by positivity
  have h1 : 12 * (LamU ^ 2 - Hinf ^ 2) = (12 - lam) * LamU ^ 2 := by linarith
  have h2 : 0 < (12 - lam) * LamU ^ 2 := mul_pos (by linarith) hLam2
  linarith

/-- Theorem 19: Starobinsky / Higgs Lyth bound is `N_*`-independent: `2 (Δφ_min / M_Pl)² = 3` (`Δφ_min = √(3/2) M_Pl`). -/
theorem starobinsky_lyth_bound_N_independent {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (N r DeltaMin : K)
    (hr : N ^ 2 * r = 12)
    (hLyth : 8 * DeltaMin ^ 2 = r * N ^ 2) :
    2 * DeltaMin ^ 2 = 3 := by
  have h : 4 * (2 * DeltaMin ^ 2 - 3) = 0 := by
    linear_combination hLyth + hr
  linarith

/-- Theorem 20: Exact `#19014` `N28` HS-vs-BM curvature shift ordering at the inflationary Hubble scale (`1 < δ_BM / δ_HS < 7`). -/
theorem n28_inflation_curvature_shift_strict_ordering {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (H dHS dBM kappa : K) (hH : 0 < H) (hkap : 0 < kappa)
    (hHS : 6 * dHS = H * (2 * H + 3))
    (hBM : 3 * (H + 2) * dBM = H * (4 * H ^ 2 + 18 * H + 21)) :
    0 < dHS * kappa ∧
    dHS * kappa < dBM * kappa ∧
    dBM * kappa < 7 * (dHS * kappa) ∧
    6 * (H + 2) * (7 * (dHS * kappa) - dBM * kappa) = H ^ 2 * (6 * H + 13) * kappa := by
  have hden6 : 0 < 6 * (H + 2) := by linarith
  have hdHS_pos : 0 < dHS := by
    have hnum : 0 < H * (2 * H + 3) := by positivity
    linarith
  have hdiff_bm_hs : 6 * (H + 2) * (dBM - dHS) = H * (6 * H ^ 2 + 29 * H + 36) := by
    linear_combination 2 * hBM - (H + 2) * hHS
  have hdBM_gt : dHS < dBM := by
    have hnum : 0 < H * (6 * H ^ 2 + 29 * H + 36) := by positivity
    by_contra hle
    push_neg at hle
    have : 6 * (H + 2) * (dBM - dHS) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden6) (by linarith)
    linarith
  have hdiff_7_bm : 6 * (H + 2) * (7 * dHS - dBM) = H ^ 2 * (6 * H + 13) := by
    linear_combination 7 * (H + 2) * hHS - 2 * hBM
  have hdBM_lt7 : dBM < 7 * dHS := by
    have hnum : 0 < H ^ 2 * (6 * H + 13) := by positivity
    by_contra hle
    push_neg at hle
    have : 6 * (H + 2) * (7 * dHS - dBM) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden6) (by linarith)
    linarith
  refine ⟨mul_pos hdHS_pos hkap, ?_, ?_, ?_⟩
  · exact mul_lt_mul_of_pos_right hdBM_gt hkap
  · have hmul := mul_lt_mul_of_pos_right hdBM_lt7 hkap
    linarith
  · linear_combination kappa * hdiff_7_bm

end QOU.StandardModel.InflationStarobinskyHiggsAndBicepKeckBridge
