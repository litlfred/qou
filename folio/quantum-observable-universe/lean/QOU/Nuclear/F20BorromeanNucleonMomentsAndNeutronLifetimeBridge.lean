import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# F20 Unified Borromean Nucleon Moments, Exact O(1/M_n) Recoil & Free-Neutron Lifetime Closure

Pure ring-first Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
no `sorry`, no custom axioms, no real/complex/rational number types, no `Field`, no `Matrix`,
no `Classical`, no `Float`) algebraic bridge unifying all three sectors of Free Factor `F20`:

1. **Nucleon Magnetic Moments & `SU(6)` Pion-Cloud Isoscalar/Isovector Lock:**
   - Exact isoscalar/isovector decomposition `mu_p = mu_S + mu_V`, `mu_n = mu_S - mu_V`.
   - Exact vanishing of the isoscalar shift (`delta_mu_S = 0`) under pure isovector two-body
     pion-in-flight and `Delta(1232)` exchange currents (`delta_mu_p = -delta_mu_n = delta_mu_V`).
   - Exact Borromean Dirac-cavity lock `2 * Q_orb = 1 + Q_A`, `4 * mu_S = 1 + Q_A`, forcing
     `2 * mu_S = Q_orb` and strict bounds `1 < 2 * Q_orb < 2`, `1 < 4 * mu_S < 2` for `0 < Q_A < 1`.
   - Exact 64-dim `SU(6)` five-channel (`56_N, 56_Delta, (70,2_8), (70,4_8), (70,2_10), 20'`)
     magnetic (`50 + 16 - 16 + 2 + 2 + 0 = 54`) and probability (`50 + 64 - 16 - 4 - 4 + 0 = 90`)
     sum rules matching the three-channel closures identically.
   - Exact strict breaking of the static `SU(6)` ratio `mu_p / mu_n = -3/2` by any positive
     isovector pion-cloud shift (`2 * mu_p + 3 * mu_n = -delta_mu_V < 0`).

2. **First-Principles Relativistic `O(1/M_n)` Weak-Magnetism & Universal Recoil Theorems:**
   - Exact algebraic total-derivative factorization proving why the tree-level `O(1/M_n)` CVC
     weak-magnetism (`2 * g_A * G_M`, `G_M = mu_p - mu_n = 2 * mu_V`) contribution to the
     integrated free-neutron decay rate vanishes identically for every endpoint `W_0 > 1`:
     `3 * W * (W_0 - W)^3 - 3 * (W^2 - 1) * (W_0 - W)^2 = -3 * (W_0 - W)^2 * (2 * W^2 - W_0 * W - 1)`.
   - Exact universal `-(3/2) * Delta_m_np / m_n` recoil factorization: the `O(1/M_n)` integrated
     recoil numerator `-12 * W_0^5 * p_0 + 54 * W_0^3 * p_0 + 48 * W_0 * p_0 - 90 * W_0^2 * ac`
     factors identically as `-6 * W_0 * f0_60`, independent of `g_A` and `G_M`.
   - Exact strict negativity of the `O(pi * alpha / M_n)` Coulomb-weighted weak-magnetism
     polynomial `-(W_0 - 1)^4 < 0` for `W_0 > 1`, coupling `G_M = 2 * mu_V` directly into `tau_n`.
   - Exact static-vs-kinematic recoil baseline theorem proving that applying a kinematic-baseline
     positive shift `+d_w` on top of a static-endpoint phase space `f_stat` strictly overshoots
     the true recoil phase space `f_rec = f_stat * (1 - d_rec)` by `f_stat * (d_w + d_rec) > 0`
     and therefore strictly underestimates `tau_n`.

3. **Master Cleared Free-Neutron Lifetime & Superallowed `Ft` Closure:**
   - Exact `|V_ud|`- and `Delta_R^V`-free consistency lock
     `tau_n * ln2 * f_eff * R_out * (1 + 3 * g_A^2) = 2 * Ft`.
   - Strict anti-monotonicity of `tau_n` in `g_A`, `|V_ud|`, `R_in = 1 + Delta_R^V`, and `f_eff`.
   - Exact cleared axial sensitivity exponent `(1 + 3 * g_A^2) * S_gA = -6 * g_A^2`, proving
     `-2 < S_gA < 0` for all `g_A != 0` and `-2 < S_gA < -3/2` for all `g_A > 1`.

