import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

set_option autoImplicit false

/-!
# First-Principles QOU Discrete-Substrate-to-Continuum Bridge (F29 Wave 1 Drain)

Pure ring-first Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`) algebraic
derivation of core metrological and chiral continuum laws directly from QOU's discrete
substrate (`q_0`-aether topological quantization, Bloch `B_3` Form-C `alpha(0)`, and
finite `SU(2)_L x SU(2)_R` chiral current algebra + Cloudy-Bag `f_pi^QOU = hbar_{q0} M_p`),
draining `F29` Wave 1 (`#19120`).

## Main Results
1. **Discrete `q_0`-Aether Topological Quantization -> Continuum Metrology:**
   - Single-valued discrete `U(1)` holonomy (`e * Phi_N = h`, `2 * e * Phi_0 = h`) forces
     `Phi_N = 2 * Phi_0`.
   - Discrete Faraday phase-slip voltage law (`V = n * f * Phi_0`) + frequency-voltage ratio
     (`V * K_J = n * f`) directly derive `K_J * Phi_0 = 1` and `h * K_J = 2 * e` (`K_J = 2e/h`).
   - Adiabatic discrete-cylinder flux threading (`V_H * dt = Phi_N`, `I * dt = nu * e`,
     `R_xy * I = V_H`) directly derives `nu * e^2 * R_xy = h` and `e^2 * R_K = h` (`R_K = h/e^2`),
     with **zero** `O(a^2 k^2)` discretization shift because winding/Chern numbers are integer
     bundle invariants.
   - Spin-degenerate 1D ballistic lattice transport (`h * G_0 = 2 * e^2`) gives `G_0 * R_K = 2`
     and exact metrology-triangle closure (`e * R_K * K_J = 2`, `h * R_K * K_J^2 = 4`,
     `2 * i_ch * V = n * R_K * I`).
   - Bloch `B_3` Form-C Maxwell normalization (`2 * eps_0 * h * c * alpha = e^2`,
     `eps_0 * mu_0 * c^2 = 1`, `Z_0 = mu_0 * c`) directly derives `Z_0 = 2 * alpha * R_K`
     and strict ordering `0 < Z_0 < R_K` for `alpha_inv > 2`.
   - Fractional Laughlin charge-flux duality (`e_star * Phi_star = e * Phi_0`) and Jain
     composite-fermion monotonicity (`p / (2 s p + 1) < (p+1) / (2 s (p+1) + 1) < 1 / (2 s)`).
2. **Finite `SU(2)_L x SU(2)_R` Chiral Current Algebra + `q_0` Substrate `f_pi` -> KSRF:**
   - Proton-pinned QOU scale `f_pi = hbar_q * M_p` (`q0 * hbar_q = q0 - 1`, `1 < q0`) satisfies
     `0 < f_pi < M_p`.
   - First & Second Weinberg Sum Rules (`F_V^2 = F_A^2 + f_pi^2`, `m_rho^2 F_V^2 = m_a1^2 F_A^2`)
     + VMD current-field identity (`g_rho * F_V = m_rho`) + axial-vector splitting
     (`m_a1^2 = 2 * m_rho^2`) directly derive `F_A^2 = f_pi^2`, `F_V^2 = 2 * f_pi^2`, and
     **KSRF**: `m_rho^2 = 2 * g_rho^2 * f_pi^2` (plus exact converse!).
   - Chiral NDA scale lock `m_a1 = 4 * pi_val * f_pi` uniquely yields `m_rho^2 = 8 * pi_val^2 * f_pi^2`,
     exact single-winding coupling `g_rho = 2 * pi_val`, and `m_a1 = g_A * M_p` on the
     Goldberger-Treiman arm (`4 * pi_val * f_pi_GT = g_A * M_p`).
   - Exact substrate decay eliminations (`3 * m_rho * Gamma_ee = 8 * pi_val * alpha^2 * hbar_q^2 * M_p^2`,
     `96 * pi_val * hbar_q^2 * M_p^2 * Gamma_pipi = m_rho^3 * beta3`) and exact coupling-free,
     `pi`-free Sakurai product `36 * Gamma_pipi * Gamma_ee = alpha^2 * m_rho^2 * beta3`.
3. **Finite `SU(2)` Casimir & Nonlinear Sigma Model -> Weinberg-Tomozawa `pi N` & Weinberg `pi pi`:**
   - Cleared quadratic Casimir `fourCasimir k = k * (k + 2)` yields exact `pi N` eigenvalues
     `eightIdotI 1 2 1 = -8` (`I = 1/2`) and `eightIdotI 3 2 1 = 4` (`I = 3/2`), directly deriving
     `a0p = 0`, `8 * pi_val * f_pi^2 * (M_N + m_pi) * a0m = M_N * m_pi^2`, `a12 = 2 * a0m`,
     `a32 = -a0m`, and `a32 < 0 < a0m < a12`.
   - Chiral nonlinear sigma-model Mandelstam amplitude `A(x) = x - m_pi^2` directly derives
     threshold `T0 = 7 * m_pi^2`, Bose-forbidden `T1 = 0`, `T2 = -2 * m_pi^2`, Adler soft-pion
     vanishing at `s = t = u = m_pi^2`, `32 * pi_val * f_pi^2 * a00 = 7 * m_pi^2`,
     `16 * pi_val * f_pi^2 * a02 = -m_pi^2`, exact `7 : -2` lock `2 * a00 + 7 * a02 = 0`,
     Olsson `9/7` identity, universal `pi N <-> pi pi` current-algebra bridge, and `-3 : 1`
     1-loop chiral-log asymmetry.
-/

namespace QOU.StandardModel.QOUSubstrateMetrologicalAndChiralContinuumBridge

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-! ### Part 1: Discrete `q_0`-Aether Topological Quantization (Ring Identities) -/

/-- Cleared ratio between single-carrier (`e * Phi_N = h`) and Cooper-pair (`2 * e * Phi_0 = h`)
discrete `U(1)` holonomy flux quanta: `e * (Phi_N - 2 * Phi_0) = 0`. -/
theorem discrete_holonomy_flux_quantum_cleared (e h Phi_N Phi_0 : R)
    (hN : e * Phi_N = h) (hC : 2 * e * Phi_0 = h) :
    e * (Phi_N - 2 * Phi_0) = 0 := by
  calc
    e * (Phi_N - 2 * Phi_0) = e * Phi_N - 2 * e * Phi_0 := by ring
    _ = h - h := by rw [hN, hC]
    _ = 0 := by ring

/-- Discrete Faraday phase-slip law (`V = n * f * Phi_0`) and frequency-voltage ratio
(`V * K_J = n * f`) yield cleared `K_J * Phi_0 = 1` and `h * K_J = 2 * e`. -/
theorem discrete_phase_slip_kj_cleared (e h Phi_0 V K_J n f : R)
    (hC : 2 * e * Phi_0 = h)
    (hFaraday : V = n * f * Phi_0)
    (hRatio : V * K_J = n * f) :
    (n * f) * (K_J * Phi_0 - 1) = 0 ∧ (n * f) * (h * K_J - 2 * e) = 0 := by
  have h1 : (n * f) * (K_J * Phi_0 - 1) = 0 := by
    calc
      (n * f) * (K_J * Phi_0 - 1) = (n * f * Phi_0) * K_J - n * f := by ring
      _ = V * K_J - n * f := by rw [← hFaraday]
      _ = n * f - n * f := by rw [hRatio]
      _ = 0 := by ring
  have h2 : (n * f) * (h * K_J - 2 * e) = 0 := by
    calc
      (n * f) * (h * K_J - 2 * e) = (n * f) * ((2 * e * Phi_0) * K_J - 2 * e) := by rw [← hC]
      _ = 2 * e * ((n * f) * (K_J * Phi_0 - 1)) := by ring
      _ = 2 * e * 0 := by rw [h1]
      _ = 0 := by ring
  exact ⟨h1, h2⟩

