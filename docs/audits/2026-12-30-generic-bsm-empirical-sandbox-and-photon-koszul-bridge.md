# Photon-Twisted Koszul Complex, Photon-Against-Itself Dichotomy, Simplification Pullbacks, & Empirical BSM Exclusion / Open-Window Sandbox

**Date:** 2026-12-30  
**Companion Formalization:** `folio/quantum-observable-universe/lean/QOU/Core/GenericBSMDeformationAndPhotonKoszulBridge.lean` (pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `[Ring A] [Algebra R A]`, locally compiled on Lean `v4.35.0`, `0` errors, `0` warnings, `0` placeholders).  
**Companion Certified Witness:** `computations/standard_model/generic_bsm_empirical_sandbox_probe.py` & `computations/standard_model/generic-bsm-empirical-sandbox.witness.json` (`115/85`-dps dual-engine `python-flint` + `mpmath` + exact `SymPy`, `0` fitted parameters, `selected = "none"`, `fake_retirements = 0`, `0` float64).  
**Builds Directly On:** `PR #21798` (`GenericStrandPullbackFoundations.lean`), `PR #21746` (photon cubic), `PR #18791` (twisted Laplacian), `PR #21793` (`Z`-width GUT minimum), `PR #21794` (homological parity screening), `PR #21796` (`U_q(sl_2)` axial quenching), and `PR #21783` (coupled `(V, W)` Koszul augmentation kernel).

---

## 1. Photon-Twisted Koszul Complex on Arbitrary Fundamental Strands `(V, W, W^*, W ⊗ W^*)`

Twisting the 2-letter vacuum-ring Koszul complex (`s ↦ s ∘ V_γ`, `s' ↦ s ∘ V_γ⁻¹`) by `PR #21746`'s photon vertex operator `V_γ = σ_0 σ_1⁻¹` (`(V_γ - 1)(1 + V_γ + V_γ⁻¹ + h²) = 0`) supplies the exact electromagnetic coupling size automatically (closing `PR #18791`'s "no coupling size" gap) across every fundamental strand representation:

1. **Non-Perturbative Hecke Cubic Form (`photon_twisted_koszul_neutral_untwisted`, `photon_twisted_koszul_charged_doublet_exact`, `photon_twisted_koszul_cubic_annihilated`):**
   - For any unit `V_γ V_γ⁻¹ = 1`, `K_γ(p) := (1 - p V_γ)(1 - p V_γ⁻¹) = (1 + p²) • 1 - p • (V_γ + V_γ⁻¹)`.
   - **Neutral eigenspace (`V_γ = 1`, `Q = 0`: `ν`, `π^0`, neutral `W_dark`):** `K_γ(p) = (1 - p)² • 1 = ħ_q² • 1` (untwisted Koszul double pole recovered identically; zero EM shift!).
   - **Charged doublet eigenspace (`1 + V_γ + V_γ⁻¹ + h² • 1 = 0`, `Q ≠ 0`):**
     $$K_\gamma(p) \;=\; \bigl((1 - p)^2 + (3 + h^2)\,p\bigr) \cdot 1 \;=\; \bigl((1 - p)^2 + [3]_q\,p\bigr) \cdot 1,$$
     giving the strictly positive coupling-size gap `K_γ^ch(p) - K_γ^neut(p) = (3 + h²) p • 1 = [3]_q p • 1` (`= 2.74213` at `q_0`, splitting cleanly into classical `S_3` Casimir `3 p` + quantum coupling `h² p`).
   - Without projecting onto the doublet, `(V_γ - 1) · (K_γ(p) - ((1 - p)² + (3 + h²) p) • 1) = 0` holds identically in **all** of `H_n(q)`.