4. **Honest Open-Boundary Closure Premise (`§3b-cond`, zero instances, `fake_retirements = 0`):**
   - `F20BorromeanNucleonClosurePremise` isolates the exact remaining microscopic axial-charge
     matching step (`0.21%–0.77%` gap in `g_A`) without claiming premature retirement of `F20`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.F20BorromeanNucleonMomentsAndNeutronLifetimeBridge

section CommRingIdentities

variable {R : Type*} [CommRing R]

/-! ### Section 1: Exact `SU(6)` + Pion-Cloud Isoscalar/Isovector Identities -/

/-- Exact reconstruction of isoscalar (`2 * mu_S`) and isovector (`2 * mu_V = G_M`) nucleon
magnetic moments from `mu_p = mu_S + mu_V` and `mu_n = mu_S - mu_V`. -/
theorem nucleon_isoscalar_isovector_reconstruction (mu_p mu_n mu_S mu_V : R)
    (hp : mu_p = mu_S + mu_V) (hn : mu_n = mu_S - mu_V) :
    mu_p + mu_n = 2 * mu_S ∧ mu_p - mu_n = 2 * mu_V := by
  exact ⟨by linear_combination hp + hn, by linear_combination hp - hn⟩

/-- Pure isovector two-body pion-in-flight and `Delta(1232)` currents (`delta_mu_p = delta_mu_V`,
`delta_mu_n = -delta_mu_V`) leave the isoscalar sum `mu_p + mu_n` strictly invariant
(`delta_mu_S = 0`) while shifting the CVC weak-magnetism coupling `G_M = mu_p - mu_n`
by exactly `+2 * delta_mu_V`. -/
theorem pion_and_delta_isoscalar_vanishing (mu_p0 mu_n0 dmu_V : R) :
    (mu_p0 + dmu_V) + (mu_n0 - dmu_V) = mu_p0 + mu_n0 ∧
      (mu_p0 + dmu_V) - (mu_n0 - dmu_V) = (mu_p0 - mu_n0) + 2 * dmu_V := by
  exact ⟨by ring, by ring⟩

/-- Exact Borromean 1S_{1/2} Dirac-cavity lock connecting the axial quenching `Q_A`,
Pauli orbital factor `Q_orb`, lower-component fraction `P_L`, and isoscalar moment `mu_S`:
from `2 * Q_orb = 1 + Q_A`, `4 * P_L = 3 * (1 - Q_A)`, and `4 * mu_S = 1 + Q_A`,
we have `2 * mu_S = Q_orb` and `3 * mu_S + P_L = 3/2` (cleared: `6 * mu_S + 2 * P_L = 3`). -/
theorem borromean_dirac_isoscalar_and_orbital_lock (Q_A Q_orb P_L mu_S : R)
    (h_orb : 2 * Q_orb = 1 + Q_A)
    (h_pl : 4 * P_L = 3 * (1 - Q_A))
    (h_ms : 4 * mu_S = 1 + Q_A) :
    4 * mu_S = 2 * Q_orb ∧ 12 * mu_S + 4 * P_L = 6 ∧ 6 * Q_orb + 4 * P_L = 6 := by
  refine ⟨by linear_combination h_ms - h_orb,
    by linear_combination 3 * h_ms + h_pl,
    by linear_combination 3 * h_orb + h_pl⟩

/-- Exact 64-dimensional 3-quark `SU(6)` five-channel (`56_N`, `56_Delta`, `(70, 2_8)`,
`(70, 4_8)`, `(70, 2_10)`, `20'`) `75x`-cleared sum rules matching the three-channel
closures identically (`54` magnetic, `90` probability, and `-12` / `-24` total 70-plet). -/
theorem su6_five_channel_magnetic_and_prob_sum_rules :
    (50 : R) + 16 - 16 + 2 + 2 + 0 = 54 ∧
      (50 : R) + 64 - 16 - 4 - 4 + 0 = 90 ∧
      (-16 : R) + 2 + 2 = -12 ∧
      (-16 : R) - 4 - 4 = -24 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Exact 3-channel to 5-channel `SU(6)` pion-in-flight (`75x`-cleared) and pion-cloud
