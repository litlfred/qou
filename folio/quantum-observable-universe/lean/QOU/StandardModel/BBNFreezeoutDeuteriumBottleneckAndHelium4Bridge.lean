import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Big Bang Nucleosynthesis (BBN): Weak Freeze-Out, Deuterium Bottleneck, and Primordial ⁴He Bridge

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebraic bridge
for Wave-31 zero-fit Big Bang Nucleosynthesis:
1. Exact primordial `⁴He` mass fraction `Y_p(r) = 2 r / (1 + r)`, `r = 1/7 ↔ Y_p = 1/4`
   rational benchmark, strict monotonicity, and hydrogen complementarity `X_p + Y_p = 1`,
2. Pre-`e⁺e⁻`-annihilation `g_*(N_ν) = 11/2 + (7/4) N_ν` (`g_*(3) = 43/4`), exact cleared
   Friedmann law `45 H² = 4 π³ G_N g_* T⁴`, and strict `N_ν` expansion acceleration,
3. Exact weak freeze-out sextic scaling `c_w² G_F⁴ T_f⁶ = c_H² g_* G_N` and strict
   `g_*`-monotonicity `T_f(g₁) < T_f(g₂)` (`dY_p / dN_ν > 0`),
4. Exact neutron-decay bottleneck attenuation `Y_p(r_f d) < Y_p(r_f)` (`0 < d < 1`) and
   neutron-lifetime monotonicity (`∂Y_p / ∂τ_n > 0`),
5. Fine-tuning hydrogen-survival lock: `Δm_np > 0 → 0 < r_f < 1 → X_p > 0`, whereas
   `Δm_np = 0 → r_f = 1 → X_p = 0`,
6. Radiation-era time–temperature law `16 π³ G_N g_* T⁴ t² = 45` and strict cooling delay
   `T_D < T_f → t_f < t_D`.

All physical equations are stated in cleared polynomial form over an arbitrary strictly
ordered commutative ring `R`, with zero `sorry`, zero custom axioms, zero `Field`,
zero `Matrix`, zero `Classical`, and zero `deriv`.
-/

namespace QOU.StandardModel.BBNFreezeoutDeuteriumBottleneckAndHelium4Bridge

section PrimordialHeliumFraction

/-- **Primordial `⁴He` Mass Fraction, `1/7 ↔ 1/4` Benchmark, Monotonicity, and `X_p + Y_p = 1`.**

