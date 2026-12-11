# Preregistration: FCC Surface-to-Volume Symmetry-Skin Partition (Danielewicz Isobaric Slope), Fock–Slater / Nolen–Schiffer Coulomb Exchange & Neutron-Skin Compression, Strutinsky $k^2$ Harmonic Stationary Peel, and $K_4$ Quantum Star–Mesh Surface Quartet Correlation (`w9a2`)

- **Date (UTC):** `2026-12-09`
- **Branch:** `claude/w9a2-surface-symmetry-skin-and-alpha-quartet-20261209`
- **Backing Stage-`T2` Lean Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/SurfaceSymmetrySkinAndAlphaQuartet.lean`
- **Probe Script (authored strictly after this commit):** `computations/nuclear/surface_symmetry_skin_and_alpha_quartet_probe.py`
- **Output Witness:** `computations/nuclear/surface-symmetry-skin-and-alpha-quartet.witness.json`
- **Calibration & Anti-Fit Policy (`STRICT`):**
  `NO FITTING, EXCEPT CAL-1/2/3` — `fitted_parameters = 0`, `selected = "none"`, `WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` numerical quadrature / root-finder / grid-search tokens.
  Every continuous parameter is fixed strictly a priori by CAL-1 ($m_e$), CAL-2 (proton-pinned $q_0 = 1.1099785827513808\dots$ from $m_{\mathfrak{p}}/m_e$), and CAL-3 ($m_{\pi^\pm}$), together with standard Mayer–Jensen subshell closures `CLOSURES = (0, 2, 8, 20, 28, 50, 82, 126, 184, 258)`, `CHAMBER_ORDERED_SUBSHELLS_30`, and fixed parameter-free $\Lambda_{\mathrm{FCC}}$ cluster coordinates. All seven zero-fit theoretical ablation arms (`arm_0` through `arm_6`) are locked in this document prior to authoring or running the probe and are reported side-by-side with `selected = "none"`.

---

## 0. Baseline Residual Diagnosis on `origin/main` (`w8a5` / `w8a1`)

Read-only inspection of the unified `2,548`-nuclide baseline (`arm_1_unified_topological_weld_y1` on `origin/main @ 590d37ca201`: `2,548` binding median `0.5604%`, `1,013` $Q_{\beta^-}$ median `9.7454%`, `1,051` $Q_\alpha$ median `18.7701%`) identified four specific omitted many-body terms driving the dominant residual slopes:

1. **`Q_{β⁻}` `1/A` & `I A^{-1/3}` Slope Bias (`corr(ΔQ_β, 1/A) = +0.2764`, `17 <= A < 60` median signed `+0.3581 MeV` vs `I >= 0.20` median signed `-0.1225 MeV`):**
   `w8a1`/`w8a5` multiplied the entire lumped symmetry coefficient $\frac{2 a_{\mathrm{kin,FCC}}}{1 + \kappa_{S/V}(q_0) A^{-1/3}}$ by $|N - Z|(|N - Z| + 2) = (N - Z)^2 + 2|N - Z|$, attaching a linear Wigner cusp $+2|N - Z|/A$ to the free Fermi-gas kinetic symmetry energy (whose exact $(1 + I)^{5/3} + (1 - I)^{5/3} = 2 + \tfrac{10}{9} I^2 + O(I^4)$ binomial expansion is strictly even in $I$ and carries zero linear $|I|$ term) and screening the local bulk kinetic Fermi energy by the surface-skin capacitor $(1 + \kappa_{S/V} A^{-1/3})^{-1}$.
2. **Omitted Fock–Slater Proton Exchange & Myers–Swiatecki Neutron-Skin Proton Core Compression (Nolen–Schiffer Pair):**
   `ec_single_yukawa` used classical monopole self-energy subtraction $Z(Z - 1)$ at unpolarized radius $R_0 = r_{0,\pi} A^{1/3}$, omitting both the Pauli Fermi-hole Fock–Slater exchange integral $-c_{\mathrm{FS}}(Z^{4/3} - Z)$ ($c_{\mathrm{FS}} = \tfrac{5}{4}(3/2\pi)^{2/3}$) and Myers–Swiatecki neutron-skin compression of the proton sphere $R_p < R_0$ when $N > Z$.
3. **Mid-Mass `150 <= A < 210` `Q_α` Deficit (`544` emitters: median signed `-1.0300 MeV`, `24.96%` vs `A >= 210` median signed `+0.0287 MeV`, `8.75%`):**
   Across the post-$N=82$ rare-earth $\alpha$-island ($150 \le A < 180$, $n = 267$) and deformed pre-lead Hf–Pt–Po band ($180 \le A < 210$, $n = 277$), differentiating $S(Z, N)\exp(-\theta_2^2)$ separately at parent and daughter deformations violated the Hellmann–Feynman stationary-deformation envelope theorem $\left.\partial B_{\mathrm{tot}}/\partial\beta_2\right|_{\beta_2^{\mathrm{eq}}} = 0$ (wiping out the $+2\;\mathrm{MeV}$ $N=82$ shell cliff to `-0.032 MeV`), while damping the $k = 2$ Strutinsky cubic-skew harmonic $-4 f(1 - f)(1 - 2f)$ at $e^{-\theta_2^2}$ instead of periodic-orbit $e^{-k^2\theta_2^2} = e^{-4\theta_2^2}$ injected an unphysical `-0.80 MeV` negative mid-shell slope.
4. **Omitted 4-Body Surface $K_4$ Quantum Star–Mesh Quartet Correlation (`Row 32 · K[3; A_3]`, `corr(ΔQ_α, min(v_p, v_n)) = -0.4250`):**
   The baseline included 2-body Kramers pairing $\pm 3 w_{\mathrm{tet}} / A^{1/2}$ and $L = 3$ octupole correlation, but omitted 4-body $(2p, 2n)$ $K_4$ $\alpha$-quartet condensation in the Mott-unblocked low-density nuclear surface skin.

---

## 1. Pre-Registered Zero-Fit Algebraic & Physical Mechanisms (`Stage T2`)

### M1. FCC Two-Channel Kinetic-vs-Potential Surface-Skin Symmetry Partition (Danielewicz Isobaric Slope)

1. **Exact Evenness of Fermi-Gas Kinetic Symmetry & Kinetic Wigner-Cusp Scrub (`[CommRing R]`):**
   Decompose total isospin symmetry energy into kinetic Fermi-gas and short-range potential ($\mathrm{SU}(4)$ supermultiplet) channels:
   - The kinetic Fermi-gas channel depends strictly on quadratic isospin excess $(N - Z)^2 / A$ (`0` linear $|N - Z|$ cusp).
   - Only the potential interaction channel carries the Wigner supermultiplet linear excess $|N - Z|(|N - Z| + 2) = (N - Z)^2 + 2|N - Z|$.
   Over `[CommRing R]`, for $D = N - Z \ge 2$ stepping $(Z, N) \to (Z + 1, N - 1)$ ($D \to D - 2$):
   $$
   D^2 - (D - 2)^2 = 4 D - 4, \qquad
   D(D + 2) - (D - 2)D = 4 D, \qquad
   \bigl[2 D^2 + 2 D\bigr] - \bigl[2(D - 2)^2 + 2(D - 2)\bigr] = 8 D - 4 = 4(2 D - 1).
   $$
   - **Variant M1a (Kinetic Wigner-cusp scrub at matched capacitor denominator):**
     $$
     E_{\mathrm{sym}}^{\mathrm{M1a}}(Z, N) := -\,\frac{a_{\mathrm{kin,FCC}}}{1 + \kappa_{S/V}(q_0)\,A^{-1/3}}\,\frac{2(N - Z)^2 + 2|N - Z|}{A},
     \qquad \kappa_{S/V}(q_0) = \frac{9}{4\,q_0},
     $$
     subtracting $-\frac{2\,a_{\mathrm{kin,FCC}} / (1 + \kappa_{S/V} A^{-1/3})}{A}$ from every isobaric $\beta^-$ step while preserving the quadratic valley-of-stability coefficient.
   - **Variant M1b (Danielewicz unscreened Fermi-gas kinetic + surface-skin capacitor potential partition):**
     With pion-sphere Fermi kinetic symmetry energy $a_{\mathrm{kin}}^{\mathrm{K2}} = \tfrac{1}{3}\varepsilon_F(\lambda_\pi) = \tfrac{1}{6}\bigl(\tfrac{9\pi}{8}\bigr)^{2/3}\tfrac{m_{\pi^\pm}^2}{m_N}$ (`10.665 MeV`, unscreened local volume kinetic energy) and FCC simplicial potential volume/surface scales $(a_{\mathrm{vol,TFCG}}, a_{\mathrm{surf,TFCG}})$ ($\kappa_{\mathrm{pot}}(q_0) := \frac{9}{4 q_0}\frac{a_{\mathrm{surf,TFCG}}}{a_{\mathrm{vol,TFCG}}}$):
     $$
     E_{\mathrm{sym}}^{\mathrm{M1b}}(Z, N) := -\,a_{\mathrm{kin}}^{\mathrm{K2}}\,\frac{(N - Z)^2}{A}
     \;-\; \frac{a_{\mathrm{vol,TFCG}}}{1 + \kappa_{\mathrm{pot}}(q_0)\,A^{-1/3}}\,\frac{|N - Z|\bigl(|N - Z| + 2\bigr)}{A}.
     $$
   - **Cleared $\alpha$-Peel Danielewicz Skin-Capacitor Slope Identity (`[CommRing R]`):**
     For $D = N - Z \neq 0$, $A > 4$, and skin term $S = \kappa A^{2/3} > 0$, peeling $(Z, N) \to (Z - 2, N - 2)$ leaves $D$ invariant (`(N - 2) - (Z - 2) = N - Z`) while $(A + S_A) - (A - 4 + S_{A-4}) = 4 + (S_A - S_{A-4}) > 4$, proving surface-skin screening strictly softens the $\alpha$-decay symmetry penalty relative to pure $1/A$ volume scaling.

### M2. Self-Interaction-Free Fock–Slater Proton Coulomb Exchange & Myers–Swiatecki Neutron-Skin Proton Compression

1. **Self-Interaction-Free Fock–Slater Proton Exchange:**
   With exact Fermi-gas Slater constant $c_{\mathrm{FS}} := \frac{5}{4}\left(\frac{3}{2\pi}\right)^{2/3} = 0.7642038\dots$, replacing classical $Z(Z - 1)$ by
   $$
   \mathcal{Z}_{\mathrm{HF}}(Z) := Z(Z - 1) \;-\; c_{\mathrm{FS}}\bigl(Z^{4/3} - Z\bigr)
   $$
   satisfies $\mathcal{Z}_{\mathrm{HF}}(0) = \mathcal{Z}_{\mathrm{HF}}(1) = 0$ identically (exact zero self-interaction on $Z \in \{0, 1\}$, proved over `[CommRing R]` / `ℕ` via $Z^4 - Z^3 = Z^3(Z - 1) = 0$ at $Z \in \{0, 1\}$ and $Z^4 > Z^3$ for $Z \ge 2$).
2. **Myers–Swiatecki Droplet Neutron-Skin Proton Core Compression (Nolen–Schiffer Audit):**
   For $I := \frac{N - Z}{A}$, the Danielewicz surface-skin fraction $f_{\mathrm{skin}}(A) := \frac{\kappa_{S/V}(q_0) A^{-1/3}}{1 + \kappa_{S/V}(q_0) A^{-1/3}} \in (0, 1)$ gives neutron-skin thickness $\frac{\Delta r_{np}}{R_0} = \frac{2}{3} f_{\mathrm{skin}}(A)\,I$, shifting the proton charge radius by conservation of baryon volume $\frac{Z}{A} R_p + \frac{N}{A} R_n = R_0$:
   $$
   \frac{R_p(Z, N)}{R_0} := 1 \;-\; \frac{1}{3}\,f_{\mathrm{skin}}(A)\,I\bigl(1 + I\bigr),
   \qquad
   E_C^{\mathrm{HF+skin}}(Z, N) := \frac{3}{5}\,\frac{\mathcal{Z}_{\mathrm{HF}}(Z)\,e^2}{R_p(Z, N)}\,y_1\!\left(\frac{a_{\mathrm{diff}}}{R_p(Z, N)}\right).
   $$
   At $N = Z$ ($I = 0$), $R_p = R_0$ identically; on $T = 1/2$ mirror doublets ($A = 2Z + 1$), $I = \pm 1/A$, directly auditing the Fock–Slater + Cottingham mirror displacement energy alongside the `36` $T = 1/2$ mirror pairs.

### M3. Strutinsky Periodic-Orbit $k^2 = 4$ Second-Harmonic Damping & Hellmann–Feynman Stationary-Deformation $(2, 2)$ $\alpha$-Peel

1. **Orthogonal $k = 1$ and $k = 2$ Strutinsky Polynomials (`[CommRing R]`):**
   On $f \in [0, 1]$, define $P_1(f) := 1 - 6 f(1 - f)$ and $P_2(f) := -4 f(1 - f)(1 - 2f)$. Over `[CommRing R]`:
   - Boundary & midpoint values: $P_1(0) = P_1(1) = 1$, $P_1(1/2) = -1/2$ (`2 P_1(1) = 2`, `2 * 4 P_1(1/2)` cleared: $1 - 6 u(v) \dots$), $P_2(0) = P_2(1) = 0$, and at mid-shell $2f = 1$, $P_2(1/2) = 0$ while its derivative $P_2'(1/2) = +2 > 0$ (`P_1'(1/2) = 0`).
   - Exact polynomial antiderivatives on $[0, 1]$ vanish for $P_1$, $P_2$, and $P_1 P_2$ ($L^2([0, 1])$ orthogonality!).
   - Under Strutinsky periodic-orbit winding $k \in \{1, 2\}$, harmonic $k$ damps with quadrupole deformation $\theta_2^2 = (\beta_{2,\mathrm{eff}}/\beta_{2,0})^2$ as $\exp(-k^2 \theta_2^2)$:
     $$
     S_{2\mathrm{h}}(Z, N; \theta_2^2) := \bigl(S_1(Z) + S_1(N)\bigr)\,e^{-\theta_2^2} \;+\; \bigl(S_2(Z) + S_2(N)\bigr)\,e^{-4\,\theta_2^2},
     $$
     satisfying $S_{2\mathrm{h}}(Z, N; 0) = S_{\mathrm{skew4}}(Z) + S_{\mathrm{skew4}}(N)$ at every spherical magic closure (`Guardrail 5`).
