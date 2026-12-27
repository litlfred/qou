import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Heavy-Quarkonium Radiative (E1/M1) and Annihilation (e+e-, gamma gamma, ggg) Decays Bridge (Stage-T2)

Pure `[CommRing R]` / `[IsStrictOrderedRing R]` algebraic and order-theoretic formalization
of wavefunction-free heavy-quarkonium annihilation and radiative decay laws (Gap #8 — Wave 12):

1. **Exact Charm-to-Bottom Charge Ratio (`e_c^2 / e_b^2 = 4`) & KMRR `gamma gamma / e+e-` Ratio:**
   - Cleared quark charges $3 e_c = 2$ and $3 e_b = -1$ satisfy $9 e_c^2 = 4$, $9 e_b^2 = 1$,
     and $e_c^2 = 4 e_b^2$.
   - Exact $|R_S(0)|^2$ and $N_c$ cancellation in Kwong-Mackenzie-Rosenfeld-Rosner (KMRR 1988):
     $M_P^2 \Gamma(\eta_Q \to \gamma\gamma) = 3 e_Q^2 M_V^2 \Gamma(V_Q \to e^+e^-)$,
     giving exact LO ratios $4/3$ (charmonium) and $1/3$ (bottomonium), plus strict positivity
     of the NLO QCD coefficient $(\pi^2 - 20 + 16)/3 = (\pi^2 - 4)/3 > 0$ for $\pi > 3$.
2. **OZI Three-Gluon Annihilation & `chi_{Q2} / chi_{Q0}` Spin-Algebraic `4/15` Ratio:**
   - Strict OZI positivity $0 < 10 (\pi^2 - 9) \alpha_s^3$ for $\pi > 3, \alpha_s > 0$,
     and exact $4\times$ bottomonium-over-charmonium $1/e_Q^2$ enhancement.
   - Exact $|R'_P(0)|^2$ cancellation giving $15 \Gamma(\chi_{Q2} \to \gamma\gamma)
     = 4 \Gamma(\chi_{Q0} \to \gamma\gamma)$ at LO, and strict NLO suppression below $4/15$
     under $1 - 16\alpha_s/(3\pi)$ for $0 < 16\alpha_s < 3\pi$.
3. **M1 & E1 Radiative Decay Laws (Zero Dipole-Integral Fitting):**
   - Exact $4 : 1$ charm-to-bottom magnetic-dipole charge scaling for M1 transitions.
   - Exact dipole matrix-element cancellation in E1 transitions $\chi_{QJ} \to V_Q \gamma$
     ($\Gamma_i k_j^3 = \Gamma_j k_i^3$) and strict ordering $\Gamma(\chi_{Q0}) <
     \Gamma(\chi_{Q1}) < \Gamma(\chi_{Q2})$ for $0 < k_0 < k_1 < k_2$.
-/

namespace QOU.StandardModel.QuarkoniumRadiativeAndLeptonicDecaysBridge

/-! ## §1. Quark Charge Ratio, KMRR `gamma gamma / e+e-`, and `chi_{Q2}/chi_{Q0}` Identities -/

section QuarkoniumAnnihilationAlgebra

variable {R : Type*} [CommRing R]

/-- **Exact charm-to-bottom electric-charge-squared ratio (`e_c^2 = 4 e_b^2`):**
from cleared quark charges $3 e_c = 2$ and $3 e_b = -1$, we have $9 e_c^2 = 4$, $9 e_b^2 = 1$,
and $9 e_c^2 = 4 (9 e_b^2)$. -/
theorem quark_charge_squared_ratio_four_to_one
    {ec eb : R} (hc : 3 * ec = 2) (hb : 3 * eb = -1) :
    (9 * ec ^ 2 = 4) ∧ (9 * eb ^ 2 = 1) ∧ (9 * ec ^ 2 = 4 * (9 * eb ^ 2)) := by
  have h1 : 9 * ec ^ 2 = 4 := by linear_combination (3 * ec + 2) * hc
  have h2 : 9 * eb ^ 2 = 1 := by linear_combination (3 * eb - 1) * hb
  refine ⟨h1, h2, ?_⟩
  linear_combination h1 - 4 * h2

/-- **Exact KMRR (1988) `gamma gamma / e+e-` wavefunction cancellation & `4/3` / `1/3` factors:**
from Van Royen-Weisskopf $3 M_V^2 \Gamma_{ee} = 4 N_c \alpha^2 e_Q^2 R_0^2$ and
$M_P^2 \Gamma_{\gamma\gamma} = 4 N_c \alpha^2 e_Q^4 R_0^2$:
1. General cancellation: $M_P^2 \Gamma_{\gamma\gamma} = 3 e_Q^2 M_V^2 \Gamma_{ee}$,
2. Charmonium ($9 e_c^2 = 4$): $3 M_P^2 \Gamma_{\gamma\gamma} = 4 M_V^2 \Gamma_{ee}$ (LO ratio $4/3$),
3. Bottomonium ($9 e_b^2 = 1$): $3 M_P^2 \Gamma_{\gamma\gamma} = M_V^2 \Gamma_{ee}$ (LO ratio $1/3$). -/
theorem kmrr_nc3_four_thirds_and_one_third_ratios
    {Nc alpha eQ2 R02 MV2 MP2 G_ee G_gg : R}
    (h_ee : 3 * MV2 * G_ee = 4 * Nc * alpha ^ 2 * eQ2 * R02)
    (h_gg : MP2 * G_gg = 4 * Nc * alpha ^ 2 * eQ2 ^ 2 * R02) :
    (MP2 * G_gg = 3 * eQ2 * (MV2 * G_ee)) ∧
    (9 * eQ2 = 4 → 3 * (3 * MP2 * G_gg) = 3 * (4 * MV2 * G_ee)) ∧
    (9 * eQ2 = 1 → 3 * (3 * MP2 * G_gg) = 3 * (MV2 * G_ee)) := by
  have hgen : MP2 * G_gg = 3 * eQ2 * (MV2 * G_ee) := by
    linear_combination h_gg - eQ2 * h_ee
  refine ⟨hgen, ?_, ?_⟩
  · intro hc
    linear_combination 9 * hgen + 3 * MV2 * G_ee * hc
  · intro hb
    linear_combination 9 * hgen + 3 * MV2 * G_ee * hb

/-- **Exact spin-algebraic `4/15` ratio for `chi_{Q2} / chi_{Q0} -> gamma gamma`:**
from P-wave annihilation widths $M^4 \Gamma_0 = 12 \alpha^2 e_Q^4 R_1^2$ and
$5 M^4 \Gamma_2 = 16 \alpha^2 e_Q^4 R_1^2$, the derivative wavefunction $|R'_P(0)|^2$ cancels
identically: $15 M^4 \Gamma_2 = 4 M^4 \Gamma_0$. -/
theorem chi_q2_to_chi_q0_four_fifteenths_spin_ratio
    {alpha eQ4 R12 M4 G0 G2 : R}
    (h0 : M4 * G0 = 12 * alpha ^ 2 * eQ4 * R12)
    (h2 : 5 * M4 * G2 = 16 * alpha ^ 2 * eQ4 * R12) :
    15 * (M4 * G2) = 4 * (M4 * G0) := by
  linear_combination 3 * h2 - 4 * h0

/-- **Exact M1 magnetic-dipole `4 : 1` charm-to-bottom charge scaling & E1 `k_J^3` cancellation:**
1. At equal $(k^3 / m_Q^2, I^2)$ and $9 e_c^2 = 4$, $9 e_b^2 = 1$, M1 widths satisfy
   $3 m^2 \Gamma_{\mathrm{M1},c} = 4 (3 m^2 \Gamma_{\mathrm{M1},b})$.
2. For E1 transitions $9 \Gamma_J = 4 \alpha e_Q^2 k_J^3 d^2$ ($J \in \{0, 1, 2\}$), the radial
   dipole matrix element $d^2$ cancels identically:
   $9 (\Gamma_1 k_0^3) = 9 (\Gamma_0 k_1^3)$, $9 (\Gamma_2 k_0^3) = 9 (\Gamma_0 k_2^3)$, and
   $9 (\Gamma_2 k_1^3) = 9 (\Gamma_1 k_2^3)$. -/
theorem m1_four_to_one_and_e1_k_cubed_cancellation
    {alpha ec2 eb2 m2 k3 I2 G_M1c G_M1b k0 k1 k2 d2 G0 G1 G2 : R}
    (hc : 9 * ec2 = 4) (hb : 9 * eb2 = 1)
    (hMc : 3 * m2 * G_M1c = 4 * alpha * ec2 * k3 * I2)
    (hMb : 3 * m2 * G_M1b = 4 * alpha * eb2 * k3 * I2)
    (hE0 : 9 * G0 = 4 * alpha * ec2 * k0 ^ 3 * d2)
    (hE1 : 9 * G1 = 4 * alpha * ec2 * k1 ^ 3 * d2)
    (hE2 : 9 * G2 = 4 * alpha * ec2 * k2 ^ 3 * d2) :
    (9 * (3 * m2 * G_M1c) = 9 * (4 * (3 * m2 * G_M1b))) ∧
    (9 * (G1 * k0 ^ 3) = 9 * (G0 * k1 ^ 3)) ∧
    (9 * (G2 * k0 ^ 3) = 9 * (G0 * k2 ^ 3)) ∧
    (9 * (G2 * k1 ^ 3) = 9 * (G1 * k2 ^ 3)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination 9 * hMc - 36 * hMb + (4 * alpha * k3 * I2) * hc - (16 * alpha * k3 * I2) * hb
  · linear_combination k0 ^ 3 * hE1 - k1 ^ 3 * hE0
  · linear_combination k0 ^ 3 * hE2 - k2 ^ 3 * hE0
  · linear_combination k1 ^ 3 * hE2 - k2 ^ 3 * hE1

end QuarkoniumAnnihilationAlgebra

/-! ## §2. Order-Theoretic Positivity, NLO Suppression & E1 Phase-Space Hierarchy -/

section QuarkoniumOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **OZI three-gluon positivity ($\pi^2 > 9$) and KMRR NLO coefficient positivity ($\pi^2 > 4$):**
for any $\pi_c > 3$ and $\alpha_s > 0$:
1. $0 < \pi_c^2 - 9$ and $0 < 10 (\pi_c^2 - 9) \alpha_s^3$,
2. Exact KMRR NLO numerator $(\pi_c^2 - 20) + 16 = \pi_c^2 - 4 > 0$. -/
theorem ozi_three_gluon_and_kmrr_nlo_positivity
    {pi_c a_s : R} (hpi : 3 < pi_c) (has : 0 < a_s) :
    (0 < pi_c ^ 2 - 9) ∧
    (0 < 10 * (pi_c ^ 2 - 9) * a_s ^ 3) ∧
    ((pi_c ^ 2 - 20) + 16 = pi_c ^ 2 - 4) ∧
    (0 < pi_c ^ 2 - 4) := by
  have hpi2 : 9 < pi_c ^ 2 := by nlinarith
  have hdiff9 : 0 < pi_c ^ 2 - 9 := by linarith
  have has3 : 0 < a_s ^ 3 := by
    have has2 : 0 < a_s ^ 2 := by nlinarith
    have h := mul_pos has2 has
    simpa [pow_succ] using h
  have hozi : 0 < 10 * (pi_c ^ 2 - 9) * a_s ^ 3 := by
    have h10 : 0 < 10 * (pi_c ^ 2 - 9) := by linarith
    exact mul_pos h10 has3
  exact ⟨hdiff9, hozi, by ring, by linarith⟩

/-- **Strict E1 radiative width ordering $\Gamma(\chi_{Q0}) < \Gamma(\chi_{Q1}) < \Gamma(\chi_{Q2})$:**
for $0 < k_0 < k_1 < k_2$ (spin-orbit hierarchy $M_{\chi_0} < M_{\chi_1} < M_{\chi_2}$) and
positive dipole prefactor $C > 0$, strictly $C k_0^3 < C k_1^3 < C k_2^3$. -/
theorem e1_radiative_k_cubed_ordering_strict
    {C k0 k1 k2 : R} (hC : 0 < C) (hk0 : 0 < k0) (h01 : k0 < k1) (h12 : k1 < k2) :
    C * k0 ^ 3 < C * k1 ^ 3 ∧ C * k1 ^ 3 < C * k2 ^ 3 := by
  have hk1 : 0 < k1 := lt_trans hk0 h01
  have hk2 : 0 < k2 := lt_trans hk1 h12
  have hcube01 : k0 ^ 3 < k1 ^ 3 := by
    have hdiff : k1 ^ 3 - k0 ^ 3 = (k1 - k0) * (k1 ^ 2 + k1 * k0 + k0 ^ 2) := by ring
    have hpos : 0 < k1 ^ 2 + k1 * k0 + k0 ^ 2 := by nlinarith
    have hmul : 0 < (k1 - k0) * (k1 ^ 2 + k1 * k0 + k0 ^ 2) := mul_pos (by linarith) hpos
    linarith
  have hcube12 : k1 ^ 3 < k2 ^ 3 := by
    have hdiff : k2 ^ 3 - k1 ^ 3 = (k2 - k1) * (k2 ^ 2 + k2 * k1 + k1 ^ 2) := by ring
    have hpos : 0 < k2 ^ 2 + k2 * k1 + k1 ^ 2 := by nlinarith
    have hmul : 0 < (k2 - k1) * (k2 ^ 2 + k2 * k1 + k1 ^ 2) := mul_pos (by linarith) hpos
    linarith
  exact ⟨mul_lt_mul_of_pos_left hcube01 hC, mul_lt_mul_of_pos_left hcube12 hC⟩

/-- **Strict NLO QCD suppression of `chi_{Q2}/chi_{Q0} -> gamma gamma` below `4/15`:**
for $0 < \alpha_s$ and $16 \alpha_s < 3 \pi_c$, $0 < 3 \pi_c - 16 \alpha_s < 3 \pi_c$,
so $(4/15)(1 - 16\alpha_s/(3\pi)) \in (0, 4/15)$. -/
theorem chi_nlo_suppression_below_four_fifteenths_strict
    {pi_c a_s : R} (has : 0 < a_s) (hbound : 16 * a_s < 3 * pi_c) :
    0 < 3 * pi_c - 16 * a_s ∧ 3 * pi_c - 16 * a_s < 3 * pi_c := by
  constructor <;> linarith

end QuarkoniumOrder

end QOU.StandardModel.QuarkoniumRadiativeAndLeptonicDecaysBridge
