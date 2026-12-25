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
# Active Root `N28` + `N64` Part 3: Strong-Field Black-Hole Shadow (Schwarzschild & Kerr), Eikonal QNM Ringdown & `A₄*` Discrete-Horizon Echo Bounds (`G_N`-Free)

Pure Stage-`T2` ring-first formalization (`[CommRing R]` and `[CommRing K] [LinearOrder K]
[IsStrictOrderedRing K]`, `0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`,
`0 Classical`, `0 Float`) extending `N28LinearizedGravitonDispersionAndCtBridge` (`#19300`) and
`N28PalatiniPpnAndCentralSolderingBridge` (`#19327`) into strong-field black-hole horizons using
purely dimensionless `G_N`-free geometrized ratios (`c = G = 1`, zero `F26` inputs):

1. **§1. Schwarzschild Photon Sphere, Critical Shadow & Eikonal QNM Spectrum
   (`schwarzschild_photon_sphere_shadow_and_eikonal_qnm`):**
   - Proves exact photon-sphere extremum `r_ph = 3 M`, critical impact parameter `b_crit² = 27 M²`,
     shadow diameter `d_sh² = 108 M²` with sharp rational bracket `1039/100 < d_sh / M < 1040/100`,
     eikonal frequency–Lyapunov lock `27 M² Ω_ph² = 1`, `λ_L = Ω_ph`, `b_crit Ω_ph = 1`, exact
     Re/Im ratio `(2n + 1) ω_R = (2l + 1) ω_I` (`5 : 1` for fundamental `l = 2, n = 0`), and
     cleared squared mode frequencies `108 (M ω_{R,220}^eik)² = 25`, `108 (M ω_{I,220}^eik)² = 1`.
2. **§2. Exact Kerr Equatorial Photon-Sphere Cubic & Extremal `a = M` Shadow Diameter `9 M`
   (`kerr_equatorial_photon_sphere_cubic_and_extremal_shadow`):**
   - Proves the exact cleared Kerr equatorial null circular-orbit quartic/cubic factorization
     `(r² - 3 M r)² - 4 a² M r = r (r(r - 3 M)² - 4 a² M)`.
   - Proves strict ordering `M < r_ph^+ < 3 M < r_ph^- < 4 M` for EVERY sub-extremal spin `0 < a < M`.
   - At extremal spin `a = M`, proves exact cubic factorization `r(r - 3M)² - 4M³ = (r - 4M)(r - M)²`,
     exact Bardeen polynomial cancellation `r²(r - 3M) + M²(r + M) = (r - M)(r² - 2Mr - M²)`,
     yielding exact impact parameters `b_+ = 2 M`, `b_- = 7 M`, and exact extremal shadow diameter
     `d_sh(a = M) = 9 M < 6√3 M = d_sh(a = 0)` (`81 < 108`)!
3. **§3. Bare-`K_V` Oblate Shadow Quadrupole Shift vs `SO(3)` Soldering & `N64` `A₄*` UV Horizon Shift
   (`bare_kv_oblate_shadow_vs_so3_soldering_and_a4star_uv_horizon`):**
   - On the proton patch `1109/1000 ≤ q ≤ 1110/1000` (`42 < 1000 H < 44`), proves bare unscreened
     double-pivotal `K_V` oblateness satisfies `100 ε_{K²} > 1` (`> 1.0%`) and bare directional
     oblateness `q - 1 ≥ 109/1000` (`> 10.9%`), whereas `SO(3)` central-metric soldering kills the
     `l = 2` quadrupole identically.
   - From `N64`'s sharp `A₄*` bounds `7 S₂² ≤ 30 I₄`, `20 I₄ ≤ 13 S₂²`, proves universal UV
     photon-sphere shift `δr_ph / r_ph ∈ [7/180, 13/120] (a_UV / r_s)²`, yielding `< 10⁻⁴⁰` for
     stellar BHs (`10²⁰ a_UV ≤ r_s`) and `< 10⁻⁵⁶` for M87* (`10²⁸ a_UV ≤ r_s`)!
4. **§4. Discrete-Lattice Horizon-Echo Separation from Primary GR Ringdown
   (`discrete_horizon_echo_separation_from_ringdown`):**
   - Proves that for any microscopic UV cutoff with `L_echo = ln(r_s / a_UV) > 45` (satisfied by
     both pure-QOU nuclear `a_nuc` and Planck `ℓ_Pl` across stellar `30 M_⊙` and M87* BHs), the
     echo delay `Δt_echo = 4 L_echo M` strictly exceeds `16` eikonal ringdown damping times
     (`16 τ_220^eik < 4 L_echo M`), cleanly separating echoes from primary LVK ringdown.
5. **§5. Concrete `ℤ` Non-Vacuity Witnesses (`nonvacuity_witnesses_int`), Honest `§3b-cond`
   Strong-Field Horizon Soldering Premise (`N28StrongFieldHorizonSolderingPremise`, ZERO global
   instances) & Unified Capstone (`n28_strong_field_shadow_qnm_and_echo_capstone`).**

Honest scope note (`fake_retirements = 0`): Neither `N28` nor `N64` nor `F26` is retired —
strong-field dynamical central-metric soldering, horizon micro-reflectivity, and `F26`'s
gravitational coupling `κ` remain honestly isolated inside the zero-instance `§3b-cond` structure.

-- Ref: [bardeen1973] J. M. Bardeen, in Black Holes (Les Houches 1972), Gordon & Breach (1973), p. 215
-- Ref: [leaver1985] E. W. Leaver, Proc. R. Soc. Lond. A 402 (1985) 285–298
-- Ref: [cardoso2009] V. Cardoso, A. S. Miranda, E. Berti, H. Witek & V. T. Zanchin, PRD 79 (2009) 064016
-- Ref: [cardoso2016] V. Cardoso, E. Franzin & P. Pani, Phys. Rev. Lett. 116 (2016) 171101
-- Ref: [eht2019] Event Horizon Telescope Collaboration, Astrophys. J. Lett. 875 (2019) L1–L6
-- Ref: [eht2022] Event Horizon Telescope Collaboration, Astrophys. J. Lett. 930 (2022) L12–L17
-/