2. **Hellmann–Feynman Stationary-Deformation Discrete $(2, 2)$ $\alpha$-Peel (`\Delta_{(2,2)}^{\mathrm{HF}}`):**
   By $\left.\partial B_{\mathrm{tot}}/\partial \beta_L\right|_{\beta_L^{\mathrm{eq}}} = 0$, the discrete $(2, 2)$ $\alpha$-peel across open shells evaluates shell and Bohr–Wheeler stiffness steps at stationary midpoint deformation $\beta_{2,\mathrm{mid}} = \tfrac{1}{2}(\beta_{2,\mathrm{eff}}(Z, N) + \beta_{2,\mathrm{eff}}(Z-2, N-2))$, $\beta_{4,\mathrm{mid}} = \tfrac{1}{2}(\beta_{4,\mathrm{eff}}(Z, N) + \beta_{4,\mathrm{eff}}(Z-2, N-2))$, $\theta_{2,\mathrm{mid}}^2 = \tfrac{1}{2}(\theta_2^2(Z, N) + \theta_2^2(Z-2, N-2))$:
   $$
   \Delta_{(2,2)}^{\mathrm{HF}} B_{\mathrm{sh+def}}(Z, N)
   := \bigl(S_{2\mathrm{h}}(Z, N; \theta_{2,\mathrm{mid}}^2) - S_{2\mathrm{h}}(Z-2, N-2; \theta_{2,\mathrm{mid}}^2)\bigr)
   + \frac{5}{8\pi}\bigl(C_2^{\mathrm{BW}}(Z, A) - C_2^{\mathrm{BW}}(Z-2, A-4)\bigr)\,\beta_{2,\mathrm{mid}}^2
   + \frac{9}{8\pi}\bigl(C_4^{\mathrm{BW}}(Z, A) - C_4^{\mathrm{BW}}(Z-2, A-4)\bigr)\,\bigl(\beta_{4,\mathrm{comp,mid}}\bigr)^2,
   $$
   reported side-by-side against the exact table-difference arm (`arm_4`) so both stationary-envelope and direct-difference prescriptions are audited transparently (`selected = "none"`).

