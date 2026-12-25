import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# N28 4D Lorentzian SU_q(2) × R_t Palatini–Einstein–Yang–Mills Variation & F26 Instanton Audit

Ring-first Stage-`T2` formalization attacking both:
1. **`N28` / `conj:variational-einstein-yang-mills`**: Extension of the 3D Woronowicz Palatini
   4-form variation (`N28FullBicovariantExhaustionAndPalatini`) to the 4D Lorentzian homogeneous
   minisuperspace `R_t × SU_q(2)` coupled to a 4D homogeneous `SU(2)` Yang–Mills field, plus the
   exact `O(H)` Woronowicz pivotal-trace conformal anomaly (`tr_q(I_4) = [2]_q² = 4 + H`).
2. **`F26` / `conj:gravitational-coupling-fefferman`**: Strictly pre-registered classification of
   the 7 canonical QOU non-perturbative instanton actions
   `{1/|Q|, 1/S_cell, 2π/α_EM, 2π/α_U^(1110), 4π/g_2², 8π²/g_3²(M_U), 2π/(q² - 1)}`
   with exact division-free ring brackets over the proton patch `110/100 ≤ q ≤ 111/100` (and tight
   patch `1109/1000 ≤ q ≤ 1110/1000`), isolating `1/|Q|` as the unique survivor in `[75, 105]`,
   excluding five gauge/Sweedler instantons by `> 20` decades, proving `1/S_cell - 1/|Q| > 21`,
   and keeping both `N28` and `F26` honestly OPEN (zero fake retirements).

Zero `[Field]`, `ℝ`, `ℂ`, `ℚ`, `Matrix`, or `Classical` dependencies.
-/

namespace QOU.StandardModel.N28FourDPalatiniAndF26InstantonBridge

section RingDefinitions

variable {R : Type*} [CommRing R]

/-- Helper for strict ordered rings: if `0 < a` and `0 < a * (c - b)`, then `b < c`. -/
private lemma lt_of_mul_pos_sub {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b c : K} (ha : 0 < a) (h : 0 < a * (c - b)) : b < c := by
  by_contra hle
  have hcb : c - b ≤ 0 := sub_nonpos.mpr (le_of_not_gt hle)
  have hprod : a * (c - b) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hcb
  exact not_lt_of_ge hprod h

/-- Canonical Woronowicz Palatini denominator `D_Pal(H) = H² + 3H + 4`. -/
def palDen (H : R) : R :=
  H ^ 2 + 3 * H + 4

/-- Normalized positive spatial curvature numerators `k_eff(H) = -r_sp(H)` on `SU_q(2)`:
- `(palDen H)² * k_Pal(H) = 2 (H + 2)³`
- `2 * k_HS(H) = 2 - H²`
- `(H + 2) * k_BM(H) = -2 (H + 1)(H² + 2H - 1)` -/
def kPalNum (H : R) : R := 2 * (H + 2) ^ 3
def kHSNum2 (H : R) : R := 2 - H ^ 2
def kBMNum (H : R) : R := -2 * (H + 1) * (H ^ 2 + 2 * H - 1)

/-- Woronowicz pivotal-trace Friedmann spatial curvature numerators `K_piv(H) = ((H+3)/3) k_eff(H)`:
- `3 (palDen H)² * K_piv^Pal(H) = 2 (H + 3)(H + 2)³`
- `6 * K_piv^HS(H) = (H + 3)(2 - H²)`
- `3 (H + 2) * K_piv^BM(H) = -2 (H + 3)(H + 1)(H² + 2H - 1)` -/
def kPivPalNum3 (H : R) : R := (H + 3) * kPalNum H
def kPivHSNum6 (H : R) : R := (H + 3) * kHSNum2 H
def kPivBMNum3 (H : R) : R := (H + 3) * kBMNum H

/-- First-order 4D Lorentzian minisuperspace Palatini gravity Lagrangian on `R_t × SU_q(2)`:
`L_Pal = -6 a P da + 3 N a P² + 3 N a K_eff - Λ N a³`. -/
def palatini4DLag (N a da P Keff Lam : R) : R :=
  -6 * a * P * da + 3 * N * a * P ^ 2 + 3 * N * a * Keff - Lam * N * a ^ 3

/-- Exact partial derivative `∂_P L_Pal(N, a, da, P, K_eff, Λ)`. -/
def dPal4D_dP (N a da P : R) : R :=
  -6 * a * da + 6 * N * a * P

/-- Exact cleared 4D Friedmann `00`-Einstein numerator `N² a² E_00`:
`3 da² + 3 K_eff N² - Λ N² a²`. -/
def einstein00Num (N a da Keff Lam : R) : R :=
  3 * da ^ 2 + 3 * Keff * N ^ 2 - Lam * N ^ 2 * a ^ 2

/-- Exact cleared 4D Raychaudhuri `ij`-Einstein numerator `N³ a² E_ij`:
`2 N a dda - 2 a dN da + N da² + K_eff N³ - Λ N³ a²`. -/
def einsteinIJNum (N dN a da dda Keff Lam : R) : R :=
  2 * N * a * dda - 2 * a * dN * da + N * da ^ 2 + Keff * N ^ 3 - Lam * N ^ 3 * a ^ 2

/-- Exact cleared 4D Ricci scalar numerator `N³ a² R^(4)`:
`6 (N a dda - a dN da + N da² + K_eff N³)`. -/
def ricci4DNum (N dN a da dda Keff : R) : R :=
  6 * (N * a * dda - a * dN * da + N * da ^ 2 + Keff * N ^ 3)

/-- Exact cleared time-derivative numerator `N³ d/dt(a³ E_00)` for the 4D Bianchi identity. -/
def dA3E00Num (N dN a da dda Keff Lam : R) : R :=
  3 * N * da ^ 3 + 6 * N * a * da * dda - 6 * a * da ^ 2 * dN
    + 3 * N ^ 3 * da * Keff - 3 * Lam * N ^ 3 * a ^ 2 * da

/-- Exact cleared 4D homogeneous `SU(2)` Yang–Mills energy density numerator `2 g² N² a⁴ ρ_YM`. -/
def rhoYMNum2 (N a df W : R) : R :=
  3 * (a ^ 2 * df ^ 2 + N ^ 2 * W ^ 2)

/-- Exact cleared 4D homogeneous `SU(2)` Yang–Mills isotropic pressure numerator `2 g² N² a⁴ p_YM`. -/
def pYMNum2 (N a df W : R) : R :=
  a ^ 2 * df ^ 2 + N ^ 2 * W ^ 2

