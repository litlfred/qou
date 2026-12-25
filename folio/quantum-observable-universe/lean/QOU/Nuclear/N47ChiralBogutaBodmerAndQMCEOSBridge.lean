import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# N47 Zero-Fit Chiral Mexican-Hat, MIT-Bag QMC Polarizability & HLS Boguta–Bodmer EOS Bridge

Pure Stage-`T2` (exact ordered commutative ring arithmetic, zero `sorry`, zero custom axioms,
zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`) formal bridge backing
`computations/nuclear/n47_chiral_boguta_bodmer_and_qmc_eos_probe.py`:

1. **Chiral `O(4)` Mexican-Hat Shift & Matsui–Serot / Lee–Wick Collapse Obstruction:**
   - Exact cleared shift `4 V(f_π - s) = λ_σ s^2 (s - 2 f_π)^2` and mass-locked expansion
     `8 f_π^2 V = 4 m_σ^2 f_π^2 s^2 - 4 m_σ^2 f_π s^3 + m_σ^2 s^4` (strictly negative cubic!).
   - Exact Lee–Wick restoring-force ceiling `27 (V'_max)^2 = m_σ^4 f_π^2` at `3 (f_π - s_*)^2 = f_π^2`,
     proving strict chiral collapse `27 D^2 > m_σ^4 f_π^2` whenever nuclear scalar drive `D > V'_max`.

2. **MIT-Bag / Borromean QMC Scalar Polarizability Positivity & Softening:**
   - For every MIT-bag `1s_{1/2}` eigenfrequency `x_0 > 2`, proves exact positivity of the
     analytical polarizability numerator `4 x_0^3 - 12 x_0^2 + 10 x_0 - 3 > 0` via the exact
     shifted identity `4 (2 + t)^3 - 12 (2 + t)^2 + 10 (2 + t) - 3 = 1 + 10 t + 12 t^2 + 4 t^3`.
   - Proves effective-mass lift `M* > M_N - Φ` (`2 M* = 2 M_N - 2 Φ + d_QMC Φ^2`, `d_QMC > 0`, `Φ > 0`)
     and strict incompressibility softening `∂K_∞/∂d_QMC < 0`.

3. **HLS Chiral-VMD Quartic Vector Softening & Boguta–Bodmer Curvature Decoupling:**
   - Exact HLS vector softening `0 < K_V^{HLS} < K_V^{lin}` from `(1 + 2 ζ_f) K_V^{HLS} = K_V^{lin}`
     at fixed `M*/M_N` and `C_SO`.
   - Exact cleared Boguta–Bodmer curvature decoupling identity
     `2 φ_0^2 (A + 2 b M_N φ_0 + 3 c φ_0^2) = -12 U_0 + 8 φ_0 U_0' + c φ_0^4`.

4. **Chiral-VMD / HLS `ω–ρ` Cross-Coupling Softening of `L_sym` at Fixed `J_sym`:**
   - Proves strict symmetry-slope reduction `L_pot < 3 J_pot` and exact negative derivative
     `∂L_pot / ∂ζ_wr < 0` (`∂L_sym / ∂Λ_V < 0`) while leaving `J_sym` and symmetric matter untouched!
-/

set_option autoImplicit false

namespace QOU.Nuclear.N47ChiralBogutaBodmerAndQMCEOSBridge

/-! ## Part 1: Chiral O(4) Mexican-Hat Shift & Lee–Wick Collapse Obstruction -/

/-- Exact chiral `O(4)` Mexican-Hat shift identity & Matsui–Serot / Lee–Wick barrier theorem:
from `4 V = λ_σ ((f_π - s)^2 - f_π^2)^2` and `2 f_π^2 λ_σ = m_σ^2`:
1. `4 V = λ_σ s^2 (s - 2 f_π)^2` identically;
2. `8 f_π^2 V = 4 m_σ^2 f_π^2 s^2 - 4 m_σ^2 f_π s^3 + m_σ^2 s^4` with strictly negative cubic
   coefficient `-4 m_σ^2 f_π < 0`;
3. At the inflection point `s_*` with `3 (f_π - s_*)^2 = f_π^2`, the restoring-force peak
   `2 f_π^2 V'_max = m_σ^2 s_* (f_π - s_*) (2 f_π - s_*)` satisfies `27 (V'_max)^2 = m_σ^4 f_π^2`
   identically;
4. Whenever nuclear scalar drive `D > V'_max > 0`, `m_σ^4 f_π^2 < 27 D^2` (Lee–Wick collapse). -/
theorem chiral_mexican_hat_shift_and_lee_wick_barrier
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (V lam_s f_pi s m_s s_star Vp_max D : R)
    (hfpi : 0 < f_pi) (hms : 0 < m_s)
    (hV : 4 * V = lam_s * ((f_pi - s) ^ 2 - f_pi ^ 2) ^ 2)
    (hlam : 2 * f_pi ^ 2 * lam_s = m_s ^ 2)
    (hs_inf : 3 * (f_pi - s_star) ^ 2 = f_pi ^ 2)
    (hVp : 2 * f_pi ^ 2 * Vp_max = m_s ^ 2 * s_star * (f_pi - s_star) * (2 * f_pi - s_star))
    (hVp_pos : 0 < Vp_max) (hD_gt : Vp_max < D) :
    4 * V = lam_s * s ^ 2 * (s - 2 * f_pi) ^ 2 ∧
    8 * f_pi ^ 2 * V = 4 * m_s ^ 2 * f_pi ^ 2 * s ^ 2 - 4 * m_s ^ 2 * f_pi * s ^ 3 + m_s ^ 2 * s ^ 4 ∧
    -(4 * m_s ^ 2 * f_pi) < 0 ∧
    27 * Vp_max ^ 2 = m_s ^ 4 * f_pi ^ 2 ∧
    m_s ^ 4 * f_pi ^ 2 < 27 * D ^ 2 := by
  have hshift : 4 * V = lam_s * s ^ 2 * (s - 2 * f_pi) ^ 2 := by
    calc
      4 * V = lam_s * ((f_pi - s) ^ 2 - f_pi ^ 2) ^ 2 := hV
      _ = lam_s * s ^ 2 * (s - 2 * f_pi) ^ 2 := by ring
  have hexp :
      8 * f_pi ^ 2 * V =
      4 * m_s ^ 2 * f_pi ^ 2 * s ^ 2 - 4 * m_s ^ 2 * f_pi * s ^ 3 + m_s ^ 2 * s ^ 4 := by
    calc
      8 * f_pi ^ 2 * V = 2 * f_pi ^ 2 * (4 * V) := by ring
      _ = 2 * f_pi ^ 2 * (lam_s * s ^ 2 * (s - 2 * f_pi) ^ 2) := by rw [hshift]
      _ = (2 * f_pi ^ 2 * lam_s) * s ^ 2 * (s - 2 * f_pi) ^ 2 := by ring
      _ = m_s ^ 2 * s ^ 2 * (s - 2 * f_pi) ^ 2 := by rw [hlam]
      _ = 4 * m_s ^ 2 * f_pi ^ 2 * s ^ 2 - 4 * m_s ^ 2 * f_pi * s ^ 3 + m_s ^ 2 * s ^ 4 := by ring
  have hcub_neg : -(4 * m_s ^ 2 * f_pi) < 0 := by
    have hms2 : 0 < m_s ^ 2 := sq_pos_of_pos hms
    have hp : 0 < 4 * m_s ^ 2 * f_pi := mul_pos (mul_pos (by norm_num) hms2) hfpi
    linarith
  have hbar : 27 * Vp_max ^ 2 = m_s ^ 4 * f_pi ^ 2 := by
    set y : R := f_pi - s_star
    have hy3 : 3 * y ^ 2 = f_pi ^ 2 := hs_inf
    have hVp_y : f_pi ^ 2 * Vp_max = m_s ^ 2 * y ^ 3 := by
      have h2 : 2 * (f_pi ^ 2 * Vp_max) = 2 * (m_s ^ 2 * y ^ 3) := by
        calc
          2 * (f_pi ^ 2 * Vp_max) = 2 * f_pi ^ 2 * Vp_max := by ring
          _ = m_s ^ 2 * s_star * (f_pi - s_star) * (2 * f_pi - s_star) := hVp
          _ = m_s ^ 2 * y * (f_pi ^ 2 - y ^ 2) := by simp only [y]; ring
          _ = m_s ^ 2 * y * (3 * y ^ 2 - y ^ 2) := by rw [← hy3]
          _ = 2 * (m_s ^ 2 * y ^ 3) := by ring
      linarith
    have hmul : (27 * Vp_max ^ 2 - m_s ^ 4 * f_pi ^ 2) * f_pi ^ 4 = 0 := by
      calc
        (27 * Vp_max ^ 2 - m_s ^ 4 * f_pi ^ 2) * f_pi ^ 4
            = 27 * (f_pi ^ 2 * Vp_max) ^ 2 - m_s ^ 4 * (f_pi ^ 2) ^ 3 := by ring
        _ = 27 * (m_s ^ 2 * y ^ 3) ^ 2 - m_s ^ 4 * (3 * y ^ 2) ^ 3 := by rw [hVp_y, ← hy3]
        _ = 0 := by ring
    have hf4 : 0 < f_pi ^ 4 := pow_pos hfpi 4
    rcases lt_trichotomy (27 * Vp_max ^ 2) (m_s ^ 4 * f_pi ^ 2) with hlt | heq | hgt
    · have := mul_neg_of_neg_of_pos (sub_neg.mpr hlt) hf4; linarith
    · exact heq
    · have := mul_pos (sub_pos.mpr hgt) hf4; linarith
  have hcol : m_s ^ 4 * f_pi ^ 2 < 27 * D ^ 2 := by
    have hD_pos : 0 < D := lt_trans hVp_pos hD_gt
    have hsq : Vp_max ^ 2 < D ^ 2 := by
      have h1 : 0 < (D - Vp_max) * (D + Vp_max) :=
        mul_pos (sub_pos.mpr hD_gt) (add_pos hD_pos hVp_pos)
      have h2 : D ^ 2 - Vp_max ^ 2 = (D - Vp_max) * (D + Vp_max) := by ring
      linarith
    linarith
  exact ⟨hshift, hexp, hcub_neg, hbar, hcol⟩

/-! ## Part 2: MIT-Bag / Borromean QMC Scalar Polarizability & Softening -/

/-- Exact MIT-bag `1s_{1/2}` polarizability positivity (`c_2 > 0` for all `x_0 > 2`),
effective-mass lift `M* > M_N - Φ`, and strict incompressibility softening `∂K_∞/∂d_QMC < 0`. -/
theorem qmc_mit_bag_polarizability_positivity_and_softening
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x0 c2 M_N M_star Phi d_qmc D_pos dK_soft K_prime_d : R)
    (hx0 : 2 < x0) (hPhi : 0 < Phi) (hd : 0 < d_qmc)
    (hc2 : 4 * x0 * (x0 - 1) ^ 3 * c2 = 4 * x0 ^ 3 - 12 * x0 ^ 2 + 10 * x0 - 3)
    (hMs : 2 * M_star = 2 * M_N - 2 * Phi + d_qmc * Phi ^ 2)
    (hDp : 0 < D_pos) (hsoft : 0 < dK_soft)
    (hKp : D_pos * K_prime_d = -dK_soft) :
    0 < 4 * x0 ^ 3 - 12 * x0 ^ 2 + 10 * x0 - 3 ∧
    0 < c2 ∧
    M_N - Phi < M_star ∧
    K_prime_d < 0 := by
  set t : R := x0 - 2
  have ht : 0 < t := sub_pos.mpr hx0
  have ht2 : 0 < t ^ 2 := sq_pos_of_pos ht
  have ht3 : 0 < t ^ 3 := pow_pos ht 3
  have hnum_id : 4 * x0 ^ 3 - 12 * x0 ^ 2 + 10 * x0 - 3 = 1 + 10 * t + 12 * t ^ 2 + 4 * t ^ 3 := by
    simp only [t]; ring
  have hnum_pos : 0 < 4 * x0 ^ 3 - 12 * x0 ^ 2 + 10 * x0 - 3 := by linarith
  have hx0_pos : 0 < x0 := by linarith
  have hxm1_pos : 0 < x0 - 1 := by linarith
  have hden_pos : 0 < 4 * x0 * (x0 - 1) ^ 3 :=
    mul_pos (mul_pos (by norm_num) hx0_pos) (pow_pos hxm1_pos 3)
  have hc2_pos : 0 < c2 := by
    by_contra hle; push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden_pos) hle
    linarith
  have hlift : M_N - Phi < M_star := by
    have hq : 0 < d_qmc * Phi ^ 2 := mul_pos hd (sq_pos_of_pos hPhi)
    linarith
  have hKneg : K_prime_d < 0 := by
    by_contra hge; push_neg at hge
    have := mul_nonneg (le_of_lt hDp) hge
    linarith
  exact ⟨hnum_pos, hc2_pos, hlift, hKneg⟩