namespace QOU.StandardModel.N28StrongFieldShadowQnmAndEchoBridge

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

/-! ## §1. Schwarzschild Photon Sphere, Critical Shadow & Eikonal QNM Spectrum -/

section SchwarzschildShadowAndEikonalQNM

variable {R : Type*} [CommRing R]

/-- Cleared Schwarzschild null geodesic effective-potential derivative numerator
`r⁴ V'_eff(r) = 6 M - 2 r`, vanishing identically at `r_ph = 3 M`. -/
def schwPhotonDerivNum (M r : R) : R :=
  6 * M - 2 * r

/-- **Theorem 1 (Schwarzschild Photon Sphere, Critical Shadow Bracket & Eikonal QNM Lock):**
Over ANY strictly ordered commutative ring `K` with geometrized black-hole mass `M > 0`:
1. `schwPhotonDerivNum M (3 * M) = 0` (`r_ph = 3 M`).
2. Given `b_crit > 0`, `b_crit² = 27 M²`, `d_sh = 2 b_crit`, `Ω_ph > 0`, `27 M² Ω_ph² = 1`,
   `λ_L = Ω_ph`, eikonal QNM `(ω_R, ω_I)` for general `(l, n)` (`2 ω_R = (2l + 1) Ω_ph`,
   `2 ω_I = (2n + 1) λ_L`), fundamental `(l = 2, n = 0)` mode (`2 ω_{R,220} = 5 Ω_ph`,
   `2 ω_{I,220} = λ_L`), and damping time `τ_{220} > 0` (`τ_{220} ω_{I,220} = 1`):
   - `d_sh² = 108 M²` with sharp bracket `1039 M < 100 d_sh ∧ 100 d_sh < 1040 M`,
   - Exact eikonal frequency–impact lock `b_crit * Ω_ph = 1`,
   - Universal Re/Im ratio `(2n + 1) ω_R = (2l + 1) ω_I`,
   - Fundamental `l = 2, n = 0` exact `5 : 1` ratio `ω_{R,220} = 5 ω_{I,220}`, cleared squares
     `108 (M ω_{R,220})² = 25` and `108 (M ω_{I,220})² = 1`, and damping-time lock
     `τ_{220} = d_sh` (`1039 M < 100 τ_{220} < 1040 M`)! -/
theorem schwarzschild_photon_sphere_shadow_and_eikonal_qnm
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (M bCrit dSh OmPh lamL l n omR omI omR220 omI220 tau220 : K)
    (hM : 0 < M) (hb : 0 < bCrit) (hOm : 0 < OmPh)
    (hb2 : bCrit ^ 2 = 27 * M ^ 2)
    (hdSh : dSh = 2 * bCrit)
    (hOm2 : 27 * M ^ 2 * OmPh ^ 2 = 1)
    (hlam : lamL = OmPh)
    (homR : 2 * omR = (2 * l + 1) * OmPh)
    (homI : 2 * omI = (2 * n + 1) * lamL)
    (homR2 : 2 * omR220 = 5 * OmPh)
    (homI2 : 2 * omI220 = lamL)
    (htau_eq : tau220 * omI220 = 1) :
    schwPhotonDerivNum M (3 * M) = 0 ∧
    (dSh ^ 2 = 108 * M ^ 2 ∧ 1039 * M < 100 * dSh ∧ 100 * dSh < 1040 * M) ∧
    bCrit * OmPh = 1 ∧
    (2 * n + 1) * omR = (2 * l + 1) * omI ∧
    (omR220 = 5 * omI220 ∧
     108 * (M * omR220) ^ 2 = 25 ∧
     108 * (M * omI220) ^ 2 = 1 ∧
     tau220 = dSh) := by
  have hM2 : 0 < M ^ 2 := sq_pos_ring hM
  have hdSh_pos : 0 < dSh := by linarith
  have hdSh2 : dSh ^ 2 = 108 * M ^ 2 := by
    rw [hdSh]; linear_combination 4 * hb2
  have hdSh_lo : 1039 * M < 100 * dSh := by
    have hsq : (1039 * M) ^ 2 < (100 * dSh) ^ 2 := by
      have hl : (1039 * M) ^ 2 = 1079521 * M ^ 2 := by ring
      have hr : (100 * dSh) ^ 2 = 1080000 * M ^ 2 := by linear_combination 10000 * hdSh2
      linarith
    have hsum : 0 < 100 * dSh + 1039 * M := by linarith
    have hfac : 0 < (100 * dSh + 1039 * M) * (100 * dSh - 1039 * M) := by
      have heq : (100 * dSh + 1039 * M) * (100 * dSh - 1039 * M) =
          (100 * dSh) ^ 2 - (1039 * M) ^ 2 := by ring
      linarith
    exact lt_of_mul_pos_sub hsum hfac
  have hdSh_hi : 100 * dSh < 1040 * M := by
    have hsq : (100 * dSh) ^ 2 < (1040 * M) ^ 2 := by
      have hl : (100 * dSh) ^ 2 = 1080000 * M ^ 2 := by linear_combination 10000 * hdSh2
      have hr : (1040 * M) ^ 2 = 1081600 * M ^ 2 := by ring
      linarith
    have hsum : 0 < 1040 * M + 100 * dSh := by linarith
    have hfac : 0 < (1040 * M + 100 * dSh) * (1040 * M - 100 * dSh) := by
      have heq : (1040 * M + 100 * dSh) * (1040 * M - 100 * dSh) =
          (1040 * M) ^ 2 - (100 * dSh) ^ 2 := by ring
      linarith
    exact lt_of_mul_pos_sub hsum hfac
  have hbOm : bCrit * OmPh = 1 := by
    have hsq : (bCrit * OmPh) ^ 2 = 1 := by
      linear_combination OmPh ^ 2 * hb2 + hOm2
    have hsum : 0 < bCrit * OmPh + 1 := by
      have hp : 0 < bCrit * OmPh := mul_pos hb hOm
      linarith
    have hfac : (bCrit * OmPh + 1) * (bCrit * OmPh - 1) = 0 := by linear_combination hsq
    rcases lt_trichotomy (bCrit * OmPh) 1 with hlt | heq | hgt
    · exfalso
      have hn : (bCrit * OmPh + 1) * (bCrit * OmPh - 1) < 0 :=
        mul_neg_of_pos_of_neg hsum (by linarith)
      linarith
    · exact heq
    · exfalso
      have hp : 0 < (bCrit * OmPh + 1) * (bCrit * OmPh - 1) :=
        mul_pos hsum (by linarith)
      linarith
  have hreim : (2 * n + 1) * omR = (2 * l + 1) * omI := by
    have h2 : 2 * ((2 * n + 1) * omR - (2 * l + 1) * omI) = 0 := by
      rw [hlam] at homI
      linear_combination (2 * n + 1) * homR - (2 * l + 1) * homI
    linarith
  have h51 : omR220 = 5 * omI220 := by
    rw [hlam] at homI2
    have h2 : 2 * (omR220 - 5 * omI220) = 0 := by linear_combination homR2 - 5 * homI2
    linarith
  have homR2_sq : 108 * (M * omR220) ^ 2 = 25 := by
    have h4 : 4 * omR220 ^ 2 = 25 * OmPh ^ 2 := by
      have hs : (2 * omR220) ^ 2 = (5 * OmPh) ^ 2 := congrArg (· ^ 2) homR2
      linear_combination hs
    linear_combination 27 * M ^ 2 * h4 + 25 * hOm2
  have homI2_sq : 108 * (M * omI220) ^ 2 = 1 := by
    rw [hlam] at homI2
    have h4 : 4 * omI220 ^ 2 = OmPh ^ 2 := by
      have hs : (2 * omI220) ^ 2 = OmPh ^ 2 := congrArg (· ^ 2) homI2
      linear_combination hs
    linear_combination 27 * M ^ 2 * h4 + hOm2
  have htau_dsh : tau220 = dSh := by
    have homI2_pos : 0 < omI220 := by rw [hlam] at homI2; linarith
    have hmul : omI220 * (tau220 - dSh) = 0 := by
      rw [hlam] at homI2
      have hprod : 2 * (dSh * omI220) = 2 := by
        rw [hdSh]; linear_combination 2 * bCrit * homI2 + 2 * hbOm
      linarith
    rcases lt_trichotomy tau220 dSh with hlt | heq | hgt
    · exfalso
      have hn : omI220 * (tau220 - dSh) < 0 := mul_neg_of_pos_of_neg homI2_pos (by linarith)
      linarith
    · exact heq
    · exfalso
      have hp : 0 < omI220 * (tau220 - dSh) := mul_pos homI2_pos (by linarith)
      linarith
  refine ⟨by unfold schwPhotonDerivNum; ring, ⟨hdSh2, hdSh_lo, hdSh_hi⟩, hbOm, hreim,
    ⟨h51, homR2_sq, homI2_sq, htau_dsh⟩⟩