2. **Charge-`Q` Covariant Form on `V, W, W^*, W ⊗ W^*` (`charge_covariant_photon_koszul_laws`, `strand_em_splitting_and_vp_trace_sum_rule`):**
   - When `V_γ(Q) + V_γ(Q)⁻¹ = 2 - Q² h²`, **`K_γ(Q; p) = (1 - p)² + Q² h² p`**:
     - **Exact `W ↔ W^*` (`CPT`) Mass Equality:** `K_γ(-Q; p) = K_γ(Q; p)` identically.
     - **Universal Up–Down Quark EM Splitting (`SU(r_W)_C × SU(2)_L`):** for anomaly-free doublet charges `Q_u = (r_W + 1)/(2 r_W)` and `Q_d = -(r_W - 1)/(2 r_W)`, **`Q_u² - Q_d² = 1 / r_W`** (`1/3` at SM `r_W = 3`, `1/4` at Pati–Salam `r_W = 4`), giving `ΔK_γ(u - d) = (1 / r_W) h² p > 0`.
     - **Universal `r_W`-Independent Meson Splitting (`W ⊗ W^*`):** `Q_u - Q_d = 1` identically for EVERY `r_W`, so `π^±` (`W_u ⊗ W_d^*`) splits above `π^0` (`W_u ⊗ W_u^*`) by `+h² p > 0` (`+0.039376` at `q_0`).
     - **Discrete Photon Vacuum-Polarization Trace Sum Rule (`qou-d0g7`):** summing `ΔK_γ(f; p) = Q_f² h² p` over `N_gen` complete generations of `V ⊕ W ⊕ W^*` gives:
       $$2 r_W \cdot \operatorname{Tr}_{V \oplus W \oplus W^*}(\Delta K_\gamma) \;=\; N_{\mathrm{gen}} (r_W + 1)^2 h^2 p \qquad (\text{SM } r_W = 3, N_{\mathrm{gen}} = 3:\; 8 h^2 p).$$

---

## 2. Photon-Against-Itself & Abelian vs. Non-Abelian Gauge-Twisted Koszul Dichotomy

Formalized in `section PhotonAgainstItselfAndNonAbelianDichotomy`:

| Gauge Interaction | Algebraic Mechanism | Exact Stage-T2 Theorem | Physical Consequence |
|---|---|---|---|
| **Photon on itself (tree / adjoint)** | `V_γ V_γ⁻¹ = V_γ⁻¹ V_γ = 1 ⇒ Ad_{V_γ}(V_γ) = V_γ` | `photon_against_itself_abelian_neutrality`: `L_Ad(V_γ) = 0`, `K_Ad(p)(V_γ) = (1 - p)² • V_γ` | **Abelian neutrality & exact tree-level masslessness (`m_γ = 0`)**; zero tree-level `3γ` / `4γ` self-coupling. |
| **Photon on itself via virtual charged matter (`V, W, W^*`)** | Multiplicative self-composition on `1 + V_γ + V_γ⁻¹ = -h² • 1` | `photon_virtual_matter_self_composition`: `V_γ² = -(1+h²) V_γ - 1`, `V_γ³ - 1 = O(h²)`, `V_γ² + V_γ⁻² = (-1 + 2 h² + h⁴) • 1`, `(1 + V_γ + V_γ⁻¹)² = +h⁴ • 1` | **2-photon (`-h²`, Form-B VP) and 4-photon (`+h⁴ > 0`, Euler–Heisenberg light-by-light scattering)** emerge *solely* via charged matter (`V_γ ≠ 1`), never in pure vacuum! |
| **Non-Abelian gauge strand (`a` on `b` in `W ⊗ W^*` / `V ⊗ V^*`)** | Adjacent Hecke generators do not commute | `nonabelian_adjoint_twist_eq_commutator` (`Ad_a(b) - b = (a b - b a) a⁻¹`) + `nonabelian_hecke_commutator_nonzero_entry` (`c_11 = 1, c_12 = [2]_q`) | **Exact tree-level 3-boson & 4-boson Yang–Mills self-couplings** (`g_s`, `g_2`) whenever `[a, b] ≠ 0`. |

---

## 3. One-Package Proof-Simplification Pullbacks (`#21793`, `#21794`, `#21796`)