/-- Exact cleared conformally invariant Yang–Mills Euler–Lagrange numerator
`N² a EL_f = N a (da df + a ddf) - a² df dN + N³ W dW`. -/
def ymELNum (N dN a da df ddf W dW : R) : R :=
  N * a * da * df + N * a ^ 2 * ddf - a ^ 2 * df * dN + N ^ 3 * W * dW

/-- Exact cleared time-derivative numerator `2 g² N³ d/dt(a⁴ ρ_YM)`. -/
def dA4RhoYMNum2 (N dN a da df ddf W dW : R) : R :=
  6 * (N * a * df * (da * df + a * ddf) - a ^ 2 * df ^ 2 * dN + N ^ 3 * W * dW * df)

/-- Exact Woronowicz pivotal trace of the 4D categorical Einstein tensor
`2 tr_q(R_int - (1/2) R_q I_4)` with `tr_q(I_4) = [2]_q² = H + 4`. -/
def pivotalEinsteinTrace2 (H Rq : R) : R :=
  2 * Rq - (H + 4) * Rq

/-- Exact Woronowicz pivotal trace of an isotropic 4D stress tensor `diag(-ρ, p, p, p)`
under `K_V = diag(1, q², 1, q⁻²)` with spatial trace `[3]_q = H + 3`. -/
def pivotalStressTrace (H rho p : R) : R :=
  -rho + (H + 3) * p

end RingDefinitions

/-! ## Theorem 1: 4D Lorentzian Minisuperspace Palatini Connection & Field Equations -/

section Theorem1

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (4D Lorentzian Palatini–Friedmann Variational Identities).**
On the homogeneous 4D Lorentzian product `R_t × SU_q(2)`:
1. The first-order Palatini connection derivative factors cleanly as `∂_P L_Pal = 6 a (N P - da)`.
2. At the Palatini stationarity locus `N P = da`, the cleared action satisfies
   `N * L_Pal = -3 a da² + 3 K_eff N² a - Λ N² a³`, matching the exact second-order
   Einstein–Hilbert minisuperspace Lagrangian.
3. The cleared 4D Friedmann `00` and Raychaudhuri `ij` Einstein numerators satisfy the exact
   4D trace identity `N * E_00^num + 3 * E_ij^num = R^(4)_num - 4 Λ N³ a²`. -/
theorem palatini_4d_minisuperspace_connection_and_field_eqs
    (N dN a da dda P Keff Lam : R) (hP : N * P = da) :
    dPal4D_dP N a da P = 6 * a * (N * P - da) ∧
    dPal4D_dP N a da P = 0 ∧
    N * palatini4DLag N a da P Keff Lam =
      -3 * a * da ^ 2 + 3 * Keff * N ^ 2 * a - Lam * N ^ 2 * a ^ 3 ∧
    N * einstein00Num N a da Keff Lam + 3 * einsteinIJNum N dN a da dda Keff Lam =
      ricci4DNum N dN a da dda Keff - 4 * Lam * N ^ 3 * a ^ 2 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold dPal4D_dP; ring
  · unfold dPal4D_dP; linear_combination 6 * a * hP
  · unfold palatini4DLag
    linear_combination 3 * a * (N * P - da) * hP
  · unfold einstein00Num einsteinIJNum ricci4DNum; ring

end Theorem1

/-! ## Theorem 2: 4D Yang–Mills Trace-Free Decoupling, Bianchi & On-Shell Conservation -/

section Theorem2

variable {R : Type*} [CommRing R]

/-- **Theorem 2 (4D Yang–Mills Trace-Free Decoupling & Exact Contracted Bianchi Identity).**
For any homogeneous 4D Yang–Mills configuration `(f, df, ddf, W, dW)` coupled to the 4D Lorentzian
`R_t × SU_q(2)` Palatini gravity system with arbitrary constant spatial curvature `K_eff`:
1. The 4D YM stress tensor is identically trace-free: `-ρ_YM + 3 p_YM = 0`.
2. Whenever the cleared coupled Einstein–YM equations hold, the 4D scalar curvature decouples
   completely from classical Yang–Mills fields: `2 g² a² (R^(4)_num - 4 Λ N³ a²) = 0`.
3. The 4D gravitational contracted Bianchi identity `d/dt(a³ E_00) = 3 a² da E_ij` holds
   IDENTICALLY for every constant `K_eff` (`∇_Pal`, `∇_HS`, `∇_BM`).
4. The YM energy density satisfies `d/dt(a⁴ ρ_YM) = (3/g²)(a df / N) EL_f`, vanishing identically
   on-shell of the conformally invariant YM equation `EL_f = 0`. -/
theorem yang_mills_4d_trace_free_decoupling_and_conservation
    (N dN a da dda Keff Lam kappa g2 df ddf W dW : R)
    (hE00 : 2 * g2 * a ^ 2 * einstein00Num N a da Keff Lam = kappa * rhoYMNum2 N a df W)
    (hEij : 2 * g2 * a ^ 2 * einsteinIJNum N dN a da dda Keff Lam =
      -kappa * N * pYMNum2 N a df W) :
    -rhoYMNum2 N a df W + 3 * pYMNum2 N a df W = 0 ∧
    2 * g2 * a ^ 2 * (ricci4DNum N dN a da dda Keff - 4 * Lam * N ^ 3 * a ^ 2) = 0 ∧
    dA3E00Num N dN a da dda Keff Lam = 3 * da * einsteinIJNum N dN a da dda Keff Lam ∧
    dA4RhoYMNum2 N dN a da df ddf W dW = 6 * df * ymELNum N dN a da df ddf W dW := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold rhoYMNum2 pYMNum2; ring
  · have htr : N * einstein00Num N a da Keff Lam + 3 * einsteinIJNum N dN a da dda Keff Lam =
        ricci4DNum N dN a da dda Keff - 4 * Lam * N ^ 3 * a ^ 2 := by
      unfold einstein00Num einsteinIJNum ricci4DNum; ring
    have hsum : 2 * g2 * a ^ 2 *
        (N * einstein00Num N a da Keff Lam + 3 * einsteinIJNum N dN a da dda Keff Lam) =
        kappa * N * (rhoYMNum2 N a df W - 3 * pYMNum2 N a df W) := by
      linear_combination N * hE00 + 3 * hEij
    have hym : rhoYMNum2 N a df W - 3 * pYMNum2 N a df W = 0 := by
      unfold rhoYMNum2 pYMNum2; ring
    rw [htr, hym, mul_zero] at hsum
    exact hsum
  · unfold dA3E00Num einsteinIJNum; ring
  · unfold dA4RhoYMNum2 ymELNum; ring

end Theorem2