### M4. Zero-Fit 4-Body Surface $K_4$ Quantum Star–Mesh Quartet Pocket (`Row 32 · K[3; A_3]`)

With fundamental 4-body $K_4$ tetrahedral binding quantum $w_{\mathrm{tet}}(q_0) = b_{\mathrm{pair}}(q_0)\,\frac{[2]_{q_0}[3]_{q_0}}{[4]_{q_0}} = 3.3930589\dots\;\mathrm{MeV}$ (`Row 32 · K[3; A_3]`, **Quantum star–mesh coupling**) and particle–hole BCS pair condensates $u_p(Z) := 4 f_p(1 - f_p) \in [0, 1]$ and $u_n(N) := 4 f_n(1 - f_n) \in [0, 1]$ in the active Mayer–Jensen valence shells $[Z_0, Z_1]$ and $[N_0, N_1]$:
$$
B_{K_4}^{\mathrm{surf}}(Z, N) := \frac{3\,w_{\mathrm{tet}}(q_0)}{A^{1/3}}\,u_p(Z)\,u_n(N) \;\ge\; 0.
$$
Over `[CommRing R]`:
1. **Magic-closure vanishing & particle–hole symmetry:** $u(0) = u(1) = 0$, $u(1 - f) = u(f)$, and $1 - u(f) = (1 - 2f)^2 \ge 0$ (`0 <= u(f) <= 1`), so $B_{K_4}^{\mathrm{surf}}(Z, N) = 0$ at every magic or semi-magic nucleus (preserving ${}^{208}\mathrm{Pb}$ and ${}^{210}\mathrm{Po}$ closed-shell anchors identically).
2. **Pre-lead vs. post-lead $\alpha$-peel sign dichotomy:** For $1/2 < f' < f < 1$ (upper-half-shell hole region $174 \le A < 208$), $u(f') - u(f) = 4(f - f')(f + f' - 1) > 0$, so peeling $(2, 2)$ strictly increases $B_{K_4}^{\mathrm{surf}}(Z-2, N-2) > B_{K_4}^{\mathrm{surf}}(Z, N)$ and raises under-predicted pre-lead $Q_\alpha$; conversely, for $0 < f' < f < 1/2$ (lower-half-shell particle region $212 \le A \le 226$), $u(f') - u(f) < 0$, lowering over-exothermic post-lead $Q_\alpha$.