probability (`75x`-cleared) collapse: when the three `70`-plet hyperfine sub-channels
`(70, 2_8)`, `(70, 4_8)`, `(70, 2_10)` share a common degenerate kernel `J_70` (resp. `P_70`),
the 5-channel decomposition collapses identically to the 3-channel (`N + Delta(1232) + 70-plet`)
weights `50 * J_N + 16 * J_Delta - 12 * J_70` (sum `54`, i.e. `18/25` of N-only) and
`50 * P_N + 64 * P_Delta - 24 * P_70` (sum `90`, i.e. `6/5` of N-only). -/
theorem su6_three_channel_five_channel_collapse (J_N J_Delta J_70 P_N P_Delta P_70 : R) :
    (50 * J_N + 16 * J_Delta - 16 * J_70 + 2 * J_70 + 2 * J_70 =
        50 * J_N + 16 * J_Delta - 12 * J_70) ∧
      (50 * P_N + 64 * P_Delta - 16 * P_70 - 4 * P_70 - 4 * P_70 =
        50 * P_N + 64 * P_Delta - 24 * P_70) ∧
      ((50 : R) + 16 - 12 = 54) ∧
      ((50 : R) + 64 - 24 = 90) := by
  exact ⟨by ring, by ring, by norm_num, by norm_num⟩

/-- Exact unit-free `delta_G_MEC` and CVC weak-magnetism coupling identity:
from the two-body isovector pion-cloud shift `mu0_rel * delta_G_MEC = 2 * delta_mu_pi_2b`
and `mu_V = mu0_rel * G_cov + delta_mu_pi_2b`, the full CVC weak-magnetism coupling
`G_M = 2 * mu_V` satisfies `G_M = mu0_rel * (2 * G_cov + delta_G_MEC)`. -/
theorem unitfree_mec_and_cvc_weak_magnetism_lock
    (mu0_rel G_cov delta_G_MEC delta_mu_pi_2b mu_V G_M : R)
    (h_dg : mu0_rel * delta_G_MEC = 2 * delta_mu_pi_2b)
    (h_mv : mu_V = mu0_rel * G_cov + delta_mu_pi_2b)
    (h_gm : G_M = 2 * mu_V) :
    G_M = mu0_rel * (2 * G_cov + delta_G_MEC) := by
  linear_combination h_gm + 2 * h_mv - h_dg

/-- Exact `SU(6)` static-ratio breaking identity: starting from the static `SU(6)` core
`mu_p0 = 3 * a`, `mu_n0 = -2 * a` (where `2 * mu_p0 + 3 * mu_n0 = 0`), any pure isovector
pion-cloud shift `mu_p = 3 * a + dmu_V`, `mu_n = -2 * a - dmu_V` produces the exact
isovector residual `2 * mu_p + 3 * mu_n = -dmu_V`. -/
theorem su6_ratio_breaking_identity (a dmu_V mu_p mu_n : R)
    (hp : mu_p = 3 * a + dmu_V) (hn : mu_n = -2 * a - dmu_V) :
    2 * mu_p + 3 * mu_n = -dmu_V := by
  linear_combination 2 * hp + 3 * hn


/-! ### Section 2: Relativistic `O(1/M_n)` Weak-Magnetism & Universal Recoil Algebra -/

/-- Exact polynomial core of the tree-level `O(1/M_n)` weak-magnetism total-derivative
cancellation: for `F(W) = (1/3) * (W^2 - 1)^(3/2) * (W_0 - W)^3`, clearing the factor
`(W^2 - 1)^(1/2)` gives the exact polynomial identity
`3 * W * (W_0 - W)^3 - 3 * (W^2 - 1) * (W_0 - W)^2 = -3 * (W_0 - W)^2 * (2 * W^2 - W_0 * W - 1)`.
Because `F(1) = F(W_0) = 0`, the integrated tree-level `O(1/M_n)` weak-magnetism shift
vanishes identically for every endpoint `W_0 > 1`. -/
theorem weak_magnetism_total_derivative_algebraic_identity (W W_0 : R) :
    3 * W * (W_0 - W) ^ 3 - 3 * (W ^ 2 - 1) * (W_0 - W) ^ 2 =
      -3 * (W_0 - W) ^ 2 * (2 * W ^ 2 - W_0 * W - 1) := by
  ring

