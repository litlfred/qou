import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Cosmological Structure Formation: Jeans-Mass Collapse, Virial Contraction & Spherical Top-Hat Bridge

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebraic bridge
for Wave-37 zero-fit cosmological structure formation:
1. Exact virial contraction `U_vir = 2 U_ta`, `2 R_vir = R_ta`, and density-octet boost
   `ρ_vir = 8 ρ_ta`,
2. Exact spherical top-hat turnaround contrast `16 Δ_ta = 9 π²`, virial overdensity
   `Δ_vir = 32 Δ_ta = 18 π²`, and rational bracket `162 < Δ_vir < 200` from `3 < π < 10/3`,
3. Exact linear critical overdensity cleared cube `500 δ_c³ = 243 π²`, exact `π`-free
   top-hat lock `1000 δ_c³ = 27 Δ_vir`, and algebraic bracket `8/5 < δ_c < 7/4`,
4. Exact Jeans length proportionality `λ_pre c_post = λ_post c_pre` and cubic sound-speed
   mass-collapse law `M_pre c_post³ = M_post c_pre³`,
5. Pre-recombination baryon–photon sound-speed relativistic bound `3 c_s² < c²` and
   baryon-loading monotonicity,
6. Bryan–Norman flat `ΛCDM` virial overdensity EdS limit (`Ω_m = 1 → Δ_c = 18 π²`),
   strict suppression `Δ_c < 18 π²` for `Ω_m < 1`, and universal positivity `0 < Δ_c`.

All physical equations are stated in cleared polynomial form over an arbitrary strictly
ordered commutative ring `R`, with zero `sorry`, zero custom axioms, zero `Field`,
zero `Matrix`, zero `Classical`, and zero `deriv`.
-/

namespace QOU.StandardModel.JeansCollapseVirialAndSphericalTophatBridge

section VirialAndSphericalTopHat

/-- **Virial Contraction Theorem (`R_vir = R_ta / 2` and `ρ_vir = 8 ρ_ta`).**

From energy conservation `U_ta = K_vir + U_vir`, virial equilibrium `2 K_vir + U_vir = 0`,
inverse-radius gravitational energy `R_ta U_ta = -C_G`, `R_vir U_vir = -C_G` (`C_G > 0`),
and uniform-sphere densities `ρ_ta R_ta³ = M_c`, `ρ_vir R_vir³ = M_c` (`M_c > 0`), proves:
1. `U_vir = 2 * U_ta` and `K_vir = -U_ta`,
2. Exact half-radius contraction `2 * R_vir = R_ta` (`0 < R_vir < R_ta`),
3. Exact density-octet boost `ρ_vir = 8 * ρ_ta`. -/
theorem virial_contraction_half_radius_and_density_octet_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (C_G M_c R_ta R_vir U_ta U_vir K_vir ρ_ta ρ_vir : R)
    (hCG : 0 < C_G) (hRta : 0 < R_ta) (hRvir : 0 < R_vir)
    (hE : U_ta = K_vir + U_vir)
    (hvir : 2 * K_vir + U_vir = 0)
    (hUta : R_ta * U_ta = -C_G)
    (hUvir : R_vir * U_vir = -C_G)
    (hρta : ρ_ta * R_ta ^ 3 = M_c)
    (hρvir : ρ_vir * R_vir ^ 3 = M_c) :
    U_vir = 2 * U_ta ∧
    K_vir = -U_ta ∧
    2 * R_vir = R_ta ∧
    R_vir < R_ta ∧
    ρ_vir = 8 * ρ_ta := by
  have hU2 : U_vir = 2 * U_ta := by linarith
  have hK : K_vir = -U_ta := by linarith
  have hUta_neg : U_ta < 0 := by
    by_contra hge
    push_neg at hge
    have hp : 0 ≤ R_ta * U_ta := mul_nonneg (le_of_lt hRta) hge
    linarith
  have hR_half : 2 * R_vir = R_ta := by
    have hmul : (-U_ta) * (2 * R_vir) = (-U_ta) * R_ta := by
      calc (-U_ta) * (2 * R_vir) = -(R_vir * (2 * U_ta)) := by ring
        _ = -(R_vir * U_vir) := by rw [← hU2]
        _ = C_G := by rw [hUvir]; ring
        _ = -(R_ta * U_ta) := by rw [hUta]; ring
        _ = (-U_ta) * R_ta := by ring
    exact mul_left_cancel₀ (ne_of_gt (by linarith)) hmul
  have hR_lt : R_vir < R_ta := by linarith
  have hρ8 : ρ_vir = 8 * ρ_ta := by
    have hRvir3 : 0 < R_vir ^ 3 := pow_pos hRvir 3
    have hmul : R_vir ^ 3 * ρ_vir = R_vir ^ 3 * (8 * ρ_ta) := by
      calc R_vir ^ 3 * ρ_vir = ρ_vir * R_vir ^ 3 := by ring
        _ = M_c := hρvir
        _ = ρ_ta * R_ta ^ 3 := hρta.symm
        _ = ρ_ta * (2 * R_vir) ^ 3 := by rw [← hR_half]
        _ = R_vir ^ 3 * (8 * ρ_ta) := by ring
    exact mul_left_cancel₀ (ne_of_gt hRvir3) hmul
  exact ⟨hU2, hK, hR_half, hR_lt, hρ8⟩