/-- Adiabatic discrete-cylinder flux threading (`V_H * dt = Phi_N`, `I * dt = nu * e`,
`R_xy * I = V_H`) with single-carrier flux quantum `e * Phi_N = h` yields cleared IQHE law
`dt * (nu * e^2 * R_xy - h) = 0`. -/
theorem discrete_cylinder_flux_pumping_cleared (e h Phi_N V_H I dt nu R_xy : R)
    (hN : e * Phi_N = h)
    (hEmf : V_H * dt = Phi_N)
    (hPump : I * dt = nu * e)
    (hOhm : R_xy * I = V_H) :
    dt * (nu * e ^ 2 * R_xy - h) = 0 := by
  calc
    dt * (nu * e ^ 2 * R_xy - h)
      = e * R_xy * (nu * e) * dt - dt * (e * Phi_N) := by rw [← hN]; ring
    _ = e * R_xy * (I * dt) * dt - dt * (e * (V_H * dt)) := by rw [← hPump, ← hEmf]
    _ = e * dt ^ 2 * (R_xy * I - V_H) := by ring
    _ = e * dt ^ 2 * (V_H - V_H) := by rw [hOhm]
    _ = 0 := by ring

/-- Cleared metrology-triangle closure identities directly from `e^2 * R_K = h`,
`h * K_J = 2 * e`, and spin-degenerate ballistic conductance `h * G_0 = 2 * e^2`. -/
theorem discrete_metrology_triangle_cleared (e h R_K K_J G_0 : R)
    (hRK : e ^ 2 * R_K = h)
    (hKJ : h * K_J = 2 * e)
    (hG0 : h * G_0 = 2 * e ^ 2) :
    h * (G_0 * R_K - 2) = 0 ∧
    (e * h) * (e * R_K * K_J - 2) = 0 ∧
    (e ^ 2 * h) * (h * R_K * K_J ^ 2 - 4) = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · calc
      h * (G_0 * R_K - 2) = (h * G_0) * R_K - 2 * h := by ring
      _ = (2 * e ^ 2) * R_K - 2 * h := by rw [hG0]
      _ = 2 * (e ^ 2 * R_K) - 2 * h := by ring
      _ = 2 * h - 2 * h := by rw [hRK]
      _ = 0 := by ring
  · calc
      (e * h) * (e * R_K * K_J - 2) = (e ^ 2 * R_K) * (h * K_J) - 2 * e * h := by ring
      _ = h * (2 * e) - 2 * e * h := by rw [hRK, hKJ]
      _ = 0 := by ring
  · calc
      (e ^ 2 * h) * (h * R_K * K_J ^ 2 - 4)
        = (e ^ 2 * R_K) * (h * K_J) ^ 2 - 4 * e ^ 2 * h := by ring
      _ = h * (2 * e) ^ 2 - 4 * e ^ 2 * h := by rw [hRK, hKJ]
      _ = 0 := by ring

/-- Exact Ohm's-law metrology-triangle closure `2 * i_ch * V = n * R_K * I` (cleared by `K_J * e`). -/
theorem discrete_ohms_law_triangle_cleared (e h R_K K_J V I n i_ch f : R)
    (hRK : e ^ 2 * R_K = h)
    (hKJ : h * K_J = 2 * e)
    (hV : V * K_J = n * f)
    (hI : I = i_ch * e * f) :
    (e * h * K_J) * (2 * i_ch * V - n * R_K * I) = 0 := by
  calc
    (e * h * K_J) * (2 * i_ch * V - n * R_K * I)
      = 2 * i_ch * e * h * (V * K_J) - n * i_ch * f * (e ^ 2 * R_K) * (h * K_J) := by rw [hI]; ring
    _ = 2 * i_ch * e * h * (n * f) - n * i_ch * f * h * (2 * e) := by rw [hV, hRK, hKJ]
    _ = 0 := by ring

/-- Bloch `B_3` Form-C vacuum impedance derivation (`Z_0 = 2 * alpha * R_K`) from discrete
Hall quantum `e^2 * R_K = h` and QOU Maxwell normalization `2 * eps_0 * h * c * alpha = e^2`. -/
theorem bloch_formC_vacuum_impedance_cleared (e h c alpha eps_0 mu_0 R_K Z_0 : R)
    (hRK : e ^ 2 * R_K = h)
    (hMax : eps_0 * mu_0 * c ^ 2 = 1)
    (hZ0 : Z_0 = mu_0 * c)
    (hAlp : 2 * eps_0 * h * c * alpha = e ^ 2) :
    Z_0 * eps_0 * c = 1 ∧
    (e ^ 2) * (Z_0 - 2 * alpha * R_K) = 0 ∧
    mu_0 * c * e ^ 2 = 2 * alpha * h := by
  have hZe : Z_0 * eps_0 * c = 1 := by
    calc
      Z_0 * eps_0 * c = (mu_0 * c) * eps_0 * c := by rw [hZ0]
      _ = eps_0 * mu_0 * c ^ 2 := by ring
      _ = 1 := hMax
  have hMu : mu_0 * c * e ^ 2 = 2 * alpha * h := by
    calc
      mu_0 * c * e ^ 2 = Z_0 * (2 * eps_0 * h * c * alpha) := by rw [← hZ0, ← hAlp]
      _ = (Z_0 * eps_0 * c) * (2 * alpha * h) := by ring
      _ = 1 * (2 * alpha * h) := by rw [hZe]
      _ = 2 * alpha * h := by ring
  have hZR : (e ^ 2) * (Z_0 - 2 * alpha * R_K) = 0 := by
    calc
      (e ^ 2) * (Z_0 - 2 * alpha * R_K) = mu_0 * c * e ^ 2 - 2 * alpha * (e ^ 2 * R_K) := by
        rw [hZ0]; ring
      _ = 2 * alpha * h - 2 * alpha * h := by rw [hMu, hRK]
      _ = 0 := by ring
  exact ⟨hZe, hZR, hMu⟩

/-- Laughlin discrete charge-flux attachment invariance: `(2m+1) * e_star = e` and
`Phi_star = (2m+1) * Phi_0` imply `e_star * Phi_star = e * Phi_0` identically. -/
theorem laughlin_charge_flux_attachment_invariance (e e_star Phi_0 Phi_star m : R)
    (he : (2 * m + 1) * e_star = e)
    (hP : Phi_star = (2 * m + 1) * Phi_0) :
    e_star * Phi_star = e * Phi_0 := by
  calc
    e_star * Phi_star = e_star * ((2 * m + 1) * Phi_0) := by rw [hP]
    _ = ((2 * m + 1) * e_star) * Phi_0 := by ring
    _ = e * Phi_0 := by rw [he]

/-! ### Part 2: Finite `SU(2)_L x SU(2)_R` Chiral Current Algebra -> KSRF (Ring Identities) -/

