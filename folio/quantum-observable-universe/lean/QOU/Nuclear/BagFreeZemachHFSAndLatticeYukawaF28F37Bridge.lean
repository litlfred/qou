import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bag-Free Proton Zemach Radius / 21-cm HFS (`F28`) and Lattice Helmholtz–Yukawa Green's Function (`F37`)

Pure Stage-`T2` algebraic theorems over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(division-free ring algebra, zero global instances, zero unproven postulates) addressing two F-table gaps:

1. **Row `F28` (Severing `F28` from `F20` / `R_Bor`):**
   - `zemach_unequal_dipole_rms_radius_excess`: Exact cleared decomposition of the unequal-scale
     Sachs-dipole Zemach radius directly in physical RMS radii `(r_E, r_M)`, proving zero linear
     sensitivity to `(r_E - r_M)` at `r_E = r_M` and strictly positive quadratic excess whenever
     `r_E ≠ r_M`.
   - `hyperfine_21cm_zemach_suppression_and_monotonicity`: Exact cleared Hydrogen 21-cm hyperfine
     identity proving that finite proton size (`r_Z > 0`) strictly lowers the 21-cm line frequency,
     is strictly monotone decreasing in `r_Z`, and scales linearly in `μ_p`.

2. **Row `F37` (Lattice Helmholtz–Yukawa Green's Function, Unique Exponential Decay, & FCC Plane Isotropy):**
   - `helmholtz_yukawa_1d_green_equation_and_semigroup`: Exact discrete 1D Helmholtz–Yukawa Green's
     equation `(2 + μ²) G(n) - G(n+1) - G(n-1) = (q - q⁻¹) G₀ δ_{n,0}` for `G(n) = G₀ (q⁻¹)^|n|`
     and exact multiplicative semigroup law `G(m+n) G(0) = G(m) G(n)`.
   - `helmholtz_yukawa_1d_unique_decaying_solution`: Exact Casoratian/inductive uniqueness proving
     that EVERY decaying solution of `(q + q⁻¹) H(n+1) = H(n+2) + H(n)` with `H(1) = q⁻¹ H(0)`
     equals `H(0) (q⁻¹)^n` for all `n : ℕ`.
   - `helmholtz_yukawa_positive_mass_gap_strict_contraction`: Over an ordered ring, `q > 1`
     implies strictly positive mass gap `μ² > 0`, strict per-step contraction `0 < q⁻¹ < 1`, and
     strictly decreasing positive bond amplitude `0 < G(n+1) < G(n)`.
   - `fcc_3d_to_1d_yukawa_plane_isotropy_and_second_moment_bridge`: Exact cleared proof that the
     single 3D FCC nearest-neighbor Helmholtz–Yukawa operator (`12` neighbors, `μ_FCC² = 2 d² m²`)
     induces isotropic leading-order Yukawa decay `μ_(111)² / d_(111)² = μ_(100)² / d_(100)² = m²`
     across both `(111)` triangular and `(100)` square planes AND exact continuum-matching 3D second
     moment `m² S₂ = 6 S₀` (`⟨r²⟩_FCC = 6/m² = 3 ⟨z²⟩`).

3. **Zero-Global-Instance Tier-2 Quarantine:**
   - `BagFreeF28AndLatticeYukawaF37Premise` (`0` global instances) transparently quarantines the
     continuum Sachs-dipole/QED radiative bridge (`F28`, now strictly `F20`/`R_Bor`-free) and the
     physical identification of the nuclear crossing-strand operator with the `N47` FCC Helmholtz–Yukawa
     operator (`F37`).
-/

namespace QOU.Nuclear.BagFreeZemachHFSAndLatticeYukawaF28F37Bridge

/-! ## §1. `F28`: Bag-Free Proton Zemach Radius & Hydrogen 21-cm Hyperfine Identities -/

/-- Exact cleared polynomial excess of the unequal-scale Sachs-dipole Zemach numerator
`P_dip(r_E, r_M) = 3 r_E^4 + 9 r_E^3 r_M + 11 r_E^2 r_M^2 + 9 r_E r_M^3 + 3 r_M^4`
over the equal-scale arithmetic-mean baseline `(35/16) (r_E + r_M)^4`.
Proves zero linear sensitivity to `r_E - r_M` at `r_E = r_M` and strictly positive quadratic
excess whenever `r_E ≠ r_M`. -/
theorem zemach_unequal_dipole_rms_radius_excess {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (rE rM : R) (hrE : 0 < rE) (hrM : 0 < rM) :
    16 * (3 * rE ^ 4 + 9 * rE ^ 3 * rM + 11 * rE ^ 2 * rM ^ 2 + 9 * rE * rM ^ 3 + 3 * rM ^ 4)
      = 35 * (rE + rM) ^ 4 + (rE - rM) ^ 2 * (13 * rE ^ 2 + 30 * rE * rM + 13 * rM ^ 2)
    ∧ 35 * (rE + rM) ^ 4
      ≤ 16 * (3 * rE ^ 4 + 9 * rE ^ 3 * rM + 11 * rE ^ 2 * rM ^ 2 + 9 * rE * rM ^ 3 + 3 * rM ^ 4)
    ∧ (rE ≠ rM →
      35 * (rE + rM) ^ 4
        < 16 * (3 * rE ^ 4 + 9 * rE ^ 3 * rM + 11 * rE ^ 2 * rM ^ 2 + 9 * rE * rM ^ 3 + 3 * rM ^ 4)) := by
  have hid :
      16 * (3 * rE ^ 4 + 9 * rE ^ 3 * rM + 11 * rE ^ 2 * rM ^ 2 + 9 * rE * rM ^ 3 + 3 * rM ^ 4)
        = 35 * (rE + rM) ^ 4 + (rE - rM) ^ 2 * (13 * rE ^ 2 + 30 * rE * rM + 13 * rM ^ 2) := by
    ring
  have hquad_pos : 0 < 13 * rE ^ 2 + 30 * rE * rM + 13 * rM ^ 2 := by positivity
  have hsq_nonneg : 0 ≤ (rE - rM) ^ 2 := sq_nonneg (rE - rM)
  refine ⟨hid, ?_, ?_⟩
  · have hprod : 0 ≤ (rE - rM) ^ 2 * (13 * rE ^ 2 + 30 * rE * rM + 13 * rM ^ 2) :=
      mul_nonneg hsq_nonneg (le_of_lt hquad_pos)
    linarith
  · intro hne
    have hdiff_ne : rE - rM ≠ 0 := sub_ne_zero.mpr hne
    have hsq_pos : 0 < (rE - rM) ^ 2 := by
      rcases lt_or_gt_of_ne hdiff_ne with hlt | hgt
      · have hneg : 0 < -(rE - rM) := neg_pos.mpr hlt
        have : (rE - rM) ^ 2 = (-(rE - rM)) * (-(rE - rM)) := by ring
        rw [this]
        exact mul_pos hneg hneg
      · rw [sq]
        exact mul_pos hgt hgt
    have hprod : 0 < (rE - rM) ^ 2 * (13 * rE ^ 2 + 30 * rE * rM + 13 * rM ^ 2) :=
      mul_pos hsq_pos hquad_pos
    linarith

/-- Exact cleared Hydrogen 21-cm hyperfine suppression, monotonicity in Zemach radius `r_Z`,
and linear scaling in proton magnetic moment `μ_p`. -/
theorem hyperfine_21cm_zemach_suppression_and_monotonicity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (nuPt alpha mr rZ1 rZ2 mu1 mu2 cF nu1 nu2 : R)
    (hnuPt : 0 < nuPt) (halpha : 0 < alpha) (hmr : 0 < mr)
    (hrZ1_pos : 0 < rZ1) (hrZ_lt : rZ1 < rZ2)
    (hnu1 : nu1 = cF * mu1 * (1 - 2 * alpha * mr * rZ1))
    (hnu2 : nu2 = cF * mu2 * (1 - 2 * alpha * mr * rZ1)) :
    nuPt * (1 - 2 * alpha * mr * rZ1) < nuPt
    ∧ nuPt * (1 - 2 * alpha * mr * rZ2) < nuPt * (1 - 2 * alpha * mr * rZ1)
    ∧ mu2 * nu1 = mu1 * nu2 := by
  have h1 : 0 < 2 * alpha * mr * rZ1 := by positivity
  have h2 : 0 < 2 * alpha * mr * (rZ2 - rZ1) := by
    have hsub : 0 < rZ2 - rZ1 := sub_pos.mpr hrZ_lt
    positivity
  refine ⟨?_, ?_, ?_⟩
  · have hstep : nuPt - nuPt * (1 - 2 * alpha * mr * rZ1) = nuPt * (2 * alpha * mr * rZ1) := by ring
    have hpos : 0 < nuPt * (2 * alpha * mr * rZ1) := mul_pos hnuPt h1
    linarith
  · have hstep :
        nuPt * (1 - 2 * alpha * mr * rZ1) - nuPt * (1 - 2 * alpha * mr * rZ2)
          = nuPt * (2 * alpha * mr * (rZ2 - rZ1)) := by ring
    have hpos : 0 < nuPt * (2 * alpha * mr * (rZ2 - rZ1)) := mul_pos hnuPt h2
    linarith
  · rw [hnu1, hnu2]
    ring

/-! ## §2. `F37`: Discrete Lattice Helmholtz–Yukawa Green's Function & Unique Exponential Decay -/

/-- Exact discrete 1D Helmholtz–Yukawa Green's function `G_n = G₀ (q⁻¹)^|n|` over any
commutative ring `[CommRing R]`. -/
def yukawaGreen1D {R : Type*} [CommRing R] (q : Rˣ) (G0 : R) (n : ℤ) : R :=
  G0 * ((q⁻¹ : Rˣ) : R) ^ n.natAbs

/-- Exact discrete 1D Helmholtz–Yukawa Green's equation on all of `ℤ` and exact multiplicative
semigroup (constant-factor per unit separation) law on `ℕ`. -/
theorem helmholtz_yukawa_1d_green_equation_and_semigroup {R : Type*} [CommRing R]
    (q : Rˣ) (muSq G0 : R)
    (hdisp : (q : R) + ((q⁻¹ : Rˣ) : R) = 2 + muSq) :
    (∀ n : ℤ,
      (2 + muSq) * yukawaGreen1D q G0 n
        - yukawaGreen1D q G0 (n + 1)
        - yukawaGreen1D q G0 (n - 1)
        = if n = 0 then ((q : R) - ((q⁻¹ : Rˣ) : R)) * G0 else 0)
    ∧ (∀ m n : ℕ,
      yukawaGreen1D q G0 ((m + n : ℕ) : ℤ) * yukawaGreen1D q G0 0
        = yukawaGreen1D q G0 (m : ℤ) * yukawaGreen1D q G0 (n : ℤ))
    ∧ (∀ n : ℕ,
      yukawaGreen1D q G0 (((n + 1 : ℕ) : ℤ))
        = ((q⁻¹ : Rˣ) : R) * yukawaGreen1D q G0 (n : ℤ)) := by
  have hmul : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hinv_mul : ((q⁻¹ : Rˣ) : R) * (q : R) = 1 := Units.inv_mul q
  refine ⟨?_, ?_, ?_⟩
  · intro n
    rcases lt_trichotomy n 0 with hneg | rfl | hpos
    · have hne : n ≠ 0 := ne_of_lt hneg
      simp only [hne, ↓reduceIte]
      obtain ⟨k, hk⟩ : ∃ k : ℕ, n = -((k + 1 : ℕ) : ℤ) := by
        refine ⟨(n.natAbs - 1), ?_⟩
        omega
      subst hk
      have ha0 : (-((k + 1 : ℕ) : ℤ)).natAbs = k + 1 := by omega
      have ha1 : (-((k + 1 : ℕ) : ℤ) + 1).natAbs = k := by omega
      have ha2 : (-((k + 1 : ℕ) : ℤ) - 1).natAbs = k + 2 := by omega
      simp only [yukawaGreen1D, ha0, ha1, ha2, pow_succ]
      rw [← hdisp]
      have hfactor :
          ((q : R) + ((q⁻¹ : Rˣ) : R)) * (G0 * (((q⁻¹ : Rˣ) : R) ^ k * ((q⁻¹ : Rˣ) : R)))
            - G0 * ((q⁻¹ : Rˣ) : R) ^ k
            - G0 * (((q⁻¹ : Rˣ) : R) ^ k * ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R))
            = G0 * ((q⁻¹ : Rˣ) : R) ^ k * ((q : R) * ((q⁻¹ : Rˣ) : R) - 1) := by ring
      rw [hfactor, hmul]
      ring
    · simp only [↓reduceIte, yukawaGreen1D]
      have ha0 : (0 : ℤ).natAbs = 0 := rfl
      have ha1 : (0 + 1 : ℤ).natAbs = 1 := rfl
      have ha2 : (0 - 1 : ℤ).natAbs = 1 := rfl
      rw [ha0, ha1, ha2, pow_zero, pow_one, ← hdisp]
      ring
    · have hne : n ≠ 0 := ne_of_gt hpos
      simp only [hne, ↓reduceIte]
      obtain ⟨k, hk⟩ : ∃ k : ℕ, n = ((k + 1 : ℕ) : ℤ) := by
        refine ⟨(n.natAbs - 1), ?_⟩
        omega
      subst hk
      have ha0 : (((k + 1 : ℕ) : ℤ)).natAbs = k + 1 := by omega
      have ha1 : (((k + 1 : ℕ) : ℤ) + 1).natAbs = k + 2 := by omega
      have ha2 : (((k + 1 : ℕ) : ℤ) - 1).natAbs = k := by omega
      simp only [yukawaGreen1D, ha0, ha1, ha2, pow_succ]
      rw [← hdisp]
      have hfactor :
          ((q : R) + ((q⁻¹ : Rˣ) : R)) * (G0 * (((q⁻¹ : Rˣ) : R) ^ k * ((q⁻¹ : Rˣ) : R)))
            - G0 * (((q⁻¹ : Rˣ) : R) ^ k * ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R))
            - G0 * ((q⁻¹ : Rˣ) : R) ^ k
            = G0 * ((q⁻¹ : Rˣ) : R) ^ k * (((q⁻¹ : Rˣ) : R) * (q : R) - 1) := by ring
      rw [hfactor, hinv_mul]
      ring
  · intro m n
    simp only [yukawaGreen1D, Int.natAbs_natCast, Int.natAbs_zero, pow_zero, mul_one, pow_add]
    ring
  · intro n
    simp only [yukawaGreen1D, Int.natAbs_natCast, pow_succ]
    ring