/-! ## Theorem 3: Woronowicz Pivotal-Trace Conformal Anomaly (`conj:variational-einstein-yang-mills`) -/

section Theorem3

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Theorem 3 (Woronowicz Pivotal-Trace Consistency & `O(H)` Yang–Mills Conformal Anomaly).**
With canonical Woronowicz pivotal element `K_V = diag(1, q², 1, q⁻²)` (`tr_q(I_sp) = [3]_q = H + 3`,
`tr_q(I_4) = [2]_q² = H + 4`):
1. The categorical Einstein trace factor shifts from classical `-2 R` to `-(H + 2) R_q`, strictly
   non-vanishing for all `H ≥ 0` and strictly more negative than `-2 R_q` for `H > 0, R_q > 0`.
2. A classical 4D trace-free Yang–Mills stress tensor (`3 p = ρ`) acquires a strictly positive
   `O(H)` pivotal-trace conformal anomaly: `3 tr_q(T^YM) = H ρ > 0` for all `H > 0, ρ > 0`.
3. Conversely, enforcing pivotal trace-freeness `tr_q(T) = 0` softens the radiation equation of
   state from `3 p = ρ` to `(3 + H) p_q = ρ`, strictly obeying `3 p_q < ρ` for `H > 0, ρ > 0`. -/
theorem woronowicz_pivotal_trace_conformal_anomaly
    (H Rq rho p pq : K) (hH : 0 < H) (hRq : 0 < Rq) (hrho : 0 < rho)
    (hYM : 3 * p = rho) (hPivFree : pivotalStressTrace H rho pq = 0) :
    pivotalEinsteinTrace2 H Rq = -(H + 2) * Rq ∧
    pivotalEinsteinTrace2 H Rq < -2 * Rq ∧
    3 * pivotalStressTrace H rho p = H * rho ∧
    0 < 3 * pivotalStressTrace H rho p ∧
    (3 + H) * pq = rho ∧
    3 * pq < rho := by
  have h1 : pivotalEinsteinTrace2 H Rq = -(H + 2) * Rq := by
    unfold pivotalEinsteinTrace2; ring
  have h2 : pivotalEinsteinTrace2 H Rq < -2 * Rq := by
    rw [h1]
    have hHR : 0 < H * Rq := mul_pos hH hRq
    linarith
  have h3 : 3 * pivotalStressTrace H rho p = H * rho := by
    unfold pivotalStressTrace
    linear_combination (H + 3) * hYM
  have h4 : 0 < 3 * pivotalStressTrace H rho p := by
    rw [h3]; exact mul_pos hH hrho
  have h5 : (3 + H) * pq = rho := by
    unfold pivotalStressTrace at hPivFree
    linarith
  have h6 : 3 * pq < rho := by
    have h3H : 0 < 3 + H := by linarith
    have hpq_pos : 0 < pq := by
      by_contra hle
      have hnp : (3 + H) * pq ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h3H) (le_of_not_gt hle)
      linarith
    have hHpq : 0 < H * pq := mul_pos hH hpq_pos
    linarith
  exact ⟨h1, h2, h3, h4, h5, h6⟩

end Theorem3

/-! ## Theorem 4: Spatial Curvature `k_eff(H)` Ordering & Permanent Palatini Positivity -/

section Theorem4

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Theorem 4 (`N28` 4D Spatial Curvature Shift, Strict Ordering & Permanent Palatini Positivity).**
For the normalized spatial 3-slice curvature `k_eff(H) = -r_sp(H)` on `R_t × SU_q(2)`:
1. Exact cleared defect factorizations show `k_Pal` and `k_HS` have ZERO `O(H)` shift (entering at
   `-5/16 H²` and `-1/2 H²`), while `k_BM` shifts linearly at `-3/2 H`.
2. For ALL `H > 0`: `0 < k_Pal(H) < 1` permanently (Palatini NEVER flips closed `S³` topology to
   hyperbolic!), whereas `k_HS(2) = -1 < 0` and `k_BM(1) = -8/3 < 0` flip sign.
3. For ALL `H > 0`, the strict curvature ordering `k_BM(H) < k_HS(H) < k_Pal(H) < 1` holds. -/
theorem spatial_curvature_ordering_and_palatini_positivity
    (H kPal kHS kBM : K) (hH : 0 < H)
    (hkPal : palDen H ^ 2 * kPal = kPalNum H)
    (hkHS : 2 * kHS = kHSNum2 H)
    (hkBM : (H + 2) * kBM = kBMNum H) :
    palDen H ^ 2 - kPalNum H = H ^ 2 * (H ^ 2 + 4 * H + 5) ∧
    2 * kPalNum H - palDen H ^ 2 * kHSNum2 H = H ^ 2 * (H + 1) ^ 2 * (H ^ 2 + 4 * H + 6) ∧
    (H + 2) * kHSNum2 H - 2 * kBMNum H = H * (3 * H ^ 2 + 10 * H + 6) ∧
    0 < kPal ∧ kPal < 1 ∧ kHS < kPal ∧ kBM < kHS ∧
    kHSNum2 (2 : K) < 0 ∧ kBMNum (1 : K) < 0 := by
  have hd1 : palDen H ^ 2 - kPalNum H = H ^ 2 * (H ^ 2 + 4 * H + 5) := by
    unfold palDen kPalNum; ring
  have hd2 : 2 * kPalNum H - palDen H ^ 2 * kHSNum2 H =
      H ^ 2 * (H + 1) ^ 2 * (H ^ 2 + 4 * H + 6) := by
    unfold palDen kPalNum kHSNum2; ring
  have hd3 : (H + 2) * kHSNum2 H - 2 * kBMNum H = H * (3 * H ^ 2 + 10 * H + 6) := by
    unfold kHSNum2 kBMNum; ring
  have hDpos : 0 < palDen H := by unfold palDen; positivity
  have hD2pos : 0 < palDen H ^ 2 := by positivity
  have hH2pos : 0 < H + 2 := by linarith
  have hkPal_pos : 0 < kPal := by
    apply lt_of_mul_pos_sub hD2pos
    have hnum : 0 < kPalNum H := by unfold kPalNum; positivity
    linarith
  have hkPal_lt1 : kPal < 1 := by
    apply lt_of_mul_pos_sub hD2pos
    have hpos : 0 < H ^ 2 * (H ^ 2 + 4 * H + 5) := by positivity
    have heq : palDen H ^ 2 * (1 - kPal) = H ^ 2 * (H ^ 2 + 4 * H + 5) := by
      linear_combination -hkPal + hd1
    rw [heq]; exact hpos
  have hkHS_lt : kHS < kPal := by
    have h2D2 : 0 < 2 * palDen H ^ 2 := by positivity
    apply lt_of_mul_pos_sub h2D2
    have hpos : 0 < H ^ 2 * (H + 1) ^ 2 * (H ^ 2 + 4 * H + 6) := by positivity
    have heq : 2 * palDen H ^ 2 * (kPal - kHS) = H ^ 2 * (H + 1) ^ 2 * (H ^ 2 + 4 * H + 6) := by
      linear_combination 2 * hkPal - palDen H ^ 2 * hkHS + hd2
    rw [heq]; exact hpos
  have hkBM_lt : kBM < kHS := by
    have h2H2 : 0 < 2 * (H + 2) := by positivity
    apply lt_of_mul_pos_sub h2H2
    have hpos : 0 < H * (3 * H ^ 2 + 10 * H + 6) := by positivity
    have heq : 2 * (H + 2) * (kHS - kBM) = H * (3 * H ^ 2 + 10 * H + 6) := by
      linear_combination (H + 2) * hkHS - 2 * hkBM + hd3
    rw [heq]; exact hpos
  have hHS_flip : kHSNum2 (2 : K) < 0 := by unfold kHSNum2; norm_num
  have hBM_flip : kBMNum (1 : K) < 0 := by unfold kBMNum; norm_num
  exact ⟨hd1, hd2, hd3, hkPal_pos, hkPal_lt1, hkHS_lt, hkBM_lt, hHS_flip, hBM_flip⟩