/-- **Spherical Top-Hat Turnaround (`9π²/16`) and Virial Overdensity (`18π²`) Theorem.**

Combining EdS background dilution `a_coll³ = 4 a_ta³` (`ρ_bg_ta a_ta³ = ρ_bg_coll a_coll³`),
virial octet compression `ρ_vir = 8 ρ_ta`, turnaround contrast `16 Δ_ta = 9 pi²`,
`ρ_ta = Δ_ta ρ_bg_ta`, and `ρ_vir = Δ_vir ρ_bg_coll` (`ρ_bg_coll > 0`, `a_ta > 0`), proves:
1. `Δ_vir = 32 * Δ_ta`,
2. Exact EdS spherical top-hat constant `Δ_vir = 18 * pi²`,
3. Rational bracket `162 < Δ_vir < 200` from `3 < pi ∧ 3 * pi < 10`. -/
theorem spherical_tophat_turnaround_and_virial_overdensity_18pi2_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi a_ta a_coll ρ_bg_ta ρ_bg_coll ρ_ta ρ_vir Δ_ta Δ_vir : R)
    (hpi_lo : 3 < pi) (hpi_hi : 3 * pi < 10)
    (hata : 0 < a_ta) (hρbg : 0 < ρ_bg_coll)
    (ha3 : a_coll ^ 3 = 4 * a_ta ^ 3)
    (hdil : ρ_bg_ta * a_ta ^ 3 = ρ_bg_coll * a_coll ^ 3)
    (hρ8 : ρ_vir = 8 * ρ_ta)
    (hρta : ρ_ta = Δ_ta * ρ_bg_ta)
    (hρvir : ρ_vir = Δ_vir * ρ_bg_coll)
    (hΔta : 16 * Δ_ta = 9 * pi ^ 2) :
    Δ_vir = 32 * Δ_ta ∧
    Δ_vir = 18 * pi ^ 2 ∧
    162 < Δ_vir ∧ Δ_vir < 200 := by
  have hρ_bg_ratio : ρ_bg_ta = 4 * ρ_bg_coll := by
    have ha3_pos : 0 < a_ta ^ 3 := pow_pos hata 3
    have hmul : a_ta ^ 3 * ρ_bg_ta = a_ta ^ 3 * (4 * ρ_bg_coll) := by
      calc a_ta ^ 3 * ρ_bg_ta = ρ_bg_ta * a_ta ^ 3 := by ring
        _ = ρ_bg_coll * a_coll ^ 3 := hdil
        _ = ρ_bg_coll * (4 * a_ta ^ 3) := by rw [ha3]
        _ = a_ta ^ 3 * (4 * ρ_bg_coll) := by ring
    exact mul_left_cancel₀ (ne_of_gt ha3_pos) hmul
  have h32 : Δ_vir = 32 * Δ_ta := by
    have hmul : ρ_bg_coll * Δ_vir = ρ_bg_coll * (32 * Δ_ta) := by
      calc ρ_bg_coll * Δ_vir = Δ_vir * ρ_bg_coll := by ring
        _ = ρ_vir := hρvir.symm
        _ = 8 * ρ_ta := hρ8
        _ = 8 * (Δ_ta * ρ_bg_ta) := by rw [hρta]
        _ = 8 * (Δ_ta * (4 * ρ_bg_coll)) := by rw [hρ_bg_ratio]
        _ = ρ_bg_coll * (32 * Δ_ta) := by ring
    exact mul_left_cancel₀ (ne_of_gt hρbg) hmul
  have h18 : Δ_vir = 18 * pi ^ 2 := by
    calc Δ_vir = 32 * Δ_ta := h32
      _ = 2 * (16 * Δ_ta) := by ring
      _ = 2 * (9 * pi ^ 2) := by rw [hΔta]
      _ = 18 * pi ^ 2 := by ring
  have hpi_pos : 0 < pi := by linarith
  have hpi2_gt9 : 9 < pi ^ 2 := by
    have hd : pi ^ 2 - 9 = (pi - 3) * (pi + 3) := by ring
    have hp : 0 < (pi - 3) * (pi + 3) := mul_pos (by linarith) (by linarith)
    linarith
  have h9pi2_lt100 : 9 * pi ^ 2 < 100 := by
    have hd : 100 - 9 * pi ^ 2 = (10 - 3 * pi) * (10 + 3 * pi) := by ring
    have hp : 0 < (10 - 3 * pi) * (10 + 3 * pi) := mul_pos (by linarith) (by linarith)
    linarith
  have h162 : 162 < Δ_vir := by linarith
  have h200 : Δ_vir < 200 := by linarith
  exact ⟨h32, h18, h162, h200⟩

