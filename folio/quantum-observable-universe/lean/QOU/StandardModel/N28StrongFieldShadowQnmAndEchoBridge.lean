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
3. **§3. Bare-`K_V` oblateness and the `A₄*` photon-sphere shift
   (`bare_kv_oblate_shadow_and_a4star_uv_shift`), for every `q > 1`:** the unscreened oblateness is
   positive, any threshold on it is a polynomial condition on `H = (q - q⁻¹)²`, and the `A₄*` shift
   is bounded by the square of the scale separation.
4. **§4. Echo delay (`horizon_echo_delay_exceeds_damping_times_iff`):** the echo comes more than `N`
   damping times after the ringdown exactly when `27 N² < 4 L²`.
5. **§5. Integer checks of the cleared polynomials.**

Scope: that the `SO(3)`-averaged frame removes the oblateness is not proved here, nor is any horizon
reflectivity or the coupling `κ`. No named choice is retired.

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

/-- **Theorem 3 (Bare-`K_V` oblateness and the `A₄*` photon-sphere shift, for every `q > 1`):**
Over any strictly ordered commutative ring `K`:
1. with `q * qi = 1`, `1 < q`, `H = (q - qi)²` and `ε ≥ 0` defined by `2 (1 + ε)² = 2 + H`, the
   unscreened oblateness is strictly positive, and for every `t ≥ 0`
   `t < ε ↔ 2 (1 + t)² < 2 + H`: any resolution threshold is a polynomial condition on `H`;
2. with the `N64` bounds `7 S₂² ≤ 30 I₄`, `20 I₄ ≤ 13 S₂²` and `6 S₂² r_s² δ = a_UV² I₄`:
   `7 a_UV² ≤ 180 r_s² δ` and `120 r_s² δ ≤ 13 a_UV²`;
3. hence, for every `N > 0`, `N a_UV ≤ r_s` gives `120 N² δ ≤ 13`: the shift falls with the
   square of the scale separation. -/
theorem bare_kv_oblate_shadow_and_a4star_uv_shift
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q qi H epsK2 aUV rs S2 I4 drph : K)
    (hq : q * qi = 1) (hq1 : 1 < q)
    (hH : H = (q - qi) ^ 2)
    (heps : 0 ≤ epsK2) (heps_sq : 2 * (1 + epsK2) ^ 2 = 2 + H)
    (haUV : 0 < aUV) (hrs : 0 < rs) (hS2 : 0 < S2)
    (hN64_lo : 7 * S2 ^ 2 ≤ 30 * I4) (hN64_hi : 20 * I4 ≤ 13 * S2 ^ 2)
    (hdrph : 6 * S2 ^ 2 * rs ^ 2 * drph = aUV ^ 2 * I4) :
    (0 < H ∧ 0 < epsK2 ∧ ∀ t : K, 0 ≤ t → (t < epsK2 ↔ 2 * (1 + t) ^ 2 < 2 + H)) ∧
    (0 < drph ∧ 7 * aUV ^ 2 ≤ 180 * rs ^ 2 * drph ∧ 120 * rs ^ 2 * drph ≤ 13 * aUV ^ 2) ∧
    (∀ N : K, 0 < N → N * aUV ≤ rs → 120 * (N ^ 2 * drph) ≤ 13) := by
  have hq_pos : 0 < q := by linarith
  have hqi_pos : 0 < qi := by
    apply pos_of_mul_pos_left hq_pos; rw [hq]; exact zero_lt_one
  have hqi_lt : qi < q := by
    have h1 : 0 < qi * (q - 1) := mul_pos hqi_pos (by linarith)
    have h2 : qi * (q - 1) = 1 - qi := by linear_combination hq
    linarith
  have hH_pos : 0 < H := by rw [hH]; exact sq_pos_ring (by linarith)
  have hiff : ∀ t : K, 0 ≤ t → (t < epsK2 ↔ 2 * (1 + t) ^ 2 < 2 + H) := by
    intro t ht
    have hsum : 0 < 2 * (2 + t + epsK2) := by linarith
    have hfac : 2 * (2 + t + epsK2) * (epsK2 - t) = 2 + H - 2 * (1 + t) ^ 2 := by
      linear_combination heps_sq
    constructor
    · intro h
      have := mul_pos hsum (sub_pos.mpr h)
      linarith
    · intro h
      exact lt_of_mul_pos_sub hsum (by linarith)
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
  refine ⟨⟨hH_pos, (hiff 0 le_rfl).2 (by linarith), hiff⟩, ⟨hdrph_pos, hlo, hhi⟩, ?_⟩
  intro N hN hsep
  have hNa : 0 ≤ N * aUV := le_of_lt (mul_pos hN haUV)
  have hsq : N ^ 2 * aUV ^ 2 ≤ rs ^ 2 := by
    have hmul := mul_le_mul hsep hsep hNa (le_of_lt hrs)
    have hl : N * aUV * (N * aUV) = N ^ 2 * aUV ^ 2 := by ring
    have hr' : rs * rs = rs ^ 2 := by ring
    linarith
  have hmul := mul_le_mul_of_nonneg_left hhi (le_of_lt (sq_pos_ring hN))
  have hsub : 0 ≤ 13 - 120 * (N ^ 2 * drph) := by
    apply nonneg_of_mul_pos_nonneg hrs2
    have heq : rs ^ 2 * (13 - 120 * (N ^ 2 * drph)) =
        13 * rs ^ 2 - N ^ 2 * (120 * rs ^ 2 * drph) := by ring
    have h2 : N ^ 2 * (13 * aUV ^ 2) = 13 * (N ^ 2 * aUV ^ 2) := by ring
    linarith
  linarith