end Theorem4

/-! ## Theorem 5: Pivotal-Trace Friedmann Curvature `K_piv(H)` Sign Flip & Ordering -/

section Theorem5

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Theorem 5 (Woronowicz Pivotal-Trace Friedmann Curvature `K_piv(H) = ((H+3)/3) k_eff(H)`).**
Including the canonical Woronowicz spatial quantum dimension `[3]_q = 3 + H` turns the `O(H²)`
Palatini depression `k_Pal < 1` into a strictly POSITIVE `+H/3` Friedmann curvature boost
`K_piv^Pal(H) > 1` on the entire physical domain `0 < H ≤ 3`, while keeping `K_piv^BM < 1` on
`0 < H ≤ 1/2` and preserving the strict ordering `K_piv^BM < K_piv^HS < K_piv^Pal` for all `H > 0`. -/
theorem pivotal_friedmann_curvature_shift_and_ordering
    (H KPivPal KPivHS KPivBM : K) (hH : 0 < H)
    (hH3 : H ≤ 3)
    (hP : 3 * palDen H ^ 2 * KPivPal = kPivPalNum3 H)
    (hS : 6 * KPivHS = kPivHSNum6 H)
    (hB : 3 * (H + 2) * KPivBM = kPivBMNum3 H) :
    kPivPalNum3 H - 3 * palDen H ^ 2 = H * (16 + 9 * H - H ^ 3) ∧
    1 < KPivPal ∧
    KPivHS < KPivPal ∧
    KPivBM < KPivHS ∧
    (2 * H ≤ 1 → KPivBM < 1) := by
  have hshift : kPivPalNum3 H - 3 * palDen H ^ 2 = H * (16 + 9 * H - H ^ 3) := by
    unfold kPivPalNum3 kPalNum palDen; ring
  have h3D2 : 0 < 3 * palDen H ^ 2 := by unfold palDen; positivity
  have hH3pos : 0 < H + 3 := by linarith
  have hgt1 : 1 < KPivPal := by
    apply lt_of_mul_pos_sub h3D2
    have h9 : 0 ≤ 9 - H ^ 2 := by nlinarith only [hH, hH3]
    have hterm : 0 ≤ H * (9 - H ^ 2) := mul_nonneg (le_of_lt hH) h9
    have hpoly : 0 < 16 + 9 * H - H ^ 3 := by linarith only [hterm]
    have hprod : 0 < H * (16 + 9 * H - H ^ 3) := mul_pos hH hpoly
    have heq : 3 * palDen H ^ 2 * (KPivPal - 1) = H * (16 + 9 * H - H ^ 3) := by
      linear_combination hP + hshift
    rw [heq]; exact hprod
  have hHS_lt : KPivHS < KPivPal := by
    have h6D2 : 0 < 6 * palDen H ^ 2 := by unfold palDen; positivity
    apply lt_of_mul_pos_sub h6D2
    have hdiff : 2 * kPivPalNum3 H - palDen H ^ 2 * kPivHSNum6 H =
        H ^ 2 * (H + 1) ^ 2 * (H + 3) * (H ^ 2 + 4 * H + 6) := by
      unfold kPivPalNum3 kPivHSNum6 kPalNum kHSNum2 palDen; ring
    have hpos : 0 < H ^ 2 * (H + 1) ^ 2 * (H + 3) * (H ^ 2 + 4 * H + 6) := by positivity
    have heq : 6 * palDen H ^ 2 * (KPivPal - KPivHS) =
        H ^ 2 * (H + 1) ^ 2 * (H + 3) * (H ^ 2 + 4 * H + 6) := by
      linear_combination 2 * hP - palDen H ^ 2 * hS + hdiff
    rw [heq]; exact hpos
  have hBM_lt : KPivBM < KPivHS := by
    have h6H2 : 0 < 6 * (H + 2) := by linarith
    apply lt_of_mul_pos_sub h6H2
    have hdiff : (H + 2) * kPivHSNum6 H - 2 * kPivBMNum3 H =
        H * (H + 3) * (3 * H ^ 2 + 10 * H + 6) := by
      unfold kPivHSNum6 kPivBMNum3 kHSNum2 kBMNum; ring
    have hpos : 0 < H * (H + 3) * (3 * H ^ 2 + 10 * H + 6) := by positivity
    have heq : 6 * (H + 2) * (KPivHS - KPivBM) = H * (H + 3) * (3 * H ^ 2 + 10 * H + 6) := by
      linear_combination (H + 2) * hS - 2 * hB + hdiff
    rw [heq]; exact hpos
  have hBM_lt1 : 2 * H ≤ 1 → KPivBM < 1 := by
    intro _
    have h3H2 : 0 < 3 * (H + 2) := by linarith
    apply lt_of_mul_pos_sub h3H2
    have hdiff : 3 * (H + 2) - kPivBMNum3 H = H * (2 * H ^ 3 + 12 * H ^ 2 + 20 * H + 7) := by
      unfold kPivBMNum3 kBMNum; ring
    have hpos : 0 < H * (2 * H ^ 3 + 12 * H ^ 2 + 20 * H + 7) := by positivity
    have heq : 3 * (H + 2) * (1 - KPivBM) = H * (2 * H ^ 3 + 12 * H ^ 2 + 20 * H + 7) := by
      linear_combination -hB + hdiff
    rw [heq]; exact hpos
  exact ⟨hshift, hgt1, hHS_lt, hBM_lt, hBM_lt1⟩

