/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Zero-Fit `N43` Wave-4: Neutron-Star RMF Equation of State, Causality, Direct-URCA & TOV/GW170817

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`, `0` `[Field]`, `0` `Classical`, `0 sorry`, `0` custom
axioms, `0` empirical literals) of the exact thermodynamic, causality, beta-equilibrium,
direct-URCA, relativistic TOV, and GW170817 tidal deformability laws backing
`neutron_star_rmf_eos_tov_probe.py`:

1. **§1 — Exact QHD-I RMF Thermodynamic Identity (`P + ε = ρ μ`) & Hugenholtz–Van Hove Theorem (`[CommRing R]`):**
   - Exact scalar-energy cancellation in `P + ε = ρ μ` for symmetric nuclear matter, yielding
     the Hugenholtz–Van Hove saturation theorem `P = 0 → ε = ρ μ`.
   - Exact four-species (`n, p, e, μ`) asymmetric RMF thermodynamic identity with isovector
     `ρ`-meson field `V_ρ`, and exact beta-equilibrium + charge-neutrality reduction
     `P_tot + ε_tot = (ρ_n + ρ_p) μ_n`.
   - Exact linear symmetry-energy slope identity `L = L_kin + 3 J_ρ` for linear `ρ`-meson
     coupling (`J_ρ ∝ ρ`).

2. **§2 — Beta-Equilibrium Electron Chemical Potential & Direct-URCA Threshold (`Y_p ≥ 1/9`):**
   - Exact electron chemical potential balance `μ_e = (E_{Fn}^* - E_{Fp}^*) + 2 V_ρ` showing
     that positive isovector repulsion `V_ρ > 0` strictly raises `μ_e`.
   - Pure ordered-ring proof of the Lattimer–Pethick–Prakash–Haensel (1991) direct-URCA
     momentum-triangle threshold in `npe` matter: `k_{Fn} ≤ 2 k_{Fp} ↔ ρ_n ≤ 8 ρ_p ↔ 1 ≤ 9 Y_p`,
     plus strict upward shift of the threshold when muons are populated (`k_{Fe} < k_{Fp}`).

3. **§3 — Global Relativistic Causality (`P < ε`, `c_s^2 < 1`) & Vector-Dominance Asymptotics:**
   - Exact identity `ε - P = (ε_kin - P_kin) + 2 ε_s` showing that BOTH isoscalar vector (`ω`)
     and isovector (`ρ`) repulsion cancel identically in `ε - P`.
   - Strict global causality `P < ε` and differential sound-speed bound `dP < dε` (`c_s^2 < 1`)
     at arbitrarily high density, alongside the cleared Zel'dovich stiff-limit approach as
     vector repulsion dominates.

4. **§4 — Relativistic TOV Steepening & GW170817 Tidal Deformability `R^5` Scaling:**
   - Strict positivity of `-dP/dr` outside the Schwarzschild horizon `2 m < r`, and strict
     GR self-gravitation steepening `(ε + P)(m + 4 π r^3 P) > ε m`.
   - Exact cleared `R^5` scaling law `Λ_1 k_{2,2} R_2^5 = Λ_2 k_{2,1} R_1^5` at fixed stellar
     mass and strict antitonicity of `Λ` in compactness `C = G M / (R c^2)`.

-- Ref: [tolman1939] R. C. Tolman, Phys. Rev. 55 (1939) 364–373
-- Ref: [oppenheimer-volkoff1939] J. R. Oppenheimer, G. M. Volkoff, Phys. Rev. 55 (1939) 374–381
-- Ref: [walecka1974] J. D. Walecka, Ann. Phys. (N.Y.) 83 (1974) 491–529
-- Ref: [serot-walecka1986] B. D. Serot, J. D. Walecka, Adv. Nucl. Phys. 16 (1986) 1–327
-- Ref: [lattimer1991-durca] J. M. Lattimer, C. J. Pethick, M. Prakash, P. Haensel, Phys. Rev. Lett. 66 (1991) 2701
-- Ref: [hinderer2008] T. Hinderer, Astrophys. J. 677 (2008) 1216–1220
-- Ref: [abbott2018-gw170817] B. P. Abbott et al. (LIGO/Virgo), Phys. Rev. Lett. 121 (2018) 161101
-- Ref: [riley2021-nicer] T. E. Riley et al., Astrophys. J. Lett. 918 (2021) L27; M. C. Miller et al., L28
-- Ref: [fonseca2021-j0740] E. Fonseca et al., Astrophys. J. Lett. 915 (2021) L12
-/

set_option autoImplicit false

namespace QOU.Nuclear.NeutronStarRMFEosAndCausality

/-! ## §1. Exact QHD-I RMF Thermodynamic Identities & Hugenholtz–Van Hove Theorem -/

section RmfThermodynamics

variable {R : Type*} [CommRing R]

/-- Symmetric QHD-I RMF thermodynamic identity `P + ε = ρ μ`:
from ideal relativistic Fermi gas thermodynamics `P_kin + ε_kin = ρ E_F*` and vector potential
`2 ε_v = ρ V_0`, the scalar field energy `ε_s` cancels identically in `P + ε`. -/
theorem qhd1_symmetric_thermodynamic_identity
    {rho Ef_star V0 eps_kin P_kin eps_s eps_v : R}
    (hfermi : P_kin + eps_kin = rho * Ef_star)
    (hvec : 2 * eps_v = rho * V0) :
    (P_kin - eps_s + eps_v) + (eps_kin + eps_s + eps_v) = rho * (Ef_star + V0) := by
  linear_combination hfermi + hvec

/-- Exact Hugenholtz–Van Hove saturation theorem for QHD-I RMF:
at mechanical saturation (`P = P_kin - ε_s + ε_v = 0`), the total energy density equals
`ρ * μ` (`ε = ρ * (E_F* + V_0)`), so the energy per baryon equals the chemical potential. -/
theorem qhd1_hugenholtz_van_hove_saturation
    {rho Ef_star V0 eps_kin P_kin eps_s eps_v : R}
    (hfermi : P_kin + eps_kin = rho * Ef_star)
    (hvec : 2 * eps_v = rho * V0)
    (hsat : P_kin - eps_s + eps_v = 0) :
    eps_kin + eps_s + eps_v = rho * (Ef_star + V0) := by
  have hthermo := qhd1_symmetric_thermodynamic_identity (eps_s := eps_s) hfermi hvec
  linear_combination hthermo - hsat

/-- Exact four-species (`n, p, e, μ`) asymmetric RMF thermodynamic identity with isoscalar `ω`
and isovector `ρ` vector fields: both `ε_s` cancels and `2 (ε_v + ε_ρ)` reproduces the vector
chemical-potential shift `ρ_n (V_0 + V_ρ) + ρ_p (V_0 - V_ρ)`. -/
theorem qhd1_npeu_thermodynamic_identity
    {rho_n rho_p rho_e rho_mu Efn Efp mu_e mu_mu V0 Vrho
      ekn pkn ekp pkp eke pke ekmu pkmu eps_s eps_v eps_rho : R}
    (hn : pkn + ekn = rho_n * Efn)
    (hp : pkp + ekp = rho_p * Efp)
    (he : pke + eke = rho_e * mu_e)
    (hmu : pkmu + ekmu = rho_mu * mu_mu)
    (hv : 2 * eps_v = (rho_n + rho_p) * V0)
    (hrho : 2 * eps_rho = (rho_n - rho_p) * Vrho) :
    (pkn + pkp + pke + pkmu - eps_s + eps_v + eps_rho) +
        (ekn + ekp + eke + ekmu + eps_s + eps_v + eps_rho) =
      rho_n * (Efn + V0 + Vrho) + rho_p * (Efp + V0 - Vrho) +
        rho_e * mu_e + rho_mu * mu_mu := by
  linear_combination hn + hp + he + hmu + hv + hrho

/-- Exact beta-equilibrium and charge-neutrality collapse:
when `μ_n = μ_p + μ_e`, `μ_μ = μ_e`, and `ρ_p = ρ_e + ρ_μ`, the four-species Gibbs–Duhem sum
reduces identically to single-component baryon thermodynamics `(ρ_n + ρ_p) * μ_n`. -/
theorem beta_equilibrium_single_mu_collapse
    {rho_n rho_p rho_e rho_mu mu_n mu_p mu_e mu_mu : R}
    (hbeta : mu_n = mu_p + mu_e)
    (hmuon : mu_mu = mu_e)
    (hneut : rho_p = rho_e + rho_mu) :
    rho_n * mu_n + rho_p * mu_p + rho_e * mu_e + rho_mu * mu_mu =
      (rho_n + rho_p) * mu_n := by
  rw [hbeta, hmuon, hneut]
  ring

/-- Combined `npeμ` stellar thermodynamic identity `P_tot + ε_tot = ρ_B μ_n` in beta equilibrium. -/
theorem neutron_star_npeu_euler_identity
    {rho_n rho_p rho_e rho_mu Efn Efp mu_e mu_mu V0 Vrho
      ekn pkn ekp pkp eke pke ekmu pkmu eps_s eps_v eps_rho : R}
    (hn : pkn + ekn = rho_n * Efn)
    (hp : pkp + ekp = rho_p * Efp)
    (he : pke + eke = rho_e * mu_e)
    (hmu : pkmu + ekmu = rho_mu * mu_mu)
    (hv : 2 * eps_v = (rho_n + rho_p) * V0)
    (hrho : 2 * eps_rho = (rho_n - rho_p) * Vrho)
    (hbeta : Efn + V0 + Vrho = (Efp + V0 - Vrho) + mu_e)
    (hmuon : mu_mu = mu_e)
    (hneut : rho_p = rho_e + rho_mu) :
    (pkn + pkp + pke + pkmu - eps_s + eps_v + eps_rho) +
        (ekn + ekp + eke + ekmu + eps_s + eps_v + eps_rho) =
      (rho_n + rho_p) * (Efn + V0 + Vrho) := by
  rw [qhd1_npeu_thermodynamic_identity hn hp he hmu hv hrho]
  exact beta_equilibrium_single_mu_collapse hbeta hmuon hneut

/-- Exact beta-equilibrium electron chemical potential balance:
`μ_e = (E_{Fn}^* - E_{Fp}^*) + 2 V_ρ`, isolating the isoscalar cancellation of `V_0` and
the constructive factor `2 V_ρ` from the isovector `ρ`-meson field. -/
theorem beta_equilibrium_electron_mu_balance
    {Efn Efp V0 Vrho mu_e : R}
    (hbeta : Efn + V0 + Vrho = (Efp + V0 - Vrho) + mu_e) :
    mu_e = (Efn - Efp) + 2 * Vrho := by
  linear_combination -hbeta

/-- Exact cancellation of both isoscalar (`ω`) and isovector (`ρ`) vector energies in `ε - P`:
for all densities and proton fractions, `ε - P = (ε_kin - P_kin) + 2 ε_s`. -/
theorem qhd1_energy_minus_pressure_vector_cancellation
    (eps_kin P_kin eps_s eps_v eps_rho : R) :
    (eps_kin + eps_s + eps_v + eps_rho) - (P_kin - eps_s + eps_v + eps_rho) =
      (eps_kin - P_kin) + 2 * eps_s := by
  ring

/-- Exact linear `ρ`-meson symmetry-energy slope identity:
if `J = J_kin + J_ρ` with `L_ρ = 3 J_ρ` (since `J_ρ ∝ ρ`), then `L = L_kin + 3 J_ρ` and
`L - 3 J = L_kin - 3 J_kin` (independent of the `ρ`-meson coupling!). -/
theorem symmetry_slope_rho_linear_identity
    (J_kin J_rho L_kin : R) :
    (L_kin + 3 * J_rho) - 3 * (J_kin + J_rho) = L_kin - 3 * J_kin := by
  ring

/-- Exact cleared GW170817 tidal deformability `R^5` scaling law at fixed stellar mass over any
commutative ring: from `3 Λ_i C_i^5 = 2 k_{2,i}` and `C_i R_i = G_M`, we obtain
`6 * (Λ_1 * k_{2,2} * R_2^5) * G_M^5 = 6 * (Λ_2 * k_{2,1} * R_1^5) * G_M^5`. -/
theorem tidal_deformability_radius_fifth_power_cleared
    {Lam1 Lam2 k2_1 k2_2 C1 C2 R1 R2 GM : R}
    (hL1 : 3 * Lam1 * C1 ^ 5 = 2 * k2_1)
    (hL2 : 3 * Lam2 * C2 ^ 5 = 2 * k2_2)
    (hC1 : C1 * R1 = GM)
    (hC2 : C2 * R2 = GM) :
    6 * ((Lam1 * k2_2 * R2 ^ 5) * GM ^ 5) = 6 * ((Lam2 * k2_1 * R1 ^ 5) * GM ^ 5) := by
  have h1 : 3 * Lam1 * GM ^ 5 = 2 * k2_1 * R1 ^ 5 := by
    calc 3 * Lam1 * GM ^ 5
        = 3 * Lam1 * (C1 * R1) ^ 5 := by rw [hC1]
      _ = (3 * Lam1 * C1 ^ 5) * R1 ^ 5 := by ring
      _ = 2 * k2_1 * R1 ^ 5 := by rw [hL1]
  have h2 : 3 * Lam2 * GM ^ 5 = 2 * k2_2 * R2 ^ 5 := by
    calc 3 * Lam2 * GM ^ 5
        = 3 * Lam2 * (C2 * R2) ^ 5 := by rw [hC2]
      _ = (3 * Lam2 * C2 ^ 5) * R2 ^ 5 := by ring
      _ = 2 * k2_2 * R2 ^ 5 := by rw [hL2]
  have h3 : (3 * Lam1 * GM ^ 5) * (2 * k2_2 * R2 ^ 5) =
      (2 * k2_1 * R1 ^ 5) * (3 * Lam2 * GM ^ 5) := by
    rw [h1, h2]
  linear_combination h3

end RmfThermodynamics

/-! ## §2. Ordered-Ring Direct-URCA Threshold, Causality, TOV Steepening & Tidal Monotonicity -/

section OrderedAstrophysics

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Exact cleared `R^5` tidal scaling law over any strict ordered ring (`6 ≠ 0` automatic):
from `3 Λ_i C_i^5 = 2 k_{2,i}`, `C_i R_i = G_M`, and `0 < G_M`, proves
`Λ_1 * k_{2,2} * R_2^5 = Λ_2 * k_{2,1} * R_1^5`. -/
theorem tidal_deformability_radius_fifth_power_eq
    {Lam1 Lam2 k2_1 k2_2 C1 C2 R1 R2 GM : R}
    (hGM : 0 < GM)
    (hL1 : 3 * Lam1 * C1 ^ 5 = 2 * k2_1)
    (hL2 : 3 * Lam2 * C2 ^ 5 = 2 * k2_2)
    (hC1 : C1 * R1 = GM)
    (hC2 : C2 * R2 = GM) :
    Lam1 * k2_2 * R2 ^ 5 = Lam2 * k2_1 * R1 ^ 5 := by
  have h1 : 3 * Lam1 * GM ^ 5 = 2 * k2_1 * R1 ^ 5 := by
    calc 3 * Lam1 * GM ^ 5
        = 3 * Lam1 * (C1 * R1) ^ 5 := by rw [hC1]
      _ = (3 * Lam1 * C1 ^ 5) * R1 ^ 5 := by ring
      _ = 2 * k2_1 * R1 ^ 5 := by rw [hL1]
  have h2 : 3 * Lam2 * GM ^ 5 = 2 * k2_2 * R2 ^ 5 := by
    calc 3 * Lam2 * GM ^ 5
        = 3 * Lam2 * (C2 * R2) ^ 5 := by rw [hC2]
      _ = (3 * Lam2 * C2 ^ 5) * R2 ^ 5 := by ring
      _ = 2 * k2_2 * R2 ^ 5 := by rw [hL2]
  have h3 : (3 * Lam1 * GM ^ 5) * (2 * k2_2 * R2 ^ 5) =
      (2 * k2_1 * R1 ^ 5) * (3 * Lam2 * GM ^ 5) := by
    rw [h1, h2]
  have hGM5 : 0 < 6 * GM ^ 5 := by positivity
  have hdiff : (6 * GM ^ 5) * (Lam1 * k2_2 * R2 ^ 5 - Lam2 * k2_1 * R1 ^ 5) = 0 := by
    linear_combination h3
  rcases mul_eq_zero.mp hdiff with hzero | hres
  · exfalso; linarith
  · linarith

/-- Exact Lattimer–Pethick–Prakash–Haensel (1991) direct-URCA proton-fraction threshold in
pure `npe` matter (`k_{Fe} = k_{Fp}`, `ρ_i = c k_{Fi}^3` with `0 < c`):
the momentum triangle condition `k_{Fn} ≤ 2 k_{Fp}` is equivalent to `ρ_n ≤ 8 ρ_p`,
i.e. `ρ_n + ρ_p ≤ 9 ρ_p` (`Y_p ≥ 1/9`). -/
theorem direct_urca_npe_one_ninth_threshold
    {c kfn kfp rho_n rho_p : R}
    (hc : 0 < c) (hkfn : 0 ≤ kfn) (hkfp : 0 ≤ kfp)
    (hrn : rho_n = c * kfn ^ 3) (hrp : rho_p = c * kfp ^ 3) :
    kfn ≤ 2 * kfp ↔ rho_n + rho_p ≤ 9 * rho_p := by
  constructor
  · intro hle
    have hcube : kfn ^ 3 ≤ (2 * kfp) ^ 3 := by
      have hsq : kfn ^ 2 ≤ (2 * kfp) ^ 2 := by nlinarith
      nlinarith
    have h8 : kfn ^ 3 ≤ 8 * kfp ^ 3 := by linarith [show (2 * kfp) ^ 3 = 8 * kfp ^ 3 by ring]
    rw [hrn, hrp]
    nlinarith
  · intro hrho
    by_contra hnot
    have hgt : 2 * kfp < kfn := not_le.mp hnot
    have hsq : (2 * kfp) ^ 2 < kfn ^ 2 := by nlinarith
    have hcube : (2 * kfp) ^ 3 < kfn ^ 3 := by nlinarith
    have h8 : 8 * kfp ^ 3 < kfn ^ 3 := by linarith [show (2 * kfp) ^ 3 = 8 * kfp ^ 3 by ring]
    rw [hrn, hrp] at hrho
    nlinarith

/-- Muon-induced upward shift of the direct-URCA threshold:
when muons are populated (`0 ≤ k_{Fe} < k_{Fp}`), the momentum sum `k_{Fp} + k_{Fe}` is
strictly smaller than `2 k_{Fp}`, so direct-URCA (`k_{Fn} ≤ k_{Fp} + k_{Fe}`) requires
strictly `ρ_n + ρ_p < 9 ρ_p` (`Y_p > 1/9`). -/
theorem direct_urca_muon_raises_threshold_above_one_ninth
    {c kfn kfp kfe rho_n rho_p : R}
    (hc : 0 < c) (hkfn : 0 ≤ kfn) (hkfe : 0 ≤ kfe) (hmuon : kfe < kfp)
    (htri : kfn ≤ kfp + kfe)
    (hrn : rho_n = c * kfn ^ 3) (hrp : rho_p = c * kfp ^ 3) :
    rho_n + rho_p < 9 * rho_p := by
  have hkfp : 0 < kfp := by linarith
  have hlt : kfn < 2 * kfp := by linarith
  have hsq : kfn ^ 2 < (2 * kfp) ^ 2 := by nlinarith
  have hcube : kfn ^ 3 < (2 * kfp) ^ 3 := by nlinarith
  have h8 : kfn ^ 3 < 8 * kfp ^ 3 := by linarith [show (2 * kfp) ^ 3 = 8 * kfp ^ 3 by ring]
  rw [hrn, hrp]
  nlinarith

/-- Positive isovector `ρ`-meson repulsion (`0 < V_ρ`) strictly increases the beta-equilibrium
electron chemical potential `μ_e` above the pure kinetic Fermi-energy difference `E_{Fn}^* - E_{Fp}^*`. -/
theorem isovector_rho_raises_electron_mu
    {Efn Efp V0 Vrho mu_e : R}
    (hVrho : 0 < Vrho)
    (hbeta : Efn + V0 + Vrho = (Efp + V0 - Vrho) + mu_e) :
    Efn - Efp < mu_e := by
  have hbal := beta_equilibrium_electron_mu_balance hbeta
  linarith

/-- Ideal relativistic Fermi gas strict subluminality:
from `3 P_kin ≤ ε_kin` and `0 < ε_kin`, proves `P_kin < ε_kin`. -/
theorem fermi_gas_pressure_lt_energy
    {eps_kin P_kin : R}
    (heps : 0 < eps_kin) (hrel : 3 * P_kin ≤ eps_kin) :
    P_kin < eps_kin := by
  linarith

/-- Global relativistic causality of QHD-I RMF (`P < ε` at ALL densities):
whenever the relativistic Fermi gas satisfies `P_kin < ε_kin` and the scalar potential energy
is non-negative (`0 ≤ ε_s`), total pressure is strictly below total energy density regardless
of the magnitude of the vector repulsion `ε_v + ε_ρ`. -/
theorem qhd1_global_pressure_lt_energy
    {eps_kin P_kin eps_s eps_v eps_rho : R}
    (hfermi : P_kin < eps_kin) (hs : 0 ≤ eps_s) :
    P_kin - eps_s + eps_v + eps_rho < eps_kin + eps_s + eps_v + eps_rho := by
  have hdiff := qhd1_energy_minus_pressure_vector_cancellation eps_kin P_kin eps_s eps_v eps_rho
  linarith

/-- Positive-pressure barotropic causal window `0 < P < ε` in dense QHD-I RMF matter
whenever `ε_s < P_kin + ε_v + ε_ρ` and `P_kin < ε_kin`, `0 ≤ ε_s`. -/
theorem qhd1_barotropic_causal_window
    {eps_kin P_kin eps_s eps_v eps_rho : R}
    (hfermi : P_kin < eps_kin) (hs : 0 ≤ eps_s)
    (hposP : eps_s < P_kin + eps_v + eps_rho) :
    0 < P_kin - eps_s + eps_v + eps_rho ∧
      P_kin - eps_s + eps_v + eps_rho < eps_kin + eps_s + eps_v + eps_rho := by
  refine ⟨by linarith, qhd1_global_pressure_lt_energy hfermi hs⟩

/-- Strict differential subluminal sound speed `c_s^2 = dP / dε < 1` (`dP < dε`) in QHD-I RMF:
along any compression step with `dP_kin < dε_kin` and `0 ≤ dε_s`, the vector increments
`dε_v + dε_ρ` enter `dP` and `dε` equally, keeping `dP < dε` strictly at all densities. -/
theorem qhd1_differential_sound_speed_subluminal
    {deps_kin dP_kin deps_s deps_v deps_rho : R}
    (hfermi : dP_kin < deps_kin) (hds : 0 ≤ deps_s) :
    dP_kin - deps_s + deps_v + deps_rho < deps_kin + deps_s + deps_v + deps_rho := by
  linarith

/-- Cleared Zel'dovich stiff-limit monotonicity: adding positive vector repulsion `Δε_v > 0`
at fixed `(ε, P)` with `0 < P < ε` strictly increases the ratio `P / ε` toward `1⁻`
(cleared form: `P * (ε + Δε_v) < (P + Δε_v) * ε`). -/
theorem qhd1_vector_repulsion_stiffens_eos_toward_one
    {eps P dv : R}
    (hPe : P < eps) (hdv : 0 < dv) :
    P * (eps + dv) < (P + dv) * eps := by
  nlinarith

/-- Relativistic TOV hydrostatic pressure gradient is strictly negative (`dP/dr < 0`)
throughout the stellar interior outside the Schwarzschild horizon (`2 m < r`). -/
theorem tov_pressure_gradient_neg
    {r m eps P pi_val neg_dPdr : R}
    (hr : 0 < r) (hm : 0 < m) (hhor : 2 * m < r)
    (heps : 0 < eps) (hP : 0 ≤ P) (hpi : 0 < pi_val)
    (htov : r ^ 2 * (r - 2 * m) * neg_dPdr =
      (eps + P) * (m + 4 * pi_val * r ^ 3 * P)) :
    0 < neg_dPdr := by
  have hden : 0 < r ^ 2 * (r - 2 * m) := by
    have h1 : 0 < r ^ 2 := by nlinarith
    have h2 : 0 < r - 2 * m := by linarith
    exact mul_pos h1 h2
  have hnum : 0 < (eps + P) * (m + 4 * pi_val * r ^ 3 * P) := by
    have ha : 0 < eps + P := by linarith
    have hb : 0 ≤ 4 * pi_val * r ^ 3 * P := by positivity
    have hc : 0 < m + 4 * pi_val * r ^ 3 * P := by linarith
    exact mul_pos ha hc
  by_contra hnot
  have hle : neg_dPdr ≤ 0 := not_lt.mp hnot
  have hprod : r ^ 2 * (r - 2 * m) * neg_dPdr ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle
  linarith

/-- General-relativistic TOV pressure self-gravitation strictly steepens the pressure gradient
above Newtonian hydrostatic equilibrium (`(ε + P)(m + 4 π r^3 P) > ε m`, plus metric factor
`r - 2 m < r`). -/
theorem tov_strict_steepening_over_newtonian
    {r m eps P pi_val neg_dPdr_gr neg_dPdr_newt : R}
    (hr : 0 < r) (hm : 0 < m) (hhor : 2 * m < r)
    (heps : 0 < eps) (hP : 0 < P) (hpi : 0 < pi_val)
    (htov : r ^ 2 * (r - 2 * m) * neg_dPdr_gr =
      (eps + P) * (m + 4 * pi_val * r ^ 3 * P))
    (hnewt : r ^ 2 * r * neg_dPdr_newt = eps * m) :
    neg_dPdr_newt < neg_dPdr_gr := by
  have hgr_pos := tov_pressure_gradient_neg hr hm hhor heps (le_of_lt hP) hpi htov
  have hnewt_pos : 0 < neg_dPdr_newt := by
    have hr3 : 0 < r ^ 2 * r := by positivity
    have hem : 0 < eps * m := mul_pos heps hm
    by_contra hnot
    have hle : neg_dPdr_newt ≤ 0 := not_lt.mp hnot
    have hprod : r ^ 2 * r * neg_dPdr_newt ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hr3) hle
    linarith
  have h4pr : 0 < 4 * pi_val * r ^ 3 * P := by positivity
  have hnum_lt : eps * m < (eps + P) * (m + 4 * pi_val * r ^ 3 * P) := by nlinarith
  have hden_lt : r ^ 2 * (r - 2 * m) < r ^ 2 * r := by
    have hr2 : 0 < r ^ 2 := by positivity
    nlinarith
  have hden_pos : 0 < r ^ 2 * (r - 2 * m) := by
    have hr2 : 0 < r ^ 2 := by positivity
    have hrm : 0 < r - 2 * m := by linarith
    exact mul_pos hr2 hrm
  by_contra hnot
  have hle : neg_dPdr_gr ≤ neg_dPdr_newt := not_lt.mp hnot
  have h1 : r ^ 2 * (r - 2 * m) * neg_dPdr_gr ≤ r ^ 2 * (r - 2 * m) * neg_dPdr_newt :=
    mul_le_mul_of_nonneg_left hle (le_of_lt hden_pos)
  have h2 : r ^ 2 * (r - 2 * m) * neg_dPdr_newt < r ^ 2 * r * neg_dPdr_newt :=
    mul_lt_mul_of_pos_right hden_lt hnewt_pos
  linarith

/-- Cleared GW170817 tidal deformability strict antitonicity in compactness `C = G M / (R c^2)`:
from `3 Λ_1 C_1^5 = 2 k_2` and `3 Λ_2 C_2^5 = 2 k_2` with `0 < k_2` and `0 < C_1 < C_2`,
higher compactness (smaller radius at fixed mass) strictly reduces `Λ` (`Λ_2 < Λ_1`). -/
theorem tidal_deformability_strict_antitone_in_compactness
    {Lam1 Lam2 k2 C1 C2 : R}
    (hk2 : 0 < k2) (hC1 : 0 < C1) (hC12 : C1 < C2)
    (h1 : 3 * Lam1 * C1 ^ 5 = 2 * k2)
    (h2 : 3 * Lam2 * C2 ^ 5 = 2 * k2) :
    Lam2 < Lam1 := by
  have hC2 : 0 < C2 := by linarith
  have hC1_5 : 0 < C1 ^ 5 := by positivity
  have hC2_5 : 0 < C2 ^ 5 := by positivity
  have hpow : C1 ^ 5 < C2 ^ 5 := by
    have h2' : C1 ^ 2 < C2 ^ 2 := by nlinarith
    have h4' : C1 ^ 4 < C2 ^ 4 := by
      have hC1_2 : 0 < C1 ^ 2 := by positivity
      have hC2_2 : 0 < C2 ^ 2 := by positivity
      calc C1 ^ 4 = C1 ^ 2 * C1 ^ 2 := by ring
        _ < C2 ^ 2 * C1 ^ 2 := mul_lt_mul_of_pos_right h2' hC1_2
        _ < C2 ^ 2 * C2 ^ 2 := mul_lt_mul_of_pos_left h2' hC2_2
        _ = C2 ^ 4 := by ring
    have hC2_4 : 0 < C2 ^ 4 := by positivity
    calc C1 ^ 5 = C1 ^ 4 * C1 := by ring
      _ < C2 ^ 4 * C1 := mul_lt_mul_of_pos_right h4' hC1
      _ < C2 ^ 4 * C2 := mul_lt_mul_of_pos_left hC12 hC2_4
      _ = C2 ^ 5 := by ring
  have hLam2_pos : 0 < Lam2 := by
    by_contra hnot
    have hle : Lam2 ≤ 0 := not_lt.mp hnot
    have hprod : 3 * Lam2 * C2 ^ 5 ≤ 0 := by nlinarith
    linarith
  by_contra hnot
  have hle : Lam1 ≤ Lam2 := not_lt.mp hnot
  have hprod : 3 * Lam1 * C1 ^ 5 < 3 * Lam2 * C2 ^ 5 := by nlinarith
  linarith

/-- Positive linear `ρ`-meson symmetry contribution (`0 < J_ρ`) strictly increases the
symmetry-energy slope `L = L_kin + 3 J_ρ` above the kinetic baseline `L_kin`. -/
theorem isovector_rho_increases_symmetry_slope
    {L_kin J_rho : R} (hJ : 0 < J_rho) :
    L_kin < L_kin + 3 * J_rho := by
  linarith

end OrderedAstrophysics

end QOU.Nuclear.NeutronStarRMFEosAndCausality