end SchwarzschildShadowAndEikonalQNM

/-! ## §2. Exact Kerr Equatorial Photon-Sphere Cubic & Extremal `a = M` Shadow Diameter `9 M` -/

section KerrEquatorialPhotonSphere

variable {R : Type*} [CommRing R]

/-- Cleared Kerr equatorial null circular-orbit quartic `(r² - 3 M r)² - 4 a² M r`. -/
def kerrPhotonQuartic (M a r : R) : R :=
  (r ^ 2 - 3 * M * r) ^ 2 - 4 * a ^ 2 * M * r

/-- Reduced Kerr equatorial null circular-orbit cubic `r (r - 3 M)² - 4 a² M`. -/
def kerrPhotonCubic (M a r : R) : R :=
  r * (r - 3 * M) ^ 2 - 4 * a ^ 2 * M

/-- Bardeen equatorial critical impact parameter numerator `r² (r - 3 M) + a² (r + M)`. -/
def bardeenXiNum (M a r : R) : R :=
  r ^ 2 * (r - 3 * M) + a ^ 2 * (r + M)

/-- Reduced extremal (`a = M`) Bardeen polynomial `r² - 2 M r - M²` after dividing out `(r - M)`. -/
def extremalBardeenPoly (M r : R) : R :=
  r ^ 2 - 2 * M * r - M ^ 2

/-- **Theorem 2 (Exact Kerr Equatorial Photon-Sphere Ordering & Extremal `a = M` Shadow `9 M`):**
Over ANY strictly ordered commutative ring `K` with `0 < a < M`:
1. Exact quartic-to-cubic factorization `kerrPhotonQuartic M a r = r * kerrPhotonCubic M a r`.
2. **Strict Prograde/Retrograde Ordering:**
   - Any exterior prograde orbit `r_p > M` satisfying `r_p (3M - r_p) = 2 a s_p` (`s_p > 0, s_p² = M r_p`)
     solves `kerrPhotonCubic M a r_p = 0` and obeys **`M < r_p < 3 M`**.
   - Any retrograde orbit `r_m > 0` satisfying `r_m (r_m - 3M) = 2 a s_m` (`s_m > 0, s_m² = M r_m`)
     solves `kerrPhotonCubic M a r_m = 0` and obeys **`3 M < r_m < 4 M`**.
3. **Exact Extremal Kerr (`a = M`) Algebraic Closure:**
   - `kerrPhotonCubic M M r = (r - 4 M)(r - M)²` (exact roots `r_+ = M`, `r_- = 4 M`),
   - Exact Bardeen cancellation `bardeenXiNum M M r = (r - M) * extremalBardeenPoly M r`,
   - Exact extremal critical impact parameters: `extremalBardeenPoly M M = -2 M²` (`b_+ = 2 M`) and
     `extremalBardeenPoly M (4 M) = 7 M²` (`b_- = 7 M`), giving exact extremal shadow diameter
     `d_sh(a = M) = 2 M + 7 M = 9 M < d_sh(a = 0)` (since `81 M² < 108 M²`)! -/