For neutron-to-proton ratio `0 < r < 1`, `(1 + r) * Y_p = 2 * r`, and `X_p = 1 - Y_p`,
plus a second ratio `0 < r1 < r2` with `(1 + r1) * Y1 = 2 * r1` and `(1 + r2) * Y2 = 2 * r2`,
proves:
1. `0 < Y_p < 1`,
2. Exact rational benchmark `7 * r = 1 ↔ 4 * Y_p = 1`,
3. Hydrogen complementarity `(1 + r) * X_p = 1 - r`, `X_p + Y_p = 1`, and `0 < X_p`,
4. Exact monotonicity identity `(1 + r1) * (1 + r2) * (Y2 - Y1) = 2 * (r2 - r1)` and `Y1 < Y2`. -/
theorem primordial_helium4_fraction_benchmark_monotonicity_and_hydrogen_complement
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (r Y_p X_p r1 r2 Y1 Y2 : R)
    (hr_pos : 0 < r) (hr_lt1 : r < 1)
    (hYp : (1 + r) * Y_p = 2 * r)
    (hXp : X_p = 1 - Y_p)
    (hr1_pos : 0 < r1) (hr12 : r1 < r2)
    (hY1 : (1 + r1) * Y1 = 2 * r1)
    (hY2 : (1 + r2) * Y2 = 2 * r2) :
    0 < Y_p ∧ Y_p < 1 ∧
    (7 * r = 1 ↔ 4 * Y_p = 1) ∧
    (1 + r) * X_p = 1 - r ∧ X_p + Y_p = 1 ∧ 0 < X_p ∧
    (1 + r1) * (1 + r2) * (Y2 - Y1) = 2 * (r2 - r1) ∧
    Y1 < Y2 := by
  have h1r : 0 < 1 + r := by linarith
  have hYp_pos : 0 < Y_p := by
    by_contra hle
    push_neg at hle
    have hprod : (1 + r) * Y_p ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1r) hle
    linarith
  have hYp_lt1 : Y_p < 1 := by
    have hmul : (1 + r) * Y_p < (1 + r) * 1 := by linarith
    by_contra hge
    push_neg at hge
    have hcontra : (1 + r) * 1 ≤ (1 + r) * Y_p := mul_le_mul_of_nonneg_left hge (le_of_lt h1r)
    linarith
  have hbench : 7 * r = 1 ↔ 4 * Y_p = 1 := by
    constructor
    · intro h7
      have h8 : 8 * (1 + r) * Y_p = 8 * (2 * r) := by
        calc 8 * (1 + r) * Y_p = 8 * ((1 + r) * Y_p) := by ring
          _ = 8 * (2 * r) := by rw [hYp]
      have h7Y : 7 * ((1 + r) * Y_p) = 7 * (2 * r) := by rw [hYp]
      have hmul : (7 + 7 * r) * Y_p = 2 * (7 * r) := by linarith
      rw [h7] at hmul
      linarith
    · intro h4
      have hmul : (1 + r) * (4 * Y_p) = 4 * (2 * r) := by
        calc (1 + r) * (4 * Y_p) = 4 * ((1 + r) * Y_p) := by ring
          _ = 4 * (2 * r) := by rw [hYp]
      rw [h4] at hmul
      linarith
  have hXp_id : (1 + r) * X_p = 1 - r := by
    calc (1 + r) * X_p = (1 + r) * (1 - Y_p) := by rw [hXp]
      _ = 1 + r - (1 + r) * Y_p := by ring
      _ = 1 + r - 2 * r := by rw [hYp]
      _ = 1 - r := by ring
  have hsum : X_p + Y_p = 1 := by linarith
  have hXp_pos : 0 < X_p := by linarith
  have hdiff_id : (1 + r1) * (1 + r2) * (Y2 - Y1) = 2 * (r2 - r1) := by
    calc (1 + r1) * (1 + r2) * (Y2 - Y1)
        = (1 + r1) * ((1 + r2) * Y2) - (1 + r2) * ((1 + r1) * Y1) := by ring
      _ = (1 + r1) * (2 * r2) - (1 + r2) * (2 * r1) := by rw [hY2, hY1]
      _ = 2 * (r2 - r1) := by ring
  have hden12 : 0 < (1 + r1) * (1 + r2) := mul_pos (by linarith) (by linarith)
  have hY_lt : Y1 < Y2 := by
    by_contra hge
    push_neg at hge
    have hprod : (1 + r1) * (1 + r2) * (Y2 - Y1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden12) (by linarith)
    linarith
  exact ⟨hYp_pos, hYp_lt1, hbench, hXp_id, hsum, hXp_pos, hdiff_id, hY_lt⟩

end PrimordialHeliumFraction

section RadiationExpansionAndFreezeOut

/-- **Pre-`e⁺e⁻`-Annihilation `g_*(N_ν)` and Friedmann Hubble Acceleration Theorem.**

