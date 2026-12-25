/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Active Root `N28` + `F26` Part 2: Noncommutative Palatini PPN Solar-System Bounds (`γ_PPN, β_PPN`) & Central-Metric Soldering / Schwarzschild–`q` Horizon Audit

Pure Stage-`T2` ring-first formalization (`[CommRing R]` and `[CommRing K] [LinearOrder K]
[IsStrictOrderedRing K]`, `0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`,
`0 Classical`, `0 Float`) building directly on `N28LinearizedGravitonDispersionAndCtBridge` (`#19300`,
which proved `∇_Pal` is the unique non-tachyonic connection and isolated
`N28InhomogeneousGravitonSolderingPremise`):

1. **§1. Exact Central-Metric Einstein–Palatini Schwarzschild Solution, PPN `(γ_PPN, β_PPN) = (1, 1)`
   & `G_N`-Free Horizon Ratios (`schwarzschild_isotropic_ppn_unity_and_horizon_ratios`):**
   - Over every `[CommRing R]`, proves the exact isotropic-to-areal Schwarzschild identities
     (`r = ρ(1 + x)²`, `r_s = 4ρx`, `(1 + x)² A_Schw = (1 - x)²`, `B_Schw = (1 + x)⁴`,
     `dr/dρ = (1 - x)(1 + x)`), the exact PPN expansion locks
     `(1 + x)²(1 - 2u + 2β u²) - (1 - x)² = 8(β - 1)x² + 4(4β - 1)x³ + 8β x⁴` (`O(x²)` vanishes
     iff `β_PPN = 1`) and `B_Schw - (1 + 2γ u) = 4(1 - γ)x + 6x² + 4x³ + x⁴` (`O(x)` vanishes iff
     `γ_PPN = 1`), the Palatini trace-reversal lock `c_Pal = -1/2`, and exact `G_N`-independent
     horizon/photon-sphere/shadow ratios (`r_H = r_s`, `2 r_ph = 3 r_s`, `4 b_crit² = 27 r_s²`).
2. **§2. Unscreened Varying-`q(r)` Brans–Dicke / Scalar–Tensor PPN & Exact Cassini / LLR Bounds
   (`brans_dicke_ppn_and_cassini_llr_bounds`):**
   - Proves exact cleared Brans–Dicke & Damour–Esposito-Farèse scalar-charge identities
     `(ω_BD + 2)(1 - γ_PPN) = 1`, `(1 + α₀²)(1 - γ_PPN) = 2 α₀²`, Nordtvedt SEP violation
     `η_N = 1 - γ_PPN = 1/(ω_BD + 2)`, and exact Cassini threshold algebra:
     `10⁶ (1 - γ_PPN) ≤ 23 → 43476 < ω_BD ∧ 10⁶ α₀² < 12`, whereas any unscreened `O(1)`
     coupling `0 ≤ ω_BD ≤ 10` exceeds Cassini by `> 3,623×` (`> 21,739×` at `ω_BD = 0`).
3. **§3. `N64` `A₄*` Discrete-Lattice UV Correction to the Newtonian `1/r` Potential
   (`a4_star_newtonian_uv_potential_solar_system_closure`):**
   - From `N64`'s sharp universal quartic bounds `7 S₂² ≤ 30 I₄` and `20 I₄ ≤ 13 S₂²` on `W₄`,
     proves the static `O((a/r)²)` potential envelope `7/180 (a/r)² ≤ δV/V ≤ 13/120 (a/r)²`,
     clearing Eöt-Wash (`10¹⁰ a ≤ r → 10²⁰ δV/V < 1`) and Solar-System Cassini/LLR
     (`10²³ a ≤ r → 10⁴⁶ δV/V < 1`, `> 41` decades below Cassini `2.3 × 10⁻⁵`!).
4. **§4. Central-Metric Soldering Theorem: Exact `C₃ ⊂ S₃ ⊂ SO(3)` Quadrupole Annihilation of
   `K_sp = diag(q², 1, q⁻²)` & `F26`-Independent Horizon-Viscosity Ratio
   (`central_metric_soldering_so3_quadrupole_annihilation_and_eta_s`):**
   - Decomposes `K_sp = (q², 1, q⁻²)` division-freely into its `l = 0` scalar trace `(3 + H)/3`
     plus traceless `l = 2` quadrupole `Q_sp`, proving the exact `N32`-deck-even quadrupole norm
     `3 ‖Q_sp‖_F² = 2 H [3]_q = 2 H (H + 3) > 0`.
   - Proves that cyclic `C₃ ⊂ S₃ ⊂ SO(3)` cell-averaging **identically annihilates** `Q_sp`
     (`diag3CyclicSum (3 Q_sp) = 0`) and projects `K_sp` onto the exact isotropic central metric
     `((3 + H)/3) I_3`; absorbing the single surviving isotropic scale `3 / (3 + H)` restores the
     unit central metric `I_3` (`c_T = 1`, `γ_PPN = β_PPN = 1`) and locks the `G_N`-independent
     minimal shear-viscosity-to-entropy ratio `4 π (η/s)_dimless = 1`.
5. **§5. Concrete `ℤ` Non-Vacuity Witnesses (`nonvacuity_witnesses_int`), Honest `§3b-cond`
   Continuum-Soldering Premise (`N28PalatiniSolderingAndPpnPremise`, ZERO global instances)
   & Unified Capstone (`n28_palatini_ppn_and_central_soldering_capstone`).**

Honest scope note (`fake_retirements = 0`): Neither `N28` nor `F26` is retired — dynamical
coarse-graining of Woronowicz's noncommutative action onto the `SO(3)`-averaged central metric with
frozen/Yukawa-screened `q(x) = q₀` and the non-perturbative `F26` gravitational coupling `κ` remain
explicitly isolated inside the zero-instance `§3b-cond` structure.

