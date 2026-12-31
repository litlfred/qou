import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Gravitational Redshift (`LPI`: `Pound–Rebka`, `Gravity Probe A`, `Galileo 5–6`), Shapiro Radar Time Delay (`Cassini`), Dual-Band `X/Ka` Plasma Cancellation, & QOU `A_4^*` Exterior Lock

Stage-`T2` algebraic formalization over any `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
(zero global instances, zero analytic postulates, `F26` explicitly **OPEN**):

1. **Local Position Invariance (`LPI`) Redshift & Eccentric-Orbit Modulation:**
   Exact cleared static gravitational redshift `c² r₁ r₂ z_grav = (1 + α_LPI) GM h` and
   exact eccentric-orbit apsidal redshift modulation
   `c² a (1 - e²) Δ(Δν/ν)_grav = (1 + α_LPI) (2 e) GM` (plus vis-viva total clock-rate
   modulation `(2 + α_LPI)` for `Galileo 5–6`, `e ≈ 0.162`).
2. **PPN Shapiro Delay, `Cassini` Doppler Derivative, & Dual-Band `X/Ka` Cancellation:**
   Exact PPN Shapiro delay lock at `γ_PPN = 1`, cleared `Cassini` Doppler derivative
   `c³ b (dΔt_Sh/dt) = -2 (1 + γ_PPN) GM (db/dt)`, and exact `2 × 2` algebraic cancellation
   of dispersive `f⁻²` solar-corona plasma noise across `X/Ka` telemetry:
   `(f_Ka² - f_X²) y_gr = f_Ka² y_Ka - f_X² y_X`.
3. **Brans–Dicke `ω_BD` Transfer & QOU `q_0`-Clock / `A_4^*` Vacuum Exterior Lock:**
   Exact cleared Brans–Dicke identity `(2 + ω_BD)(1 - γ_PPN) = 1` proving `ω_BD > 1/ε - 2`
   (`> 4 × 10⁴` from `Cassini`), exact `α_LPI = K_q ξ_q` clock-coupling transfer (`ξ_q = 0 → α_LPI = 0`),
   and exterior healing-layer suppression `N² ξ_GP² ≤ r²` (`6 N² a₀² ≤ r²` on `D4Q31`).
4. **Tier-2 Quarantine Premises (`fake_retirements = 0`):**
   Empirical solar-system benchmarks (`Pound–Rebka–Snider`, `Gravity Probe A`, `Galileo 5–6`,
   `Cassini`, `MICROSCOPE 2022`, `²²⁹Th` clocks, `EHT/Double Pulsar`) and `F26` (`G_N / M_Pl`,
   explicitly **OPEN**) remain quarantined in the 120-dps dual-engine witness.
-/

namespace QOU.Gravity.GravitationalRedshiftShapiroBridge

/-! ### Section 1: Exact `LPI` Gravitational Redshift & Eccentric-Orbit Modulation -/

/-- Local Position Invariance (`LPI`) gravitational-redshift scaling factor `1 + α_LPI`. -/
def lpiRedshiftFactor {R : Type*} [CommRing R] (alpha_LPI : R) : R :=
  1 + alpha_LPI

/-- Exact cleared static gravitational redshift between radii `r₁` and `r₂ = r₁ + h`:
    at exact `LPI` (`α_LPI = 0`), `c² r₁ r₂ z_grav = GM h` identically. -/
theorem static_redshift_gr_lock {R : Type*} [CommRing R]
    {c_light r1 r2 h GM z_grav : R}
    (hr : r2 = r1 + h)
    (hz : c_light ^ 2 * r1 * r2 * z_grav = lpiRedshiftFactor (0 : R) * GM * (r2 - r1)) :
    c_light ^ 2 * r1 * r2 * z_grav = GM * h := by
  unfold lpiRedshiftFactor at hz
  rw [hr] at hz ⊢
  linear_combination hz

/-- Exact eccentric-orbit apsidal geometry over `[CommRing R]`:
    for perigee `r_p = a (1 - e)` and apogee `r_a = a (1 + e)`,
    `r_a - r_p = 2 a e` and `r_p * r_a = a² (1 - e²)`. -/
theorem eccentric_orbit_apsidal_geometry {R : Type*} [CommRing R]
    {a e r_p r_a : R}
    (hp : r_p = a * (1 - e)) (ha : r_a = a * (1 + e)) :
    r_a - r_p = 2 * a * e ∧ r_p * r_a = a ^ 2 * (1 - e ^ 2) := by
  rw [hp, ha]
  constructor <;> ring

/-- Exact cleared eccentric-orbit periodic gravitational-redshift amplitude identity
    (`Galileo 5–6`): from `r_p = a (1 - e)`, `r_a = a (1 + e)`, and two-point `LPI` redshift
    `c² r_p r_a Δz_grav = (1 + α_LPI) GM (r_a - r_p)`, proves
    `c² a (1 - e²) Δz_grav = (1 + α_LPI) GM (2 e)` for any `a > 0`. -/
theorem eccentric_orbit_redshift_modulation {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {c_light a e r_p r_a GM alpha_LPI d_grav : R}
    (ha_pos : 0 < a)
    (hp : r_p = a * (1 - e)) (ha : r_a = a * (1 + e))
    (hz : c_light ^ 2 * (r_p * r_a) * d_grav =
      lpiRedshiftFactor alpha_LPI * GM * (r_a - r_p)) :
    c_light ^ 2 * a * (1 - e ^ 2) * d_grav =
      lpiRedshiftFactor alpha_LPI * GM * (2 * e) := by
  have ⟨hdiff, hprod⟩ := eccentric_orbit_apsidal_geometry hp ha
  rw [hdiff, hprod] at hz
  have hfac : a * (c_light ^ 2 * a * (1 - e ^ 2) * d_grav -
      lpiRedshiftFactor alpha_LPI * GM * (2 * e)) = 0 := by
    linear_combination hz
  rcases mul_eq_zero.mp hfac with ha0 | hres
  · linarith
  · linear_combination hres

/-- Exact cleared vis-viva total eccentric-orbit clock-rate modulation (gravitational redshift
    plus second-order Doppler `v² / (2 c²)`):
    `c² a (1 - e²) (d_grav + d_dopp) = (2 + α_LPI) GM (2 e)`. -/
theorem eccentric_orbit_vis_viva_total_modulation {R : Type*} [CommRing R]
    {c_light a e GM alpha_LPI d_grav d_dopp : R}
    (hgrav : c_light ^ 2 * a * (1 - e ^ 2) * d_grav =
      lpiRedshiftFactor alpha_LPI * GM * (2 * e))
    (hdopp : c_light ^ 2 * a * (1 - e ^ 2) * d_dopp = GM * (2 * e)) :
    c_light ^ 2 * a * (1 - e ^ 2) * (d_grav + d_dopp) =
      (2 + alpha_LPI) * GM * (2 * e) := by
  unfold lpiRedshiftFactor at hgrav
  linear_combination hgrav + hdopp

/-- Strict positivity of the eccentric-orbit gravitational redshift modulation whenever
    `0 < e < 1`, `0 < a`, `0 < GM`, `0 < c`, and `0 < 1 + α_LPI`. -/
theorem eccentric_orbit_modulation_pos {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {c_light a e GM alpha_LPI d_grav : R}
    (hc : 0 < c_light) (ha : 0 < a) (he0 : 0 < e) (he1 : e < 1)
    (hGM : 0 < GM) (hlpi : 0 < lpiRedshiftFactor alpha_LPI)
    (hmod : c_light ^ 2 * a * (1 - e ^ 2) * d_grav =
      lpiRedshiftFactor alpha_LPI * GM * (2 * e)) :
    0 < d_grav := by
  have h1me2 : 0 < 1 - e ^ 2 := by
    have hfac : 1 - e ^ 2 = (1 - e) * (1 + e) := by ring
    rw [hfac]
    exact mul_pos (by linarith) (by linarith)
  have hden : 0 < c_light ^ 2 * a * (1 - e ^ 2) :=
    mul_pos (mul_pos (pow_pos hc 2) ha) h1me2
  have hrhs : 0 < lpiRedshiftFactor alpha_LPI * GM * (2 * e) :=
    mul_pos (mul_pos hlpi hGM) (by linarith)
  by_contra hle
  push Not at hle
  have hnp : c_light ^ 2 * a * (1 - e ^ 2) * d_grav ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
  linarith

/-! ### Section 2: Exact PPN Shapiro Delay, `Cassini` Doppler Derivative, & Dual-Band `X/Ka` Cancellation -/

/-- PPN Shapiro light-bending / radar-delay prefactor `1 + γ_PPN`. -/
def shapiroPPNFactor {R : Type*} [CommRing R] (gamma_PPN : R) : R :=
  1 + gamma_PPN

/-- Exact GR Shapiro delay lock: for positive `GM` and logarithmic geometric factor
    `L_geom = ln(4 r_E r_R / b²) > 0`, the cleared one-way Shapiro delay
    `c³ Δt_Sh = (1 + γ_PPN) GM L_geom` equals the GR value `2 GM L_geom` iff `γ_PPN = 1`. -/
theorem shapiro_delay_gr_lock {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {c_light GM L_geom gamma_PPN dt_Sh : R}
    (hGM : 0 < GM) (hL : 0 < L_geom)
    (hsh : c_light ^ 3 * dt_Sh = shapiroPPNFactor gamma_PPN * GM * L_geom) :
    c_light ^ 3 * dt_Sh = 2 * GM * L_geom ↔ gamma_PPN = 1 := by
  unfold shapiroPPNFactor at hsh
  have hGML : 0 < GM * L_geom := mul_pos hGM hL
  constructor
  · intro hgr
    have hdiff : (gamma_PPN - 1) * (GM * L_geom) = 0 := by linear_combination hgr - hsh
    rcases mul_eq_zero.mp hdiff with hg | hz
    · linear_combination hg
    · linarith
  · intro hg
    rw [hg] at hsh
    linear_combination hsh

/-- Exact cleared `Cassini` Shapiro Doppler-derivative link between one-way time-delay rate
    `c³ b (dΔt_Sh/dt) = -2 (1 + γ_PPN) GM (db/dt)` and two-way fractional frequency shift
    `c³ b y_2way = 4 (1 + γ_PPN) GM (db/dt)`: proves `y_2way = -2 (dΔt_Sh/dt)` for `c, b > 0`. -/
theorem cassini_two_way_doppler_derivative_ratio {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {c_light b GM gamma_PPN db_dt d_dt_Sh y_2way : R}
    (hc : 0 < c_light) (hb : 0 < b)
    (h1 : c_light ^ 3 * b * d_dt_Sh = -(2 * shapiroPPNFactor gamma_PPN * GM * db_dt))
    (h2 : c_light ^ 3 * b * y_2way = 4 * shapiroPPNFactor gamma_PPN * GM * db_dt) :
    y_2way = -(2 * d_dt_Sh) := by
  have hden : 0 < c_light ^ 3 * b := mul_pos (pow_pos hc 3) hb
  have hdiff : (c_light ^ 3 * b) * (y_2way + 2 * d_dt_Sh) = 0 := by
    linear_combination h2 + 2 * h1
  rcases mul_eq_zero.mp hdiff with hz | hres
  · linarith
  · linear_combination hres

/-- Exact `2 × 2` dual-band `X/Ka` solar-corona plasma cancellation theorem over `[CommRing R]`:
    from cleared dual-frequency Doppler observables `f_X² y_X = f_X² y_gr + K_pl` and
    `f_Ka² y_Ka = f_Ka² y_gr + K_pl`, identically extracts BOTH the plasma-free achromatic
    gravitational signal `y_gr` and the dispersive `f⁻²` solar-corona coefficient `K_pl`. -/
theorem cassini_dual_band_x_ka_plasma_cancellation {R : Type*} [CommRing R]
    {f_X f_Ka y_X y_Ka y_gr K_pl : R}
    (hX : f_X ^ 2 * y_X = f_X ^ 2 * y_gr + K_pl)
    (hKa : f_Ka ^ 2 * y_Ka = f_Ka ^ 2 * y_gr + K_pl) :
    (f_Ka ^ 2 - f_X ^ 2) * y_gr = f_Ka ^ 2 * y_Ka - f_X ^ 2 * y_X ∧
    (f_Ka ^ 2 - f_X ^ 2) * K_pl = f_X ^ 2 * f_Ka ^ 2 * (y_X - y_Ka) := by
  constructor
  · linear_combination hX - hKa
  · linear_combination f_X ^ 2 * hKa - f_Ka ^ 2 * hX

/-! ### Section 3: Brans–Dicke `ω_BD` Lower-Bound Transfer & QOU `q_0` / `A_4^*` Exterior Lock -/

/-- Exact cleared Brans–Dicke scalar–tensor equivalence over `[CommRing R]`:
    `(2 + ω_BD) γ_PPN = 1 + ω_BD ↔ (2 + ω_BD)(1 - γ_PPN) = 1`. -/
theorem brans_dicke_gamma_cleared_equivalence {R : Type*} [CommRing R]
    (omega_BD gamma_PPN : R) :
    (2 + omega_BD) * gamma_PPN = 1 + omega_BD ↔
      (2 + omega_BD) * (1 - gamma_PPN) = 1 := by
  constructor
  · intro h; linear_combination -h
  · intro h; linear_combination -h

/-- Exact Brans–Dicke lower-bound transfer from `Cassini`:
    if `(2 + ω_BD)(1 - γ_PPN) = 1` with `0 < 1 - γ_PPN < ε_γ`, then
    `1 < (2 + ω_BD) ε_γ` (i.e. `ω_BD > 1 / ε_γ - 2`, yielding `ω_BD > 4 × 10⁴`). -/
theorem brans_dicke_lower_bound_from_cassini {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {omega_BD gamma_PPN eps_gamma : R}
    (hbd : (2 + omega_BD) * (1 - gamma_PPN) = 1)
    (hpos : 0 < 1 - gamma_PPN)
    (hlt : 1 - gamma_PPN < eps_gamma) :
    1 < (2 + omega_BD) * eps_gamma := by
  have h2w_pos : 0 < 2 + omega_BD := by
    by_contra hle
    push Not at hle
    have hnp : (2 + omega_BD) * (1 - gamma_PPN) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hpos)
    linarith
  have hmul : (2 + omega_BD) * (1 - gamma_PPN) < (2 + omega_BD) * eps_gamma :=
    mul_lt_mul_of_pos_left hlt h2w_pos
  linarith

/-- Exact QOU `q_0`-clock `LPI` lock & two-sided coupling bound transfer:
    from `α_LPI = K_q * ξ_q`, proves (1) global `q_0` constancy (`ξ_q = 0`) enforces exact
    `α_LPI = 0`, and (2) an empirical bound `-δ ≤ α_LPI ≤ δ` with `K_q > 0` transfers to
    `-δ ≤ K_q * ξ_q ≤ δ` directly. -/
theorem qou_clock_lpi_coupling_transfer {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {alpha_LPI K_q xi_q delta : R}
    (hlink : alpha_LPI = K_q * xi_q) :
    (xi_q = 0 → alpha_LPI = 0) ∧
    ((-delta ≤ alpha_LPI ∧ alpha_LPI ≤ delta) →
      (-delta ≤ K_q * xi_q ∧ K_q * xi_q ≤ delta)) := by
  constructor
  · intro h0; rw [hlink, h0, mul_zero]
  · intro h; rw [← hlink]; exact h

/-- Exact exterior Gross–Pitaevskii healing-layer & `D4Q31` lattice suppression bound:
    whenever `N * ξ_GP ≤ r` with `0 < N`, `0 < ξ_GP`, proves `N² ξ_GP² ≤ r²`, and under
    QOU's exact `D4Q31` healing-to-lattice law `ξ_GP² = 6 a₀²`, proves `6 N² a₀² ≤ r²`. -/
theorem exterior_healing_layer_suppression {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {r N xi_GP a0 : R}
    (hN : 0 < N) (hxi : 0 < xi_GP) (hext : N * xi_GP ≤ r)
    (hd4 : xi_GP ^ 2 = 6 * a0 ^ 2) :
    N ^ 2 * xi_GP ^ 2 ≤ r ^ 2 ∧ 6 * N ^ 2 * a0 ^ 2 ≤ r ^ 2 := by
  have hNxi_nn : 0 ≤ N * xi_GP := le_of_lt (mul_pos hN hxi)
  have hsq : (N * xi_GP) ^ 2 ≤ r ^ 2 := by nlinarith
  have h1 : N ^ 2 * xi_GP ^ 2 ≤ r ^ 2 := by
    have heq : (N * xi_GP) ^ 2 = N ^ 2 * xi_GP ^ 2 := by ring
    linarith
  refine ⟨h1, ?_⟩
  have h2 : 6 * N ^ 2 * a0 ^ 2 = N ^ 2 * xi_GP ^ 2 := by
    rw [hd4]; ring
  linarith

/-! ### Section 4: Bundled Zero-Global-Instance Tier-2 Bridge Structure & Non-Vacuous `ℤ` Model -/

/-- Bundled Stage-`T2` algebraic bridge uniting eccentric-orbit `LPI` gravitational redshift,
    `Cassini` dual-band `X/Ka` plasma cancellation, and Brans–Dicke `γ_PPN` transfer
    (zero global instances; `F26` explicitly remains OPEN). -/
structure RedshiftShapiroSystem (R : Type*) [CommRing R] where
  a : R
  e : R
  r_p : R
  r_a : R
  f_X : R
  f_Ka : R
  y_X : R
  y_Ka : R
  y_gr : R
  K_pl : R
  h_rp : r_p = a * (1 - e)
  h_ra : r_a = a * (1 + e)
  h_X : f_X ^ 2 * y_X = f_X ^ 2 * y_gr + K_pl
  h_Ka : f_Ka ^ 2 * y_Ka = f_Ka ^ 2 * y_gr + K_pl

/-- Derived bundled consequence: every `RedshiftShapiroSystem` simultaneously
    satisfies eccentric apsidal factorization and exact `X/Ka` solar-corona plasma cancellation. -/
theorem RedshiftShapiroSystem.plasma_free_and_apsidal
    {R : Type*} [CommRing R] (B : RedshiftShapiroSystem R) :
    (B.r_a - B.r_p = 2 * B.a * B.e ∧ B.r_p * B.r_a = B.a ^ 2 * (1 - B.e ^ 2)) ∧
    (B.f_Ka ^ 2 - B.f_X ^ 2) * B.y_gr = B.f_Ka ^ 2 * B.y_Ka - B.f_X ^ 2 * B.y_X := by
  exact ⟨eccentric_orbit_apsidal_geometry B.h_rp B.h_ra,
    (cassini_dual_band_x_ka_plasma_cancellation B.h_X B.h_Ka).1⟩

/-- Concrete non-vacuous `ℤ` model realizing `RedshiftShapiroSystem ℤ`
    (`a = 10, e = 2, f_X = 1, f_Ka = 4, y_gr = 3, K_pl = 16`). -/
def redshiftShapiro_int_model : RedshiftShapiroSystem ℤ where
  a := 10
  e := 2
  r_p := -10
  r_a := 30
  f_X := 1
  f_Ka := 4
  y_X := 19
  y_Ka := 4
  y_gr := 3
  K_pl := 16
  h_rp := by norm_num
  h_ra := by norm_num
  h_X := by norm_num
  h_Ka := by norm_num

end QOU.Gravity.GravitationalRedshiftShapiroBridge
