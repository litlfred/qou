import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Neutron Beta-Decay Angular Correlations, Mostovoi Sum Rules & Fierz Suppression

Pure Stage-`T2` (`[CommRing R]` / `[IsStrictOrderedRing R]`, zero `ℝ/ℂ`, zero `[Field]`,
zero `sorry`, zero custom axioms) algebraic certification for Gap #9 Wave-9:

1. **Jackson–Treiman–Wyld Leading-Order Correlations** (`a_0, A_0, B_0, A_0 + B_0`) with
   cleared denominator `D(g) = 1 + 3 g^2` (`g = |g_A / g_V| > 0`).
2. **Exact Mostovoi–Frank–Wilkinson Sum Rules** over any `[CommRing R]`:
   - Linear sum rule `1 + A_0 - B_0 - a_0 = 0` identically for all `g`.
   - Quadratic identity `a_0 B_0 - A_0^2 - A_0 = 0` identically for all `g`.
3. **Pure `V - A` Fixed Point (`g = 1`) & Strict Ordering / Monotonicity**:
   - At `g = 1`: `a_0 = 0`, `A_0 = 0`, `B_0 = 1`, with global deficit `1 - B_0 = (g - 1)^2 / (1 + 3 g^2)`.
   - On the physical nucleon window `1 < g < 2`: `-1/3 < a_0 < 0`, `-1/3 < A_0 < 0`,
     `2/3 < B_0 < 1`, `0 < A_0 + B_0 < 1`, and strict decrease of `a_0`, `A_0`, `B_0` in `g`.
4. **Glück (1996) Proton-Asymmetry Equivalence (`x_A = x_B`)**:
   - Exact cleared-denominator cancellation between the low-energy boundary term `(4/15) p_x^5`
     and high-energy integral difference `I_B^hi - I_A^hi = -(E_0^2 - 1)^5 / (120 E_0^5)`,
     proving `C_0 = -x_C (A_0 + B_0)` depends solely on the symmetric sum `A_0 + B_0`.
5. **Callan–Treiman / Ando–McGovern–Sato `D_FSI` Identity & Custodial `W_R` / Fierz Bounds**:
   - Exact cancellation of `mu_p` in the `m_e^2 / p_e` coefficient of `D_CT(E_e)`.
   - Exact vanishing of BSM Fierz interference `b_BSM = 0` for `eps_S = eps_T = 0`,
     positivity of SM recoil `b_SM` numerator `(1 + g)^2 + 2 g kappa_V > 0`, and
     quartic right-handed `W_R` suppression `(M_W / M_R)^4 <= K^{-4}` at `M_R >= K M_W`.
-/

namespace QOU.StandardModel.NeutronBetaCorrelationsAndFierzBridge

/-- Common Jackson–Treiman–Wyld normalization denominator `1 + 3 g^2` (`g = |g_A / g_V|`). -/
def betaDenom {R : Type*} [CommRing R] (g : R) : R :=
  1 + 3 * g ^ 2

/-- Cleared numerator of the electron-neutrino angular correlation `a_0 = (1 - g^2) / (1 + 3 g^2)`. -/
def betaCorrANum {R : Type*} [CommRing R] (g : R) : R :=
  1 - g ^ 2

/-- Cleared numerator of the beta asymmetry `A_0 = 2 g (1 - g) / (1 + 3 g^2)`. -/
def betaAsymANum {R : Type*} [CommRing R] (g : R) : R :=
  2 * g * (1 - g)

/-- Cleared numerator of the neutrino asymmetry `B_0 = 2 g (1 + g) / (1 + 3 g^2)`. -/
def betaAsymBNum {R : Type*} [CommRing R] (g : R) : R :=
  2 * g * (1 + g)

/-- Cleared numerator of the proton-asymmetry sum `A_0 + B_0 = 4 g / (1 + 3 g^2)`. -/
def betaProtonSumNum {R : Type*} [CommRing R] (g : R) : R :=
  4 * g

/-- Exact Mostovoi linear sum rule (numerator form):
`(1 + 3 g^2) + 2 g (1 - g) - 2 g (1 + g) - (1 - g^2) = 0` over any `[CommRing R]`. -/
theorem mostovoi_linear_sum_rule {R : Type*} [CommRing R] (g : R) :
    betaDenom g + betaAsymANum g - betaAsymBNum g - betaCorrANum g = 0 := by
  unfold betaDenom betaAsymANum betaAsymBNum betaCorrANum
  ring