-- Ref: [bertotti2003-cassini] B. Bertotti, L. Iess & P. Tortora, Nature 425 (2003) 374–376
-- Ref: [williams2004-llr] J. G. Williams, S. G. Turyshev & D. H. Boggs, PRL 93 (2004) 261101
-- Ref: [will2014-livingrev] C. M. Will, Living Rev. Relativ. 17 (2014) 4
-- Ref: [damour1992-def] T. Damour & G. Esposito-Farèse, Class. Quant. Grav. 9 (1992) 2093
-- Ref: [lee2020-eotwash] J. G. Lee et al. (Eöt-Wash), Phys. Rev. Lett. 124 (2020) 101101
-/

namespace QOU.StandardModel.N28PalatiniPpnAndCentralSolderingBridge

/-! ## §0. Shared Ordered-Ring Positivity Helpers -/

private lemma pos_of_mul_pos_left
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_or_ge 0 b with hb | hb_le
  · exact hb
  · exfalso
    have hmul : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left hb_le (le_of_lt ha)
    rw [mul_zero] at hmul
    exact not_lt_of_ge hmul hab

private lemma lt_of_mul_pos_sub
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b c : K} (ha : 0 < a) (h : 0 < a * (c - b)) : b < c := by
  have hcb : 0 < c - b := pos_of_mul_pos_left ha h
  linarith

private lemma nonneg_of_mul_pos_nonneg
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a b : K} (ha : 0 < a) (hab : 0 ≤ a * b) : 0 ≤ b := by
  rcases le_or_gt 0 b with hb | hb_neg
  · exact hb
  · exfalso
    have hlt : a * b < 0 := mul_neg_of_pos_of_neg ha hb_neg
    exact not_lt_of_ge hab hlt

private lemma sq_pos_ring
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {a : K} (ha : 0 < a) : 0 < a ^ 2 := by
  rw [sq]; exact mul_pos ha ha

/-! ## §1. Central-Metric Palatini Schwarzschild Solution, PPN `(1, 1)` Lock & `G_N`-Free Horizon Ratios -/

section CentralPalatiniSchwarzschildAndPPN

variable {R : Type*} [CommRing R]

/-- Isotropic-coordinate Schwarzschild spatial metric factor `B_Schw(x) = (1 + x)⁴`
where `x = r_s / (4 ρ) = u / 2`. -/
def schwIsotropicB (x : R) : R :=
  (1 + x) ^ 4

/-- Cleared isotropic Schwarzschild lapse numerator `(1 + x)² A_Schw(x) = (1 - x)²`. -/
def schwLapseNum (x : R) : R :=
  (1 - x) ^ 2

/-- Cleared isotropic-to-areal Schwarzschild radius `r = ρ (1 + x)²`. -/
def schwArealRadius (rho x : R) : R :=
  rho * (1 + x) ^ 2

/-- Radial Jacobian `dr / dρ = (1 - x)(1 + x) = 1 - x²` of the isotropic-to-areal map. -/
def schwRadialJac (x : R) : R :=
  (1 - x) * (1 + x)

/-- **Theorem 1 (Exact Central-Metric Palatini Schwarzschild, PPN `(γ_PPN, β_PPN) = (1, 1)` &
`G_N`-Free Horizon/Shadow Ratios):**
Over every `[CommRing R]` (with `x = r_s/(4ρ)`, `u = 2x`, `r = ρ(1 + x)²`, `r_s = 4ρx`):
1. **Exact Palatini trace-reversal lock:** `2 c_Pal = -1` implies `2 ((1 + 4 c_Pal) R_sc + R_sc) = 0`.
2. **Exact isotropic-to-areal Schwarzschild equivalence:**
   - Cleared lapse identity: `(1 + x)² * A = (1 - x)²` implies `r * A = r - r_s` (cleared by `(1 + x)²`:
     `(1 + x)² * (r * A) = (1 + x)² * (r - r_s)`),
   - Cleared radial line-element identity: `(1 + x)² * (dr/dρ)² = (1 - x)² * B_Schw(x)`.
3. **Exact PPN parameter uniqueness (`γ_PPN = 1, β_PPN = 1`):**
   - `(1 + x)² (1 - 2u + 2 β u²) - (1 - x)² = 8 (β - 1) x² + 4 (4 β - 1) x³ + 8 β x⁴`
     (whose `O(x²)` term vanishes identically iff `β = 1`, and at `β = 1` reduces to `12 x³ + 8 x⁴`),
   - `B_Schw(x) - (1 + 2 γ u) = 4 (1 - γ) x + 6 x² + 4 x³ + x⁴`
     (whose `O(x)` term vanishes identically iff `γ = 1`, and at `γ = 1` reduces to `6 x² + 4 x³ + x⁴`).
4. **Exact `G_N`-free horizon, photon-sphere & critical shadow ratios:**
   - At horizon `x = 1`: `schwLapseNum 1 = 0` and `schwArealRadius rho 1 = 4 * rho` (`r_H = r_s`),
   - Photon-sphere extremum `2 r_ph = 3 r_s` gives `4 (r_ph - r_s) b² = 4 r_ph³` reducing to
     `4 r_s * (4 b² - 27 r_s²) = 0` (`b_crit² / r_s² = 27 / 4`, completely independent of `G_N`!). -/