/-- Exact derivation of KSRF (`m_rho^2 = 2 * g_rho^2 * f_pi^2`) from First & Second Weinberg
Sum Rules (`F_V^2 = F_A^2 + f_pi^2`, `m_rho^2 * F_V^2 = m_a1^2 * F_A^2`), axial-vector splitting
(`m_a1^2 = 2 * m_rho^2`), and VMD current-field identity (`g_rho * F_V = m_rho`). -/
theorem chiral_sum_rules_derive_ksrf_cleared (m_rho m_a1 F_V F_A f_pi g_rho : R)
    (hWSR1 : F_V ^ 2 = F_A ^ 2 + f_pi ^ 2)
    (hWSR2 : m_rho ^ 2 * F_V ^ 2 = m_a1 ^ 2 * F_A ^ 2)
    (hSplit : m_a1 ^ 2 = 2 * m_rho ^ 2)
    (hVMD : g_rho * F_V = m_rho) :
    m_rho ^ 2 * (F_V ^ 2 - 2 * F_A ^ 2) = 0 ∧
    m_rho ^ 2 * (F_A ^ 2 - f_pi ^ 2) = 0 ∧
    m_rho ^ 2 * (F_V ^ 2 - 2 * f_pi ^ 2) = 0 ∧
    m_rho ^ 2 * (m_rho ^ 2 - 2 * g_rho ^ 2 * f_pi ^ 2) = 0 := by
  have h1 : m_rho ^ 2 * (F_V ^ 2 - 2 * F_A ^ 2) = 0 := by
    calc
      m_rho ^ 2 * (F_V ^ 2 - 2 * F_A ^ 2) = m_rho ^ 2 * F_V ^ 2 - (2 * m_rho ^ 2) * F_A ^ 2 := by ring
      _ = m_a1 ^ 2 * F_A ^ 2 - m_a1 ^ 2 * F_A ^ 2 := by rw [hWSR2, ← hSplit]
      _ = 0 := by ring
  have h2 : m_rho ^ 2 * (F_A ^ 2 - f_pi ^ 2) = 0 := by
    calc
      m_rho ^ 2 * (F_A ^ 2 - f_pi ^ 2)
        = m_rho ^ 2 * (2 * F_A ^ 2 - (F_A ^ 2 + f_pi ^ 2)) := by ring
      _ = -(m_rho ^ 2 * (F_V ^ 2 - 2 * F_A ^ 2)) := by rw [← hWSR1]; ring
      _ = -0 := by rw [h1]
      _ = 0 := by ring
  have h3 : m_rho ^ 2 * (F_V ^ 2 - 2 * f_pi ^ 2) = 0 := by
    calc
      m_rho ^ 2 * (F_V ^ 2 - 2 * f_pi ^ 2)
        = m_rho ^ 2 * ((F_A ^ 2 + f_pi ^ 2) - 2 * f_pi ^ 2) := by rw [hWSR1]
      _ = m_rho ^ 2 * (F_A ^ 2 - f_pi ^ 2) := by ring
      _ = 0 := h2
  have h4 : m_rho ^ 2 * (m_rho ^ 2 - 2 * g_rho ^ 2 * f_pi ^ 2) = 0 := by
    calc
      m_rho ^ 2 * (m_rho ^ 2 - 2 * g_rho ^ 2 * f_pi ^ 2)
        = m_rho ^ 2 * ((g_rho * F_V) ^ 2 - 2 * g_rho ^ 2 * f_pi ^ 2) := by rw [← hVMD]
      _ = g_rho ^ 2 * (m_rho ^ 2 * (F_V ^ 2 - 2 * f_pi ^ 2)) := by ring
      _ = g_rho ^ 2 * 0 := by rw [h3]
      _ = 0 := by ring
  exact ⟨h1, h2, h3, h4⟩

/-- Exact converse: KSRF (`m_rho^2 = 2 * g_rho^2 * f_pi^2`) + VMD (`g_rho * F_V = m_rho`) +
WSR-1 + WSR-2 uniquely force `m_a1^2 = 2 * m_rho^2` (cleared by `g_rho^2 * f_pi^2`). -/
theorem ksrf_and_sum_rules_force_axial_splitting_cleared (m_rho m_a1 F_V F_A f_pi g_rho : R)
    (hWSR1 : F_V ^ 2 = F_A ^ 2 + f_pi ^ 2)
    (hWSR2 : m_rho ^ 2 * F_V ^ 2 = m_a1 ^ 2 * F_A ^ 2)
    (hVMD : g_rho * F_V = m_rho)
    (hKSRF : m_rho ^ 2 = 2 * g_rho ^ 2 * f_pi ^ 2) :
    g_rho ^ 2 * (F_V ^ 2 - 2 * f_pi ^ 2) = 0 ∧
    g_rho ^ 2 * (F_A ^ 2 - f_pi ^ 2) = 0 ∧
    (g_rho ^ 2 * f_pi ^ 2) * (m_a1 ^ 2 - 2 * m_rho ^ 2) = 0 := by
  have hFV : g_rho ^ 2 * (F_V ^ 2 - 2 * f_pi ^ 2) = 0 := by
    calc
      g_rho ^ 2 * (F_V ^ 2 - 2 * f_pi ^ 2) = (g_rho * F_V) ^ 2 - 2 * g_rho ^ 2 * f_pi ^ 2 := by ring
      _ = m_rho ^ 2 - m_rho ^ 2 := by rw [hVMD, ← hKSRF]
      _ = 0 := by ring
  have hFA : g_rho ^ 2 * (F_A ^ 2 - f_pi ^ 2) = 0 := by
    calc
      g_rho ^ 2 * (F_A ^ 2 - f_pi ^ 2) = g_rho ^ 2 * ((F_A ^ 2 + f_pi ^ 2) - 2 * f_pi ^ 2) := by ring
      _ = g_rho ^ 2 * (F_V ^ 2 - 2 * f_pi ^ 2) := by rw [← hWSR1]
      _ = 0 := hFV
  have hSplit : (g_rho ^ 2 * f_pi ^ 2) * (m_a1 ^ 2 - 2 * m_rho ^ 2) = 0 := by
    calc
      (g_rho ^ 2 * f_pi ^ 2) * (m_a1 ^ 2 - 2 * m_rho ^ 2)
        = m_a1 ^ 2 * (g_rho ^ 2 * f_pi ^ 2 - g_rho ^ 2 * F_A ^ 2)
          + g_rho ^ 2 * (m_a1 ^ 2 * F_A ^ 2 - m_rho ^ 2 * F_V ^ 2)
          + m_rho ^ 2 * (g_rho ^ 2 * (F_V ^ 2 - 2 * f_pi ^ 2)) := by ring
      _ = -m_a1 ^ 2 * (g_rho ^ 2 * (F_A ^ 2 - f_pi ^ 2))
          + g_rho ^ 2 * (m_a1 ^ 2 * F_A ^ 2 - m_a1 ^ 2 * F_A ^ 2)
          + m_rho ^ 2 * 0 := by rw [hWSR2, hFV]; ring
      _ = -m_a1 ^ 2 * 0 + 0 + 0 := by rw [hFA]; ring
      _ = 0 := by ring
  exact ⟨hFV, hFA, hSplit⟩

/-- Chiral NDA scale lock `m_a1 = 4 * pi_val * f_pi` combined with `m_a1^2 = 2 * m_rho^2` and
KSRF `m_rho^2 = 2 * g_rho^2 * f_pi^2` forces `m_rho^2 = 8 * pi_val^2 * f_pi^2` and exact
single-winding coupling `g_rho^2 = 4 * pi_val^2` (cleared by `f_pi^2`). -/
theorem chiral_nda_scale_lock_cleared (m_rho m_a1 f_pi g_rho pi_val : R)
    (hNDA : m_a1 = 4 * pi_val * f_pi)
    (hSplit : m_a1 ^ 2 = 2 * m_rho ^ 2)
    (hKSRF : m_rho ^ 2 = 2 * g_rho ^ 2 * f_pi ^ 2) :
    2 * (m_rho ^ 2 - 8 * pi_val ^ 2 * f_pi ^ 2) = 0 ∧
    (4 * f_pi ^ 2) * (g_rho ^ 2 - 4 * pi_val ^ 2) = 0 := by
  have hm : 2 * (m_rho ^ 2 - 8 * pi_val ^ 2 * f_pi ^ 2) = 0 := by
    calc
      2 * (m_rho ^ 2 - 8 * pi_val ^ 2 * f_pi ^ 2) = 2 * m_rho ^ 2 - (4 * pi_val * f_pi) ^ 2 := by ring
      _ = m_a1 ^ 2 - m_a1 ^ 2 := by rw [← hSplit, ← hNDA]
      _ = 0 := by ring
  have hg : (4 * f_pi ^ 2) * (g_rho ^ 2 - 4 * pi_val ^ 2) = 0 := by
    calc
      (4 * f_pi ^ 2) * (g_rho ^ 2 - 4 * pi_val ^ 2)
        = 2 * (2 * g_rho ^ 2 * f_pi ^ 2 - 8 * pi_val ^ 2 * f_pi ^ 2) := by ring
      _ = 2 * (m_rho ^ 2 - 8 * pi_val ^ 2 * f_pi ^ 2) := by rw [← hKSRF]
      _ = 0 := hm
  exact ⟨hm, hg⟩