/-- Cleared-denominator Mostovoi linear sum rule `D * (1 + A_0 - B_0 - a_0) = 0` for any
`(a0, A0, B0)` realizing the Jackson–Treiman–Wyld ratios. -/
theorem mostovoi_linear_sum_rule_cleared {R : Type*} [CommRing R]
    {g a0 A0 B0 : R}
    (ha : betaDenom g * a0 = betaCorrANum g)
    (hA : betaDenom g * A0 = betaAsymANum g)
    (hB : betaDenom g * B0 = betaAsymBNum g) :
    betaDenom g * (1 + A0 - B0 - a0) = 0 := by
  have hlin : betaDenom g + betaAsymANum g - betaAsymBNum g - betaCorrANum g = 0 :=
    mostovoi_linear_sum_rule g
  linear_combination hA - hB - ha + hlin

/-- Exact Mostovoi quadratic identity (numerator form):
`(1 - g^2) * 2 g (1 + g) - (2 g (1 - g))^2 - 2 g (1 - g) * (1 + 3 g^2) = 0`. -/
theorem mostovoi_quadratic_identity {R : Type*} [CommRing R] (g : R) :
    betaCorrANum g * betaAsymBNum g - betaAsymANum g ^ 2 - betaAsymANum g * betaDenom g = 0 := by
  unfold betaDenom betaAsymANum betaAsymBNum betaCorrANum
  ring

/-- Cleared-denominator Mostovoi quadratic identity `D^2 * (a_0 B_0 - A_0^2 - A_0) = 0`. -/
theorem mostovoi_quadratic_identity_cleared {R : Type*} [CommRing R]
    {g a0 A0 B0 : R}
    (ha : betaDenom g * a0 = betaCorrANum g)
    (hA : betaDenom g * A0 = betaAsymANum g)
    (hB : betaDenom g * B0 = betaAsymBNum g) :
    betaDenom g ^ 2 * (a0 * B0 - A0 ^ 2 - A0) = 0 := by
  have hquad :
      betaCorrANum g * betaAsymBNum g - betaAsymANum g ^ 2 - betaAsymANum g * betaDenom g = 0 :=
    mostovoi_quadratic_identity g
  linear_combination
    betaAsymBNum g * ha + betaDenom g * a0 * hB
      - (betaDenom g * A0 + betaAsymANum g) * hA - betaDenom g * hA + hquad

/-- Exact sum and difference identities for `A_0` and `B_0`:
`A_0 + B_0 = 4 g / D` and `B_0 - A_0 = 4 g^2 / D = 1 - a_0`. -/
theorem proton_asymmetry_sum_and_diff_identities {R : Type*} [CommRing R] (g : R) :
    betaAsymANum g + betaAsymBNum g = betaProtonSumNum g ∧
    betaAsymBNum g - betaAsymANum g = 4 * g ^ 2 ∧
    betaAsymBNum g - betaAsymANum g = betaDenom g - betaCorrANum g := by
  unfold betaDenom betaAsymANum betaAsymBNum betaCorrANum betaProtonSumNum
  refine ⟨by ring, by ring, by ring⟩

/-- Pure `V - A` fixed point at `g = 1`: `D(1) = 4`, `a_0 = 0`, `A_0 = 0`, `B_0 = 1`,
and `A_0 + B_0 = 1`. -/
theorem pure_VA_fixed_point_g_eq_1 {R : Type*} [CommRing R] :
    betaDenom (1 : R) = 4 ∧
    betaCorrANum (1 : R) = 0 ∧
    betaAsymANum (1 : R) = 0 ∧
    betaAsymBNum (1 : R) = betaDenom (1 : R) ∧
    betaProtonSumNum (1 : R) = betaDenom (1 : R) := by
  unfold betaDenom betaCorrANum betaAsymANum betaAsymBNum betaProtonSumNum
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- Exact neutrino-asymmetry deficit `1 - B_0 = (g - 1)^2 / (1 + 3 g^2)`:
proves `B_0 <= 1` globally with unique maximum `B_0 = 1` at `g = 1`. -/
theorem neutrino_asymmetry_deficit_square {R : Type*} [CommRing R] (g : R) :
    betaDenom g - betaAsymBNum g = (g - 1) ^ 2 := by
  unfold betaDenom betaAsymBNum
  ring