/-- **Linear Critical Overdensity Cleared Cube (`500 δ_c³ = 243 π²`) and `π`-Free Lock.**

From the cleared linear spherical top-hat collapse threshold `500 * δ_c³ = 243 * pi²`
(`δ_c > 0`), `Δ_vir = 18 * pi²`, and coarse Archimedes bracket `3 < pi ∧ 10 * pi < 33`,
proves:
1. Exact `π`-free top-hat lock `1000 * δ_c³ = 27 * Δ_vir`,
2. Purely algebraic rational bracket `8 < 5 * δ_c ∧ 4 * δ_c < 7` (`8/5 < δ_c < 7/4`). -/
theorem spherical_tophat_linear_critical_overdensity_cube_bracket_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi δ_c Δ_vir : R)
    (hpi_lo : 3 < pi) (hpi_hi : 10 * pi < 33) (hδ : 0 < δ_c)
    (hcube : 500 * δ_c ^ 3 = 243 * pi ^ 2)
    (hΔ : Δ_vir = 18 * pi ^ 2) :
    1000 * δ_c ^ 3 = 27 * Δ_vir ∧
    8 < 5 * δ_c ∧ 4 * δ_c < 7 := by
  have hlock : 1000 * δ_c ^ 3 = 27 * Δ_vir := by
    calc 1000 * δ_c ^ 3 = 2 * (500 * δ_c ^ 3) := by ring
      _ = 2 * (243 * pi ^ 2) := by rw [hcube]
      _ = 27 * (18 * pi ^ 2) := by ring
      _ = 27 * Δ_vir := by rw [← hΔ]
  have hpi2_gt9 : 9 < pi ^ 2 := by
    have hd : pi ^ 2 - 9 = (pi - 3) * (pi + 3) := by ring
    have hp : 0 < (pi - 3) * (pi + 3) := mul_pos (by linarith) (by linarith)
    linarith
  have h100pi2_lt : 100 * pi ^ 2 < 1089 := by
    have hd : 1089 - 100 * pi ^ 2 = (33 - 10 * pi) * (33 + 10 * pi) := by ring
    have hp : 0 < (33 - 10 * pi) * (33 + 10 * pi) := mul_pos (by linarith) (by linarith)
    linarith
  have hlo : 8 < 5 * δ_c := by
    have hcube_gt : 512 < (5 * δ_c) ^ 3 := by
      have h4 : 4 * (5 * δ_c) ^ 3 = 500 * δ_c ^ 3 := by ring
      linarith
    by_contra hle
    push_neg at hle
    have hpow : (5 * δ_c) ^ 3 ≤ 8 ^ 3 := pow_le_pow_left₀ (by linarith) hle 3
    linarith
  have hhi : 4 * δ_c < 7 := by
    have hcube_lt : (4 * δ_c) ^ 3 < 343 := by
      have hscale : 12500 * (4 * δ_c) ^ 3 = 1600 * (500 * δ_c ^ 3) := by ring
      have hsub : 12500 * (4 * δ_c) ^ 3 = 3888 * (100 * pi ^ 2) := by
        calc 12500 * (4 * δ_c) ^ 3 = 1600 * (500 * δ_c ^ 3) := hscale
          _ = 1600 * (243 * pi ^ 2) := by rw [hcube]
          _ = 3888 * (100 * pi ^ 2) := by ring
      linarith
    by_contra hge
    push_neg at hge
    have hpow : 7 ^ 3 ≤ (4 * δ_c) ^ 3 := pow_le_pow_left₀ (by norm_num) hge 3
    linarith
  exact ⟨hlock, hlo, hhi⟩

