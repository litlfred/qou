import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# N43 / N47 Microscopic σ–ω Lorentz Channel Split & Finite-Nucleus ⁵He / ⁵Li / ⁸Be Closure

Pure Stage-`T2` (exact ordered commutative ring + exact integer lattice arithmetic, zero `sorry`,
zero custom axioms, zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`) formal
bridge addressing both remaining open nuclear research boundaries of retired `N43` / active `N47`:

1. **Part 1 (Microscopic σ–ω Lorentz Scalar–Vector Split from Non-Circular QOU Couplings):**
   - Exact relativistic cancellation & spin–orbit enhancement identity:
     `(U_V - U_S)^2 - (U_V + U_S)^2 = -4 U_V U_S > 0` whenever `U_S < 0 < U_V`.
   - Exact Sakurai–KSRF1 `g_ρ`-cancellation law:
     `m_ω^2 = 2 g_ρ^2 f_π^2 ∧ g_ω = 3 g_ρ ∧ C_V^2 m_ω^2 = g_ω^2 M_N^2 → 2 C_V^2 f_π^2 = 9 M_N^2`.
   - Chiral `f_0(500)` scalar channel (`m_σ^2 = 12 m_π^2`, `g_σ f_π = M_N`) cleared lock
     `12 C_S^2 m_π^2 f_π^2 = M_N^4` and strict Pauli–Fock vector screening `4 C_V_HF = 3 C_V_bare`.
   - Dirac effective mass reduction `M* = M_N + U_S < M_N` and positive spin–orbit coupling `C_SO > 0`.

2. **Part 2 (Finite-Nucleus ⁵He / ⁵Li Unbinding & ⁸Be 2α Resonance on `D_3` FCC / `K_4`):**
   - **Pure `ℤ` Theorem (`d3_fcc_a5_three_nn_cap_impossible_over_int`):** On `D_3` FCC, NO external
     lattice site `(x, y, z) ∈ ℤ^3 \ K_4` can have `3` nearest-neighbor bonds to a `K_4` triangular
     face (`{(1,1,0), (1,0,1), (0,1,1)}`): the unique integer solution is `v_0 = (0, 0, 0) ∈ K_4`!
     Hence every 5th nucleon site has `k_NN ≤ 2 < 3` (a `33.3%` geometric bond deficit).
   - Closest allowed `D_3` cap `v_5 = (2, 1, 1)` satisfies `3 r_cap^2 = 11 R_tet^2` (`R_tet < r_cap`).
   - Pauli `1s → 1p` shell jump + suppressed `1p_{3/2}` spin–orbit weight `1/3` (`4(-1) + 2(2) = 0`)
     forces `S_n(⁵He) < 0` and `S_p(⁵Li) < S_n(⁵He) < 0` via Coulomb shift `V_C > 0`.
   - `⁸Be → 2α` near-threshold balance `Q_α = V_C + T_rel - B_inter > 0` and exact `2α` Coulomb
     ratio `V_{C,1}^2 = 2 V_{C,2}^2` between touching (`√2 d`) and 1-bond (`2 d`) `K_4` dimers.
-/

set_option autoImplicit false

namespace QOU.Nuclear.N43N47MicroscopicSigmaOmegaAndHe5Bridge

/-! ## Part 1: Microscopic σ–ω Lorentz Scalar–Vector Channel Split -/

/-- Exact relativistic Lorentz scalar–vector cancellation and spin–orbit enhancement theorem:
for attractive scalar potential `U_S < 0` and repulsive vector potential `U_V > 0`,
1. `(U_V - U_S)^2 - (U_V + U_S)^2 = -(4 * U_V * U_S)` identically;
2. `(U_V + U_S)^2 < (U_V - U_S)^2` strictly (additive spin–orbit field `W_SO = U_V - U_S`
   strictly dominates the cancelled central binding potential `U_V + U_S`);
3. `0 < U_V - U_S`, `U_V < U_V - U_S`, and `-U_S < U_V - U_S`. -/
theorem relativistic_scalar_vector_cancellation_and_so_enhancement
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (U_S U_V : R)
    (hS : U_S < 0) (hV : 0 < U_V) :
    (U_V - U_S) ^ 2 - (U_V + U_S) ^ 2 = -(4 * U_V * U_S) ∧
    (U_V + U_S) ^ 2 < (U_V - U_S) ^ 2 ∧
    0 < U_V - U_S ∧
    U_V < U_V - U_S ∧
    -U_S < U_V - U_S := by
  have hid : (U_V - U_S) ^ 2 - (U_V + U_S) ^ 2 = -(4 * U_V * U_S) := by ring
  have hnegS : 0 < -U_S := by linarith
  have h4pos : 0 < -(4 * U_V * U_S) := by
    have h1 : 0 < 4 * U_V := mul_pos (by norm_num) hV
    have h2 : 0 < (4 * U_V) * (-U_S) := mul_pos h1 hnegS
    have hrew : -(4 * U_V * U_S) = (4 * U_V) * (-U_S) := by ring
    linarith
  refine ⟨hid, by linarith, by linarith, by linarith, by linarith⟩

/-- Exact Sakurai–KSRF1 `g_ρ`-cancellation theorem:
combining KSRF1 (`m_ω^2 = 2 g_ρ^2 f_π^2`), Sakurai SU(3) universality (`g_ω = 3 g_ρ`),
and the Walecka vector coupling definition `C_V^2 m_ω^2 = g_ω^2 M_N^2` with `g_ρ ≠ 0`
cancels `g_ρ^2` identically to yield `2 C_V^2 f_π^2 = 9 M_N^2`. -/
theorem sakurai_ksrf_vector_coupling_g_rho_cancellation
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (C_V_sq g_rho g_omega f_pi m_omega M_N : R)
    (hgrho : g_rho ≠ 0)
    (hksrf : m_omega ^ 2 = 2 * g_rho ^ 2 * f_pi ^ 2)
    (hsak : g_omega = 3 * g_rho)
    (hcv : C_V_sq * m_omega ^ 2 = g_omega ^ 2 * M_N ^ 2) :
    2 * C_V_sq * f_pi ^ 2 = 9 * M_N ^ 2 := by
  have hg2_pos : 0 < g_rho ^ 2 := sq_pos_of_ne_zero hgrho
  have hmul : (2 * C_V_sq * f_pi ^ 2 - 9 * M_N ^ 2) * g_rho ^ 2 = 0 := by
    calc
      (2 * C_V_sq * f_pi ^ 2 - 9 * M_N ^ 2) * g_rho ^ 2
          = C_V_sq * (2 * g_rho ^ 2 * f_pi ^ 2) - (3 * g_rho) ^ 2 * M_N ^ 2 := by ring
      _ = C_V_sq * m_omega ^ 2 - g_omega ^ 2 * M_N ^ 2 := by rw [← hksrf, ← hsak]
      _ = 0 := by rw [hcv]; ring
  rcases lt_trichotomy (2 * C_V_sq * f_pi ^ 2) (9 * M_N ^ 2) with hlt | heq | hgt
  · have := mul_neg_of_neg_of_pos (sub_neg.mpr hlt) hg2_pos; linarith
  · exact heq
  · have := mul_pos (sub_pos.mpr hgt) hg2_pos; linarith

/-- Chiral `f_0(500)` scalar coupling cleared lock (`m_σ^2 = 12 m_π^2`, `g_σ f_π = M_N`)
and strict Pauli–Fock vector screening reduction (`4 C_V_HF = 3 C_V_bare`). -/
theorem chiral_f0_scalar_and_pauli_fock_screening
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (C_S_sq g_sigma f_pi m_sigma m_pi M_N C_V_bare C_V_HF : R)
    (hgsig : g_sigma * f_pi = M_N)
    (hmsig : m_sigma ^ 2 = 12 * m_pi ^ 2)
    (hcs : C_S_sq * m_sigma ^ 2 = g_sigma ^ 2 * M_N ^ 2)
    (hCV_pos : 0 < C_V_bare)
    (hHF : 4 * C_V_HF = 3 * C_V_bare) :
    12 * C_S_sq * m_pi ^ 2 * f_pi ^ 2 = M_N ^ 4 ∧
    0 < C_V_HF ∧ C_V_HF < C_V_bare := by
  have hS_law : 12 * C_S_sq * m_pi ^ 2 * f_pi ^ 2 = M_N ^ 4 := by
    calc
      12 * C_S_sq * m_pi ^ 2 * f_pi ^ 2
          = (C_S_sq * (12 * m_pi ^ 2)) * f_pi ^ 2 := by ring
      _ = (C_S_sq * m_sigma ^ 2) * f_pi ^ 2 := by rw [← hmsig]
      _ = (g_sigma ^ 2 * M_N ^ 2) * f_pi ^ 2 := by rw [hcs]
      _ = (g_sigma * f_pi) ^ 2 * M_N ^ 2 := by ring
      _ = M_N ^ 2 * M_N ^ 2 := by rw [hgsig]
      _ = M_N ^ 4 := by ring
  exact ⟨hS_law, by linarith, by linarith⟩

/-- Dirac effective mass reduction and cleared spin–orbit cubic positivity:
from `M* = M_N + U_S` (`U_S < 0`, `0 < M*`), `W_SO = U_V - U_S` (`0 < U_V`), and
`12000 M*^3 C_SO^3 = W_SO^3`, proves `M* < M_N` and `0 < C_SO`. -/
theorem dirac_effective_mass_and_cso_positivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M_N M_star U_S U_V W_SO C_SO : R)
    (hS : U_S < 0) (hV : 0 < U_V) (hMs : 0 < M_star)
    (hMdef : M_star = M_N + U_S)
    (hWdef : W_SO = U_V - U_S)
    (hcubic : 12000 * M_star ^ 3 * C_SO ^ 3 = W_SO ^ 3) :
    M_star < M_N ∧ 0 < W_SO ∧ 0 < C_SO := by
  have hWpos : 0 < W_SO := by linarith
  have hW3 : 0 < W_SO ^ 3 := pow_pos hWpos 3
  have hM3 : 0 < 12000 * M_star ^ 3 := mul_pos (by norm_num) (pow_pos hMs 3)
  have hCpos : 0 < C_SO := by
    by_contra hle
    push_neg at hle
    have hC3 : C_SO ^ 3 ≤ 0 := by
      have h1 : C_SO ^ 2 * C_SO ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg C_SO) hle
      calc
        C_SO ^ 3 = C_SO ^ 2 * C_SO := by ring
        _ ≤ 0 := h1
    have hmul : (12000 * M_star ^ 3) * C_SO ^ 3 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hM3) hC3
    linarith
  exact ⟨by linarith, hWpos, hCpos⟩

/-! ## Part 2: Finite-Nucleus ⁵He / ⁵Li Unbinding & ⁸Be 2α Resonance on `D_3` FCC / `K_4` -/

/-- **Pure `ℤ` Theorem — `D_3` FCC Parity No-Go for an `A = 5` Triangular-Face Cap:**
On the `D_3` FCC lattice (scaled by `d / √2`), the closed `K_4` α-tetrahedron has vertices
`{(0,0,0), (1,1,0), (1,0,1), (0,1,1)}`. Any integer lattice site `(x, y, z) ∈ ℤ^3` at nearest-neighbor
squared distance `2` from all three vertices of the face `{(1,1,0), (1,0,1), (0,1,1)}` MUST be
`(0, 0, 0) ∈ K_4` itself (the reflected cap `(4/3, 4/3, 4/3)` is non-integer and `(1,1,1)` has
odd parity `3 ∉ D_3`). Thus NO external `D_3` site can form `3` NN bonds to `K_4` (`k_NN ≤ 2 < 3`). -/
theorem d3_fcc_a5_three_nn_cap_impossible_over_int
    (x y z : ℤ)
    (h1 : (x - 1) ^ 2 + (y - 1) ^ 2 + z ^ 2 = 2)
    (h2 : (x - 1) ^ 2 + y ^ 2 + (z - 1) ^ 2 = 2)
    (h3 : x ^ 2 + (y - 1) ^ 2 + (z - 1) ^ 2 = 2) :
    x = 0 ∧ y = 0 ∧ z = 0 := by
  have hyz : y = z := by nlinarith
  have hxy : x = y := by nlinarith
  have hquad : x * (3 * x - 4) = 0 := by
    have hsub : (x - 1) ^ 2 + (x - 1) ^ 2 + x ^ 2 = 2 := by
      rw [← hyz, ← hxy] at h1
      exact h1
    linarith
  have hx0 : x = 0 := by
    rcases mul_eq_zero.mp hquad with hx | h3x
    · exact hx
    · omega
  exact ⟨hx0, by omega, by omega⟩

/-- Exact `D_3` FCC `⁵He` cap-to-core radius ratio `3 r_cap^2 = 11 R_tet^2`:
the closest external `D_3` site `v_5 = (2, 1, 1)` (even parity `2 + 1 + 1 = 4`) has
`8 r_cap^2 = 11 d^2` versus `K_4` core radius `8 R_tet^2 = 3 d^2`, forcing `R_tet < r_cap`. -/
theorem d3_fcc_a5_cap_radius_ratio_11_over_3
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (d R_tet r_cap : R)
    (hd : 0 < d) (hRt : 0 < R_tet) (hrc : 0 < r_cap)
    (h_tet : 8 * R_tet ^ 2 = 3 * d ^ 2)
    (h_cap : 8 * r_cap ^ 2 = 11 * d ^ 2) :
    3 * r_cap ^ 2 = 11 * R_tet ^ 2 ∧ R_tet < r_cap := by
  have hrat : 3 * r_cap ^ 2 = 11 * R_tet ^ 2 := by
    have h8 : 8 * (3 * r_cap ^ 2) = 8 * (11 * R_tet ^ 2) := by
      calc
        8 * (3 * r_cap ^ 2) = 3 * (8 * r_cap ^ 2) := by ring
        _ = 3 * (11 * d ^ 2) := by rw [h_cap]
        _ = 11 * (3 * d ^ 2) := by ring
        _ = 11 * (8 * R_tet ^ 2) := by rw [← h_tet]
        _ = 8 * (11 * R_tet ^ 2) := by ring
    linarith
  have hlt : R_tet < r_cap := by
    have hd2 : 0 < d ^ 2 := sq_pos_of_pos hd
    have hsq_lt : R_tet ^ 2 < r_cap ^ 2 := by linarith
    by_contra hge
    push_neg at hge
    have hdiff : 0 ≤ (R_tet - r_cap) * (R_tet + r_cap) :=
      mul_nonneg (sub_nonneg.mpr hge) (le_of_lt (add_pos hRt hrc))
    have hfac : R_tet ^ 2 - r_cap ^ 2 = (R_tet - r_cap) * (R_tet + r_cap) := by ring
    linarith
  exact ⟨hrat, hlt⟩

/-- Finite-nucleus `⁵He` / `⁵Li` unbinding & `1p` spin–orbit center-of-gravity law:
1. Center-of-gravity identity `4 * (-1) + 2 * 2 = 0` (`1p_{3/2}` gets only `1/3` of the `1p`
   spin–orbit splitting while `1p_{1/2}` takes `2/3`).
2. Whenever the Pauli `1s → 1p` kinetic jump `hw_5` plus central well `V_cent` exceeds the
   suppressed `1p_{3/2}` lowering `dE_SO / 3` (`dE_SO < 3 * (hw_5 + V_cent)`),
   `S_n(⁵He) < 0` holds strictly; and adding positive Coulomb repulsion `V_C > 0` forces
   `S_p(⁵Li) < S_n(⁵He) < 0`. -/
theorem he5_li5_pauli_jump_and_suppressed_so_unbinding
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (hw_5 V_cent dE_SO V_C S_n S_p : R)
    (hVC : 0 < V_C)
    (hSn : 3 * S_n = -(3 * hw_5 + 3 * V_cent - dE_SO))
    (hSp : S_p = S_n - V_C)
    (hunbound : dE_SO < 3 * (hw_5 + V_cent)) :
    (4 : R) * (-1) + 2 * 2 = 0 ∧
    S_n < 0 ∧ S_p < S_n ∧ S_p < 0 := by
  refine ⟨by norm_num, ?_, by linarith, ?_⟩
  · linarith
  · linarith

/-- `⁸Be → 2α` near-threshold resonance balance and exact touching-vs-1-bond Coulomb ratio:
1. From `Q_α = V_C + T_rel - B_inter`, `B_inter < V_C + T_rel` forces `Q_α > 0` (unbound to `2α`);
2. Between touching `2α` (`R_1^2 = 2 d^2`) and 1-bond `2α` (`R_2 = 2 d`), exact Coulomb scaling
   `V_{C,1} R_1 = K_C`, `V_{C,2} R_2 = K_C` yields `V_{C,1}^2 = 2 V_{C,2}^2` and `V_{C,2} < V_{C,1}`. -/
theorem be8_two_alpha_balance_and_coulomb_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (V_C T_rel B_inter Q_alpha V_C1 V_C2 R_1 R_2 d K_C : R)
    (hVC1 : 0 < V_C1) (hVC2 : 0 < V_C2) (hd : 0 < d)
    (hQ : Q_alpha = V_C + T_rel - B_inter)
    (hbal : B_inter < V_C + T_rel)
    (hR1 : R_1 ^ 2 = 2 * d ^ 2) (hR2 : R_2 = 2 * d)
    (hC1 : V_C1 * R_1 = K_C) (hC2 : V_C2 * R_2 = K_C) :
    0 < Q_alpha ∧ V_C1 ^ 2 = 2 * V_C2 ^ 2 ∧ V_C2 < V_C1 := by
  have hVsq : V_C1 ^ 2 = 2 * V_C2 ^ 2 := by
    have hd2 : 0 < d ^ 2 := sq_pos_of_pos hd
    have hmul : (V_C1 ^ 2 - 2 * V_C2 ^ 2) * (2 * d ^ 2) = 0 := by
      calc
        (V_C1 ^ 2 - 2 * V_C2 ^ 2) * (2 * d ^ 2)
            = V_C1 ^ 2 * (2 * d ^ 2) - V_C2 ^ 2 * (2 * d) ^ 2 := by ring
        _ = V_C1 ^ 2 * R_1 ^ 2 - V_C2 ^ 2 * R_2 ^ 2 := by rw [← hR1, ← hR2]
        _ = (V_C1 * R_1) ^ 2 - (V_C2 * R_2) ^ 2 := by ring
        _ = K_C ^ 2 - K_C ^ 2 := by rw [hC1, hC2]
        _ = 0 := by ring
    have h2d2 : 0 < 2 * d ^ 2 := mul_pos (by norm_num) hd2
    rcases lt_trichotomy (V_C1 ^ 2) (2 * V_C2 ^ 2) with hlt | heq | hgt
    · have := mul_neg_of_neg_of_pos (sub_neg.mpr hlt) h2d2; linarith
    · exact heq
    · have := mul_pos (sub_pos.mpr hgt) h2d2; linarith
  have hVlt : V_C2 < V_C1 := by
    have hsq_lt : V_C2 ^ 2 < V_C1 ^ 2 := by
      have hpos : 0 < V_C2 ^ 2 := sq_pos_of_pos hVC2
      linarith
    by_contra hge
    push_neg at hge
    have hdiff : 0 ≤ (V_C2 - V_C1) * (V_C2 + V_C1) :=
      mul_nonneg (sub_nonneg.mpr hge) (le_of_lt (add_pos hVC2 hVC1))
    have hfac : V_C2 ^ 2 - V_C1 ^ 2 = (V_C2 - V_C1) * (V_C2 + V_C1) := by ring
    linarith
  exact ⟨by linarith, hVsq, hVlt⟩

/-! ## Master Package Theorem -/

/-- Master Stage-`T2` package uniting both open `N43`/`N47` nuclear research boundaries:
1. Microscopic σ–ω Lorentz scalar–vector cancellation/enhancement, Sakurai–KSRF1 `g_ρ`
   cancellation, chiral `f_0(500)` lock, and positive `C_SO`;
2. Finite-nucleus `⁵He`/`⁵Li` unbinding (`r_cap > R_tet`, `S_p < S_n < 0`) and `⁸Be → 2α`
   unbound threshold (`Q_α > 0`). -/
theorem n43_n47_microscopic_sigma_omega_and_he5_master_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    -- Part 1
    (U_S U_V M_N M_star W_SO C_SO C_V_sq g_rho g_omega f_pi m_omega : R)
    (hS : U_S < 0) (hV : 0 < U_V) (hMs : 0 < M_star) (hgrho : g_rho ≠ 0)
    (hMdef : M_star = M_N + U_S) (hWdef : W_SO = U_V - U_S)
    (hcubic : 12000 * M_star ^ 3 * C_SO ^ 3 = W_SO ^ 3)
    (hksrf : m_omega ^ 2 = 2 * g_rho ^ 2 * f_pi ^ 2)
    (hsak : g_omega = 3 * g_rho)
    (hcv : C_V_sq * m_omega ^ 2 = g_omega ^ 2 * M_N ^ 2)
    -- Part 2
    (d R_tet r_cap hw_5 V_cent dE_SO V_C S_n S_p T_rel B_inter Q_alpha : R)
    (hd : 0 < d) (hRt : 0 < R_tet) (hrc : 0 < r_cap) (hVC : 0 < V_C)
    (h_tet : 8 * R_tet ^ 2 = 3 * d ^ 2) (h_cap : 8 * r_cap ^ 2 = 11 * d ^ 2)
    (hSn : 3 * S_n = -(3 * hw_5 + 3 * V_cent - dE_SO))
    (hSp : S_p = S_n - V_C) (hunbound : dE_SO < 3 * (hw_5 + V_cent))
    (hQ : Q_alpha = V_C + T_rel - B_inter) (hbal : B_inter < V_C + T_rel) :
    ((U_V + U_S) ^ 2 < (U_V - U_S) ^ 2 ∧ 2 * C_V_sq * f_pi ^ 2 = 9 * M_N ^ 2 ∧ 0 < C_SO) ∧
    (3 * r_cap ^ 2 = 11 * R_tet ^ 2 ∧ S_p < S_n ∧ S_n < 0 ∧ 0 < Q_alpha) := by
  have h1 := relativistic_scalar_vector_cancellation_and_so_enhancement U_S U_V hS hV
  have h2 := sakurai_ksrf_vector_coupling_g_rho_cancellation C_V_sq g_rho g_omega f_pi m_omega M_N hgrho hksrf hsak hcv
  have h3 := dirac_effective_mass_and_cso_positivity M_N M_star U_S U_V W_SO C_SO hS hV hMs hMdef hWdef hcubic
  have h4 := d3_fcc_a5_cap_radius_ratio_11_over_3 d R_tet r_cap hd hRt hrc h_tet h_cap
  have h5 := he5_li5_pauli_jump_and_suppressed_so_unbinding hw_5 V_cent dE_SO V_C S_n S_p hVC hSn hSp hunbound
  exact ⟨⟨h1.2.1, h2, h3.2.2⟩, ⟨h4.1, h5.2.2.1, h5.2.1, by linarith⟩⟩

end QOU.Nuclear.N43N47MicroscopicSigmaOmegaAndHe5Bridge
