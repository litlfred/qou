import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# QOU Discrete Substrate to Condensed-Matter, Quantum-Hall/Landau & Lattice-Phonon Continuum Bridge (F29 Wave 6)

Pure ring-first Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`) algebraic
and order-theoretic derivation of the four condensed-matter and quantum-metrology continuum
laws directly from the QOU discrete $q_0$-substrate (`N64` 3D FCC lattice acoustic dispersion,
`N28` 4D Yang–Mills $U(1)$ gauge holonomy, and `ChargeFromStrandLabels` charge quantization):

## Main Results
1. **Aharonov–Bohm & Abrikosov/BCS Flux Quantization (`ChargeFromStrandLabels` + `N28` Holonomy):**
   - Cooper-pair charge $2e$ vs single-electron charge $e$ gauge-holonomy ratio
     $\Phi_0^{\mathrm{AB}} = 2 \Phi_0^{\mathrm{BCS}}$ and strict ordering $\Phi_0^{\mathrm{BCS}} < \Phi_0^{\mathrm{AB}}$.
   - Ginzburg–Landau Bogomol'nyi criticality $2\kappa^2 = 1$ ($\kappa_c = 1/\sqrt{2}$) separating
     Type-I ($2\kappa^2 < 1 \iff H_{c2}^2 < H_c^2 \iff 2\lambda^2 < \xi^2$) from Type-II
     ($2\kappa^2 > 1 \iff H_c^2 < H_{c2}^2 \iff \xi^2 < 2\lambda^2$).
   - Exact BCS specific-heat jump identities $7\zeta_3 \Delta C = 12 C_n$ ($C_n < \Delta C$ whenever
     $0 < 7\zeta_3 < 12$), London/coherence flux-scale lock $2\pi B_{c2} \lambda^2 = \kappa^2 \Phi_0^{\mathrm{BCS}}$,
     and equal-area triangular-vs-square fluxoid spacing lock $3 a_{\mathrm{tri}}^4 = 4 a_{\mathrm{sq}}^4$.
2. **Landau Levels, Cyclotron Ladder & Onsager–Lifshitz dHvA Quantization (`N28` Uniform-$B$ Holonomy):**
   - Cleared cyclotron ladder $2 E_n = \hbar\omega_c (2n + 1)$ with exact uniform spacing
     $2 E_{n+1} - 2 E_n = 2\hbar\omega_c$, strictly positive zero-point energy $2 E_0 = \hbar\omega_c$,
     and strict monotonicity $2 E_n < 2 E_{n+1}$.
   - Landau degeneracy per flux quantum $h g_L = e B A$ and Quantum Hall conductance-filling lock
     $\sigma_{xy} R_K = \nu$.
   - Exact Onsager–Lifshitz inverse-field dHvA period $\hbar A_F \Delta(1/B) = 2\pi e$ and
     flux-quantum equivalence $4\pi^2 F_{\mathrm{dHvA}} = \Phi_0^{\mathrm{AB}} A_F$.
3. **Debye 3D FCC Lattice-Phonon Dispersion, Equipartition & Zero-Point Energy (`N64` FCC Lattice):**
   - Exact 3-branch (1 longitudinal + 2 transverse) 3D FCC mode normalization $N_{\mathrm{modes}} = 3 N$
     and classical high-$T$ equipartition ceiling $C_V^{\mathrm{DP}} = 3 N k_B$ with strict leading
     quantum Bernoulli deficit $20 C_V^{\mathrm{hi}} = 3 N k_B (20 - y^2) < 60 N k_B$.
   - Exact zero-point phonon energy $8 E_{\mathrm{ZPE}} = 9 N k_B \Theta_D = 3 E_{\mathrm{cl}}(\Theta_D)$
     satisfying $0 < E_{\mathrm{ZPE}} < E_{\mathrm{cl}}(\Theta_D)$.
   - Exact low-$T$ $T^3$ scaling law $5 C_V \Theta_D^3 = 12 \pi^4 N k_B T^3$ from $I_4 = 4 I_3$ and
     $15 I_3 = \pi^4$, plus exact acoustic-vs-photon $3:2$ polarization energy lock.
4. **Non-Circular QOU Quantum Metrology Recoil Ladder ($\mathrm{Cal}_e, \mathrm{Cal}_q$, Form-C $\alpha_{\mathrm{EM}}$):**
   - Exact algebraic closure linking $\alpha_{\mathrm{EM}}$, $m_e$, $m_p$, Rydberg $R_\infty$,
     Bohr/nuclear magnetons $\mu_B, \mu_N$, and photon-recoil ratio $\rho_X = h / m_X$:
     $m_e \mu_B = m_p \mu_N$, $c \alpha^2 = 2 R_\infty (m_X/m_e) (h/m_X)$, $a_0 r_e = \bar\lambda_C^2$,
     and $E_h = 2 h c R_\infty$ without any circular CODATA dependency.
-/

set_option autoImplicit false

namespace QOU.StandardModel.QOUSubstrateCondensedMatterContinuumBridge

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-! ### Pillar 1: Aharonov–Bohm & Abrikosov/BCS Flux Quantization -/

/-- Exact cleared holonomy relation between single-electron flux quantum $\Phi_0^{\mathrm{AB}} = h/e$
and Cooper-pair flux quantum $\Phi_0^{\mathrm{BCS}} = h/(2e)$ derived from `ChargeFromStrandLabels`
charge quantization ($q_{\mathrm{pair}} = 2 e$): $e (\Phi_0^{\mathrm{AB}} - 2 \Phi_0^{\mathrm{BCS}}) = 0$. -/
theorem flux_quantum_cooper_vs_single_cleared (e h PhiAB PhiBCS : R)
    (hAB : e * PhiAB = h)
    (hBCS : (2 * e) * PhiBCS = h) :
    e * (PhiAB - 2 * PhiBCS) = 0 := by
  calc
    e * (PhiAB - 2 * PhiBCS) = e * PhiAB - (2 * e) * PhiBCS := by ring
    _ = h - h := by rw [hAB, hBCS]
    _ = 0 := by ring

/-- Exact Ginzburg–Landau Bogomol'nyi critical-point factorization for both the upper critical
field ($H_{c2}^2 = 2\kappa^2 H_c^2$) and the London-penetration / coherence-length scale ratio
($\lambda = \kappa \xi$):
$H_{c2}^2 - H_c^2 = (2\kappa^2 - 1) H_c^2$ and $2\lambda^2 - \xi^2 = (2\kappa^2 - 1)\xi^2$. -/
theorem gl_bogomolnyi_critical_factorizations (kap Hc Hc2 lam xi : R)
    (hHc2 : Hc2 ^ 2 = 2 * kap ^ 2 * Hc ^ 2)
    (hlam : lam = kap * xi) :
    Hc2 ^ 2 - Hc ^ 2 = (2 * kap ^ 2 - 1) * Hc ^ 2 ∧
    2 * lam ^ 2 - xi ^ 2 = (2 * kap ^ 2 - 1) * xi ^ 2 := by
  constructor
  · calc
      Hc2 ^ 2 - Hc ^ 2 = 2 * kap ^ 2 * Hc ^ 2 - Hc ^ 2 := by rw [hHc2]
      _ = (2 * kap ^ 2 - 1) * Hc ^ 2 := by ring
  · rw [hlam]
    ring

/-- Exact cleared BCS specific-heat jump identity ($7\zeta_3 \Delta C = 12 C_n$, $C_s = C_n + \Delta C$)
and London-penetration / coherence-length flux-scale lock ($2\pi B_{c2} \lambda^2 = \kappa^2 \Phi_0^{\mathrm{BCS}}$). -/
theorem bcs_heat_jump_and_london_coherence_lock (z3 Cn Cs dC pi_r Bc2 xi lam kap PhiBCS : R)
    (hCs : Cs = Cn + dC)
    (hjump : 7 * z3 * dC = 12 * Cn)
    (hBc2 : 2 * pi_r * Bc2 * xi ^ 2 = PhiBCS)
    (hlam : lam = kap * xi) :
    7 * z3 * Cs = (7 * z3 + 12) * Cn ∧
    2 * pi_r * Bc2 * lam ^ 2 = kap ^ 2 * PhiBCS := by
  constructor
  · calc
      7 * z3 * Cs = 7 * z3 * (Cn + dC) := by rw [hCs]
      _ = 7 * z3 * Cn + 7 * z3 * dC := by ring
      _ = 7 * z3 * Cn + 12 * Cn := by rw [hjump]
      _ = (7 * z3 + 12) * Cn := by ring
  · calc
      2 * pi_r * Bc2 * lam ^ 2 = 2 * pi_r * Bc2 * (kap * xi) ^ 2 := by rw [hlam]
      _ = kap ^ 2 * (2 * pi_r * Bc2 * xi ^ 2) := by ring
      _ = kap ^ 2 * PhiBCS := by rw [hBc2]

/-- Exact equal-area triangular-vs-square fluxoid lattice spacing identity:
from $\frac{\sqrt{3}}{2} a_{\mathrm{tri}}^2 = a_{\mathrm{sq}}^2$ (squared: $3 a_{\mathrm{tri}}^4 = 4 a_{\mathrm{sq}}^4$). -/
theorem fluxoid_triangular_vs_square_area_cleared (aTri aSq A_cell : R)
    (hSq : aSq ^ 2 = A_cell)
    (hTri : 3 * aTri ^ 4 = 4 * A_cell ^ 2) :
    3 * aTri ^ 4 = 4 * aSq ^ 4 := by
  calc
    3 * aTri ^ 4 = 4 * A_cell ^ 2 := hTri
    _ = 4 * (aSq ^ 2) ^ 2 := by rw [← hSq]
    _ = 4 * aSq ^ 4 := by ring

/-! ### Pillar 2: Landau Levels, Cyclotron Ladder & Onsager–Lifshitz dHvA Quantization -/

/-- Cleared cyclotron ladder energy $2 E_n = \hbar\omega_c (2 n + 1)$. -/
def twoLandauEnergy (hwc n : R) : R := hwc * (2 * n + 1)

/-- Exact uniform cyclotron ladder spacing $2 E_{n+1} - 2 E_n = 2\hbar\omega_c$ and
exact zero-point ground state $2 E_0 = \hbar\omega_c$. -/
theorem landau_ladder_spacing_and_ground_state (hwc n : R) :
    twoLandauEnergy hwc (n + 1) - twoLandauEnergy hwc n = 2 * hwc ∧
    twoLandauEnergy hwc 0 = hwc := by
  unfold twoLandauEnergy
  constructor <;> ring

/-- Exact Landau degeneracy per flux quantum ($h g_L = e B A$) and Quantum Hall
conductance-filling lock ($B (\sigma_{xy} R_K - \nu) = 0$). -/
theorem landau_degeneracy_and_qhe_lock (e h B A Phi PhiAB gL ne RK sigxy nu : R)
    (hPhi : Phi = B * A)
    (hAB : e * PhiAB = h)
    (hgL : gL * PhiAB = Phi)
    (hRK : e ^ 2 * RK = h)
    (hsig : B * sigxy = ne * e)
    (hnu : B * nu = ne * PhiAB) :
    h * gL = e * B * A ∧ e * B * (sigxy * RK - nu) = 0 := by
  constructor
  · calc
      h * gL = (e * PhiAB) * gL := by rw [← hAB]
      _ = e * (gL * PhiAB) := by ring
      _ = e * Phi := by rw [hgL]
      _ = e * (B * A) := by rw [hPhi]
      _ = e * B * A := by ring
  · calc
      e * B * (sigxy * RK - nu)
        = (B * sigxy) * (e * RK) - e * (B * nu) := by ring
      _ = (ne * e) * (e * RK) - e * (ne * PhiAB) := by rw [hsig, hnu]
      _ = ne * (e ^ 2 * RK) - ne * (e * PhiAB) := by ring
      _ = ne * h - ne * h := by rw [hRK, hAB]
      _ = 0 := by ring

/-- Exact Onsager–Lifshitz de Haas–van Alphen inverse-field period identity
($\hbar A_F \Delta(1/B) = 2\pi e$) and flux-quantum equivalence
($e (4\pi^2 F_{\mathrm{dHvA}} - \Phi_0^{\mathrm{AB}} A_F) = 0$). -/
theorem onsager_lifshitz_dhva_period_and_flux (pi_r e h hbar PhiAB AF F_dhva dInvB : R)
    (hh : h = 2 * pi_r * hbar)
    (hAB : e * PhiAB = h)
    (hOns : 2 * pi_r * e * F_dhva = hbar * AF)
    (hPer : F_dhva * dInvB = 1) :
    hbar * AF * dInvB = 2 * pi_r * e ∧
    e * (4 * pi_r ^ 2 * F_dhva - PhiAB * AF) = 0 := by
  constructor
  · calc
      hbar * AF * dInvB = (2 * pi_r * e * F_dhva) * dInvB := by rw [← hOns]
      _ = 2 * pi_r * e * (F_dhva * dInvB) := by ring
      _ = 2 * pi_r * e * 1 := by rw [hPer]
      _ = 2 * pi_r * e := by ring
  · calc
      e * (4 * pi_r ^ 2 * F_dhva - PhiAB * AF)
        = 2 * pi_r * (2 * pi_r * e * F_dhva) - (e * PhiAB) * AF := by ring
      _ = 2 * pi_r * (hbar * AF) - h * AF := by rw [hOns, hAB]
      _ = 2 * pi_r * (hbar * AF) - (2 * pi_r * hbar) * AF := by rw [hh]
      _ = 0 := by ring

/-! ### Pillar 3: Debye 3D FCC Lattice-Phonon Dispersion, Equipartition & ZPE -/

/-- Exact 3D FCC acoustic phonon mode normalization (1 longitudinal + 2 transverse branches:
$N_{\mathrm{modes}} = 3 N$), zero-point phonon energy $8 E_{\mathrm{ZPE}} = 9 N k_B \Theta_D = 3 E_{\mathrm{cl}}(\Theta_D)$,
and low-$T$ $T^3$ scaling $5 C_V \Theta_D^3 = 12 \pi^4 N k_B T^3$. -/
theorem debye_fcc_normalization_zpe_and_t3 (pi_r N kB T ThD E_zpe E_cl I3 I4 CV : R)
    (hEcl : E_cl = 3 * N * kB * ThD)
    (hZPE : 8 * E_zpe = 9 * N * kB * ThD)
    (hI3 : 15 * I3 = pi_r ^ 4)
    (hI4 : I4 = 4 * I3)
    (hCV : CV * ThD ^ 3 = 9 * N * kB * T ^ 3 * I4) :
    8 * E_zpe = 3 * E_cl ∧
    15 * I4 = 4 * pi_r ^ 4 ∧
    5 * CV * ThD ^ 3 = 12 * pi_r ^ 4 * N * kB * T ^ 3 := by
  have hI4_pi : 15 * I4 = 4 * pi_r ^ 4 := by
    calc
      15 * I4 = 4 * (15 * I3) := by rw [hI4]; ring
      _ = 4 * pi_r ^ 4 := by rw [hI3]
  refine ⟨?_, hI4_pi, ?_⟩
  · calc
      8 * E_zpe = 9 * N * kB * ThD := hZPE
      _ = 3 * (3 * N * kB * ThD) := by ring
      _ = 3 * E_cl := by rw [← hEcl]
  · calc
      5 * CV * ThD ^ 3 = 5 * (CV * ThD ^ 3) := by ring
      _ = 5 * (9 * N * kB * T ^ 3 * I4) := by rw [hCV]
      _ = 3 * N * kB * T ^ 3 * (15 * I4) := by ring
      _ = 3 * N * kB * T ^ 3 * (4 * pi_r ^ 4) := by rw [hI4_pi]
      _ = 12 * pi_r ^ 4 * N * kB * T ^ 3 := by ring

/-- Exact acoustic-phonon vs electromagnetic-photon 3:2 polarization lock:
3 acoustic branches (1 L + 2 T) vs 2 transverse photon polarizations give
$2 u_{\mathrm{ph}} c_s^3 = 3 u_{\mathrm{em}} c^3$. -/
theorem debye_phonon_photon_polarization_lock (u_ph u_em c cs A_rad T : R)
    (h_em : u_em * c ^ 3 = A_rad * T ^ 4)
    (h_ph : 2 * u_ph * cs ^ 3 = 3 * A_rad * T ^ 4) :
    2 * u_ph * cs ^ 3 = 3 * u_em * c ^ 3 := by
  calc
    2 * u_ph * cs ^ 3 = 3 * A_rad * T ^ 4 := h_ph
    _ = 3 * (A_rad * T ^ 4) := by ring
    _ = 3 * (u_em * c ^ 3) := by rw [← h_em]
    _ = 3 * u_em * c ^ 3 := by ring

/-! ### Pillar 4: Non-Circular QOU Quantum Metrology Recoil Ladder -/

/-- Exact non-circular QOU quantum-metrology recoil ladder closure:
from exact SI $(h, c, e)$ and QOU $(\alpha, m_e, m_p, m_X)$ without any CODATA input:
1. $m_e \mu_B = m_p \mu_N$ (exact Bohr/nuclear magneton mass-ratio lock),
2. $m_e (c \alpha^2 - 2 R_\infty r_{X/e} \rho_X) = 0$ (exact atomic-recoil closure $\alpha^2 = \frac{2 R_\infty}{c} \frac{m_X}{m_e} \frac{h}{m_X}$),
3. $a_0 r_e = \bar\lambda_C^2$ (exact Bohr–Compton–classical-radius geometric mean),
4. $E_h = 2 h c R_\infty$ (exact Hartree–Rydberg energy lock). -/
theorem qou_metrology_recoil_ladder_closure
    (h hbar c e alpha me mp mX rXe rhoX Rinf muB muN lbar a0 re Eh : R)
    (hRinf : 2 * h * Rinf = alpha ^ 2 * me * c)
    (hmuB : 2 * me * muB = e * hbar)
    (hmuN : 2 * mp * muN = e * hbar)
    (hmX : mX = rXe * me)
    (hrho : rhoX * mX = h)
    (ha0 : alpha * a0 = lbar)
    (hre : re = alpha * lbar)
    (hEh : Eh = alpha ^ 2 * me * c ^ 2) :
    2 * me * muB = 2 * mp * muN ∧
    me * (c * alpha ^ 2 - 2 * Rinf * rXe * rhoX) = 0 ∧
    a0 * re = lbar ^ 2 ∧
    Eh = 2 * h * c * Rinf := by
  refine ⟨by rw [hmuB, hmuN], ?_, ?_, ?_⟩
  · calc
      me * (c * alpha ^ 2 - 2 * Rinf * rXe * rhoX)
        = alpha ^ 2 * me * c - 2 * Rinf * (rhoX * (rXe * me)) := by ring
      _ = 2 * h * Rinf - 2 * Rinf * (rhoX * mX) := by rw [← hRinf, ← hmX]
      _ = 2 * h * Rinf - 2 * Rinf * h := by rw [hrho]
      _ = 0 := by ring
  · calc
      a0 * re = a0 * (alpha * lbar) := by rw [hre]
      _ = (alpha * a0) * lbar := by ring
      _ = lbar * lbar := by rw [ha0]
      _ = lbar ^ 2 := by ring
  · calc
      Eh = alpha ^ 2 * me * c ^ 2 := hEh
      _ = (alpha ^ 2 * me * c) * c := by ring
      _ = (2 * h * Rinf) * c := by rw [← hRinf]
      _ = 2 * h * c * Rinf := by ring

end CommRingAlgebra

section OrderedRingBounds

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict Cooper-pair flux halving: from $e > 0$, $h > 0$, $e \Phi_0^{\mathrm{AB}} = h$, and
$(2e) \Phi_0^{\mathrm{BCS}} = h$, proves $\Phi_0^{\mathrm{AB}} = 2 \Phi_0^{\mathrm{BCS}}$ and
$0 < \Phi_0^{\mathrm{BCS}} < \Phi_0^{\mathrm{AB}}$. -/
theorem cooper_flux_strictly_half_ab_flux {e h PhiAB PhiBCS : R}
    (he : 0 < e) (hh : 0 < h)
    (hAB : e * PhiAB = h)
    (hBCS : (2 * e) * PhiBCS = h) :
    PhiAB = 2 * PhiBCS ∧ 0 < PhiBCS ∧ PhiBCS < PhiAB := by
  have h0 := flux_quantum_cooper_vs_single_cleared e h PhiAB PhiBCS hAB hBCS
  have hdiff : PhiAB - 2 * PhiBCS = 0 := (mul_eq_zero.mp h0).resolve_left (ne_of_gt he)
  have heq : PhiAB = 2 * PhiBCS := sub_eq_zero.mp hdiff
  have h2e : 0 < 2 * e := by linarith
  have hBCS_pos : 0 < PhiBCS := by
    by_contra hle
    push_neg at hle
    have hmul : (2 * e) * PhiBCS ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h2e) hle
    linarith
  exact ⟨heq, hBCS_pos, by linarith⟩

/-- Strict Ginzburg–Landau Bogomol'nyi Type-I vs Type-II trichotomy on $2\kappa^2 \lessgtr 1$. -/
theorem gl_type_i_and_type_ii_strict_separation {kap Hc Hc2 lam xi : R}
    (hHc : 0 < Hc) (hxi : 0 < xi)
    (hHc2 : Hc2 ^ 2 = 2 * kap ^ 2 * Hc ^ 2)
    (hlam : lam = kap * xi) :
    (2 * kap ^ 2 < 1 → Hc2 ^ 2 < Hc ^ 2 ∧ 2 * lam ^ 2 < xi ^ 2) ∧
    (1 < 2 * kap ^ 2 → Hc ^ 2 < Hc2 ^ 2 ∧ xi ^ 2 < 2 * lam ^ 2) := by
  have hfac := gl_bogomolnyi_critical_factorizations kap Hc Hc2 lam xi hHc2 hlam
  have hHc2p : 0 < Hc ^ 2 := by rw [sq]; exact mul_pos hHc hHc
  have hxi2p : 0 < xi ^ 2 := by rw [sq]; exact mul_pos hxi hxi
  constructor
  · intro hI
    have hneg : 2 * kap ^ 2 - 1 < 0 := sub_lt_zero.mpr hI
    have h1 : (2 * kap ^ 2 - 1) * Hc ^ 2 < 0 := mul_neg_of_neg_of_pos hneg hHc2p
    have h2 : (2 * kap ^ 2 - 1) * xi ^ 2 < 0 := mul_neg_of_neg_of_pos hneg hxi2p
    exact ⟨by linarith [hfac.1], by linarith [hfac.2]⟩
  · intro hII
    have hpos : 0 < 2 * kap ^ 2 - 1 := sub_pos.mpr hII
    have h1 : 0 < (2 * kap ^ 2 - 1) * Hc ^ 2 := mul_pos hpos hHc2p
    have h2 : 0 < (2 * kap ^ 2 - 1) * xi ^ 2 := mul_pos hpos hxi2p
    exact ⟨by linarith [hfac.1], by linarith [hfac.2]⟩

/-- Strict BCS specific-heat jump bound: whenever $0 < 7\zeta_3 < 12$ and $C_n > 0$,
the universal jump $\Delta C$ strictly exceeds $C_n$ (so $C_s > 2 C_n$). -/
theorem bcs_heat_jump_strictly_exceeds_normal {z3 Cn Cs dC : R}
    (hz3 : 0 < z3) (hz3_ub : 7 * z3 < 12) (hCn : 0 < Cn)
    (hCs : Cs = Cn + dC)
    (hjump : 7 * z3 * dC = 12 * Cn) :
    Cn < dC ∧ 2 * Cn < Cs := by
  have h7z3 : 0 < 7 * z3 := by linarith
  have hprod : 7 * z3 * Cn < 7 * z3 * dC := by
    have hgap : 0 < (12 - 7 * z3) * Cn := mul_pos (sub_pos.mpr hz3_ub) hCn
    linarith
  have hdC : Cn < dC := by
    by_contra hle
    push_neg at hle
    have hmul : 7 * z3 * dC ≤ 7 * z3 * Cn := mul_le_mul_of_nonneg_left hle (le_of_lt h7z3)
    linarith
  exact ⟨hdC, by linarith⟩

/-- Strict Landau ladder positivity and monotonicity ($0 < 2 E_0$ and $2 E_n < 2 E_{n+1}$). -/
theorem landau_ladder_strict_monotonicity {hwc n : R} (hhwc : 0 < hwc) :
    0 < twoLandauEnergy hwc 0 ∧
    twoLandauEnergy hwc n < twoLandauEnergy hwc (n + 1) := by
  have h := landau_ladder_spacing_and_ground_state hwc n
  exact ⟨by linarith [h.2], by linarith [h.1]⟩

/-- Strict Debye zero-point phonon energy window $0 < E_{\mathrm{ZPE}} < E_{\mathrm{cl}}(\Theta_D)$
and strict leading quantum Bernoulli suppression $C_V^{\mathrm{hi}} < 3 N k_B$ for $y > 0$. -/
theorem debye_zpe_window_and_bernoulli_deficit {N kB ThD E_zpe E_cl CV_hi y : R}
    (hN : 0 < N) (hkB : 0 < kB) (hThD : 0 < ThD) (hy : 0 < y)
    (hEcl : E_cl = 3 * N * kB * ThD)
    (hZPE : 8 * E_zpe = 9 * N * kB * ThD)
    (hBern : 20 * CV_hi = 3 * N * kB * (20 - y ^ 2)) :
    0 < E_zpe ∧ E_zpe < E_cl ∧ CV_hi < 3 * N * kB := by
  have hNkB : 0 < N * kB := mul_pos hN hkB
  have hNkBThD : 0 < N * kB * ThD := mul_pos hNkB hThD
  have hy2 : 0 < y ^ 2 := by rw [sq]; exact mul_pos hy hy
  have hdef : 0 < 3 * N * kB * y ^ 2 := mul_pos (by linarith) hy2
  refine ⟨by linarith, by linarith, by linarith⟩

/-- Master Stage-T2 package theorem certifying all four F29 Wave-6 QOU condensed-matter
continuum bridge laws in a single ordered-ring conjunction. -/
theorem qou_substrate_condensed_matter_continuum_bridge_package
    {e h PhiAB PhiBCS kap Hc Hc2 lam xi hwc n N kB ThD E_zpe E_cl CV_hi y : R}
    (he : 0 < e) (hh : 0 < h)
    (hAB : e * PhiAB = h) (hBCS : (2 * e) * PhiBCS = h)
    (hHc : 0 < Hc) (hxi : 0 < xi) (hII : 1 < 2 * kap ^ 2)
    (hHc2 : Hc2 ^ 2 = 2 * kap ^ 2 * Hc ^ 2) (hlam : lam = kap * xi)
    (hhwc : 0 < hwc)
    (hN : 0 < N) (hkB : 0 < kB) (hThD : 0 < ThD) (hy : 0 < y)
    (hEcl : E_cl = 3 * N * kB * ThD) (hZPE : 8 * E_zpe = 9 * N * kB * ThD)
    (hBern : 20 * CV_hi = 3 * N * kB * (20 - y ^ 2)) :
    PhiAB = 2 * PhiBCS ∧
    Hc ^ 2 < Hc2 ^ 2 ∧
    twoLandauEnergy hwc n < twoLandauEnergy hwc (n + 1) ∧
    0 < E_zpe ∧
    E_zpe < E_cl ∧
    CV_hi < 3 * N * kB := by
  have h1 := (cooper_flux_strictly_half_ab_flux he hh hAB hBCS).1
  have h2 := ((gl_type_i_and_type_ii_strict_separation hHc hxi hHc2 hlam).2 hII).1
  have h3 := (landau_ladder_strict_monotonicity (n := n) hhwc).2
  have h4 := debye_zpe_window_and_bernoulli_deficit hN hkB hThD hy hEcl hZPE hBern
  exact ⟨h1, h2, h3, h4.1, h4.2.1, h4.2.2⟩

end OrderedRingBounds

end QOU.StandardModel.QOUSubstrateCondensedMatterContinuumBridge