end VirialAndSphericalTopHat

section JeansCollapseAndBryanNorman

/-- **Jeans Length Proportionality and Cubic Sound-Speed Mass-Collapse Law.**

From `lam² * G * ρ = pi * c_s²` and `6 * M_J = pi * ρ * lam³` across pre-recombination
and post-recombination sound speeds (`0 < c_post < c_pre`) at the same density `ρ > 0`,
proves:
1. Exact Jeans length ratio `lam_pre * c_post = lam_post * c_pre` (`0 < lam_post < lam_pre`),
2. Exact cubic mass-collapse law `M_pre * c_post³ = M_post * c_pre³`,
3. Strict collapse `0 < M_post < M_pre`. -/
theorem jeans_length_and_cubic_sound_speed_mass_collapse_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi G ρ c_pre c_post lam_pre lam_post M_pre M_post : R)
    (hpi : 0 < pi) (hG : 0 < G) (hρ : 0 < ρ)
    (hcpost : 0 < c_post) (hc_drop : c_post < c_pre)
    (hlam_pre : 0 < lam_pre) (hlam_post : 0 < lam_post)
    (hJpre : lam_pre ^ 2 * G * ρ = pi * c_pre ^ 2)
    (hJpost : lam_post ^ 2 * G * ρ = pi * c_post ^ 2)
    (hMpre : 6 * M_pre = pi * ρ * lam_pre ^ 3)
    (hMpost : 6 * M_post = pi * ρ * lam_post ^ 3) :
    lam_pre * c_post = lam_post * c_pre ∧
    lam_post < lam_pre ∧
    M_pre * c_post ^ 3 = M_post * c_pre ^ 3 ∧
    0 < M_post ∧ M_post < M_pre := by
  have hcpre : 0 < c_pre := lt_trans hcpost hc_drop
  have hlam_ratio : lam_pre * c_post = lam_post * c_pre := by
    have hsq : (lam_pre * c_post) ^ 2 = (lam_post * c_pre) ^ 2 := by
      have hfac : 0 < pi * G * ρ := mul_pos (mul_pos hpi hG) hρ
      have hmul : (pi * G * ρ) * (lam_pre * c_post) ^ 2 = (pi * G * ρ) * (lam_post * c_pre) ^ 2 := by
        calc (pi * G * ρ) * (lam_pre * c_post) ^ 2
            = (lam_pre ^ 2 * G * ρ) * (pi * c_post ^ 2) := by ring
          _ = (pi * c_pre ^ 2) * (lam_post ^ 2 * G * ρ) := by rw [hJpre, ← hJpost]
          _ = (pi * G * ρ) * (lam_post * c_pre) ^ 2 := by ring
      exact mul_left_cancel₀ (ne_of_gt hfac) hmul
    have hfac0 : (lam_pre * c_post - lam_post * c_pre) * (lam_pre * c_post + lam_post * c_pre) = 0 := by
      calc (lam_pre * c_post - lam_post * c_pre) * (lam_pre * c_post + lam_post * c_pre)
          = (lam_pre * c_post) ^ 2 - (lam_post * c_pre) ^ 2 := by ring
        _ = 0 := by linarith
    have hsum_pos : 0 < lam_pre * c_post + lam_post * c_pre :=
      add_pos (mul_pos hlam_pre hcpost) (mul_pos hlam_post hcpre)
    rcases mul_eq_zero.mp hfac0 with hsub | hadd
    · linarith
    · linarith
  have hlam_lt : lam_post < lam_pre := by
    have hmul : lam_post * c_post < lam_pre * c_post := by
      calc lam_post * c_post < lam_post * c_pre := mul_lt_mul_of_pos_left hc_drop hlam_post
        _ = lam_pre * c_post := hlam_ratio.symm
    by_contra hge
    push_neg at hge
    have hc : lam_pre * c_post ≤ lam_post * c_post := mul_le_mul_of_nonneg_right hge (le_of_lt hcpost)
    linarith
  have hcubic : M_pre * c_post ^ 3 = M_post * c_pre ^ 3 := by
    have h6 : 6 * (M_pre * c_post ^ 3) = 6 * (M_post * c_pre ^ 3) := by
      calc 6 * (M_pre * c_post ^ 3) = (6 * M_pre) * c_post ^ 3 := by ring
        _ = (pi * ρ * lam_pre ^ 3) * c_post ^ 3 := by rw [hMpre]
        _ = pi * ρ * (lam_pre * c_post) ^ 3 := by ring
        _ = pi * ρ * (lam_post * c_pre) ^ 3 := by rw [hlam_ratio]
        _ = (pi * ρ * lam_post ^ 3) * c_pre ^ 3 := by ring
        _ = (6 * M_post) * c_pre ^ 3 := by rw [← hMpost]
        _ = 6 * (M_post * c_pre ^ 3) := by ring
    linarith
  have hMpost_pos : 0 < M_post := by
    have hrhs : 0 < pi * ρ * lam_post ^ 3 := mul_pos (mul_pos hpi hρ) (pow_pos hlam_post 3)
    linarith
  have hM_lt : M_post < M_pre := by
    have hc3_lt : c_post ^ 3 < c_pre ^ 3 := by
      have hsq : c_post ^ 2 < c_pre ^ 2 := by
        have hd : c_pre ^ 2 - c_post ^ 2 = (c_pre - c_post) * (c_pre + c_post) := by ring
        have hp : 0 < (c_pre - c_post) * (c_pre + c_post) := mul_pos (by linarith) (by linarith)
        linarith
      calc c_post ^ 3 = c_post ^ 2 * c_post := by ring
        _ < c_pre ^ 2 * c_post := mul_lt_mul_of_pos_right hsq hcpost
        _ < c_pre ^ 2 * c_pre := mul_lt_mul_of_pos_left hc_drop (pow_pos hcpre 2)
        _ = c_pre ^ 3 := by ring
    have hmul : M_post * c_post ^ 3 < M_pre * c_post ^ 3 := by
      calc M_post * c_post ^ 3 < M_post * c_pre ^ 3 := mul_lt_mul_of_pos_left hc3_lt hMpost_pos
        _ = M_pre * c_post ^ 3 := hcubic.symm
    by_contra hge
    push_neg at hge
    have hc : M_pre * c_post ^ 3 ≤ M_post * c_post ^ 3 :=
      mul_le_mul_of_nonneg_right hge (le_of_lt (pow_pos hcpost 3))
    linarith
  exact ⟨hlam_ratio, hlam_lt, hcubic, hMpost_pos, hM_lt⟩