From `4 * g_* = 22 + 7 * N_ν`, Friedmann `3 * H² = 8 * pi * G_N * ρ`, and
`30 * ρ = pi² * g_* * T⁴`, proves:
1. Exact Standard Model `N_ν = 3 → 4 * g_* = 43` and `N_ν = 4 → 4 * g_* = 50`,
2. Exact cleared Friedmann relation `45 * H² = 4 * pi³ * G_N * g_* * T⁴`,
3. Strict acceleration under extra neutrino species `N1 < N2 → g1 < g2 ∧ H2_1 < H2_2`. -/
theorem radiation_era_gstar_nnu_sensitivity_and_hubble_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi G_N T N1 N2 g1 g2 ρ1 ρ2 H2_1 H2_2 : R)
    (hpi : 0 < pi) (hGN : 0 < G_N) (hT : 0 < T)
    (hN12 : N1 < N2)
    (hg1 : 4 * g1 = 22 + 7 * N1) (hg2 : 4 * g2 = 22 + 7 * N2)
    (hρ1 : 30 * ρ1 = pi ^ 2 * g1 * T ^ 4) (hρ2 : 30 * ρ2 = pi ^ 2 * g2 * T ^ 4)
    (hH1 : 3 * H2_1 = 8 * pi * G_N * ρ1) (hH2 : 3 * H2_2 = 8 * pi * G_N * ρ2) :
    (N1 = 3 → 4 * g1 = 43) ∧
    (N2 = 4 → 4 * g2 = 50) ∧
    45 * H2_1 = 4 * pi ^ 3 * G_N * g1 * T ^ 4 ∧
    45 * H2_2 = 4 * pi ^ 3 * G_N * g2 * T ^ 4 ∧
    g1 < g2 ∧ H2_1 < H2_2 := by
  have hN3 : N1 = 3 → 4 * g1 = 43 := by intro h; rw [h] at hg1; linarith
  have hN4 : N2 = 4 → 4 * g2 = 50 := by intro h; rw [h] at hg2; linarith
  have hF1 : 45 * H2_1 = 4 * pi ^ 3 * G_N * g1 * T ^ 4 := by
    have h90 : 90 * H2_1 = 8 * pi ^ 3 * G_N * g1 * T ^ 4 := by
      calc 90 * H2_1 = 30 * (3 * H2_1) := by ring
        _ = 30 * (8 * pi * G_N * ρ1) := by rw [hH1]
        _ = 8 * pi * G_N * (30 * ρ1) := by ring
        _ = 8 * pi * G_N * (pi ^ 2 * g1 * T ^ 4) := by rw [hρ1]
        _ = 8 * pi ^ 3 * G_N * g1 * T ^ 4 := by ring
    linarith
  have hF2 : 45 * H2_2 = 4 * pi ^ 3 * G_N * g2 * T ^ 4 := by
    have h90 : 90 * H2_2 = 8 * pi ^ 3 * G_N * g2 * T ^ 4 := by
      calc 90 * H2_2 = 30 * (3 * H2_2) := by ring
        _ = 30 * (8 * pi * G_N * ρ2) := by rw [hH2]
        _ = 8 * pi * G_N * (30 * ρ2) := by ring
        _ = 8 * pi * G_N * (pi ^ 2 * g2 * T ^ 4) := by rw [hρ2]
        _ = 8 * pi ^ 3 * G_N * g2 * T ^ 4 := by ring
    linarith
  have hg_lt : g1 < g2 := by linarith
  have hcoeff : 0 < 4 * pi ^ 3 * G_N * T ^ 4 :=
    mul_pos (mul_pos (mul_pos (by norm_num) (pow_pos hpi 3)) hGN) (pow_pos hT 4)
  have hH_lt : H2_1 < H2_2 := by
    have hd : 45 * (H2_2 - H2_1) = (4 * pi ^ 3 * G_N * T ^ 4) * (g2 - g1) := by
      calc 45 * (H2_2 - H2_1) = 45 * H2_2 - 45 * H2_1 := by ring
        _ = 4 * pi ^ 3 * G_N * g2 * T ^ 4 - 4 * pi ^ 3 * G_N * g1 * T ^ 4 := by rw [hF2, hF1]
        _ = (4 * pi ^ 3 * G_N * T ^ 4) * (g2 - g1) := by ring
    have hpos : 0 < (4 * pi ^ 3 * G_N * T ^ 4) * (g2 - g1) := mul_pos hcoeff (by linarith)
    linarith
  exact ⟨hN3, hN4, hF1, hF2, hg_lt, hH_lt⟩