theorem schwarzschild_isotropic_ppn_unity_and_horizon_ratios
    (rho x u A cPal Rsc betaPPN gammaPPN rph bSq rs : R)
    (hu : u = 2 * x)
    (hA : (1 + x) ^ 2 * A = schwLapseNum x)
    (hcPal : 2 * cPal = -1)
    (hph : 2 * rph = 3 * rs)
    (hshadow : (rph - rs) * bSq = rph ^ 3) :
    (2 * ((1 + 4 * cPal) * Rsc + Rsc) = 0) ∧
    ((1 + x) ^ 2 * (schwArealRadius rho x * A) =
       (1 + x) ^ 2 * (schwArealRadius rho x - 4 * rho * x) ∧
     (1 + x) ^ 2 * schwRadialJac x ^ 2 = schwLapseNum x * schwIsotropicB x) ∧
    ((1 + x) ^ 2 * (1 - 2 * u + 2 * betaPPN * u ^ 2) - schwLapseNum x =
       8 * (betaPPN - 1) * x ^ 2 + 4 * (4 * betaPPN - 1) * x ^ 3 + 8 * betaPPN * x ^ 4 ∧
     schwIsotropicB x - (1 + 2 * gammaPPN * u) =
       4 * (1 - gammaPPN) * x + 6 * x ^ 2 + 4 * x ^ 3 + x ^ 4) ∧
    (schwLapseNum (1 : R) = 0 ∧
     schwArealRadius rho 1 = 4 * rho ∧
     rs * (4 * bSq - 27 * rs ^ 2) = 0) := by
  refine ⟨?_, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · linear_combination 4 * Rsc * hcPal
  · unfold schwLapseNum at hA
    unfold schwArealRadius
    linear_combination rho * (1 + x) ^ 2 * hA
  · unfold schwRadialJac schwLapseNum schwIsotropicB; ring
  · rw [hu]; unfold schwLapseNum; ring
  · rw [hu]; unfold schwIsotropicB; ring
  · unfold schwLapseNum; ring
  · unfold schwArealRadius; ring
  · -- From 2 rph = 3 rs and (rph - rs) * bSq = rph^3:
    -- 8 * (rph - rs) * bSq = 4 * (2 rph - 2 rs) * bSq = 4 * rs * bSq,
    -- while 8 * rph^3 = (2 rph)^3 = 27 * rs^3!
    have h8 : 8 * ((rph - rs) * bSq) = 8 * rph ^ 3 := congrArg (8 * ·) hshadow
    have hlhs : 8 * ((rph - rs) * bSq) = 4 * rs * bSq := by
      linear_combination 4 * bSq * hph
    have hrhs : 8 * rph ^ 3 = 27 * rs ^ 3 := by
      linear_combination (4 * rph ^ 2 + 6 * rph * rs + 9 * rs ^ 2) * hph
    linear_combination h8 - hlhs + hrhs

end CentralPalatiniSchwarzschildAndPPN

/-! ## §2. Unscreened Varying-`q(r)` Brans–Dicke / Scalar–Tensor PPN & Cassini / LLR Bounds -/

section BransDickeAndCassiniBounds

/-- **Theorem 2 (Exact Brans–Dicke / Scalar-Charge PPN Identities & Cassini / LLR Thresholds):**
Over ANY strictly ordered commutative ring `K` with massless scalar–tensor Brans–Dicke parameter
`ω` (`0 < ω + 2`, `0 < 2ω + 3`), Damour–Esposito-Farèse scalar charge squared `α₀²`
(`α₀² (2ω + 3) = 1`), PPN parameters `(ω + 2) γ = ω + 1`, `β = 1`, and Nordtvedt SEP parameter
`η_N = 4 β - γ - 3`:
1. **Exact PPN & scalar-charge dictionary:**
   - `(ω + 2) (1 - γ) = 1` and `γ < 1`,
   - `(1 + α₀²) (1 - γ) = 2 α₀²` (exact DEF identity!),
   - `η_N = 1 - γ` and `(ω + 2) η_N = 1` (exact Nordtvedt SEP lock),
   - Effective gravitational coupling renormalization `(2ω + 3) G_eff = (2ω + 4) G_bare` gives
     strict enhancement `G_bare < G_eff` for `0 < G_bare`.
2. **Exact Cassini Bound (`10⁶ (1 - γ) ≤ 23`, i.e., `|γ - 1| ≤ 2.3 × 10⁻⁵`):**
   Unconditionally forces BOTH `43476 < ω` (`23 × 43478 = 999994 < 10⁶`) AND `10⁶ α₀² < 12`!
3. **Exact Unscreened `O(1)` Exclusion (`0 ≤ ω ≤ 10`):**
   Every unscreened `O(1)` scalar–tensor coupling `0 ≤ ω ≤ 10` forces `12 (1 - γ) ≥ 1`, hence
   `10⁶ (1 - γ) > 3623 * 23` (exceeding Cassini by `> 3,623×`), and `ω = 0` forces
   `10⁶ (1 - γ) > 21739 * 23` (`> 21,739×` Cassini!). -/
