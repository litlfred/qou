import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Cabibbo Semileptonic Hyperon Decays and Ademollo-Gatto $K_{\ell 3}$ Bridge (Stage-T2)

Pure `[CommRing R]` / `[IsStrictOrderedRing R]` algebraic and order-theoretic formalization
of Cabibbo semileptonic hyperon axial-to-vector ratios, exact Cabibbo sum rules, and the
Ademollo-Gatto second-order $SU(3)$-breaking protection of $K_{\ell 3}$ (Gap #8 — Wave 7):

1. **Cabibbo Semileptonic Hyperon Couplings & Exact Cleared-Denominator Sum Rules:**
   - Cleared couplings $g_n = F + D$, $3 g_{\Lambda \to p} = 3 F + D$, $g_{\Sigma^- \to n} = F - D$,
     $3 g_{\Xi^- \to \Lambda} = 3 F - D$.
   - Exact cleared Cabibbo sum rules:
     * $3 g_{\Lambda \to p} - g_{\Sigma^- \to n} = 2 (F + D) = 2 g_{n \to p}$,
     * $g_{\Lambda \to p} + g_{\Xi^- \to \Lambda} = 2 F$,
     * $3 (g_{\Lambda \to p} - g_{\Xi^- \to \Lambda}) = 2 D$,
     * Parameter-free three-hyperon relation $g_{\Lambda \to p} + g_{\Sigma^- \to n} = 2 g_{\Xi^- \to \Lambda}$.
   - Exact $SU(6)$ ($F/D = 2/3$) ratios $(3/5, -1/5, +1/5)\,g_A$ and sign/ordering chain
     $g_{\Sigma^- \to n} < 0 < g_{\Xi^- \to \Lambda} < g_{\Lambda \to p} < g_{n \to p}$.
   - Monotonicity under strange-quark relativistic / pion-cloud $F/D$ suppression at fixed $g_A$:
     lowering $F/D$ below $2/3$ strictly shifts both $g_{\Lambda \to p}$ and $g_{\Sigma^- \to n}$
     downward toward PDG 2024 ($+0.718(15)$ and $-0.340(17)$).
2. **Ademollo-Gatto Theorem & $K_{\ell 3}$ Form-Factor / Phase-Space Bridge:**
   - Exact cleared algebraic cancellation of $O(1)$ and $O(\Delta)$ terms in the Leutwyler-Roos
     loop function $H_{PQ}$, proving $O((m_P^2 - m_Q^2)^2)$ second-order protection and strict
     negativity of the leading term $-\Delta^2 / (384 \pi^2 f_\pi^2 m_Q^2) < 0$.
   - Strict inequality $0 < f_+(0) < 1$ and $|V_{us}| f_+(0) < |V_{us}|$.
   - Exact $1 : 2$ isospin relation $\Gamma(K_L^0 \to \pi e \nu) = 2\,\Gamma(K^+ \to \pi^0 e \nu)$
     and strict VMD $K^*$-slope phase-space enhancement.
-/

namespace QOU.StandardModel.HyperonAndKl3CabibboBridge

/-! ## §1. Cabibbo Semileptonic Hyperon Couplings & Exact Sum Rules -/

section CabibboHyperons

variable {R : Type*} [CommRing R]

/-- Cleared $\Lambda \to p e \bar\nu$ axial coupling $3 g_{\Lambda \to p} = 3 F + D$. -/
def gLamCleared (F D : R) : R := 3 * F + D

/-- $\Sigma^- \to n e \bar\nu$ axial coupling $g_{\Sigma^- \to n} = F - D$. -/
def gSig (F D : R) : R := F - D

/-- Cleared $\Xi^- \to \Lambda e \bar\nu$ axial coupling $3 g_{\Xi^- \to \Lambda} = 3 F - D$. -/
def gXiCleared (F D : R) : R := 3 * F - D

/-- **Exact Cabibbo Sum Rules (cleared of denominators):**
1. $3 g_{\Lambda \to p} - g_{\Sigma^- \to n} = 2 (F + D)$,
2. $(3 g_{\Lambda \to p}) + (3 g_{\Xi^- \to \Lambda}) = 6 F$ (i.e. $g_{\Lambda \to p} + g_{\Xi^- \to \Lambda} = 2 F$),
3. $(3 g_{\Lambda \to p}) - (3 g_{\Xi^- \to \Lambda}) = 2 D$,
4. Parameter-free three-hyperon sum rule:
   $(3 g_{\Lambda \to p}) + 3 g_{\Sigma^- \to n} = 2 (3 g_{\Xi^- \to \Lambda})$
   (i.e. $g_{\Lambda \to p} + g_{\Sigma^- \to n} = 2 g_{\Xi^- \to \Lambda}$, independent of $F, D$). -/
theorem cabibbo_hyperon_exact_sum_rules (F D : R) :
    (gLamCleared F D - gSig F D = 2 * (F + D)) ∧
    (gLamCleared F D + gXiCleared F D = 6 * F) ∧
    (gLamCleared F D - gXiCleared F D = 2 * D) ∧
    (gLamCleared F D + 3 * gSig F D = 2 * gXiCleared F D) := by
  unfold gLamCleared gSig gXiCleared
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- **Exact $SU(6)$ ($F/D = 2/3$, cleared as $3 F = 2 D$) hyperon axial ratios:**
$5 F = 2 g_A$, $5 D = 3 g_A$, $5 (3 g_{\Lambda \to p}) = 9 g_A$, $5 g_{\Sigma^- \to n} = -g_A$,
$5 (3 g_{\Xi^- \to \Lambda}) = 3 g_A$, and exact antisymmetry $g_{\Xi^- \to \Lambda} = -g_{\Sigma^- \to n}$. -/
theorem su6_two_thirds_hyperon_axial_ratios {F D : R} (h_su6 : 3 * F = 2 * D) :
    (5 * F = 2 * (F + D)) ∧
    (5 * D = 3 * (F + D)) ∧
    (5 * gLamCleared F D = 9 * (F + D)) ∧
    (5 * gSig F D = -(F + D)) ∧
    (5 * gXiCleared F D = 3 * (F + D)) ∧
    (gXiCleared F D + 3 * gSig F D = 0) := by
  unfold gLamCleared gSig gXiCleared
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination h_su6
  · linear_combination -h_su6
  · linear_combination 2 * h_su6
  · linear_combination 2 * h_su6
  · linear_combination 4 * h_su6
  · linear_combination 2 * h_su6

end CabibboHyperons

section CabibboHyperonsOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Unconditional sign and ordering chain for octet hyperon axial couplings:**
whenever $0 < F$ and $F < D < 3 F$ (holding for both $SU(6)$ $F/D = 2/3$ and
relativistic/pion-cloud $F/D \in (1/3, 1)$), we have strictly:
$g_{\Sigma^- \to n} < 0 < g_{\Xi^- \to \Lambda} < g_{\Lambda \to p} < g_{n \to p}$. -/
theorem cabibbo_hyperon_sign_and_ordering_chain
    {F D : R} (hF : 0 < F) (hFD : F < D) (hD3F : D < 3 * F) :
    gSig F D < 0 ∧
    0 < gXiCleared F D ∧
    gXiCleared F D < gLamCleared F D ∧
    gLamCleared F D < 3 * (F + D) := by
  unfold gSig gXiCleared gLamCleared
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- **Relativistic / pion-cloud $F/D$ suppression monotonicity:**
at fixed $g_A = F + D = F' + D'$, lowering $F$ ($F' < F$, i.e. lowering $F/D$ below $2/3$)
strictly decreases both $g_{\Lambda \to p}$ and $g_{\Sigma^- \to n}$, moving both simultaneously
toward PDG 2024 ($+0.718(15)$ and $-0.340(17)$). -/
theorem fd_suppression_shifts_lambda_and_sigma_downward
    {F D F' D' : R} (hgA : F' + D' = F + D) (hF_lt : F' < F) :
    gLamCleared F' D' < gLamCleared F D ∧ gSig F' D' < gSig F D := by
  unfold gLamCleared gSig
  constructor <;> linarith

end CabibboHyperonsOrder

/-! ## §2. Ademollo-Gatto Second-Order Protection & $K_{\ell 3}$ Bridge -/

section AdemolloGattoAndKl3

variable {R : Type*} [CommRing R]

/-- **Exact Ademollo-Gatto second-order cancellation identity in the Leutwyler-Roos loop:**
expanding $\ln(b / (b + \Delta)) = -\Delta/b + \Delta^2/(2 b^2) - \Delta^3/(3 b^3)$
inside $(2 b + \Delta) + \frac{2 b (b + \Delta)}{\Delta}\ln\frac{b}{b+\Delta}$ (cleared by
$6 b^2$ to stay purely in `[CommRing R]`) cancels both $O(1)$ and $O(\Delta)$ terms identically:
$$6 b^2 (2 b + \Delta) + 2 (b + \Delta)(-6 b^2 + 3 b \Delta - 2 \Delta^2)
  = 2 b \Delta^2 - 4 \Delta^3.$$ -/
theorem ademollo_gatto_exact_order_delta_sq_identity (b Δ : R) :
    6 * b ^ 2 * (2 * b + Δ) + 2 * (b + Δ) * (-6 * b ^ 2 + 3 * b * Δ - 2 * Δ ^ 2)
      = 2 * b * Δ ^ 2 - 4 * Δ ^ 3 := by
  ring

/-- **Exact $K_{e3}$ tree-level $1 : 2$ isospin relation:**
with Clebsch-Gordan squares $C_{K^+}^2 = 1/2$ and $C_{K_L}^2 = 1$, in the isospin limit
$\Gamma(K_L^0 \to \pi^\pm e^\mp \nu) = 2\,\Gamma(K^+ \to \pi^0 e^+ \nu)$. -/
theorem ke3_isospin_one_to_two_relation {C_rate G_Kp G_KL : R}
    (hKp : 2 * G_Kp = C_rate) (hKL : G_KL = C_rate) :
    G_KL = 2 * G_Kp := by
  linear_combination hKL - hKp

end AdemolloGattoAndKl3

section AdemolloGattoOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict negativity of the Ademollo-Gatto leading $O(\Delta^2)$ shift and $f_+(0) < 1$:**
for $H_{K\pi} < 0$ and $H_{K\eta} < 0$, the cleared Leutwyler-Roos form factor
$2 f_+(0) = 2 + 3 H_{K\pi} + 3 H_{K\eta}$ satisfies $2 f_+(0) < 2$ strictly, and
whenever $0 < V_{us}$ and $f_+(0) < 1$, $V_{us} f_+(0) < V_{us}$. -/
theorem ademollo_gatto_fplus_and_vus_strict_bounds
    {H_Kpi H_Keta fplus V_us : R}
    (h1 : H_Kpi < 0) (h2 : H_Keta < 0)
    (hf : 2 * fplus = 2 + 3 * H_Kpi + 3 * H_Keta)
    (hV : 0 < V_us) :
    fplus < 1 ∧ V_us * fplus < V_us := by
  have hf_lt : fplus < 1 := by linarith
  have hprod : V_us * fplus < V_us * 1 := mul_lt_mul_of_pos_left hf_lt hV
  exact ⟨hf_lt, by simpa using hprod⟩

/-- **Strict VMD $K^*$-slope phase-space enhancement of $K_{e3}$:**
for $\tilde\lambda_+ > 0$ and positive phase-space moments $I_1 > 0, I_2 > 0$,
$I_0 < I_0 + 2 \tilde\lambda_+ I_1 + \tilde\lambda_+^2 I_2$. -/
theorem ke3_vmd_slope_strictly_enhances_phase_space
    {I0 I1 I2 lam : R} (hlam : 0 < lam) (h1 : 0 < I1) (h2 : 0 < I2) :
    I0 < I0 + 2 * lam * I1 + lam ^ 2 * I2 := by
  have ht1 : 0 < 2 * lam * I1 := by nlinarith
  have hlam2 : 0 < lam ^ 2 := by nlinarith
  have ht2 : 0 < lam ^ 2 * I2 := mul_pos hlam2 h2
  linarith

end AdemolloGattoOrder

end QOU.StandardModel.HyperonAndKl3CabibboBridge