---

## 2. Pre-Registered Seven-Arm Zero-Fit Ablation Matrix (`fitted_parameters = 0`, `selected = "none"`)

| Arm ID | Symmetry Partition (M1) | Coulomb Exchange & Skin (M2) | Shell Harmonics & $\alpha$-Peel (M3) | $K_4$ Surface Quartet (M4) | Purpose |
|---|---|---|---|---|---|
| `arm_0_w8a5_unified_baseline` | `w8a5` lumped `2 a_kin_fcc / (1 + κ A^{-1/3}) * D(D+2)/A` | Classical `Z(Z-1)` `Y1` at `R_0 = λ_π A^{1/3}` | `skew4_1h` table diff (`Q_α`), `sym_1h` HF (`Q_β`) | Off (`0`) | Exact 85-dps reproduction of `w8a5` `arm_1` across `2,548` $B$, `1,013` $Q_{\beta^-}$, `1,051` $Q_\alpha$ |
| `arm_1_danielewicz_kinetic_wigner_scrub` | **M1a** (kinetic $(N-Z)^2/A$ + potential $D(D+2)/A$ at matched capacitor) | Classical `Z(Z-1)` `Y1` at `R_0` | Same as `arm_0` | Off (`0`) | Isolates removal of unphysical kinetic Wigner linear cusp on `1,013` $Q_{\beta^-}$ |
| `arm_2_fock_slater_and_neutron_skin_coulomb` | **M1a** | **M2** (Fock–Slater `-c_FS(Z^{4/3}-Z)` + Myers–Swiatecki skin `R_p(Z,N)`) | Same as `arm_0` | Off (`0`) | Audits Fock–Slater exchange + neutron-skin proton compression across $Q_{\beta^-}$, $Q_\alpha$, & `36` mirror doublets |
| `arm_3_danielewicz_unscreened_kin_skin_pot` | **M1b** (unscreened $a_{\mathrm{kin}}^{\mathrm{K2}}$ + skin-capacitor $a_{\mathrm{vol,TFCG}}$) | **M2** (Fock–Slater + neutron-skin `R_p`) | Same as `arm_0` | Off (`0`) | Audits unscreened Fermi-gas kinetic + skin-screened potential Danielewicz slope |
| `arm_4_strutinsky_2h_table_and_k4_quartet` | `w8a5` baseline | Classical `Z(Z-1)` `Y1` at `R_0` | **M3a** (`skew4_2h` exact table diff) | **M4** (`3 w_tet A^{-1/3} u_p u_n`) | Isolates `k^2 = 4` 2nd-harmonic damping + surface $K_4$ quartet under exact table difference |
| `arm_5_matched_skin_fock_hf2h_k4_quartet` | **M1a** | **M2** (Fock–Slater + neutron-skin `R_p`) | **M3b** (`skew4_2h` + Hellmann–Feynman midpoint $(2,2)$ & isobaric steps) | **M4** (`3 w_tet A^{-1/3} u_p u_n`) | Full zero-fit `M1a + M2 + M3b + M4` synthesis (`selected = "none"`) |
| `arm_6_unscreened_kin_fock_hf2h_k4_quartet` | **M1b** | **M2** (Fock–Slater + neutron-skin `R_p`) | **M3b** (`skew4_2h` + Hellmann–Feynman midpoint $(2,2)$ & isobaric steps) | **M4** (`3 w_tet A^{-1/3} u_p u_n`) | Full zero-fit `M1b + M2 + M3b + M4` synthesis (`selected = "none"`) |