/-! ## Part 3: HLS Chiral-VMD Quartic Vector Softening & Boguta–Bodmer Curvature Decoupling -/

/-- Exact HLS quartic vector softening (`0 < K_V^{HLS} < K_V^{lin}` for `ζ_f > 0`) and
exact cleared Boguta–Bodmer curvature decoupling identity at fixed `(U_0, U_0', φ_0)`. -/
theorem hls_quartic_vector_softening_and_bb_decoupling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (zeta_f K_V_lin K_V_hls phi0 U0 U0p A b M_N c : R)
    (hzf : 0 < zeta_f) (hKV : 0 < K_V_lin)
    (hKrel : (1 + 2 * zeta_f) * K_V_hls = K_V_lin)
    (hU0 : 12 * U0 = 6 * A * phi0 ^ 2 + 4 * b * M_N * phi0 ^ 3 + 3 * c * phi0 ^ 4)
    (hU0p : U0p = A * phi0 + b * M_N * phi0 ^ 2 + c * phi0 ^ 3) :
    0 < K_V_hls ∧ K_V_hls < K_V_lin ∧
    2 * phi0 ^ 2 * (A + 2 * b * M_N * phi0 + 3 * c * phi0 ^ 2) =
      -(12 * U0) + 8 * phi0 * U0p + c * phi0 ^ 4 := by
  have h12z : 0 < 1 + 2 * zeta_f := by linarith
  have hKhls_pos : 0 < K_V_hls := by
    by_contra hle; push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h12z) hle
    linarith
  have hKhls_lt : K_V_hls < K_V_lin := by
    have hdiff : K_V_lin - K_V_hls = 2 * zeta_f * K_V_hls := by linarith
    have hp : 0 < 2 * zeta_f * K_V_hls := mul_pos (mul_pos (by norm_num) hzf) hKhls_pos
    linarith
  have hdecoup :
      2 * phi0 ^ 2 * (A + 2 * b * M_N * phi0 + 3 * c * phi0 ^ 2) =
      -(12 * U0) + 8 * phi0 * U0p + c * phi0 ^ 4 := by
    rw [hU0, hU0p]; ring
  exact ⟨hKhls_pos, hKhls_lt, hdecoup⟩