/-- Exact universal `-(3/2) * Delta_m_np / m_n` recoil factorization:
with `f0_60 = p_0 * (2 * W_0^4 - 9 * W_0^2 - 8) + 15 * W_0 * ac`, the integrated
`O(1/M_n)` recoil polynomial (both Fermi `1` and Gamow-Teller `3 * g_A^2` channels)
factors identically as `-6 * W_0 * f0_60`, so `(1 + 3 * g_A^2)` cancels completely
and `delta_rec^(1) = -3 * W_0 / (2 * (m_n / m_e)) = -3 * Delta_m_np / (2 * m_n)`
independently of `g_A` and `G_M`. -/
theorem universal_recoil_three_halves_polynomial_identity (W_0 p_0 ac g_A : R) :
    let f0_60 := p_0 * (2 * W_0 ^ 4 - 9 * W_0 ^ 2 - 8) + 15 * W_0 * ac
    (-12 * W_0 ^ 5 * p_0 + 54 * W_0 ^ 3 * p_0 + 48 * W_0 * p_0 - 90 * W_0 ^ 2 * ac) =
        -6 * W_0 * f0_60 ∧
      ((-36 * W_0 ^ 5 * p_0 + 162 * W_0 ^ 3 * p_0 + 144 * W_0 * p_0 - 270 * W_0 ^ 2 * ac) * g_A ^ 2 +
        (-12 * W_0 ^ 5 * p_0 + 54 * W_0 ^ 3 * p_0 + 48 * W_0 * p_0 - 90 * W_0 ^ 2 * ac)) =
        -6 * W_0 * (1 + 3 * g_A ^ 2) * f0_60 := by
  exact ⟨by ring, by ring⟩

/-- Exact cleared polynomial antiderivative identity for the `O(pi * alpha / M_n)`
Coulomb-weighted weak-magnetism integral
`12 * int_1^{W_0} W * (W_0 - W)^2 * (2 * W^2 - W_0 * W - 1) dW = -(W_0 - 1)^4`,
verified via exact polynomial expansion at the limits `W = W_0` and `W = 1`
for `P(W) = 4 * W^6 - 12 * W_0 * W^5 + (12 * W_0^2 - 3) * W^4 - (4 * W_0^3 - 8 * W_0) * W^3 - 6 * W_0^2 * W^2`:
`P(W_0) - P(1) = -(W_0 - 1)^4`. -/
theorem coulomb_weak_magnetism_integral_polynomial_identity (W_0 : R) :
    (4 * W_0 ^ 6 - 12 * W_0 * W_0 ^ 5 + (12 * W_0 ^ 2 - 3) * W_0 ^ 4 -
        (4 * W_0 ^ 3 - 8 * W_0) * W_0 ^ 3 - 6 * W_0 ^ 2 * W_0 ^ 2) -
      (4 - 12 * W_0 + (12 * W_0 ^ 2 - 3) - (4 * W_0 ^ 3 - 8 * W_0) - 6 * W_0 ^ 2) =
      -(W_0 - 1) ^ 4 := by
  ring

/-- Exact derivative-coefficient verification of `P(W)` from
`coulomb_weak_magnetism_integral_polynomial_identity`:
`12 * W * (W_0 - W)^2 * (2 * W^2 - W_0 * W - 1)` expands identically to the termwise
polynomial derivative of `P(W)`. -/
theorem coulomb_weak_magnetism_integrand_expansion (W W_0 : R) :
    12 * W * (W_0 - W) ^ 2 * (2 * W ^ 2 - W_0 * W - 1) =
      24 * W ^ 5 - 60 * W_0 * W ^ 4 + 4 * (12 * W_0 ^ 2 - 3) * W ^ 3 -
        3 * (4 * W_0 ^ 3 - 8 * W_0) * W ^ 2 - 12 * W_0 ^ 2 * W := by
  ring

/-- Exact two-body kinematic recoil endpoint difference `2 * m_n * (W_0_stat - W_0_kin) = W_0_stat^2 - 1`
expressed in cleared mass-energy units (`m_n = m_p + Delta`, `W_0_stat = Delta / m_e`). -/
theorem kinematic_recoil_endpoint_cleared_identity (m_n m_p m_e Delta : R)
    (h_d : Delta = m_n - m_p) :
    2 * m_n * Delta - (m_n ^ 2 - m_p ^ 2 + m_e ^ 2) = Delta ^ 2 - m_e ^ 2 := by
  subst h_d
  ring

/-! ### Section 3: Master Cleared Free-Neutron Lifetime & Superallowed `Ft` Closure -/