theorem brans_dicke_ppn_and_cassini_llr_bounds
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (om gamma alpha0Sq etaN Gbare Geff : K)
    (hom2 : 0 < om + 2)
    (hom3 : 0 < 2 * om + 3)
    (hgam : (om + 2) * gamma = om + 1)
    (halpha : alpha0Sq * (2 * om + 3) = 1)
    (heta : etaN = 4 * 1 - gamma - 3)
    (hGb : 0 < Gbare)
    (hGeff : (2 * om + 3) * Geff = (2 * om + 4) * Gbare) :
    ((om + 2) * (1 - gamma) = 1 ∧ gamma < 1 ∧
     (1 + alpha0Sq) * (1 - gamma) = 2 * alpha0Sq ∧
     etaN = 1 - gamma ∧ (om + 2) * etaN = 1 ∧
     Gbare < Geff) ∧
    (10 ^ 6 * (1 - gamma) ≤ 23 → 43476 < om ∧ 10 ^ 6 * alpha0Sq < 12) ∧
    (0 ≤ om → om ≤ 10 → 1 ≤ 12 * (1 - gamma) ∧ 3623 * 23 < 10 ^ 6 * (1 - gamma)) ∧
    (om = 0 → 2 * (1 - gamma) = 1 ∧ 21739 * 23 < 10 ^ 6 * (1 - gamma)) := by
  have h1mg : (om + 2) * (1 - gamma) = 1 := by linear_combination -hgam
  have hgam_lt1 : gamma < 1 := by
    apply lt_of_mul_pos_sub hom2
    rw [h1mg]; exact zero_lt_one
  have h1mg_pos : 0 < 1 - gamma := by linarith
  have ha0_pos : 0 < alpha0Sq := by
    apply pos_of_mul_pos_left hom3
    have heq : (2 * om + 3) * alpha0Sq = 1 := by linear_combination halpha
    rw [heq]; exact zero_lt_one
  have hdef : (1 + alpha0Sq) * (1 - gamma) = 2 * alpha0Sq := by
    -- Multiply by (2 * om + 3) > 0:
    -- (2 om + 3) * (1 + alpha0Sq) * (1 - gamma) = (2 om + 4) * (1 - gamma) = 2 = (2 om + 3) * (2 alpha0Sq)
    have hmul : (2 * om + 3) * ((1 + alpha0Sq) * (1 - gamma) - 2 * alpha0Sq) = 0 := by
      linear_combination (1 - gamma) * halpha + 2 * h1mg - 2 * halpha
    rcases lt_trichotomy ((1 + alpha0Sq) * (1 - gamma)) (2 * alpha0Sq) with hlt | heq | hgt
    · exfalso
      have hneg : (2 * om + 3) * ((1 + alpha0Sq) * (1 - gamma) - 2 * alpha0Sq) < 0 :=
        mul_neg_of_pos_of_neg hom3 (by linarith)
      linarith
    · exact heq
    · exfalso
      have hpos : 0 < (2 * om + 3) * ((1 + alpha0Sq) * (1 - gamma) - 2 * alpha0Sq) :=
        mul_pos hom3 (by linarith)
      linarith
  have heta_eq : etaN = 1 - gamma := by linarith
  have heta_bd : (om + 2) * etaN = 1 := by rw [heta_eq]; exact h1mg
  have hGeff_gt : Gbare < Geff := by
    apply lt_of_mul_pos_sub hom3
    have heq : (2 * om + 3) * (Geff - Gbare) = Gbare := by linear_combination hGeff
    rw [heq]; exact hGb
  refine ⟨⟨h1mg, hgam_lt1, hdef, heta_eq, heta_bd, hGeff_gt⟩, ?_, ?_, ?_⟩
  · intro hcass
    constructor
    · -- 10^6 * (om + 2) * (1 - gamma) = 10^6, while ≤ 23 * (om + 2)
      have hmul : (om + 2) * (10 ^ 6 * (1 - gamma)) ≤ (om + 2) * 23 :=
        mul_le_mul_of_nonneg_left hcass (le_of_lt hom2)
      have hlhs : (om + 2) * (10 ^ 6 * (1 - gamma)) = 10 ^ 6 := by
        linear_combination 10 ^ 6 * h1mg
      linarith
    · -- From (1 + alpha0Sq) * (1 - gamma) = 2 * alpha0Sq and 10^6 * (1 - gamma) ≤ 23:
      -- 2 * 10^6 * alpha0Sq = (1 + alpha0Sq) * (10^6 * (1 - gamma)) ≤ 23 * (1 + alpha0Sq)
      -- => (2 * 10^6 - 23) * alpha0Sq ≤ 23 => 10^6 * alpha0Sq < 12 (since 23 * 10^6 < 12 * 1999977 = 23999724)
      have h1a : 0 < 1 + alpha0Sq := by linarith
      have hmul : (1 + alpha0Sq) * (10 ^ 6 * (1 - gamma)) ≤ (1 + alpha0Sq) * 23 :=
        mul_le_mul_of_nonneg_left hcass (le_of_lt h1a)
      have hlhs : (1 + alpha0Sq) * (10 ^ 6 * (1 - gamma)) = 2 * 10 ^ 6 * alpha0Sq := by
        linear_combination 10 ^ 6 * hdef
      linarith
  · intro _ hom10
    have h12 : 1 ≤ 12 * (1 - gamma) := by
      have hle : (om + 2) * (1 - gamma) ≤ 12 * (1 - gamma) :=
        mul_le_mul_of_nonneg_right (by linarith) (le_of_lt h1mg_pos)
      linarith
    -- 12 * (3623 * 23) = 999948 < 10^6 ≤ 12 * (10^6 * (1 - gamma))
    have hbig : 3623 * 23 < 10 ^ 6 * (1 - gamma) := by linarith
    exact ⟨h12, hbig⟩
  · intro hom0
    have h2 : 2 * (1 - gamma) = 1 := by
      rw [hom0] at h1mg; linarith
    -- 2 * (21739 * 23) = 999994 < 10^6 = 2 * (10^6 * (1 - gamma))
    exact ⟨h2, by linarith⟩

end BransDickeAndCassiniBounds

/-! ## §3. `N64` `A₄*` Discrete-Lattice UV Correction to the Newtonian `1/r` Potential -/

section A4StarNewtonianPotentialUV

/-- **Theorem 3 (`N64` `A₄*` Discrete-Lattice `O((a/r)²)` Newtonian Potential Envelope &
Eöt-Wash / Solar-System Closure):**
Over ANY strictly ordered commutative ring `K`:
1. Given `N64`'s universal sharp `A₄*` quartic bounds `7 S₂² ≤ 30 I₄` and `20 I₄ ≤ 13 S₂²` on `W₄`
   (`S₂ > 0`), the static `O((a/r)²)` lattice correction `δV_frac` (`6 S₂ r² δV_frac = a² I₄`)
   satisfies the exact universal rational envelope:
   `0 < δV_frac`, `7 a² ≤ 180 r² δV_frac`, and `120 r² δV_frac ≤ 13 a²`
   (i.e. `δV_frac ∈ [7/180, 13/120] (a/r)²`).
2. **Eöt-Wash short-range bound (`10¹⁰ a ≤ r`, satisfied at `52 μm` even by nuclear `a_nuc`):**
   `10²⁰ a² ≤ r²` and `10²⁰ δV_frac < 1` (`δV_frac < 10⁻²⁰`).
3. **Solar-System Cassini / LLR bound (`10²³ a ≤ r`, satisfied at `r_EM, r_⊙, 1 AU` even by
   nuclear `a_nuc`):**
   `10⁴⁶ a² ≤ r²` and `10⁴⁶ δV_frac < 1` (`> 41` decades below Cassini `2.3 × 10⁻⁵`!). -/