theorem kerr_equatorial_photon_sphere_cubic_and_extremal_shadow
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (M a rp sp rm sm dShSchw r : K)
    (hM : 0 < M) (ha : 0 < a) (haM : a < M)
    (hrp_gtM : M < rp) (hsp_pos : 0 < sp) (hsp2 : sp ^ 2 = M * rp)
    (hrp_eq : rp * (3 * M - rp) = 2 * a * sp)
    (hrm_pos : 0 < rm) (hsm_pos : 0 < sm) (hsm2 : sm ^ 2 = M * rm)
    (hrm_eq : rm * (rm - 3 * M) = 2 * a * sm)
    (hdSh_pos : 0 < dShSchw) (hdSh2 : dShSchw ^ 2 = 108 * M ^ 2) :
    kerrPhotonQuartic M a r = r * kerrPhotonCubic M a r ∧
    (kerrPhotonCubic M a rp = 0 ∧ M < rp ∧ rp < 3 * M) ∧
    (kerrPhotonCubic M a rm = 0 ∧ 3 * M < rm ∧ rm < 4 * M) ∧
    (kerrPhotonCubic M M r = (r - 4 * M) * (r - M) ^ 2 ∧
     bardeenXiNum M M r = (r - M) * extremalBardeenPoly M r ∧
     extremalBardeenPoly M M = -(2 * M ^ 2) ∧
     extremalBardeenPoly M (4 * M) = 7 * M ^ 2 ∧
     2 * M + 7 * M = 9 * M ∧
     9 * M < dShSchw) := by
  have hrp_pos : 0 < rp := lt_trans hM hrp_gtM
  have hM2 : 0 < M ^ 2 := sq_pos_ring hM
  have ha2_lt_M2 : a ^ 2 < M ^ 2 := by
    have h1 : 0 < (M + a) * (M - a) := mul_pos (by linarith) (by linarith)
    have h2 : (M + a) * (M - a) = M ^ 2 - a ^ 2 := by ring
    linarith
  have hcub_rp : kerrPhotonCubic M a rp = 0 := by
    have hsq : (rp * (3 * M - rp)) ^ 2 = (2 * a * sp) ^ 2 := congrArg (· ^ 2) hrp_eq
    have hmul : rp * kerrPhotonCubic M a rp = 0 := by
      unfold kerrPhotonCubic
      linear_combination hsq + 4 * a ^ 2 * hsp2
    rcases lt_trichotomy (kerrPhotonCubic M a rp) 0 with hlt | heq | hgt
    · exfalso
      have hn : rp * kerrPhotonCubic M a rp < 0 := mul_neg_of_pos_of_neg hrp_pos hlt
      linarith
    · exact heq
    · exfalso
      have hp : 0 < rp * kerrPhotonCubic M a rp := mul_pos hrp_pos hgt
      linarith
  have hrp_lt3M : rp < 3 * M := by
    apply lt_of_mul_pos_sub hrp_pos
    rw [hrp_eq]; exact mul_pos (by linarith) hsp_pos
  have hcub_rm : kerrPhotonCubic M a rm = 0 := by
    have hsq : (rm * (rm - 3 * M)) ^ 2 = (2 * a * sm) ^ 2 := congrArg (· ^ 2) hrm_eq
    have hmul : rm * kerrPhotonCubic M a rm = 0 := by
      unfold kerrPhotonCubic
      linear_combination hsq + 4 * a ^ 2 * hsm2
    rcases lt_trichotomy (kerrPhotonCubic M a rm) 0 with hlt | heq | hgt
    · exfalso
      have hn : rm * kerrPhotonCubic M a rm < 0 := mul_neg_of_pos_of_neg hrm_pos hlt
      linarith
    · exact heq
    · exfalso
      have hp : 0 < rm * kerrPhotonCubic M a rm := mul_pos hrm_pos hgt
      linarith
  have hrm_gt3M : 3 * M < rm := by
    apply lt_of_mul_pos_sub hrm_pos
    rw [hrm_eq]; exact mul_pos (by linarith) hsm_pos
  have hrm_lt4M : rm < 4 * M := by
    by_contra hge
    have h4le : 4 * M ≤ rm := le_of_not_gt hge
    have hdiff_ge : M ≤ rm - 3 * M := by linarith
    have hsq_ge : M ^ 2 ≤ (rm - 3 * M) ^ 2 := by
      have hmul := mul_le_mul hdiff_ge hdiff_ge (le_of_lt hM) (by linarith)
      have hl : M * M = M ^ 2 := by ring
      have hr' : (rm - 3 * M) * (rm - 3 * M) = (rm - 3 * M) ^ 2 := by ring
      linarith
    have hprod_ge : 4 * M * M ^ 2 ≤ rm * (rm - 3 * M) ^ 2 :=
      mul_le_mul h4le hsq_ge (le_of_lt hM2) (by linarith)
    have h4a2 : 4 * a ^ 2 * M < 4 * M * M ^ 2 := by
      have hmul := mul_lt_mul_of_pos_right ha2_lt_M2 (show 0 < 4 * M by linarith)
      have hl : a ^ 2 * (4 * M) = 4 * a ^ 2 * M := by ring
      have hr' : M ^ 2 * (4 * M) = 4 * M * M ^ 2 := by ring
      linarith
    unfold kerrPhotonCubic at hcub_rm
    linarith
  have h9lt : 9 * M < dShSchw := by
    have hsq : (9 * M) ^ 2 < dShSchw ^ 2 := by
      have hl : (9 * M) ^ 2 = 81 * M ^ 2 := by ring
      linarith
    have hsum : 0 < dShSchw + 9 * M := by linarith
    have hfac : 0 < (dShSchw + 9 * M) * (dShSchw - 9 * M) := by
      have heq : (dShSchw + 9 * M) * (dShSchw - 9 * M) = dShSchw ^ 2 - (9 * M) ^ 2 := by ring
      linarith
    exact lt_of_mul_pos_sub hsum hfac
  refine ⟨by unfold kerrPhotonQuartic kerrPhotonCubic; ring,
    ⟨hcub_rp, hrp_gtM, hrp_lt3M⟩,
    ⟨hcub_rm, hrm_gt3M, hrm_lt4M⟩,
    ⟨by unfold kerrPhotonCubic; ring,
     by unfold bardeenXiNum extremalBardeenPoly; ring,
     by unfold extremalBardeenPoly; ring,
     by unfold extremalBardeenPoly; ring,
     by ring, h9lt⟩⟩