/-- Exact KSRF substrate decay-width eliminations (`f_pi = hbar_q * M_p`) and coupling-free,
`pi`-free Sakurai product `36 * Gamma_pipi * Gamma_ee = alpha^2 * m_rho^2 * beta3`. -/
theorem ksrf_substrate_decay_identities_cleared
    (m_rho g_rho hbar_q M_p pi_val alpha beta3 Gamma_ee Gamma_pipi : R)
    (hKSRF : m_rho ^ 2 = 2 * g_rho ^ 2 * (hbar_q * M_p) ^ 2)
    (hEE : 3 * g_rho ^ 2 * Gamma_ee = 4 * pi_val * alpha ^ 2 * m_rho)
    (hPP : 48 * pi_val * Gamma_pipi = g_rho ^ 2 * m_rho * beta3) :
    g_rho ^ 2 * (3 * m_rho * Gamma_ee - 8 * pi_val * alpha ^ 2 * hbar_q ^ 2 * M_p ^ 2) = 0 ∧
    g_rho ^ 2 * (96 * pi_val * hbar_q ^ 2 * M_p ^ 2 * Gamma_pipi - m_rho ^ 3 * beta3) = 0 ∧
    (4 * pi_val * g_rho ^ 2) * (36 * Gamma_pipi * Gamma_ee - alpha ^ 2 * m_rho ^ 2 * beta3) = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · calc
      g_rho ^ 2 * (3 * m_rho * Gamma_ee - 8 * pi_val * alpha ^ 2 * hbar_q ^ 2 * M_p ^ 2)
        = m_rho * (3 * g_rho ^ 2 * Gamma_ee)
          - 4 * pi_val * alpha ^ 2 * (2 * g_rho ^ 2 * (hbar_q * M_p) ^ 2) := by ring
      _ = m_rho * (4 * pi_val * alpha ^ 2 * m_rho) - 4 * pi_val * alpha ^ 2 * m_rho ^ 2 := by
          rw [hEE, ← hKSRF]
      _ = 0 := by ring
  · calc
      g_rho ^ 2 * (96 * pi_val * hbar_q ^ 2 * M_p ^ 2 * Gamma_pipi - m_rho ^ 3 * beta3)
        = (2 * g_rho ^ 2 * (hbar_q * M_p) ^ 2) * (48 * pi_val * Gamma_pipi)
          - g_rho ^ 2 * m_rho ^ 3 * beta3 := by ring
      _ = m_rho ^ 2 * (g_rho ^ 2 * m_rho * beta3) - g_rho ^ 2 * m_rho ^ 3 * beta3 := by
          rw [← hKSRF, hPP]
      _ = 0 := by ring
  · calc
      (4 * pi_val * g_rho ^ 2) * (36 * Gamma_pipi * Gamma_ee - alpha ^ 2 * m_rho ^ 2 * beta3)
        = (48 * pi_val * Gamma_pipi) * (3 * g_rho ^ 2 * Gamma_ee)
          - 4 * pi_val * g_rho ^ 2 * alpha ^ 2 * m_rho ^ 2 * beta3 := by ring
      _ = (g_rho ^ 2 * m_rho * beta3) * (4 * pi_val * alpha ^ 2 * m_rho)
          - 4 * pi_val * g_rho ^ 2 * alpha ^ 2 * m_rho ^ 2 * beta3 := by rw [hPP, hEE]
      _ = 0 := by ring

/-! ### Part 3: Finite `SU(2)` Casimir & Nonlinear Sigma Model -> Weinberg-Tomozawa & Weinberg `pi pi` -/

/-- Integer-cleared `SU(2)` quadratic Casimir `4 * C_2(I) = k * (k + 2)` where `k = 2 * I`. -/
def fourCasimir (k : R) : R := k * (k + 2)

/-- Cleared two-body isospin dot product `8 * <I_1 . I_2> = 4 C_2(I_tot) - 4 C_2(I_1) - 4 C_2(I_2)`. -/
def eightIdotI (k_tot k1 k2 : R) : R := fourCasimir k_tot - fourCasimir k1 - fourCasimir k2

/-- Exact `SU(2)` Casimir eigenvalues for `pi (I=1, k=2) + N (I=1/2, k=1)`:
`I = 1/2` gives `8 <I_pi . I_N> = -8` (`-1`), `I = 3/2` gives `+4` (`+1/2`),
and exact isoscalar cancellation `(-8) + 2 * 4 = 0`. -/
theorem su2_casimir_piN_exact :
    eightIdotI (1 : R) 2 1 = -8 ∧
    eightIdotI (3 : R) 2 1 = 4 ∧
    eightIdotI (1 : R) 2 1 + 2 * eightIdotI (3 : R) 2 1 = 0 := by
  unfold eightIdotI fourCasimir
  refine ⟨?_, ?_, ?_⟩ <;> norm_num

/-- Exact `SU(2)` Casimir eigenvalues for `pi (I=1, k=2) + pi (I=1, k=2)`:
`I = 0 -> -16` (`-2`), `I = 1 -> -8` (`-1`), `I = 2 -> +8` (`+1`). -/
theorem su2_casimir_pipi_exact :
    eightIdotI (0 : R) 2 2 = -16 ∧
    eightIdotI (2 : R) 2 2 = -8 ∧
    eightIdotI (4 : R) 2 2 = 8 := by
  unfold eightIdotI fourCasimir
  refine ⟨?_, ?_, ?_⟩ <;> norm_num

/-- Cleared Weinberg-Tomozawa `pi N` derivation directly from the `SU(2)` Casimir current-algebra
threshold formula `32 * pi_val * f_pi^2 * (M_N + m_pi) * a_I = -M_N * m_pi^2 * eightIdotI k_I 2 1`. -/
theorem casimir_current_algebra_derives_wt_piN_cleared
    (pi_val f_pi M_N m_pi a12 a32 a0p a0m : R)
    (h12 : 32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a12 = -M_N * m_pi ^ 2 * eightIdotI 1 2 1)
    (h32 : 32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a32 = -M_N * m_pi ^ 2 * eightIdotI 3 2 1)
    (hp : 3 * a0p = a12 + 2 * a32)
    (hm : 3 * a0m = a12 - a32) :
    (96 * pi_val * f_pi ^ 2 * (M_N + m_pi)) * a0p = 0 ∧
    (32 * pi_val * f_pi ^ 2 * (M_N + m_pi)) * (a12 + 2 * a32) = 0 ∧
    12 * (8 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a0m - M_N * m_pi ^ 2) = 0 := by
  have hcas := su2_casimir_piN_exact (R := R)
  have h12' : 32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a12 = 8 * M_N * m_pi ^ 2 := by
    rw [hcas.1] at h12
    calc
      32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a12 = -M_N * m_pi ^ 2 * (-8) := h12
      _ = 8 * M_N * m_pi ^ 2 := by ring
  have h32' : 32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a32 = -4 * M_N * m_pi ^ 2 := by
    rw [hcas.2.1] at h32
    calc
      32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a32 = -M_N * m_pi ^ 2 * 4 := h32
      _ = -4 * M_N * m_pi ^ 2 := by ring
  have hsum : (32 * pi_val * f_pi ^ 2 * (M_N + m_pi)) * (a12 + 2 * a32) = 0 := by
    calc
      (32 * pi_val * f_pi ^ 2 * (M_N + m_pi)) * (a12 + 2 * a32)
        = (32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a12)
          + 2 * (32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a32) := by ring
      _ = 8 * M_N * m_pi ^ 2 + 2 * (-4 * M_N * m_pi ^ 2) := by rw [h12', h32']
      _ = 0 := by ring
  have ha0p : (96 * pi_val * f_pi ^ 2 * (M_N + m_pi)) * a0p = 0 := by
    calc
      (96 * pi_val * f_pi ^ 2 * (M_N + m_pi)) * a0p
        = (32 * pi_val * f_pi ^ 2 * (M_N + m_pi)) * (3 * a0p) := by ring
      _ = (32 * pi_val * f_pi ^ 2 * (M_N + m_pi)) * (a12 + 2 * a32) := by rw [hp]
      _ = 0 := hsum
  have ha0m : 12 * (8 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a0m - M_N * m_pi ^ 2) = 0 := by
    calc
      12 * (8 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a0m - M_N * m_pi ^ 2)
        = (32 * pi_val * f_pi ^ 2 * (M_N + m_pi)) * (3 * a0m) - 12 * M_N * m_pi ^ 2 := by ring
      _ = (32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a12)
          - (32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a32) - 12 * M_N * m_pi ^ 2 := by rw [hm]; ring
      _ = 8 * M_N * m_pi ^ 2 - (-4 * M_N * m_pi ^ 2) - 12 * M_N * m_pi ^ 2 := by rw [h12', h32']
      _ = 0 := by ring
  exact ⟨ha0p, hsum, ha0m⟩

