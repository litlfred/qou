import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Chiral Pion Anomaly, Weak Decays, KSRF Charge Radius, and Scattering Bridge (Stage-T2)

Pure `[CommRing R]` / `[IsStrictOrderedRing R]` algebraic and order-theoretic formalization
of QOU's zero-fit chiral pion observables (Gap #8 — Wave 5):

1. **Adler-Bell-Jackiw (ABJ) $\pi^0 \to \gamma\gamma$ Chiral Anomaly & $N_c = 3$ Discrimination:**
   Exact $N_c^2$ quadratic scaling ($576 = 9 \cdot 64$ at $N_c = 3$), exact width ratios
   $1 : 4 : 9 : 16$ for $N_c \in \{1, 2, 3, 4\}$, and strict monotonicity
   $0 < \Gamma_1 < \Gamma_2 < \Gamma_3 < \Gamma_4$.
2. **Charged Pion Weak Decay $\Gamma(\pi^\pm \to \ell^\pm\nu_\ell)$, Lifetime $\tau_{\pi^\pm}$,
   and Helicity-Suppressed Universality Ratio $R_{e/\mu}^\pi$:**
   Exact equivalence of $F_\pi = \sqrt{2}\,f_\pi$ conventions, exact cancellation of
   $G_F^2 |V_{ud}|^2 f_\pi^2$ in $R_{e/\mu}^{\mathrm{tree}}$, strict downward shift of
   $R_{e/\mu}^\pi$ under negative Kinoshita-Marciano-Sirlin QED radiative correction
   ($\delta_{e/\mu}^{\mathrm{QED}} < 0$), and strict shortening of $\tau_{\pi^\pm}$ under
   positive short-distance electroweak-QED radiative correction ($\delta_{\mathrm{rad}} > 0$).
3. **KSRF Pion Charge Radius $\langle r_\pi^2 \rangle_{\mathrm{VMD}} = 6 / m_\rho^2$ &
   Chiral-Log Enhancement:**
   Cleared identity $g_\rho^2 f_\pi^2 \langle r_\pi^2 \rangle_{\mathrm{VMD}} = 3 (\hbar c)^2$
   from KSRF $m_\rho^2 = 2 g_\rho^2 f_\pi^2$, and strict enhancement under the positive
   1-loop Gasser-Leutwyler chiral logarithm.
4. **Weinberg $\pi\pi$ & Tomozawa-Weinberg $\pi N$ Scattering Lengths and Universal Bridge:**
   Exact Weinberg (1966) linear relation $2 a_0^0 + 7 a_0^2 = 0$, exact combination
   $32\pi f_\pi^2 (a_0^0 - a_0^2) = 9 m_\pi^2$, strict ordering $a_0^2 < 0 < a_0^0 < a_0^0 - a_0^2$,
   and the exact universal chiral scattering bridge connecting $\pi\pi$ and $\pi N$:
   $$(1 + m_\pi / M_p)(a_{\pi N}^- m_\pi) = -2 a_0^2 = \frac{4}{7} a_0^0 = \frac{4}{9}(a_0^0 - a_0^2),$$
   together with strict nucleon-recoil suppression $a_{\pi N}^- m_\pi < -2 a_0^2$.
-/

namespace QOU.StandardModel.PionAnomalyDecaysAndScatteringBridge

/-! ## §1. ABJ $\pi^0 \to \gamma\gamma$ Chiral Anomaly & $N_c = 3$ Discrimination -/

section ABJAnomaly

variable {R : Type*} [CommRing R]

/-- **ABJ $N_c = 3$ cancellation identity ($576 = 9 \cdot 64$):**
from $576 \pi^3 f_\pi^2 \Gamma_{\pi^0} = \alpha^2 N_c^2 m_{\pi^0}^3$ at $N_c = 3$,
the factor $9$ cancels to yield $9 \cdot (64 \pi^3 f_\pi^2 \Gamma_{\pi^0} - \alpha^2 m_{\pi^0}^3) = 0$. -/
theorem abj_pi0_nc3_cleared_identity {pi3 fpi2 Gamma alpha2 mpi3 : R}
    (h_abj : 576 * pi3 * fpi2 * Gamma = alpha2 * (3 : R) ^ 2 * mpi3) :
    9 * (64 * pi3 * fpi2 * Gamma - alpha2 * mpi3) = 0 := by
  linear_combination h_abj