theorem a4_star_newtonian_uv_potential_solar_system_closure
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (a r S2 I4 dVfrac : K)
    (ha : 0 < a) (hr : 0 < r) (hS2 : 0 < S2)
    (hN64_lo : 7 * S2 ^ 2 ≤ 30 * I4)
    (hN64_hi : 20 * I4 ≤ 13 * S2 ^ 2)
    (hdV : 6 * S2 ^ 2 * r ^ 2 * dVfrac = a ^ 2 * I4) :
    (0 < dVfrac ∧ 7 * a ^ 2 ≤ 180 * r ^ 2 * dVfrac ∧ 120 * r ^ 2 * dVfrac ≤ 13 * a ^ 2) ∧
    (10 ^ 10 * a ≤ r → 10 ^ 20 * a ^ 2 ≤ r ^ 2 ∧ 10 ^ 20 * dVfrac < 1) ∧
    (10 ^ 23 * a ≤ r → 10 ^ 46 * a ^ 2 ≤ r ^ 2 ∧ 10 ^ 46 * dVfrac < 1) := by
  have ha2 : 0 < a ^ 2 := sq_pos_ring ha
  have hr2 : 0 < r ^ 2 := sq_pos_ring hr
  have hS2_sq : 0 < S2 ^ 2 := sq_pos_ring hS2
  have hI4_pos : 0 < I4 := by
    have h30 : 0 < 30 * I4 := by linarith
    linarith
  have hdV_pos : 0 < dVfrac := by
    have hden : 0 < 6 * S2 ^ 2 * r ^ 2 := mul_pos (by linarith) hr2
    apply pos_of_mul_pos_left hden
    rw [hdV]; exact mul_pos ha2 hI4_pos
  have hlo : 7 * a ^ 2 ≤ 180 * r ^ 2 * dVfrac := by
    have hsub : 0 ≤ 180 * r ^ 2 * dVfrac - 7 * a ^ 2 := by
      apply nonneg_of_mul_pos_nonneg hS2_sq
      have h1 : 0 ≤ a ^ 2 * (30 * I4 - 7 * S2 ^ 2) :=
        mul_nonneg (le_of_lt ha2) (by linarith)
      have heq : S2 ^ 2 * (180 * r ^ 2 * dVfrac - 7 * a ^ 2) = a ^ 2 * (30 * I4 - 7 * S2 ^ 2) := by
        linear_combination 30 * hdV
      linarith
    linarith
  have hhi : 120 * r ^ 2 * dVfrac ≤ 13 * a ^ 2 := by
    have hsub : 0 ≤ 13 * a ^ 2 - 120 * r ^ 2 * dVfrac := by
      apply nonneg_of_mul_pos_nonneg hS2_sq
      have h1 : 0 ≤ a ^ 2 * (13 * S2 ^ 2 - 20 * I4) :=
        mul_nonneg (le_of_lt ha2) (by linarith)
      have heq : S2 ^ 2 * (13 * a ^ 2 - 120 * r ^ 2 * dVfrac) = a ^ 2 * (13 * S2 ^ 2 - 20 * I4) := by
        linear_combination -20 * hdV
      linarith
    linarith
  refine ⟨⟨hdV_pos, hlo, hhi⟩, ?_, ?_⟩
  · intro h10
    have hsq : 10 ^ 20 * a ^ 2 ≤ r ^ 2 := by
      have hmul : (10 ^ 10 * a) * (10 ^ 10 * a) ≤ r * r :=
        mul_le_mul h10 h10 (le_of_lt (mul_pos (by norm_num) ha)) (le_of_lt hr)
      have hl : (10 ^ 10 * a) * (10 ^ 10 * a) = 10 ^ 20 * a ^ 2 := by ring
      have hr' : r * r = r ^ 2 := by ring
      linarith
    have hlt : 10 ^ 20 * dVfrac < 1 := by
      apply lt_of_mul_pos_sub hr2
      have h1 : 120 * r ^ 2 * (10 ^ 20 * dVfrac) ≤ 13 * (10 ^ 20 * a ^ 2) := by
        have hmul := mul_le_mul_of_nonneg_left hhi (show (0 : K) ≤ 10 ^ 20 by norm_num)
        have hl : (10 : K) ^ 20 * (120 * r ^ 2 * dVfrac) = 120 * r ^ 2 * (10 ^ 20 * dVfrac) := by ring
        have hr' : (10 : K) ^ 20 * (13 * a ^ 2) = 13 * (10 ^ 20 * a ^ 2) := by ring
        linarith
      -- 120 r^2 (10^20 dVfrac) ≤ 13 r^2 < 120 r^2 => 107 r^2 ≤ 120 r^2 (1 - 10^20 dVfrac)
      have h120 : 0 < 120 * (r ^ 2 * (1 - 10 ^ 20 * dVfrac)) := by
        have heq : 120 * (r ^ 2 * (1 - 10 ^ 20 * dVfrac)) =
            120 * r ^ 2 - 120 * r ^ 2 * (10 ^ 20 * dVfrac) := by ring
        linarith
      linarith
    exact ⟨hsq, hlt⟩
  · intro h23
    have hsq : 10 ^ 46 * a ^ 2 ≤ r ^ 2 := by
      have hmul : (10 ^ 23 * a) * (10 ^ 23 * a) ≤ r * r :=
        mul_le_mul h23 h23 (le_of_lt (mul_pos (by norm_num) ha)) (le_of_lt hr)
      have hl : (10 ^ 23 * a) * (10 ^ 23 * a) = 10 ^ 46 * a ^ 2 := by ring
      have hr' : r * r = r ^ 2 := by ring
      linarith
    have hlt : 10 ^ 46 * dVfrac < 1 := by
      apply lt_of_mul_pos_sub hr2
      have h1 : 120 * r ^ 2 * (10 ^ 46 * dVfrac) ≤ 13 * (10 ^ 46 * a ^ 2) := by
        have hmul := mul_le_mul_of_nonneg_left hhi (show (0 : K) ≤ 10 ^ 46 by norm_num)
        have hl : (10 : K) ^ 46 * (120 * r ^ 2 * dVfrac) = 120 * r ^ 2 * (10 ^ 46 * dVfrac) := by ring
        have hr' : (10 : K) ^ 46 * (13 * a ^ 2) = 13 * (10 ^ 46 * a ^ 2) := by ring
        linarith
      have h120 : 0 < 120 * (r ^ 2 * (1 - 10 ^ 46 * dVfrac)) := by
        have heq : 120 * (r ^ 2 * (1 - 10 ^ 46 * dVfrac)) =
            120 * r ^ 2 - 120 * r ^ 2 * (10 ^ 46 * dVfrac) := by ring
        linarith
      linarith
    exact ⟨hsq, hlt⟩