end Theorem5

/-! ## Theorem 6: F26 Proton-Patch Division-Free Ring Brackets for Geometric Instantons -/

section Theorem6

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Theorem 6 (`F26` Geometric Instanton Ring Brackets over the Proton Patch).**
Let `q * qi = 1`, `Qabs = q + qi - 2` (`= |Q|`), `Scell = Qabs * qi²`, and `s = q² - 1`.
1. Across the ENTIRE wide proton patch `110/100 ≤ q ≤ 111/100` and `314/100 < pi < 315/100`:
   - `91 < 1/|Q| ≤ 110` (cleared: `91 * Qabs < 1 ∧ 1 ≤ 110 * Qabs`),
   - `1/S_cell > 113 > 105` PERMANENTLY (cleared: `113 * Scell < 1`, excluded above `[75, 105]`),
   - `27 < 2π / (q² - 1) < 30` PERMANENTLY (cleared: `27 * s < 2 * pi ∧ 2 * pi < 30 * s`,
     excluded below `[75, 105]` by `> 25` decades!).
2. On the tight proton patch `1109/1000 ≤ q ≤ 1110/1000`:
   - `91 < 1/|Q| < 94` (cleared: `91 * Qabs < 1 ∧ 1 < 94 * Qabs`), strictly inside `[75, 105]`! -/
theorem proton_patch_instanton_ring_brackets
    (q qi pi : K) (hq : q * qi = 1)
    (hq_lo : 110 ≤ 100 * q) (hq_hi : 100 * q ≤ 111)
    (hpi_lo : 314 < 100 * pi) (hpi_hi : 100 * pi < 315) :
    let Qabs := q + qi - 2
    let Scell := Qabs * qi ^ 2
    let s := q ^ 2 - 1
    0 < Qabs ∧
    91 * Qabs < 1 ∧
    1 ≤ 110 * Qabs ∧
    113 * Scell < 1 ∧
    27 * s < 2 * pi ∧
    2 * pi < 30 * s ∧
    (1109 ≤ 1000 * q → 1 < 94 * Qabs) := by
  intro Qabs Scell s
  have hq_pos : 0 < q := by linarith only [hq_lo]
  have hq_gt1 : 0 < q - 1 := by linarith only [hq_lo]
  have hq3_pos : 0 < q ^ 3 := by positivity
  have hQ_id : q * Qabs = (q - 1) ^ 2 := by
    change q * (q + qi - 2) = (q - 1) ^ 2
    linear_combination hq
  have hSc_exact : q ^ 3 * Scell = (q - 1) ^ 2 := by
    have h1 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hq
    calc q ^ 3 * Scell
        = (q * Qabs) * (q ^ 2 * qi ^ 2) := by
            change q ^ 3 * (Qabs * qi ^ 2) = (q * Qabs) * (q ^ 2 * qi ^ 2); ring
      _ = (q - 1) ^ 2 * 1 := by rw [hQ_id, h1]
      _ = (q - 1) ^ 2 := by ring
  have hQ_pos : 0 < Qabs := by
    apply lt_of_mul_pos_sub hq_pos
    have hsq : 0 < (q - 1) ^ 2 := by positivity
    linarith only [hQ_id, hsq]
  -- Wide patch: 91 * Qabs < 1  <=>  91 * (q - 1)^2 < q
  have h91 : 91 * Qabs < 1 := by
    apply lt_of_mul_pos_sub hq_pos
    have ht : 0 ≤ 111 - 100 * q := by linarith only [hq_hi]
    have hu : 0 ≤ 100 * q - 110 := by linarith only [hq_lo]
    have hpoly : 0 < 10000 * (q - 91 * (q - 1) ^ 2) := by
      have hid : 10000 * (q - 91 * (q - 1) ^ 2) =
          89 + (111 - 100 * q) * (1902 - 91 * (111 - 100 * q)) := by ring
      have hfac : 0 < 1902 - 91 * (111 - 100 * q) := by linarith only [hu]
      have hterm : 0 ≤ (111 - 100 * q) * (1902 - 91 * (111 - 100 * q)) :=
        mul_nonneg ht (le_of_lt hfac)
      linarith only [hid, hterm]
    have hdiff : 0 < q - 91 * (q - 1) ^ 2 := by linarith only [hpoly]
    linear_combination hdiff + 91 * hQ_id
  -- Wide patch: 1 <= 110 * Qabs  <=>  q <= 110 * (q - 1)^2
  have h110 : 1 ≤ 110 * Qabs := by
    by_contra hlt
    have hgt : 0 < q * (1 - 110 * Qabs) := mul_pos hq_pos (sub_pos.mpr (lt_of_not_ge hlt))
    have hu : 0 ≤ 100 * q - 110 := by linarith only [hq_lo]
    have hnonneg : 0 ≤ 10000 * (110 * (q - 1) ^ 2 - q) := by
      have hid : 10000 * (110 * (q - 1) ^ 2 - q) =
          (100 * q - 110) * (2100 + 110 * (100 * q - 110)) := by ring
      have hfac : 0 ≤ 2100 + 110 * (100 * q - 110) := by linarith only [hu]
      rw [hid]; exact mul_nonneg hu hfac
    have hle : q ≤ 110 * (q - 1) ^ 2 := by linarith only [hnonneg]
    have heq : q * (1 - 110 * Qabs) = q - 110 * (q - 1) ^ 2 := by
      linear_combination -110 * hQ_id
    linarith only [hgt, hle, heq]
  -- Wide patch: 113 * Scell < 1  <=>  113 * (q - 1)^2 < q^3
  have h113 : 113 * Scell < 1 := by
    apply lt_of_mul_pos_sub hq3_pos
    have ht : 0 ≤ 111 - 100 * q := by linarith only [hq_hi]
    have ht1 : 111 - 100 * q ≤ 1 := by linarith only [hq_lo]
    have hpoly : 0 < 1000000 * (q ^ 3 - 113 * (q - 1) ^ 2) := by
      have hid : 1000000 * (q ^ 3 - 113 * (q - 1) ^ 2) =
          331 + (111 - 100 * q) * (211637 - (111 - 100 * q) * (10967 + (111 - 100 * q))) := by
        ring
      have htsq : (111 - 100 * q) * (10967 + (111 - 100 * q)) ≤ 10968 := by
        nlinarith only [ht, ht1]
      have hf3 : 0 ≤ (111 - 100 * q) * (211637 - (111 - 100 * q) * (10967 + (111 - 100 * q))) :=
        mul_nonneg ht (by linarith only [htsq])
      linarith only [hid, hf3]
    have hdiff : 0 < q ^ 3 - 113 * (q - 1) ^ 2 := by linarith only [hpoly]
    have heq : q ^ 3 * (1 - 113 * Scell) = q ^ 3 - 113 * (q - 1) ^ 2 := by
      linear_combination -113 * hSc_exact
    rw [heq]; exact hdiff
  -- Wide patch: 27 < 2*pi / (q^2 - 1) < 30
  have hs_bounds : 2100 ≤ 10000 * s ∧ 10000 * s ≤ 2321 := by
    have hs_eq : 10000 * s = (100 * q) ^ 2 - 10000 := by change 10000 * (q ^ 2 - 1) = _; ring
    constructor
    · nlinarith only [hs_eq, hq_lo]
    · nlinarith only [hs_eq, hq_hi, hq_lo]
  have h27 : 27 * s < 2 * pi := by
    have h1 : 27 * (10000 * s) ≤ 27 * 2321 := by linarith only [hs_bounds.2]
    have h2 : 27 * 2321 < 200 * (100 * pi) := by linarith only [hpi_lo]
    linarith only [h1, h2]
  have h30 : 2 * pi < 30 * s := by
    have h1 : 200 * (100 * pi) < 200 * 315 := by linarith only [hpi_hi]
    have h2 : 200 * 315 ≤ 30 * (10000 * s) := by linarith only [hs_bounds.1]
    linarith only [h1, h2]
  -- Tight patch: 1109 <= 1000 * q -> 1 < 94 * Qabs  <=>  q < 94 * (q - 1)^2
  have h94 : 1109 ≤ 1000 * q → 1 < 94 * Qabs := by
    intro htight
    apply lt_of_mul_pos_sub hq_pos
    have hu : 0 ≤ 1000 * q - 1109 := by linarith only [htight]
    have hpoly : 0 < 1000000 * (94 * (q - 1) ^ 2 - q) := by
      have hid : 1000000 * (94 * (q - 1) ^ 2 - q) =
          7814 + (1000 * q - 1109) * (19492 + 94 * (1000 * q - 1109)) := by ring
      have hfac : 0 ≤ 19492 + 94 * (1000 * q - 1109) := by linarith only [hu]
      have hterm : 0 ≤ (1000 * q - 1109) * (19492 + 94 * (1000 * q - 1109)) :=
        mul_nonneg hu hfac
      linarith only [hid, hterm]
    have hdiff : 0 < 94 * (q - 1) ^ 2 - q := by linarith only [hpoly]
    have heq : q * (94 * Qabs - 1) = 94 * (q - 1) ^ 2 - q := by
      linear_combination 94 * hQ_id
    rw [heq]; exact hdiff
  exact ⟨hQ_pos, h91, h110, h113, h27, h30, h94⟩