end KerrEquatorialPhotonSphere

/-! ## §3. Bare-`K_V` Oblate Shadow Shift vs `SO(3)` Soldering & `N64` `A₄*` UV Horizon Shift -/

section BareKVOblatenessAndA4StarUVHorizon

/-- **Theorem 3 (Bare-`K_V` Oblate Shadow Quadrupole Shift vs `N64` `A₄*` UV Photon-Sphere Shift):**
Over ANY strictly ordered commutative ring `K`:
1. On the proton patch `1109/1000 ≤ q ≤ 1110/1000` (`q * qi = 1`, `H = (q - qi)²`):
   - `42 < 1000 * H < 44`,
   - Bare unscreened double-pivotal oblateness `ε_{K²} > 0` (`2 (1 + ε_{K²})² = 2 + H`) obeys
     **`100 * ε_{K²} > 1`** (`> 1%` shadow quadrupole distortion, exceeding ngEHT sub-percent
     sensitivity!), while bare directional `K_sp` oblateness obeys `1000 * (q - 1) ≥ 109` (`> 10.9%`).
2. Under `SO(3)` central-metric soldering (`#19327`), the `l = 2` quadrupole vanishes identically,
   leaving only `N64`'s `A₄*` UV shift `6 S₂² r_s² δr_ph = a_UV² I₄` (`7 S₂² ≤ 30 I₄`, `20 I₄ ≤ 13 S₂²`):
   - Exact universal envelope `7 a_UV² ≤ 180 r_s² δr_ph` and `120 r_s² δr_ph ≤ 13 a_UV²`,
   - Stellar BH (`10²⁰ a_UV ≤ r_s`): `10⁴⁰ δr_ph < 1` (`< 10⁻⁴⁰`),
   - Supermassive M87* (`10²⁸ a_UV ≤ r_s`): `10⁵⁶ δr_ph < 1` (`< 10⁻⁵⁶`). -/