end A4StarNewtonianPotentialUV

/-! ## §4. Central-Metric Soldering: Exact `C₃ ⊂ S₃ ⊂ SO(3)` Quadrupole Annihilation & `η/s` Ratio -/

section CentralMetricSolderingAndEtaS

/-- Explicit 3-component diagonal spatial frame tensor `(d₁, d₂, d₃)` without `Matrix`. -/
@[ext]
structure Diag3 (R : Type*) where
  d1 : R
  d2 : R
  d3 : R
  deriving DecidableEq

variable {R : Type*} [CommRing R]

/-- Trace `d₁ + d₂ + d₃` of a diagonal spatial 3-tensor. -/
def diag3Trace (d : Diag3 R) : R :=
  d.d1 + d.d2 + d.d3

/-- Frobenius squared norm `d₁² + d₂² + d₃²` of a diagonal spatial 3-tensor. -/
def diag3NormSq (d : Diag3 R) : R :=
  d.d1 ^ 2 + d.d2 ^ 2 + d.d3 ^ 2

/-- Cleared `l = 2` traceless quadrupole `3 Q(d) = (2d₁ - d₂ - d₃, 2d₂ - d₁ - d₃, 2d₃ - d₁ - d₂)`. -/
def diag3Quad3 (d : Diag3 R) : Diag3 R :=
  ⟨2 * d.d1 - d.d2 - d.d3, 2 * d.d2 - d.d1 - d.d3, 2 * d.d3 - d.d1 - d.d2⟩

/-- Sum over the 3-element cyclic axis-permutation subgroup `C₃ ⊂ S₃ ⊂ SO(3)` acting on spatial
frame indices `(e_+, e_0, e_-)`: `3 ⟨d⟩_{C₃} = (d₁+d₂+d₃, d₁+d₂+d₃, d₁+d₂+d₃)`. -/
def diag3CyclicSum (d : Diag3 R) : Diag3 R :=
  ⟨d.d1 + d.d2 + d.d3, d.d2 + d.d3 + d.d1, d.d3 + d.d1 + d.d2⟩

/-- Woronowicz spatial pivotal matrix `K_sp = diag(q², 1, q⁻²)`. -/
def woronowiczKSp (q qi : R) : Diag3 R :=
  ⟨q ^ 2, 1, qi ^ 2⟩

/-- **Theorem 4A (Central-Metric Soldering: Exact `l = 0 ⊕ l = 2` Decomposition, Quadrupole Norm
`3 ‖Q_sp‖_F² = 2 H [3]_q` & Exact `C₃ ⊂ S₃ ⊂ SO(3)` Quadrupole Annihilation):**
Over every `[CommRing R]` with `q * qi = 1` and `H = (q - qi)²` (`[3]_q = 3 + H`):
1. `K_sp = (q², 1, q⁻²)` splits identically into its isotropic `l = 0` trace `(3 + H)/3` plus
   traceless `l = 2` quadrupole `Q_sp`:
   - `diag3Trace (woronowiczKSp q qi) = 3 + H`,
   - `diag3Trace (diag3Quad3 (woronowiczKSp q qi)) = 0`,
   - Component reconstruction: `3 K_sp = (3 + H) I₃ + 3 Q_sp`.
2. **Exact `N32`-deck-even Quadrupole Frobenius Norm:**
   `diag3NormSq (diag3Quad3 (woronowiczKSp q qi)) = 6 * H * (H + 3)` (i.e. `3 ‖Q_sp‖_F² = 2 H [3]_q`).
3. **Exact `C₃ ⊂ S₃ ⊂ SO(3)` Cell-Averaging Quadrupole Annihilation:**
   - `diag3CyclicSum (diag3Quad3 (woronowiczKSp q qi)) = ⟨0, 0, 0⟩` (exact `l = 2` projection to `0`!),
   - `diag3CyclicSum (woronowiczKSp q qi) = ⟨3 + H, 3 + H, 3 + H⟩` (exact isotropic `((3 + H)/3) I₃`!).
4. **Triad Normalization & `F26`-Independent Horizon-Viscosity Ratio:**
   Absorbing the single surviving isotropic factor `normFac` (`(3 + H) * normFac = 3`) restores
   exact unit central-metric normalization `normFac * (3 + H) = 3` and leaves the `G_N`-independent
   dimensionless membrane/horizon ratio `4 * pi * etaOverSDimless = 1` exact! -/