end Theorem6

/-! ## Theorem 7: Pre-Registered 7-Action Instanton Classification & 20-Decade Exclusion -/

section Theorem7

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Theorem 7 (`F26` Pre-Registered 7-Action Instanton Classification & `> 20`-Decade Exclusion).**
For the pre-registered catalog of 7 canonical QOU non-perturbative actions:
`S_1 = 1/|Q|`, `S_2 = 1/S_cell`, `S_3 = 2π/α_EM`, `S_4 = 2π/α_U^(1110)`,
`S_5 = 4π/g_2²(M_Z) = α_2⁻¹(M_Z)`, `S_6 = 8π²/g_3²(M_U)`, `S_7 = 2π/(q² - 1)`:
1. Exact unification identity: when `g_3²(M_U) * α_U⁻¹ = 4π`, `S_6 = S_4` identically!
2. Across the wide certified QOU/SM brackets `314/100 < pi`, `137 < invAem`,
   `40 < invAU`, `29 < invA2 < 31`, and gravitational target `88 < S_target < 89`
   (with 20-decade threshold `ln(10²⁰) < 47`):
   - `S_3 > 860` (`S_3 - S_target > 771 > 47`, excluded by `> 330` decades),
   - `S_4 = S_6 > 251` (`S_4 - S_target > 162 > 47`, excluded by `> 70` decades),
   - `S_5 < 31` (`S_target - S_5 > 57 > 47`, excluded by `> 24` decades),
   - `S_5^BPST = 2π α_2⁻¹ > 182` (`S_5^BPST - S_target > 93 > 47`, excluded by `> 40` decades),
   - `S_7 < 30` (`S_target - S_7 > 58 > 47`, excluded by `> 25` decades),
   - `S_2 > 113 > 105` (excluded above `[75, 105]` by `> 10` decades),
   - `S_1 ∈ (91, 94)` is the UNIQUE survivor inside `[75, 105]`, yet still satisfies
     `S_1 - S_target > 2` (honest `> e²` prefactor gap, `42.3×` exact at `q_0`!). -/
theorem gauge_instanton_actions_20_decade_exclusion
    (pi invAem invAU invA2 g3SqU S1 S2 S6 S7 Starget : K)
    (hpi_lo : 314 < 100 * pi)
    (hAem : 137 < invAem)
    (hAU_lo : 40 < invAU)
    (hA2_lo : 29 < invA2) (hA2_hi : invA2 < 31)
    (hUnif : g3SqU * invAU = 4 * pi) (hg3_pos : 0 < g3SqU)
    (hS6 : g3SqU * S6 = 8 * pi ^ 2)
    (hS1_lo : 91 < S1) (hS1_hi : S1 < 94)
    (hS2_lo : 113 < S2)
    (hS7_hi : S7 < 30)
    (hSt_lo : 88 < Starget) (hSt_hi : Starget < 89) :
    let S3 := 2 * pi * invAem
    let S4 := 2 * pi * invAU
    let S5 := invA2
    let S5bpst := 2 * pi * invA2
    S6 = S4 ∧
    (75 < S1 ∧ S1 < 105) ∧
    2 < S1 - Starget ∧
    105 < S2 ∧
    47 < S3 - Starget ∧
    47 < S4 - Starget ∧
    47 < S6 - Starget ∧
    47 < Starget - S5 ∧
    47 < S5bpst - Starget ∧
    47 < Starget - S7 := by
  intro S3 S4 S5 S5bpst
  have hpi_pos : 0 < pi := by linarith only [hpi_lo]
  have hS6_eq : S6 = S4 := by
    have hmul : g3SqU * (S6 - S4) = 0 := by
      change g3SqU * (S6 - 2 * pi * invAU) = 0
      linear_combination hS6 - 2 * pi * hUnif
    have hne : g3SqU ≠ 0 := ne_of_gt hg3_pos
    exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left hne)
  have hS3_gt : 860 < S3 := by
    change 860 < 2 * pi * invAem
    nlinarith only [hpi_lo, hAem]
  have hS4_gt : 251 < S4 := by
    change 251 < 2 * pi * invAU
    nlinarith only [hpi_lo, hAU_lo]
  have hS5bpst_gt : 182 < S5bpst := by
    change 182 < 2 * pi * invA2
    nlinarith only [hpi_lo, hA2_lo]
  refine ⟨hS6_eq, ⟨by linarith only [hS1_lo], by linarith only [hS1_hi]⟩,
    by linarith only [hS1_lo, hSt_hi], by linarith only [hS2_lo],
    by linarith only [hS3_gt, hSt_hi], by linarith only [hS4_gt, hSt_hi],
    ?_, by linarith only [hSt_lo, hA2_hi], by linarith only [hS5bpst_gt, hSt_hi],
    by linarith only [hSt_lo, hS7_hi]⟩
  rw [hS6_eq]; linarith only [hS4_gt, hSt_hi]