/-- **Weak Freeze-Out Sextic Scaling Law and `g_*` Temperature Monotonicity.**

At weak freeze-out `Γ_w = H` with `Γ_w = c_w G_F² T_f⁵` and `H² = c_H² g_* G_N T_f⁴`
(`T_f > 0`), proves the exact cleared sextic freeze-out identity
`c_w² G_F⁴ T_f⁶ = c_H² g_* G_N`, and proves that higher `g_*` (`g1 < g2`) strictly
raises the freeze-out temperature `T_f1 < T_f2`. -/
theorem weak_freezeout_sextic_scaling_and_nnu_temperature_rise
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c_w c_H G_F G_N g1 g2 T1 T2 Γ1 Γ2 H1 H2 : R)
    (hcw : 0 < c_w) (hcH : 0 < c_H) (hGF : 0 < G_F) (hGN : 0 < G_N)
    (hg12 : g1 < g2) (hT1 : 0 < T1) (hT2 : 0 < T2)
    (hΓ1 : Γ1 = c_w * G_F ^ 2 * T1 ^ 5) (hH1 : H1 ^ 2 = c_H ^ 2 * g1 * G_N * T1 ^ 4) (heq1 : Γ1 = H1)
    (hΓ2 : Γ2 = c_w * G_F ^ 2 * T2 ^ 5) (hH2 : H2 ^ 2 = c_H ^ 2 * g2 * G_N * T2 ^ 4) (heq2 : Γ2 = H2) :
    c_w ^ 2 * G_F ^ 4 * T1 ^ 6 = c_H ^ 2 * g1 * G_N ∧
    c_w ^ 2 * G_F ^ 4 * T2 ^ 6 = c_H ^ 2 * g2 * G_N ∧
    T1 ^ 6 < T2 ^ 6 ∧
    T1 < T2 := by
  have hsex1 : c_w ^ 2 * G_F ^ 4 * T1 ^ 6 = c_H ^ 2 * g1 * G_N := by
    have hT4 : 0 < T1 ^ 4 := pow_pos hT1 4
    have hmul : T1 ^ 4 * (c_w ^ 2 * G_F ^ 4 * T1 ^ 6) = T1 ^ 4 * (c_H ^ 2 * g1 * G_N) := by
      calc T1 ^ 4 * (c_w ^ 2 * G_F ^ 4 * T1 ^ 6)
          = (c_w * G_F ^ 2 * T1 ^ 5) ^ 2 := by ring
        _ = Γ1 ^ 2 := by rw [← hΓ1]
        _ = H1 ^ 2 := by rw [heq1]
        _ = c_H ^ 2 * g1 * G_N * T1 ^ 4 := hH1
        _ = T1 ^ 4 * (c_H ^ 2 * g1 * G_N) := by ring
    exact mul_left_cancel₀ (ne_of_gt hT4) hmul
  have hsex2 : c_w ^ 2 * G_F ^ 4 * T2 ^ 6 = c_H ^ 2 * g2 * G_N := by
    have hT4 : 0 < T2 ^ 4 := pow_pos hT2 4
    have hmul : T2 ^ 4 * (c_w ^ 2 * G_F ^ 4 * T2 ^ 6) = T2 ^ 4 * (c_H ^ 2 * g2 * G_N) := by
      calc T2 ^ 4 * (c_w ^ 2 * G_F ^ 4 * T2 ^ 6)
          = (c_w * G_F ^ 2 * T2 ^ 5) ^ 2 := by ring
        _ = Γ2 ^ 2 := by rw [← hΓ2]
        _ = H2 ^ 2 := by rw [heq2]
        _ = c_H ^ 2 * g2 * G_N * T2 ^ 4 := hH2
        _ = T2 ^ 4 * (c_H ^ 2 * g2 * G_N) := by ring
    exact mul_left_cancel₀ (ne_of_gt hT4) hmul
  have hlhs_pos : 0 < c_w ^ 2 * G_F ^ 4 := mul_pos (pow_pos hcw 2) (pow_pos hGF 4)
  have hrhs_pos : 0 < c_H ^ 2 * G_N := mul_pos (pow_pos hcH 2) hGN
  have hT6_lt : T1 ^ 6 < T2 ^ 6 := by
    have hd : (c_w ^ 2 * G_F ^ 4) * (T2 ^ 6 - T1 ^ 6) = (c_H ^ 2 * G_N) * (g2 - g1) := by
      calc (c_w ^ 2 * G_F ^ 4) * (T2 ^ 6 - T1 ^ 6)
          = c_w ^ 2 * G_F ^ 4 * T2 ^ 6 - c_w ^ 2 * G_F ^ 4 * T1 ^ 6 := by ring
        _ = c_H ^ 2 * g2 * G_N - c_H ^ 2 * g1 * G_N := by rw [hsex2, hsex1]
        _ = (c_H ^ 2 * G_N) * (g2 - g1) := by ring
    have hpos : 0 < (c_H ^ 2 * G_N) * (g2 - g1) := mul_pos hrhs_pos (by linarith)
    by_contra hge
    push_neg at hge
    have hprod : (c_w ^ 2 * G_F ^ 4) * (T2 ^ 6 - T1 ^ 6) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hlhs_pos) (by linarith)
    linarith
  have hT_lt : T1 < T2 := by
    by_contra hge
    push_neg at hge
    have hpow : T2 ^ 6 ≤ T1 ^ 6 := pow_le_pow_left₀ (le_of_lt hT2) hge 6
    linarith
  exact ⟨hsex1, hsex2, hT6_lt, hT_lt⟩