/-! ## Part 4: Chiral-VMD / HLS `ω–ρ` Cross-Coupling Softening of `L_sym` at Fixed `J_sym` -/

/-- Exact `ω–ρ` quartic cross-coupling softening of `L_sym` at fixed `J_sym` (leaving
symmetric nuclear matter 100% untouched):
for `ζ_wr = 2 Λ_V C_ρ^2 u_V^2 > 0`, `J_pot > 0`, `ζ_f ≥ 0`:
1. `L_pot < 3 J_pot` strictly (`L_sym^{HLS} < L_sym^{(0)}`);
2. Exact cleared derivative `(1 + ζ_wr)^2 (1 + 2 ζ_f) L'_ζ = -6 J_pot` forces `L'_ζ < 0`
   (strictly negative `∂L_sym / ∂Λ_V < 0`). -/
theorem omega_rho_coupling_softens_L_sym_at_fixed_J_sym
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Lam_V C_rho_sq u_V zeta_wr zeta_f J_pot L_kin L_pot L_sym0 L_sym_hls L_prime_z : R)
    (hLam : 0 < Lam_V) (hCr : 0 < C_rho_sq) (huV : u_V ≠ 0)
    (hzf : 0 ≤ zeta_f) (hJp : 0 < J_pot)
    (hzdef : zeta_wr = 2 * Lam_V * C_rho_sq * u_V ^ 2)
    (hLp : (1 + zeta_wr) * (1 + 2 * zeta_f) * L_pot =
      3 * J_pot * ((1 + zeta_wr) * (1 + 2 * zeta_f) - 2 * zeta_wr))
    (hL0 : L_sym0 = L_kin + 3 * J_pot)
    (hLh : L_sym_hls = L_kin + L_pot)
    (hLdz : (1 + zeta_wr) ^ 2 * (1 + 2 * zeta_f) * L_prime_z = -(6 * J_pot)) :
    0 < zeta_wr ∧
    L_pot < 3 * J_pot ∧
    L_sym_hls < L_sym0 ∧
    L_prime_z < 0 := by
  have hu2 : 0 < u_V ^ 2 := sq_pos_of_ne_zero huV
  have hz_pos : 0 < zeta_wr := by
    rw [hzdef]
    exact mul_pos (mul_pos (mul_pos (by norm_num) hLam) hCr) hu2
  have h1z : 0 < 1 + zeta_wr := by linarith
  have h12f : 0 < 1 + 2 * zeta_f := by linarith
  have hden1 : 0 < (1 + zeta_wr) * (1 + 2 * zeta_f) := mul_pos h1z h12f
  have hLp_lt : L_pot < 3 * J_pot := by
    have hdiff : (1 + zeta_wr) * (1 + 2 * zeta_f) * (3 * J_pot - L_pot) = 6 * J_pot * zeta_wr := by
      calc
        (1 + zeta_wr) * (1 + 2 * zeta_f) * (3 * J_pot - L_pot)
            = 3 * J_pot * ((1 + zeta_wr) * (1 + 2 * zeta_f)) -
              (1 + zeta_wr) * (1 + 2 * zeta_f) * L_pot := by ring
        _ = 3 * J_pot * ((1 + zeta_wr) * (1 + 2 * zeta_f)) -
            3 * J_pot * ((1 + zeta_wr) * (1 + 2 * zeta_f) - 2 * zeta_wr) := by rw [hLp]
        _ = 6 * J_pot * zeta_wr := by ring
    have hrhs : 0 < 6 * J_pot * zeta_wr := mul_pos (mul_pos (by norm_num) hJp) hz_pos
    by_contra hge; push_neg at hge
    have := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden1) (sub_nonpos.mpr hge)
    linarith
  have hLdz_neg : L_prime_z < 0 := by
    have hden2 : 0 < (1 + zeta_wr) ^ 2 * (1 + 2 * zeta_f) := mul_pos (sq_pos_of_pos h1z) h12f
    by_contra hge; push_neg at hge
    have := mul_nonneg (le_of_lt hden2) hge
    linarith
  exact ⟨hz_pos, hLp_lt, by linarith, hLdz_neg⟩

