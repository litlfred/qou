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
2. **`F26` / `conj:gravitational-coupling-fefferman`**: exact relations between the canonical
   non-perturbative actions `1/|Q|`, `1/S_cell`, `2π/α_U`, `8π²/g_3²(M_U)` and `2π/(q² - 1)`, for
   every `q > 1`: the two unification actions coincide when `g_3² α_U⁻¹ = 4π`, the cell action
   exceeds the curvature action by exactly `q(q + 1)/(q - 1) > 5`, and the curvature action exceeds
   `2π/(q² - 1)` exactly when `2π (q - 1) < q (q + 1)`.
   Both `N28` and `F26` stay OPEN (zero fake retirements).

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

/-! ## Theorem 6: Exact Thresholds for the Curvature and Cell Actions -/

section Theorem6

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Theorem 6 (Exact Thresholds for the Curvature and Cell Gaps).**
Let `q * qi = 1` with `1 < q`, `Qabs = q + qi - 2` (`= |Q|`) and `Scell = Qabs * qi²`. Then
`q |Q| = (q - 1)²` and `q³ S_cell = (q - 1)²`, both gaps are positive with `S_cell < |Q|`, and for
every `N` the reciprocal actions pass `N` exactly at a polynomial threshold:
`N |Q| < 1 ↔ N (q - 1)² < q` and `N S_cell < 1 ↔ N (q - 1)² < q³`. -/
theorem curvature_and_cell_gap_thresholds
    (q qi : K) (hq : q * qi = 1) (hq1 : 1 < q) :
    let Qabs := q + qi - 2
    let Scell := Qabs * qi ^ 2
    q * Qabs = (q - 1) ^ 2 ∧
    q ^ 3 * Scell = (q - 1) ^ 2 ∧
    0 < Scell ∧
    Scell < Qabs ∧
    (∀ N : K, N * Qabs < 1 ↔ N * (q - 1) ^ 2 < q) ∧
    (∀ N : K, N * Scell < 1 ↔ N * (q - 1) ^ 2 < q ^ 3) := by
  intro Qabs Scell
  have hq_pos : 0 < q := by linarith only [hq1]
  have hqm1 : 0 < q - 1 := by linarith only [hq1]
  have hq3_pos : 0 < q ^ 3 := by positivity
  have hsq : 0 < (q - 1) ^ 2 := by positivity
  have hQ_id : q * Qabs = (q - 1) ^ 2 := by
    change q * (q + qi - 2) = (q - 1) ^ 2
    linear_combination hq
  have hSc_id : q ^ 3 * Scell = (q - 1) ^ 2 := by
    have h1 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hq
    calc q ^ 3 * Scell
        = (q * Qabs) * (q ^ 2 * qi ^ 2) := by
            change q ^ 3 * (Qabs * qi ^ 2) = (q * Qabs) * (q ^ 2 * qi ^ 2); ring
      _ = (q - 1) ^ 2 := by rw [hQ_id, h1, mul_one]
  have hSc_pos : 0 < Scell := by
    apply lt_of_mul_pos_sub hq3_pos
    linarith only [hSc_id, hsq]
  have hQ_eq : Qabs = q ^ 2 * Scell := by
    have h1 : q ^ 2 * qi ^ 2 = 1 := by linear_combination (q * qi + 1) * hq
    change Qabs = q ^ 2 * (Qabs * qi ^ 2)
    linear_combination -Qabs * h1
  have hlt : Scell < Qabs := by
    have hq2 : 0 < q ^ 2 - 1 := by
      have : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
      rw [this]; exact mul_pos hqm1 (by linarith only [hq_pos])
    have := mul_pos hq2 hSc_pos
    linarith only [this, hQ_eq]
  refine ⟨hQ_id, hSc_id, hSc_pos, hlt, fun N => ?_, fun N => ?_⟩
  · rw [← mul_lt_mul_iff_right₀ hq_pos, mul_one,
      show q * (N * Qabs) = N * (q - 1) ^ 2 by rw [← hQ_id]; ring]
  · rw [← mul_lt_mul_iff_right₀ hq3_pos, mul_one,
      show q ^ 3 * (N * Scell) = N * (q - 1) ^ 2 by rw [← hSc_id]; ring]

