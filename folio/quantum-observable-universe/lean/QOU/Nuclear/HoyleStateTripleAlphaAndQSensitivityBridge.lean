import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Hoyle State (`^{12}C` `0_2^+`), `^{8}Be` Unbound Threshold & QOU `q_0`-Sensitivity Bridge

Pure Stage-`T2` algebraic theorems over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`
for `K_4` alpha-cluster resonances in stellar helium burning (`2α ⇌ ^{8}Be`, `^{8}Be + α ⇌ ^{12}C*(0_2^+)`):

1. `equilateral_vs_linear_chain_coulomb_five_sixths`:
   Exact `5/6` Coulomb ratio (`E_C(chain) = (5/2) e_aa` vs `E_C(triangle) = 3 e_aa`) and `1/6`
   Coulomb relief when opening one `α–α` bond of the compact equilateral `3α` ground state.
2. `obtuse_triangle_hoyle_coulomb_bracket`:
   Any bent obtuse-triangle Hoyle configuration (`R < d_13 ≤ 2R`) sits strictly below the compact
   equilateral Coulomb energy and weakly above the linear chain.
3. `hoyle_excitation_and_be8_elimination_identity`:
   Exact cleared identity `2 E_rel(chain) = 4 E_rel(8Be) + e_aa`, proving that an unbound `^{8}Be`
   dimer (`E_rel(8Be) > 0`) unconditionally places the `2`-bond Hoyle cluster strictly above both
   the `3α` threshold and the `^{8}Be + α` threshold.
4. `k4_ikeda_sierpinski_o16_c12_exact_two_to_one`:
   Exact `2:1` inter-cluster excess ratio for QOU's `K_4` Sierpinski `16O` (`h(4)=6`) vs `12C` (`h(3)=3`).
5. `triple_alpha_boltzmann_rate_sensitivity`:
   Cleared Boltzmann exponent sensitivity `k_B T * Δ(ln r_{3α}) = -Δε_H`, showing strict suppression
   under positive threshold shift and strictly stronger amplification at lower stellar temperatures.
6. `hoyle_q0_elasticity_linear_propagation`:
   Cleared propagation of single-parameter substrate variation `δq / q_0` through EM and strong channels.
7. `qou_constructive_hoyle_sign_lock_no_cancellation`:
   Under QOU's locked signs (`c_EM > 0`, `κ_α < 0`, `c_strong < 0`, `κ_strong > 0`), EM and strong
   shifts reinforce constructively with strictly zero accidental cancellation.
8. `anthropic_stellar_carbon_q0_window_bound`:
   Full coupled QOU stellar-carbon window on `|δq / q_0|` is strictly tighter than the pure-EM floor.
9. `be8_and_hoyle_two_sided_q0_pinch`:
   Increasing `q` drives `^{8}Be` toward binding while decreasing `q` raises `ε_H`, pinching the
   stellar carbon window from both sides via the single parameter `q_0`.
-/

namespace QOU.Nuclear.HoyleStateTripleAlphaAndQSensitivityBridge

/-- **Theorem 1 (Exact `5/6` Equilateral vs Linear-Chain `3α` Coulomb Ratio):**
For three `K_4` alpha clusters with nearest-neighbor Coulomb unit `e_aa = 4 e^2 / R_aa`, the compact
equilateral triangle has `E_C_tri = 3 e_aa` while the linear chain (`1–3` separation `2 R_aa`) has
cleared `2 E_C_chain = 5 e_aa`, giving the exact rational ratio `6 E_C_chain = 5 E_C_tri`, exact
Coulomb relief `2 (E_C_tri - E_C_chain) = e_aa` (`1/6` of `E_C_tri`), and strict reduction
`E_C_chain < E_C_tri` whenever `e_aa > 0`. -/
theorem equilateral_vs_linear_chain_coulomb_five_sixths
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (e_aa E_C_tri E_C_chain : R)
    (he : 0 < e_aa)
    (h_tri : E_C_tri = 3 * e_aa)
    (h_chain : 2 * E_C_chain = 5 * e_aa) :
    6 * E_C_chain = 5 * E_C_tri ∧
    2 * (E_C_tri - E_C_chain) = e_aa ∧
    6 * (E_C_tri - E_C_chain) = E_C_tri ∧
    E_C_chain < E_C_tri := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination 3 * h_chain - 5 * h_tri
  · linear_combination 2 * h_tri - h_chain
  · linear_combination 5 * h_tri - 3 * h_chain
  · linarith

/-- **Theorem 2 (Obtuse-Triangle Hoyle Coulomb Bracket):**
For any bent `3α` triangle with two nearest-neighbor bonds of length `R_aa > 0` and open `1–3`
separation `d_13` satisfying `R_aa < d_13 ≤ 2 R_aa`, the cleared obtuse-triangle Coulomb energy
`d_13 * E_C_obt = (2 d_13 + R_aa) e_aa` is bracketed weakly above the linear chain and strictly
below the compact equilateral triangle. -/
theorem obtuse_triangle_hoyle_coulomb_bracket
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (e_aa R_aa d_13 E_C_tri E_C_obt E_C_chain : R)
    (he : 0 < e_aa) (hR_lt_d : R_aa < d_13) (hd_le_2R : d_13 ≤ 2 * R_aa)
    (h_tri : E_C_tri = 3 * e_aa)
    (h_obt : d_13 * E_C_obt = (2 * d_13 + R_aa) * e_aa)
    (h_chain : 2 * E_C_chain = 5 * e_aa) :
    2 * d_13 * E_C_tri - 2 * d_13 * E_C_obt = 2 * e_aa * (d_13 - R_aa) ∧
    2 * d_13 * E_C_obt - 2 * d_13 * E_C_chain = e_aa * (2 * R_aa - d_13) ∧
    2 * d_13 * E_C_chain ≤ 2 * d_13 * E_C_obt ∧
    2 * d_13 * E_C_obt < 2 * d_13 * E_C_tri := by
  have h1 : 2 * d_13 * E_C_tri - 2 * d_13 * E_C_obt = 2 * e_aa * (d_13 - R_aa) := by
    calc
      2 * d_13 * E_C_tri - 2 * d_13 * E_C_obt
          = 2 * d_13 * (3 * e_aa) - 2 * (d_13 * E_C_obt) := by rw [h_tri]; ring
      _ = 2 * d_13 * (3 * e_aa) - 2 * ((2 * d_13 + R_aa) * e_aa) := by rw [h_obt]
      _ = 2 * e_aa * (d_13 - R_aa) := by ring
  have h2 : 2 * d_13 * E_C_obt - 2 * d_13 * E_C_chain = e_aa * (2 * R_aa - d_13) := by
    calc
      2 * d_13 * E_C_obt - 2 * d_13 * E_C_chain
          = 2 * (d_13 * E_C_obt) - d_13 * (2 * E_C_chain) := by ring
      _ = 2 * ((2 * d_13 + R_aa) * e_aa) - d_13 * (5 * e_aa) := by rw [h_obt, h_chain]
      _ = e_aa * (2 * R_aa - d_13) := by ring
  have h_pos1 : 0 < 2 * e_aa * (d_13 - R_aa) := by
    have hdiff : 0 < d_13 - R_aa := sub_pos.mpr hR_lt_d
    nlinarith
  have h_nn2 : 0 ≤ e_aa * (2 * R_aa - d_13) := by
    have hdiff : 0 ≤ 2 * R_aa - d_13 := sub_nonneg.mpr hd_le_2R
    nlinarith
  refine ⟨h1, h2, by linarith, by linarith⟩

/-- **Theorem 3 (Hoyle Excitation & `^{8}Be`-Elimination Cluster Identity):**
With inter-alpha strong bond `V_aa`, compact `3α` three-body triangle term `W_3a`, and Coulomb unit
`e_aa`, let `E_Be8 = e_aa - V_aa`, `E_tri = 3 e_aa - 3 V_aa - W_3a`, and
`2 E_chain = 5 e_aa - 4 V_aa`. Then:
1. Cleared excitation energy `2 (E_chain - E_tri) = 2 V_aa + 2 W_3a - e_aa`,
2. Exact `V_aa`-free identity `2 E_chain = 4 E_Be8 + e_aa`,
3. Whenever `^{8}Be` is unbound (`E_Be8 > 0`) and `e_aa > 0`, the `2`-bond Hoyle cluster lies
   strictly above both `3α` (`0 < E_chain`) and `^{8}Be + α` (`E_Be8 < E_chain`). -/
theorem hoyle_excitation_and_be8_elimination_identity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (e_aa V_aa W_3a E_Be8 E_tri E_chain : R)
    (he : 0 < e_aa) (hBe8_pos : 0 < E_Be8)
    (h_be8 : E_Be8 = e_aa - V_aa)
    (h_tri : E_tri = 3 * e_aa - 3 * V_aa - W_3a)
    (h_chain : 2 * E_chain = 5 * e_aa - 4 * V_aa) :
    2 * (E_chain - E_tri) = 2 * V_aa + 2 * W_3a - e_aa ∧
    2 * E_chain = 4 * E_Be8 + e_aa ∧
    0 < E_chain ∧
    E_Be8 < E_chain := by
  have h_exc : 2 * (E_chain - E_tri) = 2 * V_aa + 2 * W_3a - e_aa := by
    linear_combination h_chain - 2 * h_tri
  have h_elim : 2 * E_chain = 4 * E_Be8 + e_aa := by
    linear_combination h_chain - 4 * h_be8
  refine ⟨h_exc, h_elim, by linarith, by linarith⟩

/-- **Theorem 4 (Exact `2:1` Sierpinski `K_4` Cluster Ratio for `^{16}O` vs `^{12}C`):**
In QOU's `K_4` Ikeda Sierpinski alpha-cluster grammar (`h(3) = 3` hinges in `^{12}C`, `h(4) = 6`
hinges in `^{16}O`), the `4α` excess binding of `^{16}O` is exactly twice the `3α` excess binding of
`^{12}C`, and the `^{12}C + α → ^{16}O` Q-value equals `Q(3α → ^{12}C)`. -/
theorem k4_ikeda_sierpinski_o16_c12_exact_two_to_one
    {R : Type*} [CommRing R]
    (B_alpha net_hinge B_C12 B_O16 : R)
    (hC12 : B_C12 = 3 * B_alpha + 3 * net_hinge)
    (hO16 : B_O16 = 4 * B_alpha + 6 * net_hinge) :
    B_O16 - 4 * B_alpha = 2 * (B_C12 - 3 * B_alpha) ∧
    B_O16 - B_C12 - B_alpha = B_C12 - 3 * B_alpha := by
  constructor
  · linear_combination hO16 - 2 * hC12
  · linear_combination hO16 - 2 * hC12

/-- **Theorem 5 (Triple-Alpha Boltzmann Rate Sensitivity & Temperature Amplification):**
For the resonant triple-alpha rate `ln ⟨σv⟩_{3α} = const - ε_H / (k_B T)`, a threshold shift `Δε_H`
induces a cleared log-rate shift `(k_B T) ΔL = -Δε_H`. Any positive shift `Δε_H > 0` strictly
suppresses the rate (`ΔL < 0`), and at a cooler stellar temperature `0 < k_B T_1 < k_B T_2`, the
same positive threshold shift produces a strictly stronger logarithmic suppression `ΔL_1 < ΔL_2`. -/
theorem triple_alpha_boltzmann_rate_sensitivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (kBT1 kBT2 deps dL1 dL2 : R)
    (hT1 : 0 < kBT1) (hT12 : kBT1 < kBT2) (hdeps : 0 < deps)
    (h1 : kBT1 * dL1 = -deps)
    (h2 : kBT2 * dL2 = -deps) :
    dL1 < 0 ∧ dL2 < 0 ∧ dL1 < dL2 := by
  have hdL1_neg : dL1 < 0 := by nlinarith
  have hdL2_neg : dL2 < 0 := by nlinarith
  have hprod : kBT1 * dL1 = kBT2 * dL2 := by linarith
  have hdL1_lt_dL2 : dL1 < dL2 := by nlinarith
  exact ⟨hdL1_neg, hdL2_neg, hdL1_lt_dL2⟩

/-- **Theorem 6 (Cleared `q_0`-Elasticity Linear Propagation for the Hoyle Threshold):**
Under single-parameter substrate variation `δ_q = δq / q_0`, the linearized Hoyle threshold shift
decomposes exactly into the electromagnetic (`c_EM * κ_α`) and strong (`c_strong * κ_strong`)
channels. -/
theorem hoyle_q0_elasticity_linear_propagation
    {R : Type*} [CommRing R]
    (c_EM kappa_alpha c_strong kappa_strong delta_q deps_EM deps_strong deps_tot S_q : R)
    (hEM : deps_EM = c_EM * kappa_alpha * delta_q)
    (hSt : deps_strong = c_strong * kappa_strong * delta_q)
    (hTot : deps_tot = deps_EM + deps_strong)
    (hSq : S_q = c_EM * kappa_alpha + c_strong * kappa_strong) :
    deps_tot = S_q * delta_q := by
  rw [hTot, hEM, hSt, hSq]
  ring

/-- **Theorem 7 (QOU Constructive Hoyle Sign-Lock — Zero Accidental Cancellation):**
In QOU, Coulomb repulsion raises `ε_H` (`c_EM > 0`) while `κ_α < 0`, and stronger attraction /
larger `X_q` lowers `ε_H` (`c_strong < 0`) while `κ_strong > 0`. Therefore both channels carry the
same strictly negative sign, giving `S_q < c_EM * κ_α < 0` and strictly forbidding EM-vs-strong
cancellation. -/
theorem qou_constructive_hoyle_sign_lock_no_cancellation
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c_EM kappa_alpha c_strong kappa_strong S_q : R)
    (hcEM : 0 < c_EM) (hka : kappa_alpha < 0)
    (hcSt : c_strong < 0) (hkSt : 0 < kappa_strong)
    (hSq : S_q = c_EM * kappa_alpha + c_strong * kappa_strong) :
    c_EM * kappa_alpha < 0 ∧
    c_strong * kappa_strong < 0 ∧
    S_q < c_EM * kappa_alpha ∧
    S_q < 0 := by
  have h1 : c_EM * kappa_alpha < 0 := mul_neg_of_pos_of_neg hcEM hka
  have h2 : c_strong * kappa_strong < 0 := mul_neg_of_neg_of_pos hcSt hkSt
  refine ⟨h1, h2, by linarith, by linarith⟩

/-- **Theorem 8 (Coupled QOU Stellar-Carbon Window Strictly Tighter Than Pure-EM Floor):**
Given constructive reinforcement `S_q < S_EM < 0` and a positive carbon-survival margin
`Δ_surv > 0`, any nonzero substrate excursion `abs_dq > 0` satisfying the full coupled bound
`abs_dq * (-S_q) ≤ Δ_surv` satisfies the pure-EM bound strictly (`abs_dq * (-S_EM) < Δ_surv`). -/
theorem anthropic_stellar_carbon_q0_window_bound
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (S_q S_EM abs_dq Delta_surv : R)
    (h_reinf : S_q < S_EM)
    (h_abs_pos : 0 < abs_dq)
    (h_coupled : abs_dq * (-S_q) ≤ Delta_surv) :
    abs_dq * (-S_EM) < Delta_surv := by
  have h_neg : -S_EM < -S_q := by linarith
  have h_mul : abs_dq * (-S_EM) < abs_dq * (-S_q) := mul_lt_mul_of_pos_left h_neg h_abs_pos
  linarith

/-- **Theorem 9 (Two-Sided `q_0` Pinch: `^{8}Be` Binding Above vs Hoyle Suppression Below):**
With negative QOU substrate slopes `S_Be8 < 0` and `S_Hoyle < 0` and positive observed thresholds
`E_Be8_0 > 0`, `ε_H_0 > 0`:
1. Any upward substrate shift `δ_q > 0` strictly lowers the `^{8}Be` threshold toward binding
   (`E_Be8_new < E_Be8_0`),
2. Any downward substrate shift `δ_q < 0` strictly raises the Hoyle threshold (`ε_H_0 < ε_H_new`),
suppressing triple-alpha carbon synthesis. -/
theorem be8_and_hoyle_two_sided_q0_pinch
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (S_Be8 S_Hoyle E_Be8_0 eps_H_0 dq_up dq_down : R)
    (hSBe : S_Be8 < 0) (hSH : S_Hoyle < 0)
    (hup : 0 < dq_up) (hdown : dq_down < 0) :
    E_Be8_0 + S_Be8 * dq_up < E_Be8_0 ∧
    eps_H_0 < eps_H_0 + S_Hoyle * dq_down := by
  have h1 : S_Be8 * dq_up < 0 := mul_neg_of_neg_of_pos hSBe hup
  have h2 : 0 < S_Hoyle * dq_down := mul_pos_of_neg_of_neg hSH hdown
  exact ⟨by linarith, by linarith⟩

end QOU.Nuclear.HoyleStateTripleAlphaAndQSensitivityBridge