/-- **ABJ $N_c^2$ quadratic scaling ratios ($1 : 4 : 9 : 16$):**
for any common positive prefactor $C = \alpha^2 m_{\pi^0}^3 / (576 \pi^3 f_\pi^2)$,
widths for $N_c = 1, 2, 3, 4$ satisfy exact integer ratios $1 : 4 : 9 : 16$. -/
theorem abj_nc_quadratic_ratios (C : R) :
    ((1 : R) ^ 2 * C = C) ∧
    ((2 : R) ^ 2 * C = 4 * C) ∧
    ((3 : R) ^ 2 * C = 9 * C) ∧
    ((4 : R) ^ 2 * C = 16 * C) := by
  refine ⟨by ring, by ring, by ring, by ring⟩

end ABJAnomaly

section ABJOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict $N_c$ discrimination ordering:** for any positive anomaly prefactor $C > 0$,
$0 < \Gamma(N_c = 1) < \Gamma(N_c = 2) < \Gamma(N_c = 3) < \Gamma(N_c = 4)$ strictly. -/
theorem abj_nc_strict_monotonicity {C : R} (hC : 0 < C) :
    0 < (1 : R) ^ 2 * C ∧
    (1 : R) ^ 2 * C < (2 : R) ^ 2 * C ∧
    (2 : R) ^ 2 * C < (3 : R) ^ 2 * C ∧
    (3 : R) ^ 2 * C < (4 : R) ^ 2 * C := by
  refine ⟨by nlinarith, by nlinarith, by nlinarith, by nlinarith⟩

end ABJOrder

/-! ## §2. Charged Pion Weak Decays & Helicity-Suppressed Universality $R_{e/\mu}^\pi$ -/

section ChargedPionDecays

variable {R : Type*} [CommRing R]

/-- **Decay-constant convention equivalence ($F_\pi = \sqrt{2}\,f_\pi$):**
under $F_\pi^2 = 2 f_\pi^2$, the PDG formula $8\pi \Gamma = G_F^2 |V_{ud}|^2 F_\pi^2 K$
is algebraically identical to $4\pi \Gamma = G_F^2 |V_{ud}|^2 f_\pi^2 K$. -/
theorem charged_pion_decay_fpi_vs_Fpi_equivalence
    {pi_s Gamma GF2 Vud2 Fpi2 fpi2 K : R}
    (h_conv : Fpi2 = 2 * fpi2) :
    (8 * pi_s * Gamma = GF2 * Vud2 * Fpi2 * K) ↔
    2 * (4 * pi_s * Gamma - GF2 * Vud2 * fpi2 * K) = 0 := by
  rw [h_conv]
  constructor <;> intro h <;> linear_combination h

/-- **Exact cancellation of $G_F^2 |V_{ud}|^2 f_\pi^2 / (4\pi)$ in $R_{e/\mu}^{\mathrm{tree}}$:**
given cleared decay widths for $\pi \to e\nu$ and $\pi \to \mu\nu$, the ratio depends
purely on the lepton and pion masses via helicity suppression and phase space. -/
theorem pion_universality_ratio_cleared_identity
    {C_weak Gamma_e Gamma_mu me2 mmu2 mpi2 : R}
    (he : Gamma_e = C_weak * me2 * (mpi2 - me2) ^ 2)
    (hmu : Gamma_mu = C_weak * mmu2 * (mpi2 - mmu2) ^ 2) :
    Gamma_mu * (me2 * (mpi2 - me2) ^ 2) = Gamma_e * (mmu2 * (mpi2 - mmu2) ^ 2) := by
  rw [he, hmu]
  ring

end ChargedPionDecays

section ChargedPionDecaysOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Kinoshita-Marciano-Sirlin QED radiative reduction of $R_{e/\mu}^\pi$:**
a negative QED radiative correction ($\delta_{e/\mu} < 0$, driven by $\frac{3\alpha}{\pi}\ln(m_e/m_\mu) < 0$)
strictly lowers $R_{e/\mu}^{\mathrm{QED}} = R_{e/\mu}^{\mathrm{tree}}(1 + \delta_{e/\mu})$ below the tree ratio. -/
theorem pion_universality_qed_strictly_lowers_ratio
    {R_tree delta_qed : R} (hR : 0 < R_tree) (hd : delta_qed < 0) :
    R_tree * (1 + delta_qed) < R_tree := by
  have hneg : R_tree * delta_qed < 0 := mul_neg_of_pos_of_neg hR hd
  linarith

/-- **Short-distance radiative shortening of $\tau_{\pi^\pm}$:**
a positive electroweak-QED radiative correction ($\delta_{\mathrm{rad}} > 0$) to
$\Gamma(\pi^\pm \to \mu\nu)$ strictly shortens $\tau_{\pi^\pm}$ below $\tau_{\pi^\pm}^{\mathrm{tree}}$. -/
theorem pion_radiative_short_distance_lowers_lifetime
    {tau_tree tau_rad delta_rad : R}
    (ht : 0 < tau_tree) (hd : 0 < delta_rad)
    (hrel : (1 + delta_rad) * tau_rad = tau_tree) :
    tau_rad < tau_tree := by
  have hden_pos : 0 < 1 + delta_rad := by linarith
  have hrad_pos : 0 < tau_rad := by
    rcases lt_or_ge (0 : R) tau_rad with hpos | hnonpos
    · exact hpos
    · have : (1 + delta_rad) * tau_rad ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden_pos) hnonpos
      linarith
  have hdiff : delta_rad * tau_rad > 0 := mul_pos hd hrad_pos
  linarith