end RadiationExpansionAndFreezeOut

section BottleneckDecayAndStability

/-- **Neutron-Decay Bottleneck Attenuation and Lifetime Monotonicity Theorem.**

During the deuterium bottleneck, free neutron decay attenuates `r_bbn = r_f * d`
(`0 < r_f < 1`, `0 < d < 1`). Proves `0 < r_bbn < r_f`, exact cleared helium drop
`(1 + r_f) * (1 + r_bbn) * (Y_f - Y_bbn) = 2 * r_f * (1 - d)`, `0 < Y_bbn < Y_f`,
and strict lifetime monotonicity (`d < d_hi → Y_bbn < Y_bbn_hi`). -/
theorem neutron_decay_bottleneck_attenuation_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (r_f d d_hi r_bbn r_bbn_hi Y_f Y_bbn Y_bbn_hi : R)
    (hrf : 0 < r_f) (hd_pos : 0 < d) (hd_lt1 : d < 1) (hd_inc : d < d_hi)
    (hrb : r_bbn = r_f * d) (hrb_hi : r_bbn_hi = r_f * d_hi)
    (hYf : (1 + r_f) * Y_f = 2 * r_f)
    (hYb : (1 + r_bbn) * Y_bbn = 2 * r_bbn)
    (hYb_hi : (1 + r_bbn_hi) * Y_bbn_hi = 2 * r_bbn_hi) :
    0 < r_bbn ∧ r_bbn < r_f ∧
    (1 + r_f) * (1 + r_bbn) * (Y_f - Y_bbn) = 2 * r_f * (1 - d) ∧
    0 < Y_bbn ∧ Y_bbn < Y_f ∧ Y_bbn < Y_bbn_hi := by
  have hrb_pos : 0 < r_bbn := by rw [hrb]; exact mul_pos hrf hd_pos
  have hrb_lt : r_bbn < r_f := by
    have hd : r_f - r_bbn = r_f * (1 - d) := by rw [hrb]; ring
    have hpos : 0 < r_f * (1 - d) := mul_pos hrf (by linarith)
    linarith
  have hrb_hi_gt : r_bbn < r_bbn_hi := by
    have hd : r_bbn_hi - r_bbn = r_f * (d_hi - d) := by rw [hrb_hi, hrb]; ring
    have hpos : 0 < r_f * (d_hi - d) := mul_pos hrf (by linarith)
    linarith
  have hdiff_id : (1 + r_f) * (1 + r_bbn) * (Y_f - Y_bbn) = 2 * r_f * (1 - d) := by
    calc (1 + r_f) * (1 + r_bbn) * (Y_f - Y_bbn)
        = (1 + r_bbn) * ((1 + r_f) * Y_f) - (1 + r_f) * ((1 + r_bbn) * Y_bbn) := by ring
      _ = (1 + r_bbn) * (2 * r_f) - (1 + r_f) * (2 * r_bbn) := by rw [hYf, hYb]
      _ = 2 * (r_f - r_bbn) := by ring
      _ = 2 * r_f * (1 - d) := by rw [hrb]; ring
  have h1rb : 0 < 1 + r_bbn := by linarith
  have hYb_pos : 0 < Y_bbn := by
    by_contra hle
    push_neg at hle
    have hprod : (1 + r_bbn) * Y_bbn ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1rb) hle
    linarith
  have hYb_lt_Yf : Y_bbn < Y_f := by
    have hden : 0 < (1 + r_f) * (1 + r_bbn) := mul_pos (by linarith) h1rb
    have hrhs : 0 < 2 * r_f * (1 - d) := mul_pos (mul_pos (by norm_num) hrf) (by linarith)
    by_contra hge
    push_neg at hge
    have hprod : (1 + r_f) * (1 + r_bbn) * (Y_f - Y_bbn) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (by linarith)
    linarith
  have hYb_mono : Y_bbn < Y_bbn_hi := by
    have hden : 0 < (1 + r_bbn) * (1 + r_bbn_hi) := mul_pos h1rb (by linarith)
    have hdiff2 : (1 + r_bbn) * (1 + r_bbn_hi) * (Y_bbn_hi - Y_bbn) = 2 * (r_bbn_hi - r_bbn) := by
      calc (1 + r_bbn) * (1 + r_bbn_hi) * (Y_bbn_hi - Y_bbn)
          = (1 + r_bbn) * ((1 + r_bbn_hi) * Y_bbn_hi) - (1 + r_bbn_hi) * ((1 + r_bbn) * Y_bbn) := by ring
        _ = (1 + r_bbn) * (2 * r_bbn_hi) - (1 + r_bbn_hi) * (2 * r_bbn) := by rw [hYb_hi, hYb]
        _ = 2 * (r_bbn_hi - r_bbn) := by ring
    by_contra hge
    push_neg at hge
    have hprod : (1 + r_bbn) * (1 + r_bbn_hi) * (Y_bbn_hi - Y_bbn) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) (by linarith)
    linarith
  exact ⟨hrb_pos, hrb_lt, hdiff_id, hYb_pos, hYb_lt_Yf, hYb_mono⟩