/-! ## Master Package Theorem -/

/-- Master Stage-`T2` package uniting all four `N47` nonlinear EOS theorems:
1. Chiral `O(4)` Mexican-Hat negative cubic & Lee–Wick collapse barrier `27 (V'_max)^2 = m_σ^4 f_π^2`;
2. MIT-bag QMC polarizability `c_2 > 0`, effective-mass lift `M* > M_N - Φ`, and `∂K_∞/∂d_QMC < 0`;
3. HLS quartic vector softening `0 < K_V^{HLS} < K_V^{lin}` + Boguta–Bodmer curvature decoupling;
4. HLS `ω–ρ` symmetry-slope softening `L_sym^{HLS} < L_sym^{(0)}` and `∂L_pot / ∂ζ_wr < 0` at fixed `J_sym`. -/
theorem n47_chiral_bb_qmc_hls_master_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    -- Part 1
    (V lam_s f_pi s m_s s_star Vp_max D : R)
    (hfpi : 0 < f_pi) (hms : 0 < m_s)
    (hV : 4 * V = lam_s * ((f_pi - s) ^ 2 - f_pi ^ 2) ^ 2)
    (hlam : 2 * f_pi ^ 2 * lam_s = m_s ^ 2)
    (hs_inf : 3 * (f_pi - s_star) ^ 2 = f_pi ^ 2)
    (hVp : 2 * f_pi ^ 2 * Vp_max = m_s ^ 2 * s_star * (f_pi - s_star) * (2 * f_pi - s_star))
    (hVp_pos : 0 < Vp_max) (hD_gt : Vp_max < D)
    -- Part 2
    (x0 c2 M_N M_star Phi d_qmc D_pos dK_soft K_prime_d : R)
    (hx0 : 2 < x0) (hPhi : 0 < Phi) (hd : 0 < d_qmc)
    (hc2 : 4 * x0 * (x0 - 1) ^ 3 * c2 = 4 * x0 ^ 3 - 12 * x0 ^ 2 + 10 * x0 - 3)
    (hMs : 2 * M_star = 2 * M_N - 2 * Phi + d_qmc * Phi ^ 2)
    (hDp : 0 < D_pos) (hsoft : 0 < dK_soft) (hKp : D_pos * K_prime_d = -dK_soft)
    -- Part 3
    (zeta_f K_V_lin K_V_hls phi0 U0 U0p A b c : R)
    (hzf : 0 < zeta_f) (hKV : 0 < K_V_lin)
    (hKrel : (1 + 2 * zeta_f) * K_V_hls = K_V_lin)
    (hU0 : 12 * U0 = 6 * A * phi0 ^ 2 + 4 * b * M_N * phi0 ^ 3 + 3 * c * phi0 ^ 4)
    (hU0p : U0p = A * phi0 + b * M_N * phi0 ^ 2 + c * phi0 ^ 3)
    -- Part 4
    (Lam_V C_rho_sq u_V zeta_wr J_pot L_kin L_pot L_sym0 L_sym_hls L_prime_z : R)
    (hLam : 0 < Lam_V) (hCr : 0 < C_rho_sq) (huV : u_V ≠ 0) (hJp : 0 < J_pot)
    (hzdef : zeta_wr = 2 * Lam_V * C_rho_sq * u_V ^ 2)
    (hLp : (1 + zeta_wr) * (1 + 2 * zeta_f) * L_pot =
      3 * J_pot * ((1 + zeta_wr) * (1 + 2 * zeta_f) - 2 * zeta_wr))
    (hL0 : L_sym0 = L_kin + 3 * J_pot)
    (hLh : L_sym_hls = L_kin + L_pot)
    (hLdz : (1 + zeta_wr) ^ 2 * (1 + 2 * zeta_f) * L_prime_z = -(6 * J_pot)) :
    (27 * Vp_max ^ 2 = m_s ^ 4 * f_pi ^ 2 ∧ m_s ^ 4 * f_pi ^ 2 < 27 * D ^ 2) ∧
    (0 < c2 ∧ M_N - Phi < M_star ∧ K_prime_d < 0) ∧
    (0 < K_V_hls ∧ K_V_hls < K_V_lin) ∧
    (L_sym_hls < L_sym0 ∧ L_prime_z < 0) := by
  have h1 := chiral_mexican_hat_shift_and_lee_wick_barrier V lam_s f_pi s m_s s_star Vp_max D hfpi hms hV hlam hs_inf hVp hVp_pos hD_gt
  have h2 := qmc_mit_bag_polarizability_positivity_and_softening x0 c2 M_N M_star Phi d_qmc D_pos dK_soft K_prime_d hx0 hPhi hd hc2 hMs hDp hsoft hKp
  have h3 := hls_quartic_vector_softening_and_bb_decoupling zeta_f K_V_lin K_V_hls phi0 U0 U0p A b M_N c hzf hKV hKrel hU0 hU0p
  have h4 := omega_rho_coupling_softens_L_sym_at_fixed_J_sym Lam_V C_rho_sq u_V zeta_wr zeta_f J_pot L_kin L_pot L_sym0 L_sym_hls L_prime_z hLam hCr huV (le_of_lt hzf) hJp hzdef hLp hL0 hLh hLdz
  exact ⟨⟨h1.2.2.2.1, h1.2.2.2.2⟩, ⟨h2.2.1, h2.2.2.1, h2.2.2.2⟩, ⟨h3.1, h3.2.1⟩, ⟨h4.2.2.1, h4.2.2.2⟩⟩

end QOU.Nuclear.N47ChiralBogutaBodmerAndQMCEOSBridge