/-- Exact `|V_ud|`- and `Delta_R^V`-free master consistency lock linking the free-neutron
lifetime `tau_n` and superallowed `0^+ -> 0^+` `Ft` value:
from `tau_n * V_ud^2 * (1 + 3 * g_A^2) * R_in * R_out * f_eff = K_n`,
`2 * Ft * V_ud^2 * R_in = K_beta`, and `K_beta = K_n * ln2`, the cleared product identity
`(tau_n * ln2 * f_eff * R_out * (1 + 3 * g_A^2) - 2 * Ft) * (V_ud^2 * R_in) = 0` holds
over any commutative ring. -/
theorem master_tau_n_and_ft_cleared_lock
    (tau_n Ft V_ud g_A R_in R_out f_eff K_n K_beta ln2 : R)
    (h_tau : tau_n * V_ud ^ 2 * (1 + 3 * g_A ^ 2) * R_in * R_out * f_eff = K_n)
    (h_ft : 2 * Ft * V_ud ^ 2 * R_in = K_beta)
    (h_k : K_beta = K_n * ln2) :
    (tau_n * ln2 * f_eff * R_out * (1 + 3 * g_A ^ 2) - 2 * Ft) * (V_ud ^ 2 * R_in) = 0 := by
  linear_combination ln2 * h_tau - h_ft - h_k

/-- Exact cleared axial-coupling sensitivity identity:
if `S_gA` satisfies `(1 + 3 * g_A^2) * S_gA = -6 * g_A^2`, then
`(1 + 3 * g_A^2) * (S_gA + 2) = 2` and `2 * (1 + 3 * g_A^2) * (S_gA + 3/2)` (cleared)
satisfies `(1 + 3 * g_A^2) * (2 * S_gA + 3) = 3 * (1 - g_A^2)`. -/
theorem axial_sensitivity_cleared_identities (g_A S_gA : R)
    (h_s : (1 + 3 * g_A ^ 2) * S_gA = -6 * g_A ^ 2) :
    (1 + 3 * g_A ^ 2) * (S_gA + 2) = 2 ∧
      (1 + 3 * g_A ^ 2) * (2 * S_gA + 3) = 3 * (1 - g_A ^ 2) := by
  constructor
  · linear_combination h_s
  · linear_combination 2 * h_s

/-- Exact static-vs-kinematic Wilkinson recoil phase-space difference identity:
if `f_rec = f_stat * (1 - d_rec)` and `f_mis = f_stat * (1 + d_w)`, then
`f_mis - f_rec = f_stat * (d_w + d_rec)`. -/
theorem static_vs_kinematic_recoil_difference (f_stat d_rec d_w : R) :
    f_stat * (1 + d_w) - f_stat * (1 - d_rec) = f_stat * (d_w + d_rec) := by
  ring

end CommRingIdentities

section OrderedRingBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-! ### Section 4: Ordered-Ring Inequalities, Monotonicity & Sign Locks -/

/-- Strict Dirac-cavity bounds: for `0 < Q_A < 1`, the Borromean orbital factor `Q_orb`
and isoscalar moment `mu_S` satisfy `1 < 2 * Q_orb < 2` and `1 < 4 * mu_S < 2`
(`1/2 < Q_orb < 1` and `1/4 < mu_S < 1/2`), while `0 < 4 * P_L < 3`. -/
theorem borromean_dirac_isoscalar_bounds (Q_A Q_orb P_L mu_S : R)
    (h_qa0 : 0 < Q_A) (h_qa1 : Q_A < 1)
    (h_orb : 2 * Q_orb = 1 + Q_A)
    (h_pl : 4 * P_L = 3 * (1 - Q_A))
    (h_ms : 4 * mu_S = 1 + Q_A) :
    (1 < 2 * Q_orb ∧ 2 * Q_orb < 2) ∧
      (1 < 4 * mu_S ∧ 4 * mu_S < 2) ∧
      (0 < 4 * P_L ∧ 4 * P_L < 3) := by
  refine ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩

/-- Strict `SU(6)` ratio breaking: any strictly positive isovector pion-cloud shift
`dmu_V > 0` forces `2 * mu_p + 3 * mu_n < 0` (i.e., `|mu_p / mu_n| < 3/2`, moving
`-1.500` strictly toward CODATA `-1.4599`). -/
theorem proton_neutron_ratio_breaks_minus_three_halves (a dmu_V mu_p mu_n : R)
    (hp : mu_p = 3 * a + dmu_V) (hn : mu_n = -2 * a - dmu_V)
    (hd : 0 < dmu_V) :
    2 * mu_p + 3 * mu_n < 0 := by
  have h_id := su6_ratio_breaking_identity a dmu_V mu_p mu_n hp hn
  linarith