---

## 3. Evaluation Sets & Falsification Criteria

Every arm (`arm_0`..`arm_6`) will be evaluated at 85-dps output (`95`-dps work, `QOU_WITNESS_STRICT_FLOAT64=1`) across:
1. All `2,548` measured non-estimated $A \ge 2$ AME2020 nuclear bindings and rest masses (`A = 2..270`);
2. All `1,013` measured $A \ge 2$ $Q_{\beta^-} > 10\;\mathrm{keV}$ transitions (plus the `1,009` canonical subset, mass-band & isospin-band signed biases, and `corr(ΔQ_β, 1/A)`);
3. All `1,051` measured $Q_\alpha > 0.5\;\mathrm{MeV}$ emitters (plus all `1,119` exothermic $Q_\alpha > 0$ emitters, the `544` mid-mass `150 <= A < 210` emitters, the `337` heavy `A >= 210` emitters, ${}^{208}\mathrm{Pb}$, and the `6` canonical prolate-BCS WKB $\alpha$ half-life benchmarks `${}^{210,212,214}\mathrm{Po}, {}^{222}\mathrm{Rn}, {}^{226}\mathrm{Ra}, {}^{238}\mathrm{U}$`);
4. All `36` measured $T = 1/2$ mirror doublets ($A = 2Z + 1$) auditing the Nolen–Schiffer / Fock–Slater Coulomb displacement shift.