end Theorem7

/-! ## Theorem 8: Cell-Action vs Curvature-Action Separation (`1/S_cell - 1/|Q| > 21`) -/

section Theorem8

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Theorem 8 (Exact Cell-Action vs Curvature-Action Separation: `1/S_cell - 1/|Q| > 21`).**
Because `S_cell = |Q| / q²`, the reciprocal cell action and reciprocal curvature action obey the
exact identity `|Q| * (1/S_cell - 1/|Q|) = q² - 1`, i.e. `(q - 1) * (1/S_cell - 1/|Q|) = q(q + 1)`.
Across the entire proton patch `110/100 ≤ q ≤ 111/100`, this proves `1/S_cell - 1/|Q| > 21`
(separating `exp(-1/S_cell)` from `exp(-1/|Q|)` by `> e²¹ > 10⁹`, `10.88` decades exact at `q_0`),
proving honestly that QOU's cell action `S_cell` does NOT generate `exp(-1/|Q|)`. -/
theorem instanton_cell_vs_curvature_separation
    (q qi invQ invScell : K) (hq : q * qi = 1)
    (hq_lo : 110 ≤ 100 * q) (hq_hi : 100 * q ≤ 111)
    (hinvQ : (q + qi - 2) * invQ = 1)
    (hinvSc : ((q + qi - 2) * qi ^ 2) * invScell = 1) :
    (q - 1) * (invScell - invQ) = q * (q + 1) ∧
    21 < invScell - invQ := by
  have hq_pos : 0 < q := by linarith only [hq_lo]
  have hqm1_pos : 0 < q - 1 := by linarith only [hq_lo]
  have hQ_id : q * (q + qi - 2) = (q - 1) ^ 2 := by linear_combination hq
  have hq2qi2 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hq
  have hSc_id : (q - 1) ^ 2 * invScell = q ^ 3 := by
    have h1 : q ^ 3 * (((q + qi - 2) * qi ^ 2) * invScell) = q ^ 3 := by
      rw [hinvSc, mul_one]
    have h2 : q ^ 3 * (((q + qi - 2) * qi ^ 2) * invScell) =
        (q * (q + qi - 2)) * (q ^ 2 * qi ^ 2) * invScell := by ring
    rw [h2, hQ_id, hq2qi2, mul_one] at h1
    exact h1
  have hQ_inv_id : (q - 1) ^ 2 * invQ = q := by
    have h1 : q * ((q + qi - 2) * invQ) = q := by rw [hinvQ, mul_one]
    have h2 : q * ((q + qi - 2) * invQ) = (q * (q + qi - 2)) * invQ := by ring
    rw [h2, hQ_id] at h1
    exact h1
  have hdiff_sq : (q - 1) * ((q - 1) * (invScell - invQ) - q * (q + 1)) = 0 := by
    linear_combination hSc_id - hQ_inv_id
  have hdiff_eq : (q - 1) * (invScell - invQ) = q * (q + 1) :=
    sub_eq_zero.mp ((mul_eq_zero.mp hdiff_sq).resolve_left (ne_of_gt hqm1_pos))
  have hgt21 : 21 < invScell - invQ := by
    apply lt_of_mul_pos_sub hqm1_pos
    have ht : 0 ≤ 111 - 100 * q := by linarith only [hq_hi]
    have hpoly : 0 < 10000 * (q * (q + 1) - 21 * (q - 1)) := by
      have hid : 10000 * (q * (q + 1) - 21 * (q - 1)) =
          321 + (111 - 100 * q) * (1778 + (111 - 100 * q)) := by ring
      have hfac : 0 ≤ 1778 + (111 - 100 * q) := by linarith only [ht]
      have hterm : 0 ≤ (111 - 100 * q) * (1778 + (111 - 100 * q)) := mul_nonneg ht hfac
      linarith only [hid, hterm]
    have hpos : 0 < q * (q + 1) - 21 * (q - 1) := by linarith only [hpoly]
    have heq : (q - 1) * (invScell - invQ - 21) = q * (q + 1) - 21 * (q - 1) := by
      linear_combination hdiff_eq
    rw [heq]; exact hpos
  exact ⟨hdiff_eq, hgt21⟩

end Theorem8

/-! ## Theorem 9: Concrete Integer Non-Vacuity Witnesses -/

section Theorem9

/-- **Theorem 9 (Concrete Integer Non-Vacuity Witnesses).** -/
theorem nonvacuity_witnesses_int :
    palDen (0 : Int) = 4 ∧
    kPalNum (0 : Int) = 16 ∧
    kHSNum2 (0 : Int) = 2 ∧
    kBMNum (0 : Int) = 2 ∧
    kHSNum2 (2 : Int) = -2 ∧
    kBMNum (1 : Int) = -8 ∧
    kPivPalNum3 (0 : Int) = 48 ∧
    dPal4D_dP (1 : Int) 2 6 6 = 0 ∧
    -rhoYMNum2 (1 : Int) 2 3 5 + 3 * pYMNum2 (1 : Int) 2 3 5 = 0 ∧
    pivotalEinsteinTrace2 (0 : Int) 1 = -2 ∧
    pivotalStressTrace (1 : Int) 3 1 = 1 := by
  simp [palDen, kPalNum, kHSNum2, kBMNum, kPivPalNum3, dPal4D_dP, rhoYMNum2, pYMNum2,
    pivotalEinsteinTrace2, pivotalStressTrace]