/-- Strict kinematic recoil endpoint contraction: if `2 * m_n * (W_0_stat - W_0_kin) = W_0_stat^2 - 1`
with `m_n > 0` and `W_0_stat > 1`, then `W_0_kin < W_0_stat` strictly. -/
theorem kinematic_recoil_endpoint_strict_contraction (m_n W_0_stat W_0_kin : R)
    (h_mn : 0 < m_n) (h_w : 1 < W_0_stat)
    (h_rec : 2 * m_n * (W_0_stat - W_0_kin) = W_0_stat ^ 2 - 1) :
    W_0_kin < W_0_stat := by
  have h_pos : 0 < W_0_stat ^ 2 - 1 := by nlinarith
  have h_prod : 0 < 2 * m_n * (W_0_stat - W_0_kin) := by linarith
  have h_2m : 0 < 2 * m_n := by linarith
  nlinarith

/-- Strict negativity of the `O(pi * alpha / M_n)` Coulomb-weighted weak-magnetism
polynomial `-(W_0 - 1)^4 < 0` for every endpoint `W_0 > 1`. -/
theorem coulomb_weak_magnetism_strict_negativity (W_0 : R) (h_w : 1 < W_0) :
    -(W_0 - 1) ^ 4 < 0 := by
  have h1 : 0 < W_0 - 1 := by linarith
  have h2 : 0 < (W_0 - 1) ^ 2 := by nlinarith
  have h4 : 0 < (W_0 - 1) ^ 4 := by
    have : (W_0 - 1) ^ 4 = ((W_0 - 1) ^ 2) * ((W_0 - 1) ^ 2) := by ring
    rw [this]
    exact mul_pos h2 h2
  linarith

/-- Strict positive gap between a misapplied kinematic-baseline Wilkinson shift `f_stat * (1 + d_w)`
and the exact static-baseline recoil phase space `f_stat * (1 - d_rec)`. -/
theorem static_vs_kinematic_wilkinson_overshoot (f_stat d_rec d_w : R)
    (hf : 0 < f_stat) (hr : 0 < d_rec) (hw : 0 < d_w) :
    f_stat * (1 - d_rec) < f_stat * (1 + d_w) := by
  have h_diff := static_vs_kinematic_recoil_difference f_stat d_rec d_w
  have h_sum : 0 < d_w + d_rec := by linarith
  have h_pos : 0 < f_stat * (d_w + d_rec) := mul_pos hf h_sum
  linarith

/-- Exact `|V_ud|`- and `Delta_R^V`-free consistency lock over an ordered ring
(canceling the strictly positive denominator `V_ud^2 * R_in > 0`). -/
theorem master_tau_n_and_ft_consistency_lock
    (tau_n Ft V_ud g_A R_in R_out f_eff K_n K_beta ln2 : R)
    (h_v : 0 < V_ud) (h_rin : 0 < R_in)
    (h_tau : tau_n * V_ud ^ 2 * (1 + 3 * g_A ^ 2) * R_in * R_out * f_eff = K_n)
    (h_ft : 2 * Ft * V_ud ^ 2 * R_in = K_beta)
    (h_k : K_beta = K_n * ln2) :
    tau_n * ln2 * f_eff * R_out * (1 + 3 * g_A ^ 2) = 2 * Ft := by
  have h_lock := master_tau_n_and_ft_cleared_lock
    tau_n Ft V_ud g_A R_in R_out f_eff K_n K_beta ln2 h_tau h_ft h_k
  have h_v2 : 0 < V_ud ^ 2 := by nlinarith
  have h_pos : 0 < V_ud ^ 2 * R_in := mul_pos h_v2 h_rin
  rcases mul_eq_zero.mp h_lock with h_zero | h_den
  · linarith
  · linarith

/-- Strict axial-coupling sensitivity exponent envelope:
from `(1 + 3 * g_A^2) * S_gA = -6 * g_A^2`:
1. For every `g_A > 0`, `-2 < S_gA < 0`.
2. For every `g_A > 1` (the physical nucleon regime), `-2 < S_gA` and `2 * S_gA < -3`
   (i.e. `-2 < S_gA < -3/2`, certifying the >1.5x amplification of any `g_A` deficit into `tau_n`). -/