end Theorem6

/-! ## Theorem 7: The Two Unification Actions Coincide -/

section Theorem7

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Theorem 7 (Unification Identity for the Gauge Instanton Actions).**
If the strong coupling at the unification scale satisfies `g_3² α_U⁻¹ = 4π` with `0 < g_3²`, then
the gauge instanton action `S_6`, defined by `g_3² S_6 = 8π²`, equals `S_4 = 2π α_U⁻¹`. -/
theorem gauge_instanton_unification_identity
    (pi invAU g3SqU S6 : K)
    (hUnif : g3SqU * invAU = 4 * pi) (hg3_pos : 0 < g3SqU)
    (hS6 : g3SqU * S6 = 8 * pi ^ 2) :
    S6 = 2 * pi * invAU := by
  have hmul : g3SqU * (S6 - 2 * pi * invAU) = 0 := by
    linear_combination hS6 - 2 * pi * hUnif
  exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left (ne_of_gt hg3_pos))

end Theorem7

/-! ## Theorem 8: Cell-Action vs Curvature-Action Separation -/

section Theorem8

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Theorem 8 (Exact Cell-Action vs Curvature-Action Separation).**
Because `S_cell = |Q| / q²`, the reciprocal cell action and reciprocal curvature action obey
`(q - 1) (1/S_cell - 1/|Q|) = q (q + 1)`. For every `q > 1` the separation is therefore greater than
`5`, since `q (q + 1) - 5 (q - 1) = (q - 2)² + 1 > 0`: the cell action `S_cell` does not generate
`exp(-1/|Q|)` at any `q`. For every `N` the separation exceeds `N` exactly when
`N (q - 1) < q (q + 1)`. Writing `S_7` for `2π/(q² - 1)`, the curvature action exceeds `S_7`
exactly when `2π (q - 1) < q (q + 1)`. -/
theorem instanton_cell_vs_curvature_separation
    (q qi pi invQ invScell S7 : K) (hq : q * qi = 1) (hq1 : 1 < q)
    (hinvQ : (q + qi - 2) * invQ = 1)
    (hinvSc : ((q + qi - 2) * qi ^ 2) * invScell = 1)
    (hS7 : (q ^ 2 - 1) * S7 = 2 * pi) :
    (q - 1) * (invScell - invQ) = q * (q + 1) ∧
    5 < invScell - invQ ∧
    (∀ N : K, N < invScell - invQ ↔ N * (q - 1) < q * (q + 1)) ∧
    (S7 < invQ ↔ 2 * pi * (q - 1) < q * (q + 1)) := by
  have hq_pos : 0 < q := by linarith only [hq1]
  have hqm1_pos : 0 < q - 1 := by linarith only [hq1]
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
  have hthr : ∀ N : K, N < invScell - invQ ↔ N * (q - 1) < q * (q + 1) := fun N => by
    rw [← hdiff_eq, mul_comm N, mul_lt_mul_iff_right₀ hqm1_pos]
  have hgt5 : 5 < invScell - invQ := by
    rw [hthr]
    have hs := sq_nonneg (q - 2)
    linarith only [hs]
  have hS7iff : S7 < invQ ↔ 2 * pi * (q - 1) < q * (q + 1) := by
    have hc : 0 < (q - 1) ^ 2 * (q + 1) :=
      mul_pos (by positivity) (by linarith only [hq_pos])
    rw [← mul_lt_mul_iff_right₀ hc,
      show (q - 1) ^ 2 * (q + 1) * S7 = 2 * pi * (q - 1) by linear_combination (q - 1) * hS7,
      show (q - 1) ^ 2 * (q + 1) * invQ = q * (q + 1) by linear_combination (q + 1) * hQ_inv_id]
  exact ⟨hdiff_eq, hgt5, hthr, hS7iff⟩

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
and the exact `F26` relations between the instanton actions, for every `q > 1`. -/
structure N28FourDPalatiniF26InstantonPackage (K : Type*) [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (H kPal kHS kBM KPivPal KPivHS KPivBM : K)
    (q pi invAU S1 S2 S6 S7 : K) : Prop where
  palatini_permanent_positivity : 0 < kPal ∧ kPal < 1
  spatial_curvature_ordering : kBM < kHS ∧ kHS < kPal
  pivotal_friedmann_boost : 1 < KPivPal ∧ KPivBM < KPivHS ∧ KPivHS < KPivPal
  unification_identity : S6 = 2 * pi * invAU
  cell_minus_curvature : (q - 1) * (S2 - S1) = q * (q + 1) ∧ 5 < S2 - S1
  curvature_vs_step_action : S7 < S1 ↔ 2 * pi * (q - 1) < q * (q + 1)

/-- **Theorem 10 (Unified `N28` 4D Palatini–YM + `F26` Instanton-Relation Capstone).** -/
theorem n28_4d_palatini_and_f26_instanton_capstone
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (H kPal kHS kBM KPivPal KPivHS KPivBM : K)
    (q qi pi invAU g3SqU S1 S2 S6 S7 : K)
    (hH : 0 < H) (hH3 : H ≤ 3)
    (hkPal : palDen H ^ 2 * kPal = kPalNum H)
    (hkHS : 2 * kHS = kHSNum2 H)
    (hkBM : (H + 2) * kBM = kBMNum H)
    (hP : 3 * palDen H ^ 2 * KPivPal = kPivPalNum3 H)
    (hS : 6 * KPivHS = kPivHSNum6 H)
    (hB : 3 * (H + 2) * KPivBM = kPivBMNum3 H)
    (hq : q * qi = 1)
    (hq1 : 1 < q)
    (hUnif : g3SqU * invAU = 4 * pi) (hg3_pos : 0 < g3SqU)
    (hS6 : g3SqU * S6 = 8 * pi ^ 2)
    (hS1 : (q + qi - 2) * S1 = 1)
    (hS2 : ((q + qi - 2) * qi ^ 2) * S2 = 1)
    (hS7 : (q ^ 2 - 1) * S7 = 2 * pi) :
    N28FourDPalatiniF26InstantonPackage K H kPal kHS kBM KPivPal KPivHS KPivBM
      q pi invAU S1 S2 S6 S7 := by
  have hT4 := spatial_curvature_ordering_and_palatini_positivity H kPal kHS kBM hH hkPal hkHS hkBM
  have hT5 := pivotal_friedmann_curvature_shift_and_ordering H KPivPal KPivHS KPivBM hH
    hH3 hP hS hB
  have hT8 := instanton_cell_vs_curvature_separation q qi pi S1 S2 S7 hq hq1 hS1 hS2 hS7
  exact {
    palatini_permanent_positivity := ⟨hT4.2.2.2.1, hT4.2.2.2.2.1⟩
    spatial_curvature_ordering := ⟨hT4.2.2.2.2.2.2.1, hT4.2.2.2.2.2.1⟩
    pivotal_friedmann_boost := ⟨hT5.2.1, hT5.2.2.2.1, hT5.2.2.1⟩
    unification_identity := gauge_instanton_unification_identity pi invAU g3SqU S6 hUnif hg3_pos hS6
    cell_minus_curvature := ⟨hT8.1, hT8.2.1⟩
    curvature_vs_step_action := hT8.2.2.2
  }

end Theorem10

end QOU.StandardModel.N28FourDPalatiniAndF26InstantonBridge