/-- **Pre-Recombination Baryon–Photon Sound-Speed Relativistic Bound and Loading Monotonicity.**

From `3 * (1 + R_b) * c_s² = c²` (`R_b > 0`, `c > 0`, `c_s > 0`), proves `3 * c_s² < c²`
and strict baryon-loading suppression `R1 < R2 → c_s2 < c_s1`. -/
theorem baryon_photon_pre_recombination_sound_speed_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c R1 R2 cs1 cs2 : R)
    (hc : 0 < c) (hR1 : 0 < R1) (hR12 : R1 < R2) (hcs1 : 0 < cs1) (hcs2 : 0 < cs2)
    (hs1 : 3 * (1 + R1) * cs1 ^ 2 = c ^ 2)
    (hs2 : 3 * (1 + R2) * cs2 ^ 2 = c ^ 2) :
    3 * cs1 ^ 2 < c ^ 2 ∧ cs2 < cs1 := by
  have hlt : 3 * cs1 ^ 2 < c ^ 2 := by
    have hp : 0 < 3 * R1 * cs1 ^ 2 := mul_pos (mul_pos (by norm_num) hR1) (pow_pos hcs1 2)
    linarith
  have hmono : cs2 < cs1 := by
    have hcs2_sq : 0 < cs2 ^ 2 := pow_pos hcs2 2
    have hmul : 3 * (1 + R1) * cs2 ^ 2 < 3 * (1 + R1) * cs1 ^ 2 := by
      calc 3 * (1 + R1) * cs2 ^ 2 < 3 * (1 + R2) * cs2 ^ 2 :=
            mul_lt_mul_of_pos_right (by linarith) hcs2_sq
        _ = c ^ 2 := hs2
        _ = 3 * (1 + R1) * cs1 ^ 2 := hs1.symm
    have hsq_lt : cs2 ^ 2 < cs1 ^ 2 := by
      have hfac : 0 < 3 * (1 + R1) := by linarith
      by_contra hge
      push_neg at hge
      have hcontra : 3 * (1 + R1) * cs1 ^ 2 ≤ 3 * (1 + R1) * cs2 ^ 2 :=
        mul_le_mul_of_nonneg_left hge (le_of_lt hfac)
      linarith
    by_contra hge
    push_neg at hge
    have hd : cs2 ^ 2 - cs1 ^ 2 = (cs2 - cs1) * (cs2 + cs1) := by ring
    have hp : 0 ≤ (cs2 - cs1) * (cs2 + cs1) := mul_nonneg (by linarith) (by linarith)
    linarith
  have _ : 0 < c := hc
  exact ⟨hlt, hmono⟩