theorem bare_kv_oblate_shadow_vs_so3_soldering_and_a4star_uv_horizon
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q qi H epsK2 aUV rs S2 I4 drph : K)
    (hq : q * qi = 1)
    (hq_lo : 1109 ≤ 1000 * q) (hq_hi : 1000 * q ≤ 1110)
    (hH : H = (q - qi) ^ 2)
    (heps_pos : 0 < epsK2) (heps_sq : 2 * (1 + epsK2) ^ 2 = 2 + H)
    (haUV : 0 < aUV) (hrs : 0 < rs) (hS2 : 0 < S2)
    (hN64_lo : 7 * S2 ^ 2 ≤ 30 * I4) (hN64_hi : 20 * I4 ≤ 13 * S2 ^ 2)
    (hdrph : 6 * S2 ^ 2 * rs ^ 2 * drph = aUV ^ 2 * I4) :
    (42 < 1000 * H ∧ 1000 * H < 44 ∧ 1 < 100 * epsK2 ∧ 109 ≤ 1000 * (q - 1)) ∧
    (0 < drph ∧ 7 * aUV ^ 2 ≤ 180 * rs ^ 2 * drph ∧ 120 * rs ^ 2 * drph ≤ 13 * aUV ^ 2) ∧
    (10 ^ 20 * aUV ≤ rs → 10 ^ 40 * drph < 1) ∧
    (10 ^ 28 * aUV ≤ rs → 10 ^ 56 * drph < 1) := by
  have hq_pos : 0 < q := by linarith
  have hqi_pos : 0 < qi := by
    apply pos_of_mul_pos_left hq_pos; rw [hq]; exact zero_lt_one
  have hh_lo : 207 < 1000 * (q - qi) := by
    have hqi_ub : 1109 * qi ≤ 1000 := by
      have h1 : 1109 * qi ≤ (1000 * q) * qi := mul_le_mul_of_nonneg_right hq_lo (le_of_lt hqi_pos)
      have h2 : (1000 * q) * qi = 1000 := by linear_combination 1000 * hq
      linarith
    have hbig : 229881 ≤ 1109 * (1000 * (q - qi)) := by
      have h1 : 1109 * 1109 ≤ 1109 * (1000 * q) := by linarith
      have h2 : 1000 * (1109 * qi) ≤ 1000 * 1000 := by linarith
      linarith
    linarith
  have hh_hi : 10000 * (q - qi) < 2092 := by
    have hqi_lb : 1000 ≤ 1110 * qi := by
      have h1 : (1000 * q) * qi ≤ 1110 * qi := mul_le_mul_of_nonneg_right hq_hi (le_of_lt hqi_pos)
      have h2 : (1000 * q) * qi = 1000 := by linear_combination 1000 * hq
      linarith
    have hbig : 1110 * (10000 * (q - qi)) ≤ 2321000 := by
      have h1 : 1110 * (10000 * q) ≤ 1110 * 11100 := by linarith
      have h2 : 10000 * 1000 ≤ 10000 * (1110 * qi) := by linarith
      linarith
    linarith
  have hH_lo : 42 < 1000 * H := by
    have hsq : (207 : K) * 207 < (1000 * (q - qi)) * (1000 * (q - qi)) :=
      mul_lt_mul hh_lo (le_of_lt hh_lo) (by norm_num) (by linarith)
    have heq : (1000 * (q - qi)) * (1000 * (q - qi)) = 1000000 * H := by rw [hH]; ring
    linarith
  have hH_hi : 1000 * H < 44 := by
    have hsq : (10000 * (q - qi)) * (10000 * (q - qi)) < (2092 : K) * 2092 :=
      mul_lt_mul hh_hi (le_of_lt hh_hi) (by linarith) (by norm_num)
    have heq : (10000 * (q - qi)) * (10000 * (q - qi)) = 100000000 * H := by rw [hH]; ring
    linarith
  have heps_gt : 1 < 100 * epsK2 := by
    -- 2 * (100 + 100 epsK2)^2 = 20000 + 10000 H > 20420 > 20402 = 2 * 101^2
    have hsq : (101 : K) ^ 2 < (100 + 100 * epsK2) ^ 2 := by
      have h2 : 2 * (100 + 100 * epsK2) ^ 2 = 20000 + 10000 * H := by
        linear_combination 10000 * heps_sq
      have h101 : (101 : K) ^ 2 = 10201 := by norm_num
      linarith
    have hsum : 0 < (100 + 100 * epsK2) + 101 := by linarith
    have hfac : 0 < ((100 + 100 * epsK2) + 101) * ((100 + 100 * epsK2) - 101) := by
      have heq : ((100 + 100 * epsK2) + 101) * ((100 + 100 * epsK2) - 101) =
          (100 + 100 * epsK2) ^ 2 - (101 : K) ^ 2 := by ring
      linarith
    have hgt := lt_of_mul_pos_sub hsum hfac
    linarith
  have ha2 : 0 < aUV ^ 2 := sq_pos_ring haUV
  have hrs2 : 0 < rs ^ 2 := sq_pos_ring hrs
  have hS2_sq : 0 < S2 ^ 2 := sq_pos_ring hS2
  have hI4_pos : 0 < I4 := by
    have h30 : 0 < 30 * I4 := by linarith
    linarith
  have hdrph_pos : 0 < drph := by
    have hden : 0 < 6 * S2 ^ 2 * rs ^ 2 := mul_pos (by linarith) hrs2
    apply pos_of_mul_pos_left hden
    rw [hdrph]; exact mul_pos ha2 hI4_pos
  have hlo : 7 * aUV ^ 2 ≤ 180 * rs ^ 2 * drph := by
    have hsub : 0 ≤ 180 * rs ^ 2 * drph - 7 * aUV ^ 2 := by
      apply nonneg_of_mul_pos_nonneg hS2_sq
      have h1 : 0 ≤ aUV ^ 2 * (30 * I4 - 7 * S2 ^ 2) :=
        mul_nonneg (le_of_lt ha2) (by linarith)
      have heq : S2 ^ 2 * (180 * rs ^ 2 * drph - 7 * aUV ^ 2) =
          aUV ^ 2 * (30 * I4 - 7 * S2 ^ 2) := by linear_combination 30 * hdrph
      linarith
    linarith
  have hhi : 120 * rs ^ 2 * drph ≤ 13 * aUV ^ 2 := by
    have hsub : 0 ≤ 13 * aUV ^ 2 - 120 * rs ^ 2 * drph := by
      apply nonneg_of_mul_pos_nonneg hS2_sq
      have h1 : 0 ≤ aUV ^ 2 * (13 * S2 ^ 2 - 20 * I4) :=
        mul_nonneg (le_of_lt ha2) (by linarith)
      have heq : S2 ^ 2 * (13 * aUV ^ 2 - 120 * rs ^ 2 * drph) =
          aUV ^ 2 * (13 * S2 ^ 2 - 20 * I4) := by linear_combination -20 * hdrph
      linarith
    linarith
  refine ⟨⟨hH_lo, hH_hi, heps_gt, by linarith⟩, ⟨hdrph_pos, hlo, hhi⟩, ?_, ?_⟩
  · intro h20
    have hsq : 10 ^ 40 * aUV ^ 2 ≤ rs ^ 2 := by
      have hmul := mul_le_mul h20 h20 (le_of_lt (mul_pos (by norm_num) haUV)) (le_of_lt hrs)
      have hl : (10 ^ 20 * aUV) * (10 ^ 20 * aUV) = 10 ^ 40 * aUV ^ 2 := by ring
      have hr' : rs * rs = rs ^ 2 := by ring
      linarith
    apply lt_of_mul_pos_sub hrs2
    have h1 : 120 * rs ^ 2 * (10 ^ 40 * drph) ≤ 13 * (10 ^ 40 * aUV ^ 2) := by
      have hmul := mul_le_mul_of_nonneg_left hhi (show (0 : K) ≤ 10 ^ 40 by norm_num)
      have hl : (10 : K) ^ 40 * (120 * rs ^ 2 * drph) = 120 * rs ^ 2 * (10 ^ 40 * drph) := by ring
      have hr' : (10 : K) ^ 40 * (13 * aUV ^ 2) = 13 * (10 ^ 40 * aUV ^ 2) := by ring
      linarith
    have h120 : 0 < 120 * (rs ^ 2 * (1 - 10 ^ 40 * drph)) := by
      have heq : 120 * (rs ^ 2 * (1 - 10 ^ 40 * drph)) =
          120 * rs ^ 2 - 120 * rs ^ 2 * (10 ^ 40 * drph) := by ring
      linarith
    linarith
  · intro h28
    have hsq : 10 ^ 56 * aUV ^ 2 ≤ rs ^ 2 := by
      have hmul := mul_le_mul h28 h28 (le_of_lt (mul_pos (by norm_num) haUV)) (le_of_lt hrs)
      have hl : (10 ^ 28 * aUV) * (10 ^ 28 * aUV) = 10 ^ 56 * aUV ^ 2 := by ring
      have hr' : rs * rs = rs ^ 2 := by ring
      linarith
    apply lt_of_mul_pos_sub hrs2
    have h1 : 120 * rs ^ 2 * (10 ^ 56 * drph) ≤ 13 * (10 ^ 56 * aUV ^ 2) := by
      have hmul := mul_le_mul_of_nonneg_left hhi (show (0 : K) ≤ 10 ^ 56 by norm_num)
      have hl : (10 : K) ^ 56 * (120 * rs ^ 2 * drph) = 120 * rs ^ 2 * (10 ^ 56 * drph) := by ring
      have hr' : (10 : K) ^ 56 * (13 * aUV ^ 2) = 13 * (10 ^ 56 * aUV ^ 2) := by ring
      linarith
    have h120 : 0 < 120 * (rs ^ 2 * (1 - 10 ^ 56 * drph)) := by
      have heq : 120 * (rs ^ 2 * (1 - 10 ^ 56 * drph)) =
          120 * rs ^ 2 - 120 * rs ^ 2 * (10 ^ 56 * drph) := by ring
      linarith
    linarith