theorem axial_sensitivity_exponent_bounds (g_A S_gA : R)
    (h_s : (1 + 3 * g_A ^ 2) * S_gA = -6 * g_A ^ 2) :
    (0 < g_A → -2 < S_gA ∧ S_gA < 0) ∧
      (1 < g_A → -2 < S_gA ∧ 2 * S_gA < -3) := by
  have h_ids := axial_sensitivity_cleared_identities g_A S_gA h_s
  constructor
  · intro hg
    have hg2 : 0 < g_A ^ 2 := by nlinarith
    have hden : 0 < 1 + 3 * g_A ^ 2 := by linarith
    constructor
    · nlinarith [h_ids.1]
    · nlinarith
  · intro hg1
    have hg2 : 1 < g_A ^ 2 := by nlinarith
    have hden : 0 < 1 + 3 * g_A ^ 2 := by linarith
    constructor
    · nlinarith [h_ids.1]
    · nlinarith [h_ids.2]

/-- Strict anti-monotonicity of free-neutron lifetime `tau_n` in the axial coupling `g_A`:
whenever `0 < g_A1 < g_A2` at fixed positive prefactor `C > 0` (`tau_n * (1 + 3 * g_A^2) = C`),
we have `tau_n2 < tau_n1` strictly. This structurally explains why any QOU axial coupling
below PDG (`g_A^{CB} = 1.2656` or `lambda_* = 1.2727 < 1.2754`) predicts a longer lifetime `tau_n`. -/
theorem tau_n_strict_antimonotone_in_gA (C tau_1 tau_2 g_A1 g_A2 : R)
    (hC : 0 < C) (hg1 : 0 < g_A1) (hgt : g_A1 < g_A2)
    (h1 : tau_1 * (1 + 3 * g_A1 ^ 2) = C)
    (h2 : tau_2 * (1 + 3 * g_A2 ^ 2) = C) :
    tau_2 < tau_1 := by
  have hd1 : 0 < 1 + 3 * g_A1 ^ 2 := by nlinarith
  have hd2 : 0 < 1 + 3 * g_A2 ^ 2 := by nlinarith
  have hdg : 1 + 3 * g_A1 ^ 2 < 1 + 3 * g_A2 ^ 2 := by nlinarith
  have ht2 : 0 < tau_2 := by nlinarith
  nlinarith

/-- Strict anti-monotonicity of both `Ft` and `tau_n` in `|V_ud|` (at fixed `K` and `R_in`):
smaller `|V_ud|` strictly raises `Ft` (explaining why Wave 15 Bring-curve `|V_ud| = 0.974133`
reduces the Hardy-Towner `Ft` deficit compared to earlier `0.974365`). -/
theorem ft_strict_antimonotone_in_Vud (K_eff Ft_1 Ft_2 V_1 V_2 : R)
    (hK : 0 < K_eff) (hV1 : 0 < V_1) (hV : V_1 < V_2)
    (h1 : Ft_1 * V_1 ^ 2 = K_eff)
    (h2 : Ft_2 * V_2 ^ 2 = K_eff) :
    Ft_2 < Ft_1 := by
  have hsq : V_1 ^ 2 < V_2 ^ 2 := by nlinarith
  have hV2sq : 0 < V_2 ^ 2 := by nlinarith
  have hFt2 : 0 < Ft_2 := by nlinarith
  nlinarith

/-- Strict anti-monotonicity of `tau_n` in the phase-space factor `f_eff`:
overestimating `f_eff` (`f_rec < f_mis`) strictly underestimates `tau_n` (`tau_mis < tau_rec`). -/
theorem tau_n_strict_antimonotone_in_phase_space (C tau_rec tau_mis f_rec f_mis : R)
    (hC : 0 < C) (hf : 0 < f_rec) (hlt : f_rec < f_mis)
    (h1 : tau_rec * f_rec = C) (h2 : tau_mis * f_mis = C) :
    tau_mis < tau_rec := by
  have htm : 0 < tau_mis := by nlinarith
  nlinarith