end ChargedPionDecaysOrder

/-! ## §3. KSRF Pion Charge Radius $\langle r_\pi^2 \rangle_{\mathrm{VMD}} = 6 / m_\rho^2$ & Chiral-Log Shift -/

section KSRFPionRadius

variable {R : Type*} [CommRing R]

/-- **KSRF pion charge radius identity:** combining $m_\rho^2 = 2 g_\rho^2 f_\pi^2$
with vector-meson dominance $m_\rho^2 \langle r_\pi^2 \rangle_{\mathrm{VMD}} = 6 (\hbar c)^2$
yields $2 (g_\rho^2 f_\pi^2 \langle r_\pi^2 \rangle_{\mathrm{VMD}} - 3 (\hbar c)^2) = 0$. -/
theorem ksrf_pion_charge_radius_cleared_identity
    {m_rho2 g_rho2 f_pi2 r2_vmd hc2 : R}
    (h_ksrf : m_rho2 = 2 * g_rho2 * f_pi2)
    (h_vmd : m_rho2 * r2_vmd = 6 * hc2) :
    2 * (g_rho2 * f_pi2 * r2_vmd - 3 * hc2) = 0 := by
  linear_combination h_vmd - r2_vmd * h_ksrf

end KSRFPionRadius

section KSRFPionRadiusOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Gasser-Leutwyler 1-loop chiral-log enhancement of $\langle r_\pi^2 \rangle$:**
for any positive chiral-log correction $\delta r_{\mathrm{chlog}}^2 > 0$,
$\langle r_\pi^2 \rangle_{\mathrm{VMD}} < \langle r_\pi^2 \rangle_{\mathrm{VMD}} + \delta r_{\mathrm{chlog}}^2$. -/
theorem chiral_log_strictly_enhances_pion_charge_radius
    {r2_vmd delta_chlog : R} (hd : 0 < delta_chlog) :
    r2_vmd < r2_vmd + delta_chlog := by
  linarith

end KSRFPionRadiusOrder

/-! ## §4. Weinberg $\pi\pi$ & Tomozawa-Weinberg $\pi N$ Scattering Lengths and Universal Bridge -/

section ChiralScattering

variable {R : Type*} [CommRing R]

/-- **Exact Weinberg (1966) $\pi\pi$ linear relation ($2 a_0^0 + 7 a_0^2 = 0$) and difference:**
from $32\pi f_\pi^2 a_0^0 = 7 m_\pi^2$ and $16\pi f_\pi^2 a_0^2 = -m_\pi^2$,
we obtain both $32\pi f_\pi^2 (2 a_0^0 + 7 a_0^2) = 0$ and $32\pi f_\pi^2 (a_0^0 - a_0^2) = 9 m_\pi^2$. -/
theorem weinberg_pipi_exact_linear_relation
    {C_pi a00 a02 mpi2 : R}
    (h00 : 32 * C_pi * a00 = 7 * mpi2)
    (h02 : 16 * C_pi * a02 = -mpi2) :
    (32 * C_pi) * (2 * a00 + 7 * a02) = 0 ∧
    (32 * C_pi) * (a00 - a02) = 9 * mpi2 := by
  constructor
  · linear_combination 2 * h00 + 14 * h02
  · linear_combination h00 - 2 * h02

/-- **Universal Weinberg–Tomozawa-Weinberg Chiral Scattering Bridge:**
combining Tomozawa-Weinberg $8\pi f_\pi^2 (M_p + m_\pi)(a_{\pi N}^- m_\pi) = M_p m_\pi^2$
with Weinberg $16\pi f_\pi^2 a_0^2 = -m_\pi^2$ and $32\pi f_\pi^2 a_0^0 = 7 m_\pi^2$
yields the parameter-free cleared identities (independent of $f_\pi$ and $m_\pi^2$):
$$(1 + m_\pi/M_p)(a_{\pi N}^- m_\pi) = -2 a_0^2 = \frac{4}{7} a_0^0.$$ -/
theorem tomozawa_weinberg_pipi_universal_bridge
    {C_pi M_p m_pi mpi2 a_piN a00 a02 : R}
    (h_tw : 8 * C_pi * (M_p + m_pi) * a_piN = M_p * mpi2)
    (h00 : 32 * C_pi * a00 = 7 * mpi2)
    (h02 : 16 * C_pi * a02 = -mpi2) :
    (16 * C_pi) * ((M_p + m_pi) * a_piN + 2 * M_p * a02) = 0 ∧
    (32 * C_pi) * (7 * (M_p + m_pi) * a_piN - 4 * M_p * a00) = 0 := by
  constructor
  · linear_combination 2 * h_tw + 2 * M_p * h02
  · linear_combination 28 * h_tw - 4 * M_p * h00