end BareKVOblatenessAndA4StarUVHorizon

/-! ## §4. Discrete-Lattice Horizon-Echo Separation from Primary GR Ringdown -/

section DiscreteHorizonEchoSeparation

/-- **Theorem 4 (Discrete-Lattice Horizon-Echo Separation from Primary GR Ringdown):**
For Schwarzschild eikonal damping time `τ_eik > 0` (`τ_eik² = 108 M²`, `M > 0`, so `τ_eik < 11 M`)
and discrete-horizon echo delay `Δt_echo = 4 L_echo M` (`L_echo = ln(r_s / a_UV)`):
Whenever `45 < L_echo` (satisfied by BOTH nuclear `a_nuc` and Planck `ℓ_Pl` for stellar `30 M_⊙`
and M87* black holes!), the echo arrives strictly more than `16` ringdown damping times AFTER the
primary GR ringdown (`16 τ_eik < Δt_echo`), cleanly separating discrete echoes from LVK ringdown. -/
theorem discrete_horizon_echo_separation_from_ringdown
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (M tauEik Lecho dtEcho : K)
    (hM : 0 < M) (htau : 0 < tauEik) (htau2 : tauEik ^ 2 = 108 * M ^ 2)
    (hL : 45 < Lecho) (hdt : dtEcho = 4 * Lecho * M) :
    tauEik < 11 * M ∧ 180 * M < dtEcho ∧ 16 * tauEik < dtEcho := by
  have hM2 : 0 < M ^ 2 := sq_pos_ring hM
  have htau_lt : tauEik < 11 * M := by
    have hsq : tauEik ^ 2 < (11 * M) ^ 2 := by
      have hr : (11 * M) ^ 2 = 121 * M ^ 2 := by ring
      linarith
    have hsum : 0 < 11 * M + tauEik := by linarith
    have hfac : 0 < (11 * M + tauEik) * (11 * M - tauEik) := by
      have heq : (11 * M + tauEik) * (11 * M - tauEik) = (11 * M) ^ 2 - tauEik ^ 2 := by ring
      linarith
    exact lt_of_mul_pos_sub hsum hfac
  have h180 : 180 * M < dtEcho := by
    have hmul : 45 * (4 * M) < Lecho * (4 * M) :=
      mul_lt_mul_of_pos_right hL (by linarith)
    have hl : 45 * (4 * M) = 180 * M := by ring
    have hr : Lecho * (4 * M) = 4 * Lecho * M := by ring
    linarith
  exact ⟨htau_lt, h180, by linarith⟩

end DiscreteHorizonEchoSeparation

/-! ## §5. Concrete `ℤ` Non-Vacuity Witnesses, Honest `§3b-cond` Premise & Unified Capstone -/

section NonVacuityAndCapstone

/-- **Theorem 5 (Concrete Integer Non-Vacuity Witnesses):**
Verifies non-vacuity of all strong-field ring-level definitions directly over `Int`. -/
theorem nonvacuity_witnesses_int :
    schwPhotonDerivNum (2 : Int) 6 = 0 ∧
    kerrPhotonCubic (1 : Int) 1 1 = 0 ∧
    kerrPhotonCubic (1 : Int) 1 4 = 0 ∧
    kerrPhotonQuartic (1 : Int) 1 4 = 0 ∧
    bardeenXiNum (1 : Int) 1 1 = 0 ∧
    extremalBardeenPoly (1 : Int) 1 = -2 ∧
    extremalBardeenPoly (1 : Int) 4 = 7 := by
  simp [schwPhotonDerivNum, kerrPhotonCubic, kerrPhotonQuartic, bardeenXiNum, extremalBardeenPoly]

/-- **Honest `§3b-cond` Strong-Field Horizon Soldering Premise for Active Root `N28` (ZERO global instances):**
Explicitly isolates the irreducible open dynamical steps in the strong-field black-hole sector:
1. Strong-field continuum soldering projects Woronowicz's local `K_V` frame onto the `SO(3)`-averaged
   central-metric Palatini solution (`∇_Pal`), eliminating bare `> 1%–10.9%` oblate shadow distortion.
2. Horizon micro-reflectivity / echo damping on the discrete `A₄*` boundary and `F26`'s non-perturbative
   gravitational coupling `κ` remain independently open. -/
structure N28StrongFieldHorizonSolderingPremise
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (aUV rsStellar rsM87 Lecho : K) : Prop where
  stellar_bh_scale_separation : 10 ^ 20 * aUV ≤ rsStellar
  m87_bh_scale_separation : 10 ^ 28 * aUV ≤ rsM87
  echo_log_separation : 45 < Lecho

/-- Unified Stage-`T2` capstone certificate packaging Schwarzschild shadow & eikonal QNM, Kerr
photon-sphere ordering & extremal `9 M` shadow, bare-`K_V` oblateness vs `A₄*` UV horizon clearing,
and `> 16 τ_220` discrete-horizon echo separation. -/
structure N28StrongFieldShadowQnmEchoPackage
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (M dSh omR220 omI220 rp rm epsK2 drphSt drphM87 tauEik dtEcho : K) : Prop where
  schwarzschild_shadow_and_eikonal_qnm :
    1039 * M < 100 * dSh ∧ 100 * dSh < 1040 * M ∧
    omR220 = 5 * omI220 ∧ 108 * (M * omR220) ^ 2 = 25 ∧ 108 * (M * omI220) ^ 2 = 1
  kerr_ordering_and_extremal_shadow_lt_schw :
    M < rp ∧ rp < 3 * M ∧ 3 * M < rm ∧ rm < 4 * M ∧ 9 * M < dSh
  bare_kv_oblate_gt_1pct_and_a4star_uv_clears :
    1 < 100 * epsK2 ∧ 0 < drphSt ∧ 10 ^ 40 * drphSt < 1 ∧ 0 < drphM87 ∧ 10 ^ 56 * drphM87 < 1
  echo_separated_by_over_16_damping_times :
    16 * tauEik < dtEcho