1. **Unified `U_q(sl_2)` + `d`-Dim Axial Exact Sequence (`generic_axial_exact_sequence_law`):**
   One 3-line theorem `(a + b)(Q_V - Q_S) = 2 a (Q_V - Q_A)` with `a Q_A + (a + b) P_L = a Q_V` instantiates:
   - **`PR #21796`** (`U_q(sl_2)`): `(a, b) = ([3]_q, 1)` (`[3]_q + 1 = [2]_q²`) ⇒ `[3]_q Q_A + [2]_q² P_L = [3]_q Q_V` (`uqsl2_axial_quenching_pullback_cor`).
   - **`PR #21770` / `#21777`** (`d`-dim cavity): `(a, b) = (d, d - 2)` ⇒ `(d - 1)(Q_V - Q_S) = d (Q_V - Q_A)` (`classical_d_dim_axial_pullback_cor`), with universal strict hierarchy `Q_S < Q_A < Q_V` (`generic_axial_strict_hierarchy`).
2. **Unified `(r_W, N_gen, k_top)` `Z`-Width GUT Minimum (`generic_z_width_complete_square_identity`):**
   Pulls back `PR #21793` to arbitrary heavy up-type decoupling `k_top` (`8 r_W W_act = (2 N_gen - k_top)(2(r_W + 1)s - r_W)² + r_W(2 N_gen(r_W + 2) - k_top r_W)`), proving its unique strict global minimum `s_* = r_W / (2(r_W + 1))` **identically equals** `PR #21798`'s fundamental-strand symmetric Weinberg angle `sin²θ_W^sym(2, r_W)` for EVERY `(r_W, N_gen, k_top)`!
3. **Generic Homological Parity Screening Dichotomy (`generic_homological_parity_screening_dichotomy`):**
   Pulls back `PR #21794` to arbitrary `0 < E < 1`: even shift gives strict screening `m_even < m_bare`, odd shift gives strict anti-screening `m_bare < m_odd`, with exact cleared separation `(1 - E²)(m_odd - m_even) = 2 E m_bare`.

---

## 4. Zero-Fit 85-dps Empirical BSM Exclusion & Open-Window Map (`selected = "none"`, `fitted_parameters = 0`)

| Model / Deformation | Layer-1 Algebraic Prediction | 85-dps Quantitative Observable | Empirical Verdict |
|---|---|---|---|
| **SM Baseline** `(d=4, r_V=2, r_W=3, N_gen=3, d_cov=2)` | `sin²θ_W^sym = s_* = 3/8`; `N_cov = N_ext = 12`; `r_op(A_4^*) = 5/δ_f` | `W_act(s_Z) = 3.5913`, `r_op = 0.9680 < 1` | **REFERENCE PASS** |
| **4th Active Generation** `(N_gen = 4)` | `ΔN_ν = +1`; `ΔW_act > 0` (`extra_generation_strictly_increases_z_width`); heavy `(t', b')` `σ_ggF = 9×` | Light `ν_4`: **`+123.9σ` LEP** (`N_ν = 2.9840(82)`); light 4th gen: **`+370σ` to `+460σ` LEP `Γ_Z`**; heavy `(t', b')`: **`+133σ` LHC Higgs `ggF`** | **STRICTLY EXCLUDED** |
| **Pati–Salam** `(r_V = 2, r_W = 4)` | `sin²θ_W^sym = s_* = 2/5`; even `r_W = 4` obstructed (`r_W ≠ 2 d_cov - 1`) | `N_cov = 16 ≠ 20 = N_ext` at `d_cov = 2` (fails for EVERY integer `d_cov`!) | **ALGEBRAICALLY OBSTRUCTED** (coupled-Koszul rank match) |
| **3-3-1 Model** `(r_V = 3, r_W = 3)` | `sin²θ_W^sym = 1/4`; `U(1)_X` Landau pole at `1 - 4 s = 0`; `N_cov = N_ext = 18` | `1 - 4 s_Z = 0.07484 > 0` at `M_Z` (Landau pole near ~4–5 TeV) | **OPEN BELOW TeV** (tightly bounded by LHC `Z'`) |
| **`3 + 1` Sterile Neutrino** (`N = 4`, geometric ladder `r = 4 h_0²`) | Active `r_ν = r²/(1+r²)` preserved; `0νββ` no-cancellation for `w_4 < m_{ββ}^{\min, 3\nu}` | `m_4 ≈ 286.6 meV` (`Δm²_{41} ≈ 0.0821 eV²`); `0νββ` no-cancellation holds for `|U_{e4}|² < 0.00138`; `ΔN_ν = 0` at LEP | **EMPIRICALLY OPEN & TESTABLE** (KATRIN / STEREO / DESI `ΔN_eff` / `0νββ`) |
| **Sterile Dark Color `W_dark`** (`Y_SM = T_{3,SM} = 0`) | `ΔK_γ = ΔΓ_Z = ΔN_ν = 0`; inherits Layer-1 dark baryon offset `c_dark ∈ {0, 12, 30}` | Pure `SU(3)_dark` (`r_V=0, c=0`): **`944.40 MeV`** (`m_p + 12 m_e`); Twin `SU(3)_dark × SU(2)_dark` (`c=12`): **`938.27 MeV`**; Triple-cover `SU(5)_dark` (`c=30`): **`1.56–2.35 GeV`**; Gapped `n_dark = 1` (`Φ_6`): **`0.561 MeV`** | **EMPIRICALLY OPEN & TESTABLE** (sub-5 GeV asymmetric dark matter window!) |
| **Extra-Dim `A_5^*`** (`d = 5, m = 6`) vs **`A_3^*`** (`d = 3, m = 4`) | `‖T(A)‖_op ≤ m = d + 1` vs `δ_f(q_0) ≈ 5.165` | `d = 5`: `r_op = 1.1617 > 1` (fails uniform bound); `d = 3`: `r_op = 0.7744 < 1` (bipartite, no odd `L = 5` loops) | **`d = 5` EXCLUDED** (uniform bound); `d = 4` maximal |