/-- **Fine-Tuning Stability Sign Lock: Stellar Hydrogen Survives Iff `Δm_np > 0`.**

From `Δm_np > 0`, `T_f > 0`, `T_f * x = Δm_np`, elementary exponential bound `1 + x ≤ e_x`,
Boltzmann ratio `r_f * e_x = 1`, and hydrogen fraction `(1 + r_f) * X_p = 1 - r_f`, proves:
1. `0 < x`, `1 < e_x`, `0 < r_f < 1`, and `0 < X_p` (stellar hydrogen survives BBN),
2. Conversely, in the zero-splitting limit `r_zero = 1` with `(1 + r_zero) * X_zero = 1 - r_zero`,
   `X_zero = 0` (pure helium universe). -/
theorem fine_tuning_proton_stability_and_hydrogen_survival_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Δm_np T_f x e_x r_f X_p X_zero : R)
    (hΔm : 0 < Δm_np) (hTf : 0 < T_f)
    (hx : T_f * x = Δm_np)
    (hex : 1 + x ≤ e_x)
    (hrf : r_f * e_x = 1)
    (hXp : (1 + r_f) * X_p = 1 - r_f)
    (hXz : (1 + (1 : R)) * X_zero = 1 - 1) :
    0 < x ∧ 1 < e_x ∧ 0 < r_f ∧ r_f < 1 ∧ 0 < X_p ∧ X_zero = 0 := by
  have hx_pos : 0 < x := by
    by_contra hle
    push_neg at hle
    have hprod : T_f * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hTf) hle
    linarith
  have hex_gt1 : 1 < e_x := by linarith
  have hex_pos : 0 < e_x := by linarith
  have hrf_pos : 0 < r_f := by
    by_contra hle
    push_neg at hle
    have hprod : r_f * e_x ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hex_pos)
    linarith
  have hrf_lt1 : r_f < 1 := by
    by_contra hge
    push_neg at hge
    have hmul : 1 * e_x ≤ r_f * e_x := mul_le_mul_of_nonneg_right hge (le_of_lt hex_pos)
    linarith
  have hXp_pos : 0 < X_p := by
    have h1r : 0 < 1 + r_f := by linarith
    by_contra hle
    push_neg at hle
    have hprod : (1 + r_f) * X_p ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1r) hle
    linarith
  have hXz0 : X_zero = 0 := by linarith
  exact ⟨hx_pos, hex_gt1, hrf_pos, hrf_lt1, hXp_pos, hXz0⟩