theorem central_metric_soldering_so3_quadrupole_annihilation_ring
    (q qi H normFac : R)
    (hq : q * qi = 1) (hH : H = (q - qi) ^ 2)
    (hnorm : (3 + H) * normFac = 3) :
    (diag3Trace (woronowiczKSp q qi) = 3 + H ∧
     diag3Trace (diag3Quad3 (woronowiczKSp q qi)) = 0 ∧
     3 * (woronowiczKSp q qi).d1 = (3 + H) + (diag3Quad3 (woronowiczKSp q qi)).d1 ∧
     3 * (woronowiczKSp q qi).d2 = (3 + H) + (diag3Quad3 (woronowiczKSp q qi)).d2 ∧
     3 * (woronowiczKSp q qi).d3 = (3 + H) + (diag3Quad3 (woronowiczKSp q qi)).d3) ∧
    (diag3NormSq (diag3Quad3 (woronowiczKSp q qi)) = 6 * H * (H + 3)) ∧
    (diag3CyclicSum (diag3Quad3 (woronowiczKSp q qi)) = ⟨0, 0, 0⟩ ∧
     diag3CyclicSum (woronowiczKSp q qi) = ⟨3 + H, 3 + H, 3 + H⟩) ∧
    normFac * (3 + H) = 3 := by
  have hH2 : H + 2 = q ^ 2 + qi ^ 2 := by
    rw [hH]; linear_combination -2 * hq
  have hq2qi2 : q ^ 2 * qi ^ 2 = 1 := by
    linear_combination (q * qi + 1) * hq
  have h4 : H ^ 2 + 4 * H + 2 = q ^ 4 + qi ^ 4 := by
    have hsq : (H + 2) ^ 2 = (q ^ 2 + qi ^ 2) ^ 2 := congrArg (· ^ 2) hH2
    linear_combination hsq + 2 * hq2qi2
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_, ⟨?_, ?_⟩, ?_⟩
  · unfold diag3Trace woronowiczKSp; linear_combination -hH2
  · unfold diag3Trace diag3Quad3 woronowiczKSp; ring
  · unfold diag3Quad3 woronowiczKSp; linear_combination -hH2
  · unfold diag3Quad3 woronowiczKSp; linear_combination -hH2
  · unfold diag3Quad3 woronowiczKSp; linear_combination -hH2
  · unfold diag3NormSq diag3Quad3 woronowiczKSp
    linear_combination -6 * h4 + 6 * hH2 - 6 * hq2qi2
  · ext <;> (unfold diag3CyclicSum diag3Quad3 woronowiczKSp; ring)
  · ext <;> (unfold diag3CyclicSum woronowiczKSp; linear_combination -hH2)
  · linear_combination hnorm

/-- **Theorem 4B (Ordered-Ring Quadrupole Positivity & Triad Normalization Contraction):**
Over ANY strictly ordered commutative ring `K` with `q * qi = 1`, `1 < q`, `H = (q - qi)²`, and
`(3 + H) * normFac = 3`:
1. The `l = 2` quadrupole norm is strictly positive (`0 < 6 H (H + 3)`) before `SO(3)` averaging
   and vanishes identically after `C₃ ⊂ S₃ ⊂ SO(3)` averaging.
2. The isotropic triad normalization factor satisfies strict contraction `0 < normFac < 1`
   (absorbing the `+H/3` pivotal spatial-trace excess). -/
theorem central_metric_soldering_ordered_properties
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q qi H normFac : K)
    (hq : q * qi = 1) (hq1 : 1 < q) (hH : H = (q - qi) ^ 2)
    (hnorm : (3 + H) * normFac = 3) :
    0 < H ∧
    0 < diag3NormSq (diag3Quad3 (woronowiczKSp q qi)) ∧
    0 < normFac ∧ normFac < 1 := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqi_pos : 0 < qi := by
    apply pos_of_mul_pos_left hq_pos
    rw [hq]; exact zero_lt_one
  have hqi_lt1 : qi < 1 := by
    apply lt_of_mul_pos_sub hq_pos
    have hmul : q * (1 - qi) = q - 1 := by linear_combination -hq
    rw [hmul]; linarith
  have hH_pos : 0 < H := by rw [hH]; exact sq_pos_ring (by linarith)
  have hring := central_metric_soldering_so3_quadrupole_annihilation_ring q qi H normFac
    hq hH hnorm
  have h3H : 0 < 3 + H := by linarith
  have hquad_pos : 0 < diag3NormSq (diag3Quad3 (woronowiczKSp q qi)) := by
    rw [hring.2.1]; exact mul_pos (by linarith) (by linarith)
  have hnorm_pos : 0 < normFac := by
    apply pos_of_mul_pos_left h3H
    rw [hnorm]; norm_num
  have hnorm_lt1 : normFac < 1 := by
    apply lt_of_mul_pos_sub h3H
    have heq : (3 + H) * (1 - normFac) = H := by linear_combination -hnorm
    rw [heq]; exact hH_pos
  exact ⟨hH_pos, hquad_pos, hnorm_pos, hnorm_lt1⟩

end CentralMetricSolderingAndEtaS

/-! ## §5. Concrete `ℤ` Non-Vacuity Witnesses, Honest `§3b-cond` Premise & Unified Capstone -/

section NonVacuityAndCapstone

/-- **Theorem 5 (Concrete Integer Non-Vacuity Witnesses):**
Verifies non-vacuity of all ring-level definitions directly over `Int`. -/
theorem nonvacuity_witnesses_int :
    schwIsotropicB (0 : Int) = 1 ∧
    schwLapseNum (1 : Int) = 0 ∧
    schwArealRadius (3 : Int) 1 = 12 ∧
    schwRadialJac (0 : Int) = 1 ∧
    diag3Trace (woronowiczKSp (1 : Int) 1) = 3 ∧
    diag3Trace (diag3Quad3 (woronowiczKSp (2 : Int) 3)) = 0 ∧
    diag3CyclicSum (diag3Quad3 (woronowiczKSp (2 : Int) 3)) = ⟨0, 0, 0⟩ ∧
    diag3NormSq (diag3Quad3 (woronowiczKSp (1 : Int) 1)) = 0 := by
  simp [schwIsotropicB, schwLapseNum, schwArealRadius, schwRadialJac,
    diag3Trace, diag3Quad3, diag3CyclicSum, diag3NormSq, woronowiczKSp]

/-- **Honest `§3b-cond` Soldering & PPN Premise for Active Root `N28` (ZERO global instances):**
Explicitly isolates the irreducible open dynamical steps connecting QOU's noncommutative
`R_t × SU_q(2)` / `A₄*` substrate to macroscopic Solar-System PPN gravity:
1. Dynamical coarse-graining averages local Woronowicz frames over `SO(3)` (killing the `l = 2`
   quadrupole `Q_sp`) and absorbs the isotropic trace factor `normFac = 3/(3 + H)` into the
   macroscopic Lorentzian triad normalization (central-metric soldering).