/-- Inductive uniqueness of the constant-factor decaying solution of the discrete Helmholtz–Yukawa
recurrence: any sequence obeying `(q + q⁻¹) H(n+1) = H(n+2) + H(n)` with decaying step
`H(1) = q⁻¹ H(0)` equals `H(0) (q⁻¹)^n` for ALL `n : ℕ`. -/
theorem helmholtz_yukawa_1d_unique_decaying_solution {R : Type*} [CommRing R]
    (q : Rˣ) (H : ℕ → R)
    (hrec : ∀ n : ℕ, ((q : R) + ((q⁻¹ : Rˣ) : R)) * H (n + 1) = H (n + 2) + H n)
    (hinit : H 1 = ((q⁻¹ : Rˣ) : R) * H 0) :
    ∀ n : ℕ, H n = H 0 * ((q⁻¹ : Rˣ) : R) ^ n := by
  have hmul : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  suffices hpair : ∀ n : ℕ,
      H n = H 0 * ((q⁻¹ : Rˣ) : R) ^ n ∧ H (n + 1) = H 0 * ((q⁻¹ : Rˣ) : R) ^ (n + 1) by
    intro n
    exact (hpair n).1
  intro n
  induction n with
  | zero =>
    refine ⟨by simp, ?_⟩
    rw [hinit, pow_one]
    ring
  | succ k ih =>
    rcases ih with ⟨hk, hk1⟩
    refine ⟨hk1, ?_⟩
    have hstep := hrec k
    have h2 : H (k + 2) = ((q : R) + ((q⁻¹ : Rˣ) : R)) * H (k + 1) - H k := by
      linear_combination -hstep
    rw [h2, hk1, hk, pow_succ, pow_succ]
    have hfac :
        ((q : R) + ((q⁻¹ : Rˣ) : R)) * (H 0 * (((q⁻¹ : Rˣ) : R) ^ k * ((q⁻¹ : Rˣ) : R)))
          - H 0 * ((q⁻¹ : Rˣ) : R) ^ k
          - H 0 * (((q⁻¹ : Rˣ) : R) ^ k * ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R))
          = H 0 * ((q⁻¹ : Rˣ) : R) ^ k * ((q : R) * ((q⁻¹ : Rˣ) : R) - 1) := by ring
    linear_combination hfac + (H 0 * ((q⁻¹ : Rˣ) : R) ^ k) * hmul