end Theorem9

/-! ## Theorem 10: Unified Stage-`T2` Capstone (`§3b-cond`, zero global instances) -/

section Theorem10

/-- Unified Stage-`T2` structure certifying the `N28` 4D Lorentzian Palatini–Einstein–YM bridge
and the `F26` pre-registered 7-action instanton classification. -/
structure N28FourDPalatiniF26InstantonPackage (K : Type*) [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (H kPal kHS kBM KPivPal KPivHS KPivBM : K)
    (q qi pi invAem invAU invA2 g3SqU S1 S2 S6 S7 Starget : K) : Prop where
  palatini_permanent_positivity : 0 < kPal ∧ kPal < 1
  spatial_curvature_ordering : kBM < kHS ∧ kHS < kPal
  pivotal_friedmann_boost : 1 < KPivPal ∧ KPivBM < KPivHS ∧ KPivHS < KPivPal
  unification_identity : S6 = 2 * pi * invAU
  unique_band_survivor : 75 < S1 ∧ S1 < 105 ∧ 2 < S1 - Starget
  cell_action_excluded : 105 < S2 ∧ 21 < S2 - S1
  five_actions_20dex_excluded :
    47 < 2 * pi * invAem - Starget ∧
    47 < 2 * pi * invAU - Starget ∧
    47 < S6 - Starget ∧
    47 < Starget - invA2 ∧
    47 < Starget - S7

/-- **Theorem 10 (Unified `N28` 4D Palatini–YM + `F26` Pre-Registered Instanton Capstone).** -/
theorem n28_4d_palatini_and_f26_instanton_capstone
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (H kPal kHS kBM KPivPal KPivHS KPivBM : K)
    (q qi pi invAem invAU invA2 g3SqU S1 S2 S6 S7 Starget : K)
    (hH : 0 < H) (hH3 : H ≤ 3)
    (hkPal : palDen H ^ 2 * kPal = kPalNum H)
    (hkHS : 2 * kHS = kHSNum2 H)
    (hkBM : (H + 2) * kBM = kBMNum H)
    (hP : 3 * palDen H ^ 2 * KPivPal = kPivPalNum3 H)
    (hS : 6 * KPivHS = kPivHSNum6 H)
    (hB : 3 * (H + 2) * KPivBM = kPivBMNum3 H)
    (hq : q * qi = 1)
    (hq_lo : 1109 ≤ 1000 * q) (hq_hi : 100 * q ≤ 111)
    (hpi_lo : 314 < 100 * pi) (hpi_hi : 100 * pi < 315)
    (hAem : 137 < invAem)
    (hAU_lo : 40 < invAU)
    (hA2_lo : 29 < invA2) (hA2_hi : invA2 < 31)
    (hUnif : g3SqU * invAU = 4 * pi) (hg3_pos : 0 < g3SqU)
    (hS6 : g3SqU * S6 = 8 * pi ^ 2)
    (hS1 : (q + qi - 2) * S1 = 1)
    (hS2 : ((q + qi - 2) * qi ^ 2) * S2 = 1)
    (hS7 : (q ^ 2 - 1) * S7 = 2 * pi)
    (hSt_lo : 88 < Starget) (hSt_hi : Starget < 89) :
    N28FourDPalatiniF26InstantonPackage K H kPal kHS kBM KPivPal KPivHS KPivBM
      q qi pi invAem invAU invA2 g3SqU S1 S2 S6 S7 Starget := by
  have hq_wide : 110 ≤ 100 * q := by linarith only [hq_lo]
  have hT4 := spatial_curvature_ordering_and_palatini_positivity H kPal kHS kBM hH hkPal hkHS hkBM
  have hT5 := pivotal_friedmann_curvature_shift_and_ordering H KPivPal KPivHS KPivBM hH
    hH3 hP hS hB
  have hT6 := proton_patch_instanton_ring_brackets q qi pi hq hq_wide hq_hi hpi_lo hpi_hi
  have hQ_pos : 0 < q + qi - 2 := hT6.1
  have hS1_lo : 91 < S1 := by
    apply lt_of_mul_pos_sub hQ_pos
    linarith only [hS1, hT6.2.1]
  have hS1_hi : S1 < 94 := by
    apply lt_of_mul_pos_sub hQ_pos
    have h94 := hT6.2.2.2.2.2.2 hq_lo
    linarith only [hS1, h94]
  have hq_pos : 0 < q := by linarith only [hq_wide]
  have hqi_pos : 0 < qi := by
    by_contra hle
    have hnp : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) (le_of_not_gt hle)
    linarith only [hq, hnp]
  have hSc_pos : 0 < (q + qi - 2) * qi ^ 2 := by positivity
  have hS2_lo : 113 < S2 := by
    apply lt_of_mul_pos_sub hSc_pos
    linarith only [hS2, hT6.2.2.2.1]
  have hs_pos : 0 < q ^ 2 - 1 := by nlinarith only [hq_wide]
  have hS7_hi : S7 < 30 := by
    apply lt_of_mul_pos_sub hs_pos
    linarith only [hS7, hT6.2.2.2.2.2.1]
  have hT7 := gauge_instanton_actions_20_decade_exclusion pi invAem invAU invA2 g3SqU
    S1 S2 S6 S7 Starget hpi_lo hAem hAU_lo hA2_lo hA2_hi hUnif hg3_pos hS6
    hS1_lo hS1_hi hS2_lo hS7_hi hSt_lo hSt_hi
  have hT8 := instanton_cell_vs_curvature_separation q qi S1 S2 hq hq_wide hq_hi hS1 hS2
  exact {
    palatini_permanent_positivity := ⟨hT4.2.2.2.1, hT4.2.2.2.2.1⟩
    spatial_curvature_ordering := ⟨hT4.2.2.2.2.2.2.1, hT4.2.2.2.2.2.1⟩
    pivotal_friedmann_boost := ⟨hT5.2.1, hT5.2.2.2.1, hT5.2.2.1⟩
    unification_identity := hT7.1
    unique_band_survivor := ⟨hT7.2.1.1, hT7.2.1.2, hT7.2.2.1⟩
    cell_action_excluded := ⟨hT7.2.2.2.1, hT8.2⟩
    five_actions_20dex_excluded :=
      ⟨hT7.2.2.2.2.1, hT7.2.2.2.2.2.1, hT7.2.2.2.2.2.2.1,
       hT7.2.2.2.2.2.2.2.1, hT7.2.2.2.2.2.2.2.2.2⟩
  }

end Theorem10

end QOU.StandardModel.N28FourDPalatiniAndF26InstantonBridge