---

## Literature

- **Electroweak Precision Observables & LEP `Z`-Pole Bounds:** ALEPH, DELPHI, L3, OPAL, SLD Collaborations, *Precision electroweak measurements on the $Z$ resonance*, Phys. Rep. **427**, 257 (2006); Particle Data Group (R. L. Workman et al. / S. Navas et al.), *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).
- **4th Generation Exclusion (LEP & LHC Higgs Gluon Fusion):** A. Djouadi and A. Lenz, *Sealing the fate of a fourth generation of fermions*, Phys. Lett. B **715**, 310 (2012); O. Eberhardt et al., *Impact of a Higgs boson at a mass of 126 GeV on the Standard Model with three and four fermion generations*, Phys. Rev. Lett. **109**, 241802 (2012).
- **Euler–Heisenberg Light-by-Light Scattering & Abelian vs. Non-Abelian Gauge Self-Couplings:** W. Heisenberg and H. Euler, *Folgerungen aus der Diracschen Theorie des Positrons*, Z. Phys. **98**, 714 (1936); C. N. Yang and R. L. Mills, *Conservation of isotopic spin and isotopic gauge invariance*, Phys. Rev. **96**, 191 (1954).
- **3-3-1 Model Landau Pole:** F. Pisano and V. Pleitez, Phys. Rev. D **46**, 410 (1992); P. H. Frampton, Phys. Rev. Lett. **69**, 2889 (1992); A. G. Dias, R. Martinez, and V. Pleitez, *Concerning the Landau pole in 3-3-1 models*, Eur. Phys. J. C **39**, 101 (2005).
- **Asymmetric / Mirror / Twin Dark Baryons & Sterile Neutrinos:** K. Petraki and R. R. Volkas, *Review of asymmetric dark matter*, Int. J. Mod. Phys. A **28**, 1330028 (2013); C. Giunti and T. Lasserre, *eV-scale sterile neutrinos*, Annu. Rev. Nucl. Part. Sci. **69**, 163 (2019); DESI Collaboration, *DESI 2024 VI: Cosmological constraints from the measurements of baryon acoustic oscillations*, arXiv:2404.03002 (2024).