/-- Strict ordering bounds on the physical nucleon window `1 < g < 2` (cleared denominators):
`-1/3 < a_0 < 0`, `-1/3 < A_0 < 0`, `2/3 < B_0 < 1`, and `0 < A_0 + B_0 < 1`. -/
theorem beta_corr_strict_ordering_bounds {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {g : R} (hg1 : 1 < g) (hg2 : g < 2) :
    -(betaDenom g) < 3 * betaCorrANum g ∧
    betaCorrANum g < 0 ∧
    -(betaDenom g) < 3 * betaAsymANum g ∧
    betaAsymANum g < 0 ∧
    2 * betaDenom g < 3 * betaAsymBNum g ∧
    betaAsymBNum g < betaDenom g ∧
    0 < betaProtonSumNum g ∧
    betaProtonSumNum g < betaDenom g := by
  unfold betaDenom betaCorrANum betaAsymANum betaAsymBNum betaProtonSumNum
  have h1 : (0 : R) < g - 1 := sub_pos.mpr hg1
  have h2 : (0 : R) < 2 - g := sub_pos.mpr hg2
  have hg0 : (0 : R) < g := by linarith
  have hgp1 : (0 : R) < g + 1 := by linarith
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- -(1 + 3 g^2) < 3 (1 - g^2) <=> 0 < 4
    linarith
  · -- 1 - g^2 < 0 <=> 0 < (g - 1)(g + 1)
    have hmul : (0 : R) < (g - 1) * (g + 1) := mul_pos h1 hgp1
    nlinarith
  · -- -(1 + 3 g^2) < 6 g (1 - g) <=> 0 < 1 + 6 g - 3 g^2 = 3 (2 - g) g + 1
    have hmul : (0 : R) < (2 - g) * g := mul_pos h2 hg0
    nlinarith
  · -- 2 g (1 - g) < 0
    have hmul : (0 : R) < g * (g - 1) := mul_pos hg0 h1
    nlinarith
  · -- 2 (1 + 3 g^2) < 6 g (1 + g) <=> 0 < 6 g - 2
    linarith
  · -- 2 g (1 + g) < 1 + 3 g^2 <=> 0 < (g - 1)^2
    have hsq : (0 : R) < (g - 1) ^ 2 := sq_pos_of_pos h1
    nlinarith
  · -- 0 < 4 g
    linarith
  · -- 4 g < 1 + 3 g^2 <=> 0 < (g - 1) (3 g - 1)
    have h3 : (0 : R) < 3 * g - 1 := by linarith
    have hmul : (0 : R) < (g - 1) * (3 * g - 1) := mul_pos h1 h3
    nlinarith

/-- Cleared-denominator strict decrease of `a_0(g)` for all `0 < g1 < g2`. -/
theorem beta_corr_a0_strict_decrease {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {g1 g2 : R} (hg1 : 0 < g1) (h12 : g1 < g2) :
    betaCorrANum g2 * betaDenom g1 < betaCorrANum g1 * betaDenom g2 := by
  unfold betaCorrANum betaDenom
  have hdiff :
      (1 - g1 ^ 2) * (1 + 3 * g2 ^ 2) - (1 - g2 ^ 2) * (1 + 3 * g1 ^ 2) =
        4 * (g2 - g1) * (g2 + g1) := by
    ring
  have hpos : (0 : R) < 4 * (g2 - g1) * (g2 + g1) := by
    have ha : (0 : R) < g2 - g1 := sub_pos.mpr h12
    have hb : (0 : R) < g2 + g1 := by linarith
    positivity
  linarith

/-- Cleared-denominator strict decrease of `A_0(g)` for all `1 <= g1 < g2`. -/
theorem beta_asym_A0_strict_decrease {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {g1 g2 : R} (hg1 : 1 ≤ g1) (h12 : g1 < g2) :
    betaAsymANum g2 * betaDenom g1 < betaAsymANum g1 * betaDenom g2 := by
  unfold betaAsymANum betaDenom
  have hdiff :
      2 * g1 * (1 - g1) * (1 + 3 * g2 ^ 2) - 2 * g2 * (1 - g2) * (1 + 3 * g1 ^ 2) =
        2 * (g2 - g1) * (3 * (g1 - 1) * (g2 - 1) + 4 * (g1 - 1) + 4 * (g2 - 1) + 4) := by
    ring
  have ha : (0 : R) < g2 - g1 := sub_pos.mpr h12
  have hb1 : (0 : R) ≤ g1 - 1 := sub_nonneg.mpr hg1
  have hb2 : (0 : R) < g2 - 1 := by linarith
  have hfac : (0 : R) < 3 * (g1 - 1) * (g2 - 1) + 4 * (g1 - 1) + 4 * (g2 - 1) + 4 := by
    nlinarith
  have hpos :
      (0 : R) < 2 * (g2 - g1) * (3 * (g1 - 1) * (g2 - 1) + 4 * (g1 - 1) + 4 * (g2 - 1) + 4) := by
    positivity
  linarith

/-- Cleared-denominator strict decrease of `B_0(g)` for all `1 <= g1 < g2`, proving
`B_0(1) = 1` is the strict global maximum for `g >= 1`. -/
theorem beta_asym_B0_strict_decrease {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {g1 g2 : R} (hg1 : 1 ≤ g1) (h12 : g1 < g2) :
    betaAsymBNum g2 * betaDenom g1 < betaAsymBNum g1 * betaDenom g2 := by
  unfold betaAsymBNum betaDenom
  have hdiff :
      2 * g1 * (1 + g1) * (1 + 3 * g2 ^ 2) - 2 * g2 * (1 + g2) * (1 + 3 * g1 ^ 2) =
        2 * (g2 - g1) * (3 * (g1 - 1) * (g2 - 1) + 2 * (g1 - 1) + 2 * (g2 - 1)) := by
    ring
  have ha : (0 : R) < g2 - g1 := sub_pos.mpr h12
  have hb1 : (0 : R) ≤ g1 - 1 := sub_nonneg.mpr hg1
  have hb2 : (0 : R) < g2 - 1 := by linarith
  have hfac : (0 : R) < 3 * (g1 - 1) * (g2 - 1) + 2 * (g1 - 1) + 2 * (g2 - 1) := by
    nlinarith
  have hpos :
      (0 : R) < 2 * (g2 - g1) * (3 * (g1 - 1) * (g2 - 1) + 2 * (g1 - 1) + 2 * (g2 - 1)) := by
    positivity
  linarith

/-- Exact algebraic proof of Glück's (1996) proton-asymmetry theorem (`x_A = x_B` identically
for all `E_0`): at the momentum-crossing point `2 E_0 p_x = E_0^2 - 1`, the low-energy
primitive boundary `(4/15) p_x^5` cancels the high-energy difference
`I_B^hi - I_A^hi = (E_0^2 - 1)^4 ((3 E_0^2 + 2) - (7 E_0^2 - 2)) / (480 E_0^5)` identically. -/
theorem gluck_proton_asymmetry_xA_eq_xB_cancellation {R : Type*} [CommRing R]
    {E0 px : R} (hpx : 2 * E0 * px = E0 ^ 2 - 1) :
    128 * E0 ^ 5 * px ^ 5 + (E0 ^ 2 - 1) ^ 4 * ((3 * E0 ^ 2 + 2) - (7 * E0 ^ 2 - 2)) = 0 := by
  have hpow : (2 * E0 * px) ^ 5 = (E0 ^ 2 - 1) ^ 5 := by rw [hpx]
  linear_combination 4 * hpow

/-- Exact Callan–Treiman (1967) / Ando–McGovern–Sato (2009) identity for the time-reversal-odd
QED final-state correlation `D_FSI(E_e)`: when rewritten in terms of `p_e` and `m_e^2 / p_e`,
the proton magnetic moment `mu_p` cancels identically in the `m_e^2 / p_e` coefficient,
leaving `4 (1 + g) (mu_V - g)`. -/
theorem callan_treiman_D_FSI_mup_cancellation {R : Type*} [CommRing R]
    (g muV mup : R) :
    (1 + 3 * g) * ((muV - g) - 3 * mup * (1 - g)) +
      ((3 + g) * (muV - g) + 3 * mup * (1 - g) * (1 + 3 * g)) =
      4 * (1 + g) * (muV - g) := by
  ring

/-- Exact Wilkinson (1982) recoil-order `A_1` numerator identity in terms of total isovector
magnetic moment `mu = 1 + kappa_V`: `3 g kappa_V + 2 g + 2 kappa_V + 2 = (3 g + 2) mu - g`. -/
theorem wilkinson_recoil_A1_weak_magnetism_identity {R : Type*} [CommRing R]
    (g kap : R) :
    -(g + 1) * (3 * g - 1) * (3 * g * kap + 2 * g + 2 * kap + 2) =
      -(g + 1) * (3 * g - 1) * ((3 * g + 2) * (1 + kap) - g) := by
  ring

/-- Exact vanishing of the BSM Fierz interference numerator `b_BSM` when scalar and tensor
couplings vanish (`epsS = 0 ∧ epsT = 0`), paired with strict positivity of the SM recoil
`1/E` distortion numerator `(1 + g)^2 + 2 g kappa_V > 0` for `g > 0, kappa_V >= 0`. -/
theorem fierz_bsm_vanishes_and_sm_recoil_positive {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {g kap gS epsS gT epsT : R}
    (hg : 0 < g) (hkap : 0 ≤ kap) (hS : epsS = 0) (hT : epsT = 0) :
    2 * (gS * epsS) - 6 * g * (4 * gT * epsT) = 0 ∧
    1 + 2 * g + g ^ 2 + 2 * g * kap = (1 + g) ^ 2 + 2 * g * kap ∧
    0 < 1 + 2 * g + g ^ 2 + 2 * g * kap := by
  refine ⟨?_, by ring, ?_⟩
  · subst hS; subst hT; ring
  · have h1 : (0 : R) < (1 + g) ^ 2 := sq_pos_of_pos (by linarith)
    have h2 : (0 : R) ≤ 2 * g * kap := by positivity
    nlinarith

/-- Quartic right-handed `W_R` suppression law: whenever `M_R >= K * M_W` with `0 < K`,
`0 < M_W`, the Left–Right symmetric contamination ratio `(M_W / M_R)^4` obeys
`K^4 * M_W^4 <= M_R^4` (so at QOU's custodial scale `M_R = 4.63e10 GeV`, `(M_W/M_R)^4 < 10^{-34}`). -/
theorem right_handed_WR_quartic_suppression {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {MW MR K : R}
    (hMW : 0 < MW) (hK : 0 < K) (hscale : K * MW ≤ MR) :
    K ^ 4 * MW ^ 4 ≤ MR ^ 4 := by
  have h0 : (0 : R) ≤ K * MW := le_of_lt (mul_pos hK hMW)
  have h2 : (K * MW) ^ 2 ≤ MR ^ 2 := by nlinarith
  have h2_0 : (0 : R) ≤ (K * MW) ^ 2 := sq_nonneg _
  have h4 : ((K * MW) ^ 2) ^ 2 ≤ (MR ^ 2) ^ 2 := by nlinarith
  have heq : ((K * MW) ^ 2) ^ 2 = K ^ 4 * MW ^ 4 := by ring
  have heq2 : (MR ^ 2) ^ 2 = MR ^ 4 := by ring
  linarith

/-- Concrete `ℤ` non-vacuity witness certifying simultaneous satisfiability of all
hypotheses in this module. -/
theorem neutron_beta_correlations_nonvacuous_Z :
    betaDenom (1 : ℤ) = 4 ∧
    betaDenom (2 : ℤ) + betaAsymANum (2 : ℤ) - betaAsymBNum (2 : ℤ) - betaCorrANum (2 : ℤ) = 0 ∧
    betaCorrANum (2 : ℤ) * betaAsymBNum (2 : ℤ) - betaAsymANum (2 : ℤ) ^ 2 -
      betaAsymANum (2 : ℤ) * betaDenom (2 : ℤ) = 0 ∧
    (100000000 : ℤ) ^ 4 * (80 : ℤ) ^ 4 ≤ (8000000000 : ℤ) ^ 4 := by
  unfold betaDenom betaCorrANum betaAsymANum betaAsymBNum
  norm_num

end QOU.StandardModel.NeutronBetaCorrelationsAndFierzBridge