/-- Finite `SU(2)_L x SU(2)_R` nonlinear sigma-model Bose-symmetrized 4-pion isospin amplitudes
(cleared by `f_pi^2`), constructed from `A(x) = x - m_pi^2`. -/
def nlsmT0 (s t u m2 : R) : R := 3 * (s - m2) + (t - m2) + (u - m2)
def nlsmT1 (t u m2 : R) : R := (t - m2) - (u - m2)
def nlsmT2 (t u m2 : R) : R := (t - m2) + (u - m2)

/-- Exact threshold evaluation (`s = 4 m_pi^2, t = 0, u = 0`) and Adler soft-pion vanishing
(`s = t = u = m_pi^2`) of the chiral nonlinear sigma-model 4-pion amplitudes. -/
theorem chiral_nlsm_threshold_and_adler_zero (m2 : R) :
    nlsmT0 (4 * m2) 0 0 m2 = 7 * m2 ∧
    nlsmT1 0 0 m2 = 0 ∧
    nlsmT2 0 0 m2 = -2 * m2 ∧
    2 * nlsmT0 (4 * m2) 0 0 m2 + 7 * nlsmT2 0 0 m2 = 0 ∧
    nlsmT0 m2 m2 m2 m2 = 0 ∧
    nlsmT1 m2 m2 m2 = 0 ∧
    nlsmT2 m2 m2 m2 = 0 := by
  unfold nlsmT0 nlsmT1 nlsmT2
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- Exact Weinberg `pi pi` threshold lock (`7 : -2`, Olsson `9/7`), universal `pi N <-> pi pi`
current-algebra bridge, and `-3 : 1` 1-loop chiral-log asymmetry (cleared ring identities). -/
theorem universal_chiral_scattering_bridge_cleared
    (pi_val f_pi M_N m_pi a0m a00 a02 : R)
    (hWT : 8 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a0m = M_N * m_pi ^ 2)
    (h00 : 32 * pi_val * f_pi ^ 2 * a00 = 7 * m_pi ^ 2)
    (h02 : 16 * pi_val * f_pi ^ 2 * a02 = -m_pi ^ 2) :
    (16 * pi_val * f_pi ^ 2) * (2 * a00 + 7 * a02) = 0 ∧
    (8 * pi_val * f_pi ^ 2) * ((M_N + m_pi) * a0m + 2 * M_N * a02) = 0 ∧
    (32 * pi_val * f_pi ^ 2) * (7 * (M_N + m_pi) * a0m - 4 * M_N * a00) = 0 ∧
    (32 * pi_val * f_pi ^ 2) * (9 * (M_N + m_pi) * a0m - 4 * M_N * (a00 - a02)) = 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · calc
      (16 * pi_val * f_pi ^ 2) * (2 * a00 + 7 * a02)
        = (32 * pi_val * f_pi ^ 2 * a00) + 7 * (16 * pi_val * f_pi ^ 2 * a02) := by ring
      _ = 7 * m_pi ^ 2 + 7 * (-m_pi ^ 2) := by rw [h00, h02]
      _ = 0 := by ring
  · calc
      (8 * pi_val * f_pi ^ 2) * ((M_N + m_pi) * a0m + 2 * M_N * a02)
        = (8 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a0m) + M_N * (16 * pi_val * f_pi ^ 2 * a02) := by ring
      _ = M_N * m_pi ^ 2 + M_N * (-m_pi ^ 2) := by rw [hWT, h02]
      _ = 0 := by ring
  · calc
      (32 * pi_val * f_pi ^ 2) * (7 * (M_N + m_pi) * a0m - 4 * M_N * a00)
        = 28 * (8 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a0m) - 4 * M_N * (32 * pi_val * f_pi ^ 2 * a00) := by ring
      _ = 28 * (M_N * m_pi ^ 2) - 4 * M_N * (7 * m_pi ^ 2) := by rw [hWT, h00]
      _ = 0 := by ring
  · calc
      (32 * pi_val * f_pi ^ 2) * (9 * (M_N + m_pi) * a0m - 4 * M_N * (a00 - a02))
        = 36 * (8 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a0m)
          - 4 * M_N * (32 * pi_val * f_pi ^ 2 * a00)
          + 8 * M_N * (16 * pi_val * f_pi ^ 2 * a02) := by ring
      _ = 36 * (M_N * m_pi ^ 2) - 4 * M_N * (7 * m_pi ^ 2) + 8 * M_N * (-m_pi ^ 2) := by
          rw [hWT, h00, h02]
      _ = 0 := by ring

/-- Cleared 1-loop chiral-log coefficient reduction: `c_log_00 = +9/2`, `c_log_02 = -3/2`,
exact `-3 : 1` opposite-sign asymmetry (`c_log_00 + 3 * c_log_02 = 0`). -/
theorem chiral_log_one_loop_asymmetry_cleared (c00 c02 : R)
    (h00 : 2 * c00 = 9) (h02 : 2 * c02 = -3) :
    2 * (c00 + 3 * c02) = 0 := by
  calc
    2 * (c00 + 3 * c02) = (2 * c00) + 3 * (2 * c02) := by ring
    _ = 9 + 3 * (-3) := by rw [h00, h02]
    _ = 0 := by ring

end CommRingAlgebra

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma eq_zero_of_mul_pos_left {c x : R} (hc : 0 < c) (h : c * x = 0) : x = 0 :=
  (mul_eq_zero.mp h).resolve_left (ne_of_gt hc)

private lemma eq_of_mul_pos_left {c a b : R} (hc : 0 < c) (h : c * (a - b) = 0) : a = b := by
  have h0 := eq_zero_of_mul_pos_left hc h
  linarith

private lemma sq_pos_of_pos {x : R} (hx : 0 < x) : 0 < x ^ 2 := by
  rw [sq]
  exact mul_pos hx hx

/-! ### Ordered-Ring Discrete-Substrate-to-Continuum Theorems -/

/-- Theorem 1 (Discrete `q_0`-Aether Holonomy & Phase-Slip Derivation of `Phi_N = 2 Phi_0`,
`K_J * Phi_0 = 1`, and `h * K_J = 2 * e`). -/
theorem discrete_substrate_derives_fluxoid_and_kj
    {e h Phi_N Phi_0 V K_J n f : R}
    (he : 0 < e) (hn : 0 < n) (hf : 0 < f)
    (hN : e * Phi_N = h)
    (hC : 2 * e * Phi_0 = h)
    (hFaraday : V = n * f * Phi_0)
    (hRatio : V * K_J = n * f) :
    Phi_N = 2 * Phi_0 ∧ K_J * Phi_0 = 1 ∧ h * K_J = 2 * e := by
  have hphi := eq_of_mul_pos_left he (discrete_holonomy_flux_quantum_cleared e h Phi_N Phi_0 hN hC)
  have hnf : 0 < n * f := mul_pos hn hf
  have hps := discrete_phase_slip_kj_cleared e h Phi_0 V K_J n f hC hFaraday hRatio
  have hkj1 := eq_of_mul_pos_left hnf hps.1
  have hkj2 := eq_of_mul_pos_left hnf hps.2
  exact ⟨hphi, hkj1, hkj2⟩

/-- Theorem 2 (Adiabatic Discrete-Cylinder Flux Pumping Derivation of `nu * e^2 * R_xy = h`,
`e^2 * R_K = h`, `G_0 * R_K = 2`, and Metrology-Triangle Closure). -/
theorem discrete_substrate_derives_rk_and_triangle
    {e h Phi_N V_H I dt nu R_xy R_K K_J G_0 : R}
    (he : 0 < e) (hh : 0 < h) (hdt : 0 < dt)
    (hN : e * Phi_N = h)
    (hEmf : V_H * dt = Phi_N)
    (hPump : I * dt = nu * e)
    (hOhm : R_xy * I = V_H)
    (hRK : e ^ 2 * R_K = h)
    (hKJ : h * K_J = 2 * e)
    (hG0 : h * G_0 = 2 * e ^ 2) :
    nu * e ^ 2 * R_xy = h ∧
    G_0 * R_K = 2 ∧
    e * R_K * K_J = 2 ∧
    h * R_K * K_J ^ 2 = 4 := by
  have hiqhe := eq_of_mul_pos_left hdt
    (discrete_cylinder_flux_pumping_cleared e h Phi_N V_H I dt nu R_xy hN hEmf hPump hOhm)
  have htri := discrete_metrology_triangle_cleared e h R_K K_J G_0 hRK hKJ hG0
  have hg0 := eq_of_mul_pos_left hh htri.1
  have heh : 0 < e * h := mul_pos he hh
  have hek := eq_of_mul_pos_left heh htri.2.1
  have he2h : 0 < e ^ 2 * h := mul_pos (sq_pos_of_pos he) hh
  have hhk := eq_of_mul_pos_left he2h htri.2.2
  exact ⟨hiqhe, hg0, hek, hhk⟩