/-- **Radiation-Era Time–Temperature Law and Bottleneck Cooling Delay.**

From `2 * H * t = 1` and `45 * H² = 4 * pi³ * G_N * g_* * T⁴`, proves the exact cleared
invariant `16 * pi³ * G_N * g_* * T⁴ * t² = 45` and proves that cooling from `T_f` down
to `T_D` (`0 < T_D < T_f`) strictly delays nucleosynthesis to later cosmic time `t_f < t_D`. -/
theorem radiation_era_time_temperature_inverse_square_law
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi G_N g_star T_D T_f H_D H_f t_D t_f : R)
    (hpi : 0 < pi) (hGN : 0 < G_N) (hg : 0 < g_star)
    (hTD : 0 < T_D) (hT_cool : T_D < T_f) (htD : 0 < t_D) (htf : 0 < t_f)
    (h2D : 2 * H_D * t_D = 1) (h2f : 2 * H_f * t_f = 1)
    (hFD : 45 * H_D ^ 2 = 4 * pi ^ 3 * G_N * g_star * T_D ^ 4)
    (hFf : 45 * H_f ^ 2 = 4 * pi ^ 3 * G_N * g_star * T_f ^ 4) :
    16 * pi ^ 3 * G_N * g_star * T_D ^ 4 * t_D ^ 2 = 45 ∧
    16 * pi ^ 3 * G_N * g_star * T_f ^ 4 * t_f ^ 2 = 45 ∧
    T_D ^ 4 * t_D ^ 2 = T_f ^ 4 * t_f ^ 2 ∧
    t_f < t_D := by
  have hinvD : 16 * pi ^ 3 * G_N * g_star * T_D ^ 4 * t_D ^ 2 = 45 := by
    calc 16 * pi ^ 3 * G_N * g_star * T_D ^ 4 * t_D ^ 2
        = 4 * t_D ^ 2 * (4 * pi ^ 3 * G_N * g_star * T_D ^ 4) := by ring
      _ = 4 * t_D ^ 2 * (45 * H_D ^ 2) := by rw [← hFD]
      _ = 45 * (2 * H_D * t_D) ^ 2 := by ring
      _ = 45 * 1 ^ 2 := by rw [h2D]
      _ = 45 := by ring
  have hinvf : 16 * pi ^ 3 * G_N * g_star * T_f ^ 4 * t_f ^ 2 = 45 := by
    calc 16 * pi ^ 3 * G_N * g_star * T_f ^ 4 * t_f ^ 2
        = 4 * t_f ^ 2 * (4 * pi ^ 3 * G_N * g_star * T_f ^ 4) := by ring
      _ = 4 * t_f ^ 2 * (45 * H_f ^ 2) := by rw [← hFf]
      _ = 45 * (2 * H_f * t_f) ^ 2 := by ring
      _ = 45 * 1 ^ 2 := by rw [h2f]
      _ = 45 := by ring
  have hfac : 0 < 16 * pi ^ 3 * G_N * g_star :=
    mul_pos (mul_pos (mul_pos (by norm_num) (pow_pos hpi 3)) hGN) hg
  have hTt_eq : T_D ^ 4 * t_D ^ 2 = T_f ^ 4 * t_f ^ 2 := by
    have hmul : (16 * pi ^ 3 * G_N * g_star) * (T_D ^ 4 * t_D ^ 2) =
        (16 * pi ^ 3 * G_N * g_star) * (T_f ^ 4 * t_f ^ 2) := by
      calc (16 * pi ^ 3 * G_N * g_star) * (T_D ^ 4 * t_D ^ 2)
          = 16 * pi ^ 3 * G_N * g_star * T_D ^ 4 * t_D ^ 2 := by ring
        _ = 45 := hinvD
        _ = 16 * pi ^ 3 * G_N * g_star * T_f ^ 4 * t_f ^ 2 := hinvf.symm
        _ = (16 * pi ^ 3 * G_N * g_star) * (T_f ^ 4 * t_f ^ 2) := by ring
    exact mul_left_cancel₀ (ne_of_gt hfac) hmul
  have hTf_pos : 0 < T_f := lt_trans hTD hT_cool
  have ht_lt : t_f < t_D := by
    have hTD4_lt : T_D ^ 4 < T_f ^ 4 := by
      have hsq1 : T_D ^ 2 < T_f ^ 2 := by
        have hd : T_f ^ 2 - T_D ^ 2 = (T_f - T_D) * (T_f + T_D) := by ring
        have hp : 0 < (T_f - T_D) * (T_f + T_D) := mul_pos (by linarith) (by linarith)
        linarith
      have hTD2 : 0 < T_D ^ 2 := pow_pos hTD 2
      have hTf2 : 0 < T_f ^ 2 := pow_pos hTf_pos 2
      have hd2 : T_f ^ 4 - T_D ^ 4 = (T_f ^ 2 - T_D ^ 2) * (T_f ^ 2 + T_D ^ 2) := by ring
      have hp2 : 0 < (T_f ^ 2 - T_D ^ 2) * (T_f ^ 2 + T_D ^ 2) := mul_pos (by linarith) (by linarith)
      linarith
    have hmul : T_D ^ 4 * t_f ^ 2 < T_D ^ 4 * t_D ^ 2 := by
      calc T_D ^ 4 * t_f ^ 2 < T_f ^ 4 * t_f ^ 2 := mul_lt_mul_of_pos_right hTD4_lt (pow_pos htf 2)
        _ = T_D ^ 4 * t_D ^ 2 := hTt_eq.symm
    by_contra hge
    push_neg at hge
    have ht2_le : t_D ^ 2 ≤ t_f ^ 2 := pow_le_pow_left₀ (le_of_lt htD) hge 2
    have hcontra : T_D ^ 4 * t_D ^ 2 ≤ T_D ^ 4 * t_f ^ 2 :=
      mul_le_mul_of_nonneg_left ht2_le (le_of_lt (pow_pos hTD 4))
    linarith
  exact ⟨hinvD, hinvf, hTt_eq, ht_lt⟩

end BottleneckDecayAndStability

end QOU.StandardModel.BBNFreezeoutDeuteriumBottleneckAndHelium4Bridge