/-- **Bryan–Norman Flat `ΛCDM` Virial Overdensity Theorem.**

For `Δ_c = 18 * pi² + 82 * x - 39 * x²` with `x = Ω_m - 1`, `-1 ≤ x ≤ 0`, `3 < pi`,
and mean-matter contrast `Ω_m * Δ_m = Δ_c`, proves:
1. Exact EdS limit `x = 0 → Δ_c = 18 * pi² ∧ Δ_m = 18 * pi²`,
2. Strict suppression below EdS `x < 0 → Δ_c < 18 * pi²`,
3. Universal positivity `0 < Δ_c` across the entire flat `ΛCDM` domain `-1 ≤ x ≤ 0`. -/
theorem bryan_norman_lcdm_virial_overdensity_identity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi Ω_m x Δ_c Δ_m : R)
    (hpi : 3 < pi) (hx_eq : x = Ω_m - 1)
    (hx_lo : -1 ≤ x) (hx_hi : x ≤ 0)
    (hΔc : Δ_c = 18 * pi ^ 2 + 82 * x - 39 * x ^ 2)
    (hΔm : Ω_m * Δ_m = Δ_c) :
    (x = 0 → Δ_c = 18 * pi ^ 2 ∧ Δ_m = 18 * pi ^ 2) ∧
    (x < 0 → Δ_c < 18 * pi ^ 2) ∧
    0 < Δ_c := by
  have hEdS : x = 0 → Δ_c = 18 * pi ^ 2 ∧ Δ_m = 18 * pi ^ 2 := by
    intro h0
    have hΩ1 : Ω_m = 1 := by linarith
    have hc : Δ_c = 18 * pi ^ 2 := by rw [hΔc, h0]; ring
    have hm : Δ_m = 18 * pi ^ 2 := by rw [hΩ1] at hΔm; linarith
    exact ⟨hc, hm⟩
  have hsup : x < 0 → Δ_c < 18 * pi ^ 2 := by
    intro hneg
    have hfac : 82 * x - 39 * x ^ 2 = x * (82 - 39 * x) := by ring
    have hp : x * (82 - 39 * x) < 0 := mul_neg_of_neg_of_pos hneg (by linarith)
    linarith
  have hpos : 0 < Δ_c := by
    have hpi2 : 9 < pi ^ 2 := by
      have hd : pi ^ 2 - 9 = (pi - 3) * (pi + 3) := by ring
      have hp : 0 < (pi - 3) * (pi + 3) := mul_pos (by linarith) (by linarith)
      linarith
    have hx2_le1 : x ^ 2 ≤ 1 := by
      have hd : 1 - x ^ 2 = (1 - x) * (1 + x) := by ring
      have hp : 0 ≤ (1 - x) * (1 + x) := mul_nonneg (by linarith) (by linarith)
      linarith
    linarith
  exact ⟨hEdS, hsup, hpos⟩

end JeansCollapseAndBryanNorman

end QOU.StandardModel.JeansCollapseVirialAndSphericalTophatBridge