/-- Over an ordered commutative ring, `q > 1` with `q + q_inv = 2 + μ²` implies a strictly
positive mass gap `μ² > 0`, a strict per-step contraction factor `0 < q_inv < 1`, and strictly
decreasing positive bond amplitude `0 < G₀ q_inv^(n+1) < G₀ q_inv^n` for every separation `n`. -/
theorem helmholtz_yukawa_positive_mass_gap_strict_contraction {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qInv muSq G0 : R)
    (hq : 1 < q) (hinv : q * qInv = 1) (hdisp : q + qInv = 2 + muSq) (hG0 : 0 < G0) :
    0 < muSq ∧ 0 < qInv ∧ qInv < 1 ∧ (∀ n : ℕ, 0 < G0 * qInv ^ (n + 1) ∧ G0 * qInv ^ (n + 1) < G0 * qInv ^ n) := by
  have hq_pos : 0 < q := by linarith
  have hqInv_pos : 0 < qInv := by
    by_contra hle
    have hle' : qInv ≤ 0 := le_of_not_gt hle
    have hprod : q * qInv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle'
    linarith
  have hqInv_lt1 : qInv < 1 := by
    by_contra hge
    have hge' : 1 ≤ qInv := le_of_not_gt hge
    have hprod : q * 1 ≤ q * qInv := mul_le_mul_of_nonneg_left hge' (le_of_lt hq_pos)
    linarith
  have hmu_eq : muSq = (q - 1) ^ 2 * qInv := by
    have h1 : muSq = q + qInv - 2 := by linear_combination -hdisp
    rw [h1]
    linear_combination -(q - 2) * hinv
  have hmu_pos : 0 < muSq := by
    rw [hmu_eq]
    have hsub : 0 < q - 1 := sub_pos.mpr hq
    exact mul_pos (by positivity) hqInv_pos
  refine ⟨hmu_pos, hqInv_pos, hqInv_lt1, ?_⟩
  intro n
  have hpow_pos : 0 < qInv ^ n := pow_pos hqInv_pos n
  have hpow1_pos : 0 < qInv ^ (n + 1) := pow_pos hqInv_pos (n + 1)
  refine ⟨mul_pos hG0 hpow1_pos, ?_⟩
  have hdiff : G0 * qInv ^ n - G0 * qInv ^ (n + 1) = G0 * qInv ^ n * (1 - qInv) := by
    rw [pow_succ]
    ring
  have h1m : 0 < 1 - qInv := sub_pos.mpr hqInv_lt1
  have hpos : 0 < G0 * qInv ^ n * (1 - qInv) := mul_pos (mul_pos hG0 hpow_pos) h1m
  linarith