end BareKVOblatenessAndA4StarUVHorizon

/-! ## §4. Discrete-Lattice Horizon-Echo Separation from Primary GR Ringdown -/

section DiscreteHorizonEchoSeparation

/-- **Theorem 4 (Echo delay against ringdown damping time, exact):**
Let `τ > 0` with `τ² = 108 M²`, `M > 0`, `L > 0`, and let the echo delay be `Δt = 4 L M`. For every
`N > 0` the echo arrives more than `N` damping times after the ringdown exactly when
`27 N² < 4 L²`. -/
theorem horizon_echo_delay_exceeds_damping_times_iff
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (M tauEik Lecho dtEcho N : K)
    (hM : 0 < M) (htau : 0 < tauEik) (htau2 : tauEik ^ 2 = 108 * M ^ 2)
    (hL : 0 < Lecho) (hdt : dtEcho = 4 * Lecho * M) (hN : 0 < N) :
    N * tauEik < dtEcho ↔ 27 * N ^ 2 < 4 * Lecho ^ 2 := by
  have hM2 : 0 < 4 * M ^ 2 := by linarith [sq_pos_ring hM]
  have hNt : 0 < N * tauEik := mul_pos hN htau
  have hd : 0 < dtEcho := by rw [hdt]; exact mul_pos (by linarith) hM
  have hkey : (dtEcho + N * tauEik) * (dtEcho - N * tauEik) =
      4 * M ^ 2 * (4 * Lecho ^ 2 - 27 * N ^ 2) := by
    rw [hdt]; linear_combination -N ^ 2 * htau2
  constructor
  · intro h
    apply lt_of_mul_pos_sub hM2
    rw [← hkey]; exact mul_pos (by linarith) (by linarith)
  · intro h
    apply lt_of_mul_pos_sub (show 0 < dtEcho + N * tauEik by linarith)
    rw [hkey]; exact mul_pos hM2 (by linarith)

end DiscreteHorizonEchoSeparation

/-! ## §5. Integer Checks -/

section IntegerChecks

/-- **Theorem 5 (Integer checks of the cleared polynomials):** sample values at the photon-sphere
radii, over `Int`. -/
theorem photon_sphere_polynomials_int_checks :
    schwPhotonDerivNum (2 : Int) 6 = 0 ∧
    kerrPhotonCubic (1 : Int) 1 1 = 0 ∧
    kerrPhotonCubic (1 : Int) 1 4 = 0 ∧
    kerrPhotonQuartic (1 : Int) 1 4 = 0 ∧
    bardeenXiNum (1 : Int) 1 1 = 0 ∧
    extremalBardeenPoly (1 : Int) 1 = -2 ∧
    extremalBardeenPoly (1 : Int) 4 = 7 := by
  simp [schwPhotonDerivNum, kerrPhotonCubic, kerrPhotonQuartic, bardeenXiNum, extremalBardeenPoly]

end IntegerChecks

end QOU.StandardModel.N28StrongFieldShadowQnmAndEchoBridge