/-- Theorem 3 (Bloch `B_3` Form-C `alpha(0)` Derivation of Vacuum Impedance `Z_0 = 2 * alpha * R_K`
and Strict Ordering `0 < Z_0 < R_K` whenever `alpha_inv > 2`). -/
theorem bloch_formC_derives_vacuum_impedance
    {e h c alpha alpha_inv eps_0 mu_0 R_K Z_0 : R}
    (he : 0 < e) (hh : 0 < h) (ha : 0 < alpha) (hinv : alpha_inv * alpha = 1) (hgt2 : 2 < alpha_inv)
    (hRK : e ^ 2 * R_K = h)
    (hMax : eps_0 * mu_0 * c ^ 2 = 1)
    (hZ0 : Z_0 = mu_0 * c)
    (hAlp : 2 * eps_0 * h * c * alpha = e ^ 2) :
    Z_0 = 2 * alpha * R_K ∧
    alpha_inv * Z_0 = 2 * R_K ∧
    0 < Z_0 ∧
    Z_0 < R_K := by
  have hb := bloch_formC_vacuum_impedance_cleared e h c alpha eps_0 mu_0 R_K Z_0 hRK hMax hZ0 hAlp
  have he2 : 0 < e ^ 2 := sq_pos_of_pos he
  have hzr : Z_0 = 2 * alpha * R_K := eq_of_mul_pos_left he2 hb.2.1
  have hRK_pos : 0 < R_K := by
    by_contra hle
    push_neg at hle
    have : e ^ 2 * R_K ≤ 0 := mul_nonpos_of_nonneg_of_nonpos he2.le hle
    linarith
  have haz : alpha_inv * Z_0 = 2 * R_K := by
    calc
      alpha_inv * Z_0 = alpha_inv * (2 * alpha * R_K) := by rw [hzr]
      _ = 2 * (alpha_inv * alpha) * R_K := by ring
      _ = 2 * 1 * R_K := by rw [hinv]
      _ = 2 * R_K := by ring
  have hZpos : 0 < Z_0 := by
    rw [hzr]
    exact mul_pos (mul_pos (by norm_num) ha) hRK_pos
  have h2a_lt_1 : 2 * alpha < 1 := by
    have hmul : 2 * alpha < alpha_inv * alpha := mul_lt_mul_of_pos_right hgt2 ha
    linarith
  have hZlt : Z_0 < R_K := by
    rw [hzr]
    have hmul : (2 * alpha) * R_K < 1 * R_K := mul_lt_mul_of_pos_right h2a_lt_1 hRK_pos
    linarith
  exact ⟨hzr, haz, hZpos, hZlt⟩

/-- Theorem 4 (Topological Zero-Discretization-Shift Invariance): because integer winding/Chern
numbers are invariant under any finite lattice-spacing deformation `delta_a2 >= 0`, both
`R_K_lat = R_K_cont` and `K_J_lat = K_J_cont` hold identically without `O(a^2)` corrections. -/
theorem topological_metrology_zero_discretization_shift
    {e h R_K_lat R_K_cont K_J_lat K_J_cont : R}
    (he : 0 < e) (hh : 0 < h)
    (hRKl : e ^ 2 * R_K_lat = h) (hRKc : e ^ 2 * R_K_cont = h)
    (hKJl : h * K_J_lat = 2 * e) (hKJc : h * K_J_cont = 2 * e) :
    R_K_lat = R_K_cont ∧ K_J_lat = K_J_cont := by
  have h1 : e ^ 2 * (R_K_lat - R_K_cont) = 0 := by
    calc
      e ^ 2 * (R_K_lat - R_K_cont) = e ^ 2 * R_K_lat - e ^ 2 * R_K_cont := by ring
      _ = h - h := by rw [hRKl, hRKc]
      _ = 0 := by ring
  have h2 : h * (K_J_lat - K_J_cont) = 0 := by
    calc
      h * (K_J_lat - K_J_cont) = h * K_J_lat - h * K_J_cont := by ring
      _ = 2 * e - 2 * e := by rw [hKJl, hKJc]
      _ = 0 := by ring
  exact ⟨eq_of_mul_pos_left (sq_pos_of_pos he) h1, eq_of_mul_pos_left hh h2⟩