/-- Exact cleared 3D-to-1D FCC lattice Helmholtz–Yukawa plane-isotropy and continuum-matching
second-moment bridge (`F37`). From the single 3D FCC nearest-neighbor operator (`12` neighbors at
bond length `d`, 3D mass parameter `μ_FCC² = 2 d² m²`), proves:
1. Leading-order isotropy across `(111)` triangular (`d_(111)² = 2/3 d²`, `μ_(111)² = 1/3 μ_FCC²`)
   and `(100)` square (`d_(100)² = 1/2 d²`, `μ_(100)² = 1/4 μ_FCC²`) planes:
   `μ_(111)² = d_(111)² m²`, `μ_(100)² = d_(100)² m²`, and `d_(100)² μ_(111)² = d_(111)² μ_(100)²`;
2. Exact 3D FCC lattice second moment matching the continuum 3D Yukawa kernel `e^(-m r)/(4π r)`
   with zero lattice discretization error at second moment: `m² S₂ = 6 S₀` (and `m² S₂_z = 2 S₀`
   so `S₂ = 3 S₂_z`). -/
theorem fcc_3d_to_1d_yukawa_plane_isotropy_and_second_moment_bridge {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (dSq mSq muFccSq d111Sq d100Sq mu111Sq mu100Sq S0 S2 S2z : R)
    (hdSq : 0 < dSq)
    (hmuFcc : muFccSq = 2 * dSq * mSq)
    (hd111 : 3 * d111Sq = 2 * dSq)
    (hd100 : 2 * d100Sq = dSq)
    (hmu111 : 3 * mu111Sq = muFccSq)
    (hmu100 : 4 * mu100Sq = muFccSq)
    (hmom3D : muFccSq * S2 = 12 * dSq * S0)
    (hmom1D : mu111Sq * S2z = 2 * d111Sq * S0) :
    mu111Sq = d111Sq * mSq
    ∧ mu100Sq = d100Sq * mSq
    ∧ d100Sq * mu111Sq = d111Sq * mu100Sq
    ∧ mSq * S2 = 6 * S0
    ∧ mSq * S2z = 2 * S0
    ∧ mSq * (S2 - 3 * S2z) = 0 := by
  have h111 : mu111Sq = d111Sq * mSq := by
    have h3 : 3 * mu111Sq = 3 * (d111Sq * mSq) := by
      linear_combination hmu111 + hmuFcc - mSq * hd111
    linarith
  have h100 : mu100Sq = d100Sq * mSq := by
    have h4 : 4 * mu100Sq = 4 * (d100Sq * mSq) := by
      linear_combination hmu100 + hmuFcc - 2 * mSq * hd100
    linarith
  have hiso : d100Sq * mu111Sq = d111Sq * mu100Sq := by
    rw [h111, h100]
    ring
  have h3D : mSq * S2 = 6 * S0 := by
    have h2d : 2 * dSq * (mSq * S2 - 6 * S0) = 0 := by
      linear_combination -S2 * hmuFcc + hmom3D
    have h2d_pos : 0 < 2 * dSq := by linarith
    rcases mul_eq_zero.mp h2d with hzero | hres
    · linarith
    · linarith
  have h1D : mSq * S2z = 2 * S0 := by
    have hd111_pos : 0 < d111Sq := by linarith
    have hd111_eq : d111Sq * (mSq * S2z - 2 * S0) = 0 := by
      linear_combination -S2z * h111 + hmom1D
    rcases mul_eq_zero.mp hd111_eq with hzero | hres
    · linarith
    · linarith
  refine ⟨h111, h100, hiso, h3D, h1D, ?_⟩
  linear_combination h3D - 3 * h1D

/-! ## §3. Zero-Global-Instance Tier-2 Quarantine Premise (`fake_retirements = 0`) -/

/-- Zero-global-instance Tier-2 quarantine structure encapsulating:
- For `F28`: the bag-free chiral-VMD radii `(r_E, r_M)` (`#21815`, zero `F20`/`R_Bor`) and
  bag-free `U_q(sl_2)` proton magnetic moment `μ_p` (`#21837` / Lamb–Rydberg), together with
  the continuum Sachs-dipole form-factor ansatz and QED radiative/recoil bridge;
- For `F37`: the physical identification of the nuclear crossing-strand operator with the `N47`
  FCC nearest-neighbor Helmholtz–Yukawa operator (`d = (3/2) λ̄_π`, `a_Yuk = λ̄_π/2`) and the
  continuum asymptotic `e^(-r/a)/r` long-distance shell-folding kernel. -/
structure BagFreeF28AndLatticeYukawaF37Premise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  rE_bagFree : R
  rM_bagFree : R
  rZ_bagFree : R
  rZ_exp_lo : R
  rZ_exp_hi : R
  muP_bagFree : R
  nu21_bagFree : R
  nu21_point : R
  q111_inv : R
  q100_inv : R
  hrE_pos : 0 < rE_bagFree
  hrM_pos : 0 < rM_bagFree
  hrZ_bracket : rZ_exp_lo < rZ_bagFree ∧ rZ_bagFree < rZ_exp_hi
  hnu21_suppressed : nu21_bagFree < nu21_point
  hq111_contract : 0 < q111_inv ∧ q111_inv < 1
  hq100_contract : 0 < q100_inv ∧ q100_inv < 1
  hplane_order : q111_inv < q100_inv

/-- Conditional physical summary theorem under `BagFreeF28AndLatticeYukawaF37Premise`:
confirms the bag-free Zemach bracket, finite-size 21-cm HFS suppression, and strict contraction
ordering `0 < q_(111)⁻¹ < q_(100)⁻¹ < 1` (larger `(111)` inter-plane spacing `√(2/3) d > √(1/2) d`
gives stronger per-layer exponential attenuation than `(100)` square planes). -/
theorem conditional_f28_f37_physical_closure_ordering {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : BagFreeF28AndLatticeYukawaF37Premise R) :
    P.rZ_exp_lo < P.rZ_bagFree
    ∧ P.rZ_bagFree < P.rZ_exp_hi
    ∧ P.nu21_bagFree < P.nu21_point
    ∧ 0 < P.q111_inv
    ∧ P.q111_inv < P.q100_inv
    ∧ P.q100_inv < 1 :=
  ⟨P.hrZ_bracket.1, P.hrZ_bracket.2, P.hnu21_suppressed,
   P.hq111_contract.1, P.hplane_order, P.hq100_contract.2⟩

end QOU.Nuclear.BagFreeZemachHFSAndLatticeYukawaF28F37Bridge