end ChiralScattering

section ChiralScatteringOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Weinberg $\pi\pi$ scattering-length sign and hierarchy:**
for $C_\pi = \pi f_\pi^2 > 0$ and $m_\pi^2 > 0$, we have strictly
$a_0^2 < 0 < a_0^0 < a_0^0 - a_0^2$. -/
theorem weinberg_pipi_sign_and_hierarchy
    {C_pi a00 a02 mpi2 : R}
    (hC : 0 < C_pi) (hm : 0 < mpi2)
    (h00 : 32 * C_pi * a00 = 7 * mpi2)
    (h02 : 16 * C_pi * a02 = -mpi2) :
    a02 < 0 ∧ 0 < a00 ∧ a00 < a00 - a02 := by
  have h00_pos : 0 < a00 := by
    rcases lt_or_ge (0 : R) a00 with hpos | hnonpos
    · exact hpos
    · have : 32 * C_pi * a00 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hnonpos
      linarith
  have h02_neg : a02 < 0 := by
    rcases lt_or_ge a02 (0 : R) with hneg | hnonneg
    · exact hneg
    · have : 0 ≤ 16 * C_pi * a02 := mul_nonneg (by linarith) hnonneg
      linarith
  refine ⟨h02_neg, h00_pos, by linarith⟩

/-- **Nucleon-recoil suppression of Tomozawa-Weinberg $a_{\pi N}^- m_\pi$ below $-2 a_0^2$:**
for $M_p > 0$, $m_\pi > 0$, $C_\pi > 0$, and $m_\pi^2 > 0$, finite nucleon mass strictly
reduces $a_{\pi N}^- m_\pi$ below its static limit $-2 a_0^2$. -/
theorem tomozawa_weinberg_recoil_strict_suppression
    {C_pi M_p m_pi mpi2 a_piN a02 : R}
    (hC : 0 < C_pi) (hMp : 0 < M_p) (hmpi : 0 < m_pi) (hm2 : 0 < mpi2)
    (h_tw : 8 * C_pi * (M_p + m_pi) * a_piN = M_p * mpi2)
    (h02 : 16 * C_pi * a02 = -mpi2) :
    0 < a_piN ∧ a_piN < -2 * a02 := by
  have hden_pos : 0 < 8 * C_pi * (M_p + m_pi) := mul_pos (by linarith) (by linarith)
  have hnum_pos : 0 < M_p * mpi2 := mul_pos hMp hm2
  have ha_pos : 0 < a_piN := by
    rcases lt_or_ge (0 : R) a_piN with hpos | hnonpos
    · exact hpos
    · have : 8 * C_pi * (M_p + m_pi) * a_piN ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden_pos) hnonpos
      linarith
  have hbridge : (16 * C_pi) * ((M_p + m_pi) * a_piN + 2 * M_p * a02) = 0 := by
    linear_combination 2 * h_tw + 2 * M_p * h02
  have hC16_pos : 0 < 16 * C_pi := by linarith
  have hinner : (M_p + m_pi) * a_piN + 2 * M_p * a02 = 0 := by
    rcases lt_trichotomy ((M_p + m_pi) * a_piN + 2 * M_p * a02) 0 with hlt | heq | hgt
    · have : (16 * C_pi) * ((M_p + m_pi) * a_piN + 2 * M_p * a02) < 0 :=
        mul_neg_of_pos_of_neg hC16_pos hlt
      linarith
    · exact heq
    · have : 0 < (16 * C_pi) * ((M_p + m_pi) * a_piN + 2 * M_p * a02) :=
        mul_pos hC16_pos hgt
      linarith
  have hrecoil : 0 < m_pi * a_piN := mul_pos hmpi ha_pos
  have hMp_lt : M_p * a_piN < M_p * (-2 * a02) := by linarith
  have hlt_fin : a_piN < -2 * a02 := by
    rcases lt_or_ge a_piN (-2 * a02) with hlt | hge
    · exact hlt
    · have : M_p * (-2 * a02) ≤ M_p * a_piN := mul_le_mul_of_nonneg_left hge (le_of_lt hMp)
      linarith
  exact ⟨ha_pos, hlt_fin⟩

end ChiralScatteringOrder

end QOU.StandardModel.PionAnomalyDecaysAndScatteringBridge