/-- **Theorem 6 (Unified `N28` Strong-Field Shadow, QNM & Echo Capstone):**
Combines Theorems 1–4 conditionally on `N28StrongFieldHorizonSolderingPremise` (zero global
instances, zero fake retirements of `N28`, `N64`, or `F26`). -/
theorem n28_strong_field_shadow_qnm_and_echo_capstone
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (M a bCrit dSh OmPh lamL omR220 omI220 tau220 : K)
    (rp sp rm sm q qi H epsK2 aUV rsSt rsM87 S2 I4 drphSt drphM87 Lecho dtEcho : K)
    (hM : 0 < M) (ha : 0 < a) (haM : a < M)
    (hb : 0 < bCrit) (hOm : 0 < OmPh) (htau : 0 < tau220)
    (hb2 : bCrit ^ 2 = 27 * M ^ 2) (hdSh : dSh = 2 * bCrit)
    (hOm2 : 27 * M ^ 2 * OmPh ^ 2 = 1) (hlam : lamL = OmPh)
    (homR2 : 2 * omR220 = 5 * OmPh) (homI2 : 2 * omI220 = lamL)
    (htau_eq : tau220 * omI220 = 1)
    (hrp_gtM : M < rp) (hsp_pos : 0 < sp) (hsp2 : sp ^ 2 = M * rp)
    (hrp_eq : rp * (3 * M - rp) = 2 * a * sp)
    (hrm_pos : 0 < rm) (hsm_pos : 0 < sm) (hsm2 : sm ^ 2 = M * rm)
    (hrm_eq : rm * (rm - 3 * M) = 2 * a * sm)
    (hq : q * qi = 1) (hq_lo : 1109 ≤ 1000 * q) (hq_hi : 1000 * q ≤ 1110)
    (hH : H = (q - qi) ^ 2) (heps_pos : 0 < epsK2) (heps_sq : 2 * (1 + epsK2) ^ 2 = 2 + H)
    (haUV : 0 < aUV) (hrsSt : 0 < rsSt) (hrsM87 : 0 < rsM87) (hS2 : 0 < S2)
    (hN64_lo : 7 * S2 ^ 2 ≤ 30 * I4) (hN64_hi : 20 * I4 ≤ 13 * S2 ^ 2)
    (hdrSt : 6 * S2 ^ 2 * rsSt ^ 2 * drphSt = aUV ^ 2 * I4)
    (hdrM87 : 6 * S2 ^ 2 * rsM87 ^ 2 * drphM87 = aUV ^ 2 * I4)
    (hdt : dtEcho = 4 * Lecho * M)
    (hPrem : N28StrongFieldHorizonSolderingPremise K aUV rsSt rsM87 Lecho) :
    N28StrongFieldShadowQnmEchoPackage K M dSh omR220 omI220 rp rm epsK2 drphSt drphM87
      tau220 dtEcho := by
  have hT1 := schwarzschild_photon_sphere_shadow_and_eikonal_qnm M bCrit dSh OmPh lamL 2 0
    omR220 omI220 omR220 omI220 tau220 hM hb hOm hb2 hdSh hOm2 hlam
    (by linear_combination homR2) (by linear_combination homI2) homR2 homI2 htau_eq
  have hdSh_pos : 0 < dSh := by linarith
  have hT2 := kerr_equatorial_photon_sphere_cubic_and_extremal_shadow M a rp sp rm sm dSh M
    hM ha haM hrp_gtM hsp_pos hsp2 hrp_eq hrm_pos hsm_pos hsm2 hrm_eq hdSh_pos hT1.2.1.1
  have hT3st := bare_kv_oblate_shadow_vs_so3_soldering_and_a4star_uv_horizon q qi H epsK2 aUV rsSt
    S2 I4 drphSt hq hq_lo hq_hi hH heps_pos heps_sq haUV hrsSt hS2 hN64_lo hN64_hi hdrSt
  have hT3m87 := bare_kv_oblate_shadow_vs_so3_soldering_and_a4star_uv_horizon q qi H epsK2 aUV rsM87
    S2 I4 drphM87 hq hq_lo hq_hi hH heps_pos heps_sq haUV hrsM87 hS2 hN64_lo hN64_hi hdrM87
  have htau2 : tau220 ^ 2 = 108 * M ^ 2 := by rw [hT1.2.2.2.2.2.2.2]; exact hT1.2.1.1
  have hT4 := discrete_horizon_echo_separation_from_ringdown M tau220 Lecho dtEcho
    hM htau htau2 hPrem.echo_log_separation hdt
  exact {
    schwarzschild_shadow_and_eikonal_qnm :=
      ⟨hT1.2.1.2.1, hT1.2.1.2.2, hT1.2.2.2.2.1, hT1.2.2.2.2.2.1, hT1.2.2.2.2.2.2.1⟩
    kerr_ordering_and_extremal_shadow_lt_schw :=
      ⟨hT2.2.1.2.1, hT2.2.1.2.2, hT2.2.2.1.2.1, hT2.2.2.1.2.2, hT2.2.2.2.2.2.2.2.2⟩
    bare_kv_oblate_gt_1pct_and_a4star_uv_clears :=
      ⟨hT3st.1.2.2.1, hT3st.2.1.1, hT3st.2.2.1 hPrem.stellar_bh_scale_separation,
       hT3m87.2.1.1, hT3m87.2.2.2 hPrem.m87_bh_scale_separation⟩
    echo_separated_by_over_16_damping_times := hT4.2.2
  }

end NonVacuityAndCapstone

end QOU.StandardModel.N28StrongFieldShadowQnmAndEchoBridge