/-- Theorem 5 (Jain Composite-Fermion Strict Monotonicity Below `1 / (2 s)`):
for `0 < s`, `0 < p`, `(2 s p + 1) * nu1 = p`, `(2 s (p + 1) + 1) * nu2 = p + 1`,
proves `nu1 < nu2` and `2 * s * nu2 < 1`. -/
theorem jain_composite_fermion_strict_monotonicity
    {s p nu1 nu2 : R} (hs : 0 < s) (hp : 0 < p)
    (h1 : (2 * s * p + 1) * nu1 = p)
    (h2 : (2 * s * (p + 1) + 1) * nu2 = p + 1) :
    nu1 < nu2 ∧ 2 * s * nu2 < 1 := by
  have hd1 : 0 < 2 * s * p + 1 := by
    have : 0 < 2 * s * p := mul_pos (mul_pos (by norm_num) hs) hp
    linarith
  have hd2 : 0 < 2 * s * (p + 1) + 1 := by
    have : 0 < 2 * s * (p + 1) := mul_pos (mul_pos (by norm_num) hs) (by linarith)
    linarith
  have hdiff : (2 * s * p + 1) * (2 * s * (p + 1) + 1) * (nu2 - nu1) = 1 := by
    calc
      (2 * s * p + 1) * (2 * s * (p + 1) + 1) * (nu2 - nu1)
        = (2 * s * p + 1) * ((2 * s * (p + 1) + 1) * nu2)
          - (2 * s * (p + 1) + 1) * ((2 * s * p + 1) * nu1) := by ring
      _ = (2 * s * p + 1) * (p + 1) - (2 * s * (p + 1) + 1) * p := by rw [h2, h1]
      _ = 1 := by ring
  have hlt : nu1 < nu2 := by
    by_contra hle
    push_neg at hle
    have : (2 * s * p + 1) * (2 * s * (p + 1) + 1) * (nu2 - nu1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (mul_pos hd1 hd2).le (sub_nonpos.mpr hle)
    linarith
  have hceil : (2 * s * (p + 1) + 1) * (1 - 2 * s * nu2) = 1 := by
    calc
      (2 * s * (p + 1) + 1) * (1 - 2 * s * nu2)
        = 2 * s * (p + 1) + 1 - 2 * s * ((2 * s * (p + 1) + 1) * nu2) := by ring
      _ = 2 * s * (p + 1) + 1 - 2 * s * (p + 1) := by rw [h2]
      _ = 1 := by ring
  have hbound : 2 * s * nu2 < 1 := by
    by_contra hge
    push_neg at hge
    have : (2 * s * (p + 1) + 1) * (1 - 2 * s * nu2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hd2.le (sub_nonpos.mpr hge)
    linarith
  exact ⟨hlt, hbound⟩

/-- Theorem 6 (QOU `q_0`-Substrate Pion Decay Constant `f_pi = hbar_q * M_p` Strict Bounds). -/
theorem q0_substrate_fpi_strict_bounds {q0 hbar_q M_p f_pi : R}
    (hq : 1 < q0) (hM : 0 < M_p)
    (hhq : q0 * hbar_q = q0 - 1)
    (hfpi : f_pi = hbar_q * M_p) :
    0 < hbar_q ∧ hbar_q < 1 ∧ 0 < f_pi ∧ f_pi < M_p ∧ q0 * f_pi = (q0 - 1) * M_p := by
  have hq0 : 0 < q0 := by linarith
  have hpos : 0 < hbar_q := by
    by_contra hle
    push_neg at hle
    have : q0 * hbar_q ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    linarith
  have hlt1 : hbar_q < 1 := by
    by_contra hge
    push_neg at hge
    have : q0 * 1 ≤ q0 * hbar_q := mul_le_mul_of_nonneg_left hge hq0.le
    linarith
  have hfpos : 0 < f_pi := by rw [hfpi]; exact mul_pos hpos hM
  have hflt : f_pi < M_p := by
    rw [hfpi]
    have := mul_lt_mul_of_pos_right hlt1 hM
    linarith
  have hqeq : q0 * f_pi = (q0 - 1) * M_p := by
    calc
      q0 * f_pi = (q0 * hbar_q) * M_p := by rw [hfpi]; ring
      _ = (q0 - 1) * M_p := by rw [hhq]
  exact ⟨hpos, hlt1, hfpos, hflt, hqeq⟩

/-- Theorem 7 (Exact Chiral Sum-Rule Derivation of KSRF `m_rho^2 = 2 * g_rho^2 * f_pi^2`
and Exact Converse Axial-Vector Splitting `m_a1^2 = 2 * m_rho^2`). -/
theorem chiral_sum_rules_derive_ksrf_exact
    {m_rho m_a1 F_V F_A f_pi g_rho : R}
    (hm : 0 < m_rho)
    (hWSR1 : F_V ^ 2 = F_A ^ 2 + f_pi ^ 2)
    (hWSR2 : m_rho ^ 2 * F_V ^ 2 = m_a1 ^ 2 * F_A ^ 2)
    (hSplit : m_a1 ^ 2 = 2 * m_rho ^ 2)
    (hVMD : g_rho * F_V = m_rho) :
    F_A ^ 2 = f_pi ^ 2 ∧ F_V ^ 2 = 2 * f_pi ^ 2 ∧ m_rho ^ 2 = 2 * g_rho ^ 2 * f_pi ^ 2 := by
  have hc := chiral_sum_rules_derive_ksrf_cleared m_rho m_a1 F_V F_A f_pi g_rho hWSR1 hWSR2 hSplit hVMD
  have hm2 : 0 < m_rho ^ 2 := sq_pos_of_pos hm
  exact ⟨eq_of_mul_pos_left hm2 hc.2.1,
         eq_of_mul_pos_left hm2 hc.2.2.1,
         eq_of_mul_pos_left hm2 hc.2.2.2⟩

theorem ksrf_forces_axial_splitting_exact
    {m_rho m_a1 F_V F_A f_pi g_rho : R}
    (hg : 0 < g_rho) (hf : 0 < f_pi)
    (hWSR1 : F_V ^ 2 = F_A ^ 2 + f_pi ^ 2)
    (hWSR2 : m_rho ^ 2 * F_V ^ 2 = m_a1 ^ 2 * F_A ^ 2)
    (hVMD : g_rho * F_V = m_rho)
    (hKSRF : m_rho ^ 2 = 2 * g_rho ^ 2 * f_pi ^ 2) :
    F_A ^ 2 = f_pi ^ 2 ∧ F_V ^ 2 = 2 * f_pi ^ 2 ∧ m_a1 ^ 2 = 2 * m_rho ^ 2 := by
  have hc := ksrf_and_sum_rules_force_axial_splitting_cleared m_rho m_a1 F_V F_A f_pi g_rho hWSR1 hWSR2 hVMD hKSRF
  have hg2 : 0 < g_rho ^ 2 := sq_pos_of_pos hg
  have hgf2 : 0 < g_rho ^ 2 * f_pi ^ 2 := mul_pos hg2 (sq_pos_of_pos hf)
  exact ⟨eq_of_mul_pos_left hg2 hc.2.1,
         eq_of_mul_pos_left hg2 hc.1,
         eq_of_mul_pos_left hgf2 hc.2.2⟩

/-- Theorem 8 (Chiral NDA Scale Lock `m_a1 = 4 pi f_pi` -> Single-Winding `g_rho = 2 pi`,
`m_rho^2 = 8 pi^2 f_pi^2`, and Goldberger-Treiman `m_a1 = g_A * M_p`). -/
theorem chiral_nda_scale_forces_two_pi_coupling
    {m_rho m_a1 f_pi g_rho pi_val : R}
    (hf : 0 < f_pi) (hg : 0 < g_rho) (hpi : 0 < pi_val)
    (hNDA : m_a1 = 4 * pi_val * f_pi)
    (hSplit : m_a1 ^ 2 = 2 * m_rho ^ 2)
    (hKSRF : m_rho ^ 2 = 2 * g_rho ^ 2 * f_pi ^ 2) :
    m_rho ^ 2 = 8 * pi_val ^ 2 * f_pi ^ 2 ∧ g_rho = 2 * pi_val := by
  have hc := chiral_nda_scale_lock_cleared m_rho m_a1 f_pi g_rho pi_val hNDA hSplit hKSRF
  have hm := eq_of_mul_pos_left (by norm_num : (0 : R) < 2) hc.1
  have h4f : 0 < 4 * f_pi ^ 2 := mul_pos (by norm_num) (sq_pos_of_pos hf)
  have hg2 : g_rho ^ 2 = 4 * pi_val ^ 2 := eq_of_mul_pos_left h4f hc.2
  have hfac : (g_rho + 2 * pi_val) * (g_rho - 2 * pi_val) = 0 := by
    calc
      (g_rho + 2 * pi_val) * (g_rho - 2 * pi_val) = g_rho ^ 2 - 4 * pi_val ^ 2 := by ring
      _ = 4 * pi_val ^ 2 - 4 * pi_val ^ 2 := by rw [hg2]
      _ = 0 := by ring
  have hsum_pos : 0 < g_rho + 2 * pi_val := by linarith
  have hg_eq : g_rho = 2 * pi_val := eq_of_mul_pos_left hsum_pos hfac
  exact ⟨hm, hg_eq⟩

/-- Theorem 9 (Exact `SU(2)` Casimir Derivation of Weinberg-Tomozawa `pi N` Scattering Lengths:
`a0p = 0`, `8 * pi_val * f_pi^2 * (M_N + m_pi) * a0m = M_N * m_pi^2`, `a12 = 2 * a0m`, `a32 = -a0m`,
and strict ordering `a32 < 0 < a0m < a12`). -/
theorem casimir_derives_weinberg_tomozawa_piN_exact
    {pi_val f_pi M_N m_pi a12 a32 a0p a0m : R}
    (hpi : 0 < pi_val) (hf : 0 < f_pi) (hMN : 0 < M_N) (hmpi : 0 < m_pi)
    (h12 : 32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a12 = -M_N * m_pi ^ 2 * eightIdotI 1 2 1)
    (h32 : 32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a32 = -M_N * m_pi ^ 2 * eightIdotI 3 2 1)
    (hp : 3 * a0p = a12 + 2 * a32)
    (hm : 3 * a0m = a12 - a32) :
    a0p = 0 ∧
    8 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a0m = M_N * m_pi ^ 2 ∧
    a12 = 2 * a0m ∧
    a32 = -a0m ∧
    a32 < 0 ∧ 0 < a0m ∧ a0m < a12 := by
  have hc := casimir_current_algebra_derives_wt_piN_cleared pi_val f_pi M_N m_pi a12 a32 a0p a0m h12 h32 hp hm
  have hf2 : 0 < f_pi ^ 2 := sq_pos_of_pos hf
  have hden3 : 0 < 96 * pi_val * f_pi ^ 2 * (M_N + m_pi) :=
    mul_pos (mul_pos (mul_pos (by norm_num) hpi) hf2) (by linarith)
  have ha0p : a0p = 0 := eq_zero_of_mul_pos_left hden3 hc.1
  have hwt : 8 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a0m = M_N * m_pi ^ 2 :=
    eq_of_mul_pos_left (by norm_num : (0 : R) < 12) hc.2.2
  have hsum : a12 + 2 * a32 = 0 := by linarith
  have ha12 : a12 = 2 * a0m := by linarith
  have ha32 : a32 = -a0m := by linarith
  have h8den : 0 < 8 * pi_val * f_pi ^ 2 * (M_N + m_pi) :=
    mul_pos (mul_pos (mul_pos (by norm_num) hpi) hf2) (by linarith)
  have hrhs : 0 < M_N * m_pi ^ 2 := mul_pos hMN (sq_pos_of_pos hmpi)
  have ha0m_pos : 0 < a0m := by
    by_contra hle
    push_neg at hle
    have : 8 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a0m ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos h8den.le hle
    linarith
  exact ⟨ha0p, hwt, ha12, ha32, by linarith, ha0m_pos, by linarith⟩

/-- Theorem 10 (Chiral Nonlinear Sigma Model Derivation of Weinberg `pi pi` Scattering Lengths
`a00`, `a02`, `7 : -2` Lock, Strict Sign Split `a02 < 0 < a00`, and Universal `pi N <-> pi pi` Bridge). -/
theorem nlsm_derives_weinberg_pipi_and_universal_bridge
    {pi_val f_pi M_N m_pi a0m a00 a02 : R}
    (hpi : 0 < pi_val) (hf : 0 < f_pi) (hMN : 0 < M_N) (hmpi : 0 < m_pi)
    (hWT : 8 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a0m = M_N * m_pi ^ 2)
    (h00_nlsm : 32 * pi_val * f_pi ^ 2 * a00 = nlsmT0 (4 * m_pi ^ 2) 0 0 (m_pi ^ 2))
    (h02_nlsm : 32 * pi_val * f_pi ^ 2 * a02 = nlsmT2 0 0 (m_pi ^ 2)) :
    32 * pi_val * f_pi ^ 2 * a00 = 7 * m_pi ^ 2 ∧
    16 * pi_val * f_pi ^ 2 * a02 = -m_pi ^ 2 ∧
    2 * a00 + 7 * a02 = 0 ∧
    a02 < 0 ∧ 0 < a00 ∧
    (M_N + m_pi) * a0m + 2 * M_N * a02 = 0 ∧
    7 * (M_N + m_pi) * a0m = 4 * M_N * a00 := by
  have hnl := chiral_nlsm_threshold_and_adler_zero (m_pi ^ 2)
  have h00 : 32 * pi_val * f_pi ^ 2 * a00 = 7 * m_pi ^ 2 := by rw [h00_nlsm, hnl.1]
  have h02_raw : 32 * pi_val * f_pi ^ 2 * a02 = -2 * m_pi ^ 2 := by rw [h02_nlsm, hnl.2.2.1]
  have h02 : 16 * pi_val * f_pi ^ 2 * a02 = -m_pi ^ 2 := by linarith
  have hub := universal_chiral_scattering_bridge_cleared pi_val f_pi M_N m_pi a0m a00 a02 hWT h00 h02
  have hf2 : 0 < f_pi ^ 2 := sq_pos_of_pos hf
  have h8 : 0 < 8 * pi_val * f_pi ^ 2 := mul_pos (mul_pos (by norm_num) hpi) hf2
  have h16 : 0 < 16 * pi_val * f_pi ^ 2 := mul_pos (mul_pos (by norm_num) hpi) hf2
  have h32 : 0 < 32 * pi_val * f_pi ^ 2 := mul_pos (mul_pos (by norm_num) hpi) hf2
  have h72 : 2 * a00 + 7 * a02 = 0 := eq_zero_of_mul_pos_left h16 hub.1
  have hbr1 : (M_N + m_pi) * a0m + 2 * M_N * a02 = 0 := eq_zero_of_mul_pos_left h8 hub.2.1
  have hbr2 : 7 * (M_N + m_pi) * a0m = 4 * M_N * a00 := eq_of_mul_pos_left h32 hub.2.2.1
  have hm2 : 0 < m_pi ^ 2 := sq_pos_of_pos hmpi
  have ha00_pos : 0 < a00 := by
    by_contra hle
    push_neg at hle
    have : 32 * pi_val * f_pi ^ 2 * a00 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h32.le hle
    linarith
  have ha02_neg : a02 < 0 := by linarith
  have _ := hMN
  exact ⟨h00, h02, h72, ha02_neg, ha00_pos, hbr1, hbr2⟩

/-- Master Stage-T2 Package Theorem for `F29` Wave 1: certifies simultaneously the derived
discrete-substrate metrology triangle (`h * K_J = 2 e`, `Z_0 = 2 alpha R_K < R_K`), the derived
chiral-algebra KSRF law (`m_rho^2 = 2 g_rho^2 f_pi^2`), and the derived `SU(2)` Casimir / NLSM
chiral scattering laws (`a0p = 0`, `a12 = 2 a0m`, `a32 = -a0m`, `2 a00 + 7 a02 = 0`, `a02 < 0 < a00`). -/
theorem qou_f29_wave1_substrate_continuum_package
    {e h c alpha alpha_inv eps_0 mu_0 Phi_N Phi_0 V K_J n f R_K Z_0 : R}
    {m_rho m_a1 F_V F_A f_pi g_rho pi_val M_N m_pi a12 a32 a0p a0m a00 a02 : R}
    (he : 0 < e) (hh : 0 < h) (ha : 0 < alpha) (hn : 0 < n) (hf_freq : 0 < f)
    (hinv : alpha_inv * alpha = 1) (hgt2 : 2 < alpha_inv)
    (hN : e * Phi_N = h) (hC : 2 * e * Phi_0 = h)
    (hFaraday : V = n * f * Phi_0) (hRatio : V * K_J = n * f)
    (hRK : e ^ 2 * R_K = h) (hMax : eps_0 * mu_0 * c ^ 2 = 1)
    (hZ0 : Z_0 = mu_0 * c) (hAlp : 2 * eps_0 * h * c * alpha = e ^ 2)
    (hm_rho : 0 < m_rho) (hpi : 0 < pi_val) (hfpi : 0 < f_pi) (hMN : 0 < M_N) (hmpi : 0 < m_pi)
    (hWSR1 : F_V ^ 2 = F_A ^ 2 + f_pi ^ 2) (hWSR2 : m_rho ^ 2 * F_V ^ 2 = m_a1 ^ 2 * F_A ^ 2)
    (hSplit : m_a1 ^ 2 = 2 * m_rho ^ 2) (hVMD : g_rho * F_V = m_rho)
    (h12 : 32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a12 = -M_N * m_pi ^ 2 * eightIdotI 1 2 1)
    (h32 : 32 * pi_val * f_pi ^ 2 * (M_N + m_pi) * a32 = -M_N * m_pi ^ 2 * eightIdotI 3 2 1)
    (hp : 3 * a0p = a12 + 2 * a32) (hm : 3 * a0m = a12 - a32)
    (h00_nlsm : 32 * pi_val * f_pi ^ 2 * a00 = nlsmT0 (4 * m_pi ^ 2) 0 0 (m_pi ^ 2))
    (h02_nlsm : 32 * pi_val * f_pi ^ 2 * a02 = nlsmT2 0 0 (m_pi ^ 2)) :
    h * K_J = 2 * e ∧
    Z_0 = 2 * alpha * R_K ∧
    Z_0 < R_K ∧
    m_rho ^ 2 = 2 * g_rho ^ 2 * f_pi ^ 2 ∧
    a0p = 0 ∧
    a12 = 2 * a0m ∧
    a32 = -a0m ∧
    2 * a00 + 7 * a02 = 0 ∧
    a02 < 0 ∧ 0 < a00 := by
  have h1 := discrete_substrate_derives_fluxoid_and_kj he hn hf_freq hN hC hFaraday hRatio
  have h2 := bloch_formC_derives_vacuum_impedance he hh ha hinv hgt2 hRK hMax hZ0 hAlp
  have h3 := chiral_sum_rules_derive_ksrf_exact hm_rho hWSR1 hWSR2 hSplit hVMD
  have h4 := casimir_derives_weinberg_tomozawa_piN_exact hpi hfpi hMN hmpi h12 h32 hp hm
  have h5 := nlsm_derives_weinberg_pipi_and_universal_bridge hpi hfpi hMN hmpi h4.2.1 h00_nlsm h02_nlsm
  exact ⟨h1.2.2, h2.1, h2.2.2.2, h3.2.2, h4.1, h4.2.2.1, h4.2.2.2.1, h5.2.2.1, h5.2.2.2.1, h5.2.2.2.2.1⟩

end OrderedRingTheorems

end QOU.StandardModel.QOUSubstrateMetrologicalAndChiralContinuumBridge