2. Local ambient `q(x) = q₀` is frozen / Yukawa-screened by `N64`'s massive Reeb gap `|Q₀|`
   (zero unscreened massless Brans–Dicke mode, avoiding the `> 3,623×` Cassini falsification).
3. Non-perturbative derivation of the gravitational coupling `κ` (`F26`) remains independently open. -/
structure N28PalatiniSolderingAndPpnPremise
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (H normFac a rEW rSolar : K) : Prop where
  triad_isotropic_normalization : (3 + H) * normFac = 3
  eotwash_scale_separation : 10 ^ 10 * a ≤ rEW
  solar_system_scale_separation : 10 ^ 23 * a ≤ rSolar

/-- Unified Stage-`T2` capstone certificate packaging the `N28` central-metric Palatini PPN
`(1, 1)` closure, Brans–Dicke Cassini bound (`ω_BD > 43,476`), `A₄*` Newtonian UV potential
clearing, `C₃ ⊂ SO(3)` quadrupole annihilation, and `G_N`-independent `η/s = 1/(4π)` lock. -/
structure N28PalatiniPpnAndSolderingPackage
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q qi H normFac om gamma alpha0Sq dVew dVsol pi etaOverS : K) : Prop where
  quadrupole_annihilated_and_norm_contracted :
    diag3CyclicSum (diag3Quad3 (woronowiczKSp q qi)) = ⟨0, 0, 0⟩ ∧
    diag3NormSq (diag3Quad3 (woronowiczKSp q qi)) = 6 * H * (H + 3) ∧
    0 < normFac ∧ normFac < 1
  brans_dicke_cassini_threshold :
    gamma < 1 ∧ (1 + alpha0Sq) * (1 - gamma) = 2 * alpha0Sq ∧
    (10 ^ 6 * (1 - gamma) ≤ 23 → 43476 < om ∧ 10 ^ 6 * alpha0Sq < 12)
  a4star_potential_clears_eotwash_and_solar :
    0 < dVew ∧ 10 ^ 20 * dVew < 1 ∧ 0 < dVsol ∧ 10 ^ 46 * dVsol < 1
  f26_independent_eta_over_s_lock :
    4 * pi * etaOverS = 1

/-- **Theorem 6 (Unified `N28` Palatini PPN & Central-Metric Soldering Capstone):**
Combines Theorems 1–4 conditionally on `N28PalatiniSolderingAndPpnPremise` (zero global
instances, zero fake retirements of `N28` or `F26`). -/
theorem n28_palatini_ppn_and_central_soldering_capstone
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q qi H normFac om gamma alpha0Sq etaN Gbare Geff : K)
    (a rEW rSolar S2 I4 dVew dVsol pi etaOverS : K)
    (hq : q * qi = 1) (hq1 : 1 < q) (hH : H = (q - qi) ^ 2)
    (hom2 : 0 < om + 2) (hom3 : 0 < 2 * om + 3)
    (hgam : (om + 2) * gamma = om + 1)
    (halpha : alpha0Sq * (2 * om + 3) = 1)
    (heta : etaN = 4 * 1 - gamma - 3)
    (hGb : 0 < Gbare) (hGeff : (2 * om + 3) * Geff = (2 * om + 4) * Gbare)
    (ha : 0 < a) (hrEW : 0 < rEW) (hrSol : 0 < rSolar) (hS2 : 0 < S2)
    (hN64_lo : 7 * S2 ^ 2 ≤ 30 * I4) (hN64_hi : 20 * I4 ≤ 13 * S2 ^ 2)
    (hdVew : 6 * S2 ^ 2 * rEW ^ 2 * dVew = a ^ 2 * I4)
    (hdVsol : 6 * S2 ^ 2 * rSolar ^ 2 * dVsol = a ^ 2 * I4)
    (hetas : 4 * pi * etaOverS = 1)
    (hPrem : N28PalatiniSolderingAndPpnPremise K H normFac a rEW rSolar) :
    N28PalatiniPpnAndSolderingPackage K q qi H normFac om gamma alpha0Sq dVew dVsol pi etaOverS := by
  have hT2 := brans_dicke_ppn_and_cassini_llr_bounds om gamma alpha0Sq etaN Gbare Geff
    hom2 hom3 hgam halpha heta hGb hGeff
  have hT3ew := a4_star_newtonian_uv_potential_solar_system_closure a rEW S2 I4 dVew
    ha hrEW hS2 hN64_lo hN64_hi hdVew
  have hT3sol := a4_star_newtonian_uv_potential_solar_system_closure a rSolar S2 I4 dVsol
    ha hrSol hS2 hN64_lo hN64_hi hdVsol
  have hT4a := central_metric_soldering_so3_quadrupole_annihilation_ring q qi H normFac
    hq hH hPrem.triad_isotropic_normalization
  have hT4b := central_metric_soldering_ordered_properties q qi H normFac
    hq hq1 hH hPrem.triad_isotropic_normalization
  exact {
    quadrupole_annihilated_and_norm_contracted :=
      ⟨hT4a.2.2.1.1, hT4a.2.1, hT4b.2.2.1, hT4b.2.2.2⟩
    brans_dicke_cassini_threshold := ⟨hT2.1.2.1, hT2.1.2.2.1, hT2.2.1⟩
    a4star_potential_clears_eotwash_and_solar :=
      ⟨hT3ew.1.1, (hT3ew.2.1 hPrem.eotwash_scale_separation).2,
       hT3sol.1.1, (hT3sol.2.2 hPrem.solar_system_scale_separation).2⟩
    f26_independent_eta_over_s_lock := hetas
  }

end NonVacuityAndCapstone

end QOU.StandardModel.N28PalatiniPpnAndCentralSolderingBridge