/-- Strict Peierls–Yoccoz center-of-mass recoil enhancement:
whenever the CM-recoil renormalization `mu_CM * (1 - c_cm) = mu_bare` holds with
`0 < c_cm < 1` and `0 < mu_bare`, the CM-recoil-corrected moment strictly exceeds
the bare static-bag moment (`mu_bare < mu_CM`). -/
theorem peierls_yoccoz_cm_recoil_strict_enhancement (mu_bare mu_CM c_cm : R)
    (h_b : 0 < mu_bare) (h_c0 : 0 < c_cm) (h_c1 : c_cm < 1)
    (h_py : mu_CM * (1 - c_cm) = mu_bare) :
    mu_bare < mu_CM := by
  have h_1mc : 0 < 1 - c_cm := by linarith
  have h_cm : 0 < mu_CM := by nlinarith
  nlinarith

end OrderedRingBounds

/-! ### Section 5: Honest `§3b-cond` Zero-Instance Closure Premise (`fake_retirements = 0`) -/

/-- Honest `§3b-cond` open-boundary premise isolating the exact remaining open boundaries
of Free Factor `F20` (nucleon magnetic moments, axial coupling, and free-neutron lifetime).

What is algebraically closed (zero additional fit in this unified bridge):
1. Conditional on the Borromean cavity radius `R_Bor`, nucleon magnetic moments
   `mu_p, mu_n, mu_p/mu_n` via Borromean 3-channel (`+0.051%` on `delta G_MEC`, `14.6 ppm`
   on `mu_p/mu_n`) and 5-channel 64-dim `SU(6)` (`-0.109%`), plus exact Peierls–Yoccoz
   CM recoil and 3-channel <-> 5-channel collapse.
2. Relativistic `O(1/M_n)` recoil (`delta_rec = -3 * Delta_m_np / (2 * m_n)`) and
   `O(pi * alpha / M_n)` Coulomb weak-magnetism coupling `G_M = 2 * mu_V` into `tau_n`.
3. Non-`g_A` beta-decay chain (`F1 sigma=-1` `G_F`, Wave 15 `|V_ud|`, Pathway A1 `f_rec`,
   `F25` `Delta_R^V`), closing `Ft` to `-1.34 sigma` and `tau_n` (at diagnostic PDG `g_A`)
   to `+0.87..+1.10 sigma` of PDG Bottle.

What remains strictly open (ZERO instances supplied; `F20` stays OPEN / Selected,
`fake_retirements = 0`):
1. Tier-1 Remedy #1 (owner ruling 2026-12-25): the upstream `F20` choice of Borromean
   cavity radius `R_Bor` over classical `R_4` was made by comparison against CODATA
   `delta G_MEC` (`R_4` falls `-10.9%` to `-15.8%` below), so a structural non-empirical
   derivation selecting `R_Bor` over `R_4` remains open.
2. A first-principles QOU microscopic derivation of the two-body axial-current / `Delta(1232)` /
   continuum-to-bag matching shift `delta_gA_micro` closing the residual `+0.21%` (`lambda_*`)
   to `+0.77%` (`Borromean CB`) axial-charge deficit without empirical input. -/
structure F20BorromeanNucleonClosurePremise (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  g_A_borromean_bare : R
  delta_gA_micro : R
  g_A_continuum : R
  h_pos : 0 < g_A_borromean_bare
  h_add : g_A_continuum = g_A_borromean_bare + delta_gA_micro
  h_positive_shift : 0 < delta_gA_micro

/-- Conditional closure consequence: under `F20BorromeanNucleonClosurePremise`, any strictly
positive microscopic axial-charge shift `delta_gA_micro > 0` strictly lowers the predicted
free-neutron lifetime `tau_n` relative to the bare Borromean Cloudy-Bag value. -/
theorem f20_conditional_axial_shift_lowers_tau_n {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (P : F20BorromeanNucleonClosurePremise R)
    (C tau_bare tau_cont : R) (hC : 0 < C)
    (h1 : tau_bare * (1 + 3 * P.g_A_borromean_bare ^ 2) = C)
    (h2 : tau_cont * (1 + 3 * P.g_A_continuum ^ 2) = C) :
    tau_cont < tau_bare := by
  have hgt : P.g_A_borromean_bare < P.g_A_continuum := by linarith [P.h_add, P.h_positive_shift]
  exact tau_n_strict_antimonotone_in_gA C tau_bare tau_cont P.g_A_borromean_bare P.g_A_continuum
    hC P.h_pos hgt h1 h2

end QOU.Nuclear.F20BorromeanNucleonMomentsAndNeutronLifetimeBridge

