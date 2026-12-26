import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Strange Chiral Kaon Decays and Vector-Meson KSRF / Sakurai Bridge (Stage-T2)

Pure `[CommRing R]` / `[IsStrictOrderedRing R]` algebraic and order-theoretic formalization
extending Wave-5 chiral pion observables into the strange kaon and vector-meson KSRF/Sakurai
sector (Gap #8 — Wave 6):

1. **Kaon Leptonic Decay, Cabibbo Ratio, and Helicity-Suppressed Universality $R_{e/\mu}^K$:**
   - Exact cancellation of $G_F^2 |V_{us}|^2 f_K^2 / (4\pi)$ in $R_{e/\mu}^{K,\mathrm{tree}}$.
   - Exact phase-space monotonicity identity proving unconditionally
     $R_{e/\mu}^{K,\mathrm{tree}} < R_{e/\mu}^{\pi,\mathrm{tree}}$ whenever
     $0 < m_e^2 < m_\mu^2 < m_\pi^2 < m_K^2$ (explaining the $5\times$ drop from
     $1.23 \times 10^{-4}$ to $2.49 \times 10^{-5}$).
   - Strict downward QED shift $R_{e/\mu}^{K,\mathrm{KMS}} < R_{e/\mu}^{K,\mathrm{tree}}$
     for $\delta_{e/\mu}^K < 0$.
   - Cleared Cabibbo decay-width ratio $\Gamma(K^\pm \to \mu\nu)/\Gamma(\pi^\pm \to \mu\nu)$
     and strict $SU(3)$-breaking enhancement from $f_K > f_\pi$.
2. **KSRF Identity & $\rho \to \pi\pi$ Strong Decay Width:**
   - Coupling elimination from $m_\rho^2 = 2 g_{\rho\pi\pi}^2 f_\pi^2$ into
     $48\pi \Gamma_{\rho\pi\pi} = g_{\rho\pi\pi}^2 m_\rho \beta^3$, yielding the exact
     cleared KSRF width law $96\pi f_\pi^2 \Gamma_{\rho\pi\pi} = m_\rho^3 \beta^3$.
   - Exact $\pi$-cancellation at $g_{\rho\pi\pi} = 2\pi$ ($12 \Gamma_{\rho\pi\pi} = \pi m_\rho \beta^3$).
3. **Sakurai VMD Vector-Meson Leptonic Widths $\Gamma(\rho^0, \omega, \phi \to e^+e^-)$:**
   - Exact $SU(3)$ ideal-mixing squared-charge ratios $9 : 1 : 2$ (cleared by $18$) and strict
     width hierarchy $0 < \Gamma_\omega < \Gamma_\phi < \Gamma_\rho$.
   - Complete $\pi$-cancellation in $\Gamma(\rho^0 \to e^+e^-)$ at KSRF $g_\rho = 2\pi$
     ($9 \Gamma_{ee}^2 = 8 \alpha^4 f_\pi^2$).
   - **Sakurai Universal Hadronic–Leptonic Product Identity:** under $g_{\rho\pi\pi} = g_\rho$,
     both $g_\rho^2$ and $\pi$ cancel identically in
     $36\,\Gamma(\rho \to \pi\pi)\,\Gamma(\rho^0 \to e^+e^-) = \alpha^2 m_\rho^2 \beta^3$.
-/

namespace QOU.StandardModel.KaonDecaysAndVectorMesonKSRFBridge

/-! ## §1. Kaon Leptonic Decay, Cabibbo Ratio, and $R_{e/\mu}^K$ Universality -/

section KaonLeptonicDecays

variable {R : Type*} [CommRing R]

/-- **Exact cancellation of $G_F^2 |V_{us}|^2 f_K^2 / (4\pi)$ in $R_{e/\mu}^{K,\mathrm{tree}}$:**
the leptonic decay ratio depends solely on the lepton and kaon masses. -/
theorem kaon_universality_ratio_cleared_identity
    {C_K Gamma_Ke Gamma_Kmu me2 mmu2 mK2 : R}
    (he : Gamma_Ke = C_K * me2 * (mK2 - me2) ^ 2)
    (hmu : Gamma_Kmu = C_K * mmu2 * (mK2 - mmu2) ^ 2) :
    Gamma_Kmu * (me2 * (mK2 - me2) ^ 2) = Gamma_Ke * (mmu2 * (mK2 - mmu2) ^ 2) := by
  rw [he, hmu]
  ring

/-- **Exact phase-space monotonicity identity between pion and kaon universality ratios:**
$(m_\pi^2 - m_e^2)(m_K^2 - m_\mu^2) - (m_K^2 - m_e^2)(m_\pi^2 - m_\mu^2)
= (m_K^2 - m_\pi^2)(m_\mu^2 - m_e^2)$. -/
theorem kaon_vs_pion_phase_space_difference (me2 mmu2 mpi2 mK2 : R) :
    (mpi2 - me2) * (mK2 - mmu2) - (mK2 - me2) * (mpi2 - mmu2)
      = (mK2 - mpi2) * (mmu2 - me2) := by
  ring

/-- **Cleared Cabibbo decay-width ratio identity:**
canceling the common factor $C_{\mathrm{weak}} = G_F^2 m_\mu^2 / (4\pi)$ between
$\Gamma(K^\pm \to \mu\nu)$ and $\Gamma(\pi^\pm \to \mu\nu)$ yields
$\Gamma_\pi (|V_{us}|^2 f_K^2 K_K) = \Gamma_K (|V_{ud}|^2 f_\pi^2 K_\pi)$. -/
theorem cabibbo_kaon_pion_decay_ratio_cleared
    {C_weak Gamma_K Gamma_pi Vus2 Vud2 fK2 fpi2 K_K K_pi : R}
    (hK : Gamma_K = C_weak * Vus2 * fK2 * K_K)
    (hpi : Gamma_pi = C_weak * Vud2 * fpi2 * K_pi) :
    Gamma_pi * (Vus2 * fK2 * K_K) = Gamma_K * (Vud2 * fpi2 * K_pi) := by
  rw [hK, hpi]
  ring

end KaonLeptonicDecays

section KaonLeptonicDecaysOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Unconditional $R_{e/\mu}^{K,\mathrm{tree}} < R_{e/\mu}^{\pi,\mathrm{tree}}$ theorem:**
whenever $m_e^2 < m_\mu^2 < m_\pi^2 < m_K^2$, the phase-space factor
$(m_P^2 - m_e^2)/(m_P^2 - m_\mu^2)$ is strictly smaller for the kaon than for the pion,
yielding $(m_K^2 - m_e^2)^2 (m_\pi^2 - m_\mu^2)^2 < (m_\pi^2 - m_e^2)^2 (m_K^2 - m_\mu^2)^2$. -/
theorem kaon_universality_strictly_lt_pion_universality
    {me2 mmu2 mpi2 mK2 : R}
    (h1 : me2 < mmu2) (h2 : mmu2 < mpi2) (h3 : mpi2 < mK2) :
    (mK2 - me2) ^ 2 * (mpi2 - mmu2) ^ 2 < (mpi2 - me2) ^ 2 * (mK2 - mmu2) ^ 2 := by
  have hdiff : (mpi2 - me2) * (mK2 - mmu2) - (mK2 - me2) * (mpi2 - mmu2)
      = (mK2 - mpi2) * (mmu2 - me2) :=
    kaon_vs_pion_phase_space_difference me2 mmu2 mpi2 mK2
  have hpos_diff : 0 < (mK2 - mpi2) * (mmu2 - me2) := mul_pos (sub_pos.mpr h3) (sub_pos.mpr h1)
  have hA : 0 < (mK2 - me2) * (mpi2 - mmu2) := mul_pos (by linarith) (sub_pos.mpr h2)
  have hB : 0 < (mpi2 - me2) * (mK2 - mmu2) := by linarith
  have hsum : 0 < (mpi2 - me2) * (mK2 - mmu2) + (mK2 - me2) * (mpi2 - mmu2) := by linarith
  have hsq : ((mpi2 - me2) * (mK2 - mmu2)) ^ 2 - ((mK2 - me2) * (mpi2 - mmu2)) ^ 2
      = ((mpi2 - me2) * (mK2 - mmu2) - (mK2 - me2) * (mpi2 - mmu2))
        * ((mpi2 - me2) * (mK2 - mmu2) + (mK2 - me2) * (mpi2 - mmu2)) := by ring
  have hsq_pos : 0 < ((mpi2 - me2) * (mK2 - mmu2)) ^ 2 - ((mK2 - me2) * (mpi2 - mmu2)) ^ 2 := by
    rw [hsq]
    exact mul_pos (by linarith) hsum
  nlinarith

/-- **Kinoshita-Marciano-Sirlin QED radiative reduction of $R_{e/\mu}^K$:**
for $R_{e/\mu}^{K,\mathrm{tree}} > 0$ and $\delta_{e/\mu}^K < 0$,
$R_{e/\mu}^{K,\mathrm{tree}} (1 + \delta_{e/\mu}^K) < R_{e/\mu}^{K,\mathrm{tree}}$. -/
theorem kaon_universality_qed_strictly_lowers_ratio
    {RK_tree delta_K : R} (hR : 0 < RK_tree) (hd : delta_K < 0) :
    RK_tree * (1 + delta_K) < RK_tree := by
  have hneg : RK_tree * delta_K < 0 := mul_neg_of_pos_of_neg hR hd
  linarith

/-- **$SU(3)$-breaking enhancement of the Cabibbo decay-width ratio:**
whenever $0 < f_\pi < f_K$ and the kinematic Cabibbo prefactor $C > 0$,
$C f_\pi^2 < C f_K^2$ strictly enhances $\Gamma(K \to \mu\nu)/\Gamma(\pi \to \mu\nu)$. -/
theorem su3_breaking_fK_gt_fpi_enhances_cabibbo_ratio
    {C f_pi f_K : R} (hC : 0 < C) (hfpi : 0 < f_pi) (hord : f_pi < f_K) :
    C * f_pi ^ 2 < C * f_K ^ 2 := by
  have hsq : f_pi ^ 2 < f_K ^ 2 := by nlinarith
  exact mul_lt_mul_of_pos_left hsq hC

end KaonLeptonicDecaysOrder

/-! ## §2. KSRF Identity & $\rho \to \pi\pi$ Strong Decay Width -/

section KSRFRhoDecay

variable {R : Type*} [CommRing R]

/-- **Exact KSRF $\rho \to \pi\pi$ coupling-elimination identity:**
combining KSRF $m_\rho^2 = 2 g_{\rho\pi\pi}^2 f_\pi^2$ with
$48\pi \Gamma_{\rho\pi\pi} = g_{\rho\pi\pi}^2 m_\rho \beta^3$ eliminates $g_{\rho\pi\pi}^2$
to yield $96\pi f_\pi^2 \Gamma_{\rho\pi\pi} = m_\rho^3 \beta^3$. -/
theorem ksrf_rho_pipi_coupling_elimination
    {pi_s f_pi2 m_rho g_rho2 Gamma_rho beta3 : R}
    (h_ksrf : m_rho ^ 2 = 2 * g_rho2 * f_pi2)
    (h_width : 48 * pi_s * Gamma_rho = g_rho2 * m_rho * beta3) :
    96 * pi_s * f_pi2 * Gamma_rho = m_rho ^ 3 * beta3 := by
  linear_combination 2 * f_pi2 * h_width - m_rho * beta3 * h_ksrf

/-- **KSRF $g_{\rho\pi\pi} = 2\pi$ cancellation identity:**
at $g_{\rho\pi\pi}^2 = 4 \pi^2$, $48\pi \Gamma_{\rho\pi\pi} = 4 \pi^2 m_\rho \beta^3$
simplifies cleanly to $4\pi (12 \Gamma_{\rho\pi\pi} - \pi m_\rho \beta^3) = 0$. -/
theorem ksrf_g_2pi_pi_cancellation
    {pi_s m_rho Gamma_rho beta3 : R}
    (h_width : 48 * pi_s * Gamma_rho = 4 * pi_s ^ 2 * m_rho * beta3) :
    4 * pi_s * (12 * Gamma_rho - pi_s * m_rho * beta3) = 0 := by
  linear_combination h_width

end KSRFRhoDecay

/-! ## §3. Sakurai VMD Vector-Meson Leptonic Widths & Exact $SU(3)$ $9 : 1 : 2$ Ratios -/

section SakuraiVMD

variable {R : Type*} [CommRing R]

/-- **Exact $SU(3)$ ideal-mixing vector-meson quark-charge ratios ($9 : 1 : 2$, cleared by $18$):**
for $\rho^0 = (u\bar u - d\bar d)/\sqrt{2}$, $\omega = (u\bar u + d\bar d)/\sqrt{2}$,
and $\phi = s\bar s$ with $(3 e_u, 3 e_d, 3 e_s) = (2, -1, -1)$:
$18 Q_\rho^2 = (2 - (-1))^2 = 9$, $18 Q_\omega^2 = (2 + (-1))^2 = 1$, $18 Q_\phi^2 = 2(-1)^2 = 2$. -/
theorem su3_vector_meson_quark_charge_sq_nine_one_two :
    (((2 : R) - (-1)) ^ 2 = 9) ∧
    (((2 : R) + (-1)) ^ 2 = 1) ∧
    (2 * (-1 : R) ^ 2 = 2) := by
  refine ⟨by ring, by ring, by ring⟩

/-- **Exact $9 : 1 : 2$ leptonic width relations** for any common VMD prefactor $C_V$:
$\Gamma_\rho = 9 \Gamma_\omega$, $\Gamma_\phi = 2 \Gamma_\omega$, and $2 \Gamma_\rho = 9 \Gamma_\phi$. -/
theorem sakurai_vmd_nine_one_two_width_relations
    {C_V G_rho G_om G_phi : R}
    (hrho : G_rho = 9 * C_V) (hom : G_om = 1 * C_V) (hphi : G_phi = 2 * C_V) :
    G_rho = 9 * G_om ∧ G_phi = 2 * G_om ∧ 2 * G_rho = 9 * G_phi := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hrho - 9 * hom
  · linear_combination hphi - 2 * hom
  · linear_combination 2 * hrho - 9 * hphi

/-- **Complete $\pi$-cancellation in $\Gamma(\rho^0 \to e^+e^-)$ at KSRF $g_\rho = 2\pi$:**
combining $3 (4\pi^2) \Gamma_{ee} = 4\pi \alpha^2 m_\rho$ with KSRF $m_\rho^2 = 8 \pi^2 f_\pi^2$
yields $(16 \pi^4)(9 \Gamma_{ee}^2 - 8 \alpha^4 f_\pi^2) = 0$. -/
theorem sakurai_ksrf_2pi_pi_cancellation
    {pi_s alpha2 m_rho f_pi2 Gamma_ee : R}
    (h_vmd : 12 * pi_s ^ 2 * Gamma_ee = 4 * pi_s * alpha2 * m_rho)
    (h_ksrf : m_rho ^ 2 = 8 * pi_s ^ 2 * f_pi2) :
    (16 * pi_s ^ 4) * (9 * Gamma_ee ^ 2 - 8 * alpha2 ^ 2 * f_pi2) = 0 := by
  have hsq : (12 * pi_s ^ 2 * Gamma_ee) ^ 2 = (4 * pi_s * alpha2 * m_rho) ^ 2 :=
    congrArg (· ^ 2) h_vmd
  linear_combination hsq + 16 * pi_s ^ 2 * alpha2 ^ 2 * h_ksrf

/-- **Sakurai Universal Hadronic–Leptonic Product Identity:**
under vector-meson universality ($g_{\rho\pi\pi} = g_\rho$), both $g_\rho^2$ and $\pi$ cancel
identically in $\Gamma(\rho \to \pi\pi) \cdot \Gamma(\rho^0 \to e^+e^-)$:
$$(4\pi g_\rho^2)\,(36\,\Gamma_{\rho\pi\pi}\,\Gamma_{ee} - \alpha^2 m_\rho^2 \beta^3) = 0.$$ -/
theorem sakurai_universal_hadronic_leptonic_product
    {pi_s g_rho2 m_rho alpha2 beta3 Gamma_pipi Gamma_ee : R}
    (h_pipi : 48 * pi_s * Gamma_pipi = g_rho2 * m_rho * beta3)
    (h_ee : 3 * g_rho2 * Gamma_ee = 4 * pi_s * alpha2 * m_rho) :
    (4 * pi_s * g_rho2) * (36 * Gamma_pipi * Gamma_ee - alpha2 * m_rho ^ 2 * beta3) = 0 := by
  linear_combination 3 * g_rho2 * Gamma_ee * h_pipi + m_rho * beta3 * g_rho2 * h_ee

end SakuraiVMD

section SakuraiVMDOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict $SU(3)$ vector-meson leptonic width hierarchy:**
for any positive VMD prefactor $C_V > 0$, $0 < \Gamma_\omega < \Gamma_\phi < \Gamma_\rho$. -/
theorem sakurai_vmd_strict_width_hierarchy
    {C_V G_rho G_om G_phi : R} (hC : 0 < C_V)
    (hrho : G_rho = 9 * C_V) (hom : G_om = 1 * C_V) (hphi : G_phi = 2 * C_V) :
    0 < G_om ∧ G_om < G_phi ∧ G_phi < G_rho := by
  refine ⟨by linarith, by linarith, by linarith⟩

end SakuraiVMDOrder

end QOU.StandardModel.KaonDecaysAndVectorMesonKSRFBridge
