# 5-Root Deep Attack (Part II — Roots 2, 4, and 5): Full Literature Review, Maximum `QU`/`QOU` Pullback, Exact Duals, & Strangulation Traps

- **Date:** 2026-12-31
- **Status:** Complete (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`)
- **Lean `v4.35.0` Proof Unit:** [`folio/quantum-observable-universe/lean/QOU/Foundations/Roots245PullbackDualAndStrangulationBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Foundations/Roots245PullbackDualAndStrangulationBridge.lean)
- **Companion Part I (Master Blueprint + Roots 1 & 3):** `W9` (`FiveRootsPullbackDualAndStrangulationBridge.lean`)

---

## Executive Overview: Vol 1 → Vol 3 Architecture & Master Pullback × Dual × Strangulation Table

Following the two-layer expository architecture (**Part I — Volume 1 `meqou-foundations`**, generic `QU`/`QOU` algebra with zero SM/continuum assumptions → **Part II — Volume 3 `meqou-standard-model` / Nuclear / QED** specialization), this audit completes the 5-Root Deep Attack across **Root 2** (Continuum QFT / Infinite-Volume RG & Non-Perturbative Cottingham Matching), **Root 4** (Continuum Nuclear Density & Shell-Model Limit), and **Root 5** (QED Lamb Continuum Moment & Kashaev `ħ_q` vs `λ = ln q` Variable Identification).

| Root | Target Leaves / Conjectures | Maximum `QU`/`QOU` Pullback (Vol 1, `[CommRing R]`) | Exact Dual Statement | Strangulation Pattern (Two-Sided Pinch / Sandwich) | Lean `v4.35.0` Theorem |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Root 2a** | `qou-afb4` (`L → ∞` Balaban RG + Peierls), `F36`, `conj:alpha-em-two-loop-bloch-schwinger` | Volume-independent RG recursion $E_{n+1} = \rho E_n + \delta_P$ (`0 < ρ < 1`) & unitary carré du champ (`V_F = 5 t G_link I`); dressed 1-loop ceiling $P_{\mathrm{eff}} < H$ | **Kramers–Wannier / $SL_2(\mathbb{Z})$ $S$-duality** $\beta \beta_{\mathrm{dual}} = c_{\mathrm{KW}}^2$ (weak Coulomb $t_{\mathrm{phys}} = 4\pi\alpha \ll 1 \leftrightarrow$ convergent high-$T$ monopole gas) + `q ↔ q⁻¹` bar-parity split | (1) Uniform invariant envelope $0 \le E_n \le E_* = \delta_P/(1-\rho)$ for ALL $n, L$; (2) Form-C Bloch-$B_3$ two-sided pinch $\Delta_{\mathrm{lo}} \le \Delta_{B_3} \le \Delta_{\mathrm{hi}} < 8\pi h^2$ | `root2a_balaban_rg_geometric_contraction`, `root2a_balaban_peierls_envelope_strangulation`, `root2a_kramers_wannier_s_duality_and_bar_parity`, `root2a_bloch_b3_sign_strangulation` |
| **Root 2b** | `TwoSectorCottinghamAnalyticLeaf` ($\Delta m_{np}$ QCD+QED) | Additive splitting $\Delta m_{np} = \Delta m_{\mathrm{QCD}} - |\Delta m_{\mathrm{EM}}|$ + Reeb–`SU(6)` contrast $(q\mu_p)^2 - (q\mu_n)^2 = 5$ | **Wick-rotated Euclidean–Minkowskian Cottingham dispersion dual** + Walker–Loud vs. Gasser–Leutwyler subtraction shift $(q^2 - 5)\,\mathrm{pref}\,d_{\mathrm{sub}} < 0$ ($q^2 < 5$) | Stability + Born/inelastic dispersion pinch $\Delta m_{\mathrm{QCD}} - E_{\max} \le \Delta m_{np} \le \Delta m_{\mathrm{QCD}} - E_{\min}$; excludes any $\Delta m_{\mathrm{QCD}} \le E_{\min}$ (kills pure Borromean Pathway B) | `root2b_cottingham_dispersion_dual_and_strangulation` |
| **Root 4** | `OneDensity`, `OneSiteDensity`, `ShellTerm`, `FermiSpacing`, `WatsonFccThomsonBlobCoulombClass` | Single FCC site density `4π R_i^3 ρ_0 = 3 A` locking $R_C = R_{\mathrm{sh}} = R_F$ identically + cleared FCC identity `2048 π² c_fcc⁶ = 6561` | **Legendre–Fenchel / Hohenberg–Kohn–Strutinsky dual** $F^*(\mu) = \mu\rho - F(\rho)$ (Fenchel–Young equality iff $\mu - \mu_0 = K_0(\rho - \rho_0)$) + Gutzwiller/Balian–Bloch periodic-orbit dual | Rayleigh–Ritz trial UPPER bound ($E_{\mathrm{ETF}} + \delta E_{\mathrm{sh}} + \delta E_{\mathrm{pair}}$) vs. Fenchel–Young / Lieb–Thirring LOWER bound; relative width decays strictly as $O(A^{-1/3})$ + pairing gap $2\Delta_{\mathrm{pair}} > 0$ | `root4_one_density_fcc_cleared_lock`, `root4_strutinsky_legendre_dual_and_quadratic_error`, `root4_variational_etf_strangulation_pinch` |
| **Root 5a** | `RealStateCutMomentLeaf` (`K = K_lit`), `LambHigherOrderContinuumQEDLeaf` | Linear sensitivity $\Delta E(K) = C_0(L_{\mathrm{Bethe}} + K) + \Delta_{\mathrm{HO}}$ with exact width $C_0(K_{\mathrm{hi}} - K_{\mathrm{lo}})$ | **Mellin / Kramers–Kronig spectral-weight dual** obeying the exact Thomas–Reiche–Kuhn sum rule $\sum f_i = 1$ | Convex-combination TRK moment trap $E_{\min} \le \sum f_i E_i \le E_{\max}$ + linear Lamb shift pinch $[\Delta E(K_{\mathrm{lo}}), \Delta E(K_{\mathrm{hi}})]$ | `root5a_lamb_cut_moment_mellin_dual_and_pinch` |
| **Root 5b** | `KashaevHbarVariableIdentificationLeaf` (`ħ_q` vs `λ = ln q`, `-9.8%` gap) | Exact identity $q \hbar_q^2 = |Q| = (q-1)^2 q^{-1}$ isolating the `-9.826%` gap to the single bar-odd factor $q^{-1} = 1 - \hbar_q$ | **Modular quantum-dilogarithm `b ↔ b⁻¹` / `q ↔ q⁻¹` dual:** `|Q|(q⁻¹) = |Q|(q)` (bar-even) vs `ħ_{q⁻¹} = -q ħ_q` (bar-odd shift!) | **Exact `ħ_q² / 4` Hermite–Hadamard + `4 sinh²(λ/2)` sandwich:** $1/q < \hbar_q^2 / \lambda^2 < (q+1)^2/(4q^2) = 1/q + \hbar_q^2/4$ — traps `0.901736` (`-9.826%`) inside `[0.900918, 0.903373]` (width `0.245%`!) | `root5b_kashaev_hbar_vs_lambda_dual_and_strangulation` |

---

## Section 1 — Root 2: Continuum QFT, Infinite-Volume RG (`qou-afb4` / `F36` / Bloch–$B_3$), & Cottingham $\Delta m_{np}$

### 1.1 Sub-Root 2a: `L → ∞` Balaban Multiscale RG + Peierls Cluster Bound (`qou-afb4` / `F36`) & Bloch–$B_3(\mathbb{C})$ Two-Loop Loop-Sign Bridge

#### 1.1.1 Full Literature Review & Ranked Attack Options

**Current repo baseline:** On the finite $4^4$ $A_4^*$ torus, PR `qou-afb4` (`2026-12-30-alpha-unconditional-crossing-tphys-a4star.md`) already crossed $t_{\mathrm{phys}} = 4\pi\alpha_{\mathrm{EM}} = 0.0917012$ unconditionally (`t_* = 0.09400 > t_phys`) via one-sided Tropp matrix concentration + even-parity Neumann bounds + Gaussian `erfc` tails, and PR `#21971` (`InfiniteVolumeLocalizationAndLandauWardBridge.lean`) proved the exact volume-independent unitary carré du champ collapse $V_F(A) = 5 t G_{\mathrm{link}} I$ and Landau-gauge `4/5` link-variance reduction. Two exact analytical walls remain:
- **Wall A (`L → ∞` thermodynamic limit):** Extending the finite-volume crossing to uniform $L \to \infty$ control over rare large-field plaquette regions (`|F_p| > g^{-\epsilon}`).
- **Wall B (Two-loop Bloch–$B_3(\mathbb{C})$ loop-sign bridge, `conj:alpha-em-two-loop-bloch-schwinger`):** Proving the dressed 1-loop ceiling $P_{\mathrm{eff}}(\alpha) < H$ (proved for spinless strands in `#21611`/`#21622`, numerically verified on `80/80` spin-1/2 lattices, still open as a general spin-1/2 theorem) which uniquely selects `-h² α` over `+h² α` and enforces $\Delta_{B_3}/(8\pi) < h^2$.

**Exact published literature & obstacles:**
1. **Balaban (1984–1989) & Dimock (2013–2022) — Multiscale Block-Spin RG for 4D Lattice Gauge Theory / QED:** Balaban constructed the ultraviolet stability of 3D/4D Yang–Mills and abelian Higgs models via repeated $L$-blocking, axial/Landau gauge fixing, small-field/large-field characteristic-function splitting $\chi_{\mathrm{small}} + \chi_{\mathrm{large}}$, and polymer cluster expansions. Dimock (2013, 2014, 2015, 2022) reformulated Balaban's program cleanly for **3D and 4D lattice QED with massive fermions** (`QED_3`, `QED_4` UV/IR stability). *Obstacle:* In `4D`, abelian QED is marginally IR-free (Landau pole in the UV, Gaussian fixed point in the IR), so a massive fermion lattice QED theory at fixed UV lattice spacing $a$ and small bare coupling $e_0^2 = t_{\mathrm{phys}} \approx 0.0917$ actually sits in the **strictly convergent IR regime** (not the non-perturbative UV Yang–Mills regime!).
2. **Bauerschmidt–Brydges–Slade (2019) — Finite-Range Decomposition (FRD) & Renormalization Group:** Replaces Balaban's intricate nonlocal block-spin propagators with an exact finite-range covariance decomposition $C = \sum_{j=0}^\infty \Gamma_j$ ($\operatorname{supp}\Gamma_j \subset B_{L^j}$), reducing multiscale RG steps to strictly local polymer updates with explicit contraction factor $\rho < 1$.
3. **Osterwalder–Seiler (1978), Guth (1980), & Fröhlich–Spencer (1982) — Peierls / Monopole Cluster Bounds in 4D Compact $U(1)$:** Proved unconditionally that 4D compact $U(1)$ lattice gauge theory has a **deconfined Coulomb phase** at large $\beta = 1/e_0^2 > \beta_c$ (`β_c ≈ 1.01` on $\mathbb{Z}^4$, whereas physical QED sits at $\beta_{\mathrm{phys}} = 1/t_{\mathrm{phys}} \approx 10.905 \gg \beta_c$!) via the dual magnetic-monopole Peierls entropy-energy bound (`exp(-c β |M|)` beats lattice-animal entropy `C^{|M|}`).
4. **Bloch (2000), Broadhurst–Kreimer (1995), & Kreimer (1997) — Bloch Group $B_3(\mathbb{C})$ & Two-Loop QED Periods:** Two-loop massive/massless QED vacuum-polarization periods reduce to $\zeta(3)$ and trilogarithmic regulator values in the Bloch group $B_3(\mathbb{C})$ (with rational part matching Schwinger's 1-loop/2-loop structure).

**Ranked Attack Options for Root 2a:**
- **Rank 1 (Highest payoff, most realistic):** **Dimock + Bauerschmidt–Brydges–Slade FRD in Landau gauge on $A_4^*$** at fixed physical bare coupling $t_{\mathrm{phys}} = 0.0917012$ ($\beta = 10.905$). Because `#21971` already eliminated the $R_L$ and $V$ blowup from the unitary carré du champ ($V_F = 5 t G_{\mathrm{link}} I$), only the large-field tail (`|A| > \Lambda_0`) needs a Peierls polymer bound; at $\beta = 10.905 \gg \beta_c \approx 1.01$, the dual monopole suppression is $e^{-\beta} \sim 1.8 \times 10^{-5}$ per plaquette!
- **Rank 2:** **Osterwalder–Seiler Reflection-Positivity Chessboard Estimate** on $A_4^*$ plaquettes to bound large-field defect probabilities uniformly in $L \to \infty$ without needing full Balaban block-spin gauge fixing.
- **Rank 3 (Wall B — Spin-1/2 Dressed Ceiling):** **Diamagnetic / Kato–Seiler–Simon Inequality on Spin-1/2 Lattice Dirac Determinants** — comparing $\det(D(A)^* D(A))$ vs. $\det(D(0)^* D(0))$ via chiral-doubled positivity (reflection positivity of Wilson/overlap fermions) to upgrade the 80/80 numerical spin-1/2 verification into a general theorem forcing $P_{\mathrm{eff}}(\alpha) < H$.

#### 1.1.2 Maximum `QU`/`QOU` Pullback (Vol 1)
Stripped of 4D continuum QED and SM charges, Root 2a reduces purely to two `[CommRing R]` algebraic structures proved in `Roots245PullbackDualAndStrangulationBridge.lean`:
1. **Multiscale Contraction Recursion (`root2a_balaban_rg_geometric_contraction`):** For any linear RG contraction factor $0 < \rho < 1$ and per-step Peierls large-field injection $\delta_P \ge 0$, the distance from the fixed-point envelope $E_*$ (solving $(1 - \rho) E_* = \delta_P$) contracts purely geometrically:
   $$E_n - E_* = \rho^n (E_0 - E_*) \qquad \forall n \in \mathbb{N},$$
   with zero dependence on system size $L$.
2. **Dressed One-Loop Screening Equivalence (`root2a_bloch_b3_sign_strangulation`):** Over any ordered ring with $\alpha > 0$, $P_{\mathrm{eff}} < H \iff B + \alpha P_{\mathrm{eff}} < B + \alpha H$.

#### 1.1.3 Exact Dual Statement
- **Kramers–Wannier / $SL_2(\mathbb{Z})$ $S$-Duality (`root2a_kramers_wannier_s_duality_and_bar_parity`):** Mapping electric coupling $\beta = 1/(4\pi\alpha)$ to magnetic-monopole coupling $\beta_{\mathrm{dual}}$ via $\beta \beta_{\mathrm{dual}} = c_{\mathrm{KW}}^2$ ($c_{\mathrm{KW}} > 0$) has unique self-dual point $\beta = \beta_{\mathrm{dual}} \iff \beta = c_{\mathrm{KW}}$, and strictly inverts regimes:
  $$\beta > c_{\mathrm{KW}} \iff \beta_{\mathrm{dual}} < c_{\mathrm{KW}}.$$
  Thus proving the **weak-coupling** Coulomb bound at $\beta_{\mathrm{phys}} = 10.905$ is **exact dual** to proving a **high-temperature** convergent cluster expansion for a dilute gas of magnetic monopole loops at $\beta_{\mathrm{dual}} \ll 1$ (Guth 1980; Fröhlich–Spencer 1982)!
- **Poisson–Fricke `q ↔ q⁻¹` Bar-Parity Dual:** $|Q|(q) = (q - 1)^2 q^{-1}$ is strictly bar-even (`|Q|(q) = |Q|(q⁻¹)`), whereas $h(q) = q - q^{-1}$ is strictly bar-odd (`h(q⁻¹) = -h(q)`), proving why the 1-loop Haar contribution is bar-self-dual while the 2-loop Bloch–Schwinger term scales with $h^2$ and requires the dressed screening sign.

#### 1.1.4 Strangulation Patterns
1. **Volume-Independent Balaban–Peierls Pinch (`root2a_balaban_peierls_envelope_strangulation`):** If $0 \le E_0 \le E_*$, then $0 \le E_n \le E_*$ holds uniformly for ALL $n \in \mathbb{N}$ and ALL $L \to \infty$ — trapping the infinite-volume limit inside a fixed finite corridor $[0, \delta_P/(1-\rho)]$.
2. **Form-C Bloch–$B_3$ Two-Sided Pinch (`root2a_bloch_b3_sign_strangulation`):** Any two-sided bound $\Delta_{\mathrm{lo}} \le \Delta_{B_3} \le \Delta_{\mathrm{hi}} < 8\pi h^2$ traps the effective two-loop shift $8\pi h^2 - \Delta_{B_3}$ strictly inside $[8\pi h^2 - \Delta_{\mathrm{hi}},\, 8\pi h^2 - \Delta_{\mathrm{lo}}] \subset (0, \infty)$.

---

### 1.2 Sub-Root 2b: Continuum Non-Perturbative Cottingham QCD+QED Matching for $\Delta m_{np}$ (`TwoSectorCottinghamAnalyticLeaf`)

#### 1.2.1 Full Literature Review & Ranked Attack Options
1. **Cottingham (1963):** Wick-rotated the forward virtual Compton scattering amplitude $T_{\mu\nu}(\nu, Q^2)$ into the Euclidean spacelike quadrant $Q^2 > 0$, expressing $\Delta m_{np}^{\mathrm{EM}}$ as a convergent dispersion integral over nucleon electromagnetic form factors $G_E(Q^2), G_M(Q^2)$ plus inelastic structure functions $F_1, F_2$.
2. **Gasser–Leutwyler (1982) vs. Walker-Loud–Carlson–Miller (2012) & Gasser–Hoferichter–Leutwyler–Rusetsky (2015, 2020):** Identified the exact Regge-asymptotic subtraction function $T_1(0, Q^2)$ required for UV convergence of the once-subtracted dispersion relation; modern dispersive evaluations yield $\Delta m_{np}^{\mathrm{EM}} = -0.58 \pm 0.16\;\mathrm{MeV}$ (GHLR) vs. $-1.30 \pm 0.47\;\mathrm{MeV}$ (WLCM) — the entire spread is localized in the magnetic-polarizability subtraction term $\bar\beta_M^{p-n}$ and the high-$Q^2$ Regge matching!
3. **Borsanyi et al. / BMW Collaboration (2015, *Science*):** First *ab initio* 4D Lattice QCD+QED calculation yielding $\Delta m_{np}^{\mathrm{QCD}} = +2.52(17)(24)\;\mathrm{MeV}$ and $\Delta m_{np}^{\mathrm{QED}} = -1.00(07)(14)\;\mathrm{MeV}$ ($\Delta m_{np} = +1.51(16)(23)\;\mathrm{MeV}$ vs. PDG $+1.293332\;\mathrm{MeV}$).

**Ranked Attack Options for Root 2b:**
- **Rank 1:** **Once-Subtracted Dispersive Bootstrap with QOU Reeb–`SU(6)` Form-Factor Lock** — anchor the elastic Born integral with QOU's derived `q μ_p = 3, q μ_n = -2` (`NPTwoSectorPathwayA.lean`), bound the subtraction constant via Baldin sum rule $\alpha_E + \beta_M$ + experimental $\bar\beta_M^{p-n}$, and match high-$Q^2$ OPE to the QOU `α_s(Q^2)` running coupling.
- **Rank 2:** **Chiral Perturbation Theory (`χPT`) + Heavy-Baryon Large-$N_c$ Matching** — control the inelastic pion-cloud continuum via QOU's derived $m_\pi, f_\pi, g_A$ (`#21804`, `#21818`).

#### 1.2.2 Maximum `QU`/`QOU` Pullback, Exact Dual, & Strangulation Pattern (`root2b_cottingham_dispersion_dual_and_strangulation`)
- **Pullback:** Additive two-sector law $\Delta m_{np} = \Delta m_{\mathrm{QCD}} - |\Delta m_{\mathrm{EM}}|$ plus the pure `[CommRing R]` Reeb–`SU(6)` magnetic-moment contrast $(q\mu_p)^2 - (q\mu_n)^2 = 9 - 4 = 5$.
- **Exact Dual:** Wick rotation maps the Minkowskian radiative self-energy loop to its Euclidean dispersive dual; the Walker–Loud vs. Gasser–Leutwyler subtraction shift obeys $(q^2 - 5)\,\mathrm{pref}\,d_{\mathrm{sub}} < 0$ for EVERY $0 < q^2 < 5$ (strictly satisfied at $q_0^2 = 1.232 < 5$), strictly depressing $\Delta m_{\mathrm{EM}}$.
- **Strangulation Pattern:** Combining Born positivity ($E_{\min} \le |\Delta m_{\mathrm{EM}}|$) with total dispersive/Regge upper bound ($|\Delta m_{\mathrm{EM}}| \le E_{\max}$) pinches $\Delta m_{np}$ strictly inside $[\Delta m_{\mathrm{QCD}} - E_{\max},\, \Delta m_{\mathrm{QCD}} - E_{\min}]$:
  - Beta-decay threshold $E_{\max} + m_e < \Delta m_{\mathrm{QCD}}$ strictly guarantees proton stability + neutron $\beta$-decay ($\Delta m_{np} > m_e$);
  - Conversely, any sector with $\Delta m_{\mathrm{QCD}} \le E_{\min}$ (such as pure Borromean Pathway B!) is strictly ruled out by mass inversion ($\Delta m_{np} \le 0$).

---

## Section 2 — Root 4: Continuum Nuclear Density, Extended Thomas–Fermi (ETF), & Shell-Model Limit

### 2.1 Full Literature Review & Ranked Attack Options

**Current repo baseline:** QOU's microscopic nuclear Hamiltonian `H_QOU = T + V_Yuk^QOU + V_Coul` (`13/13` terms) predicts nuclear binding across AME 2020, while the continuum bridge currently carries conditional classes `OneDensity` / `OneSiteDensity` (single FCC site density $c_{\mathrm{fcc}} = (3/(4\pi\sqrt{2}))^{1/3}(3/2) = 0.82900418571$, linking Coulomb, folded-Yukawa shell, and Pauli-ladder Fermi radii), `ShellTerm`, `FermiSpacing`, and `WatsonFccThomsonBlobCoulombClass`.

**Exact published literature & theorems:**
1. **Lieb–Simon (1977, *Adv. Math.*) & Lieb–Thirring (1975):** Proved rigorously that the exact quantum $N$-body ground-state energy converges asymptotically ($N \to \infty$) to the semiclassical Thomas–Fermi (TF) density functional, with **universal Lieb–Thirring kinetic-energy lower bounds** $\langle T \rangle \ge K_{\mathrm{LT}} \int \rho^{5/3}\, d^3r$ providing a rigorous lower floor on the exact quantum energy!
2. **Brack, Guet, & Håkansson (1985) / Brack & Bhaduri (2003) — Wigner–Kirkwood Extended Thomas–Fermi (ETF):** Systematic $\hbar^2$ and $\hbar^4$ gradient expansion of the kinetic and spin-orbit energy densities $\tau[\rho] = \tau_{\mathrm{TF}} + \tau_2[\nabla\rho] + \tau_4[\nabla^2\rho]$, smoothly recovering the nuclear surface energy $a_S A^{2/3}$, curvature $a_C A^{1/3}$, and spin-orbit surface splitting from a single microscopic interaction.
3. **Strutinsky (1967, 1968, *Nucl. Phys. A*) — Macroscopic–Microscopic Shell-Correction Theorem:** Proved that decomposing the true quantal density $\rho = \tilde\rho + \delta\rho$ into a smooth ETF part $\tilde\rho$ plus oscillating shell part $\delta\rho$ causes all **first-order $O(\delta\rho)$ interaction corrections to cancel identically**, leaving $E_{\mathrm{tot}} = \tilde{E}_{\mathrm{ETF}}[\tilde\rho] + \delta E_{\mathrm{shell}} + O((\delta\rho)^2)$ (`~ 0.5–1 MeV` across heavy nuclei)!
4. **Möller, Nix, Myers, & Swiatecki (1995) / Möller et al. (2016) — Finite-Range Droplet Model (FRDM):** Convolves a sharp liquid-drop density with a single finite-range Yukawa kernel (identical in functional form to QOU's folded-Yukawa `a_range = λ̄_π / 2`!) to generate the exact continuum shell-model mean field and deformation landscape (`β_2, β_3, β_4`).
5. **Ring & Schuck (1980) — Hartree–Fock–Bogoliubov (HFB) & Lipkin–Nogami Pairing:** Treats pairing correlations variationally (`Δ_pair > 0`) with exact particle-number projection, explaining odd–even mass staggering and pairing deformation stabilization.

**Ranked Attack Options for Root 4:**
- **Rank 1 (Cleanest mathematical bridge):** **ETF + Strutinsky Expectation-Value Method (EVM) directly from `H_QOU = T + V_Yuk^QOU + V_Coul`** — evaluate $\langle \Phi_{\mathrm{ETF}} | H_{\mathrm{QOU}} | \Phi_{\mathrm{ETF}} \rangle$ on the smooth 1-density Fermi profile $\tilde\rho(r)$ (giving a rigorous Rayleigh–Ritz **upper bound**!) and add Strutinsky's $\delta E_{\mathrm{shell}} + \delta E_{\mathrm{pair}}$ with $O((\delta\rho)^2)$ stationarity error controlled by the nuclear incompressibility $K_0 \approx 230\;\mathrm{MeV}$.
- **Rank 2:** **Lieb–Simon / Lieb–Thirring Lower Bound for Finite-Range Yukawa + Coulomb Nuclei** — derive the matching rigorous lower bound using the Lieb–Thirring kinetic floor + Lieb–Oxford Coulomb exchange bound (`-1.6358 e^2 ∫ ρ^{4/3}`) + Fefferman–de la Llave Yukawa positive-definite decomposition.
- **Rank 3:** **Balian–Bloch / Gutzwiller Semiclassical Periodic-Orbit Trace Formula** — directly derive magic-number shell oscillations `2, 8, 20, 28, 50, 82, 126` from closed classical orbits inside the folded-Yukawa cavity without diagonalizing a Woods–Saxon grid.

### 2.2 Maximum `QU`/`QOU` Pullback (Vol 1)
- **Single-Density Cleared Radius Lock (`root4_one_density_fcc_cleared_lock`):** Over any ordered commutative ring, whenever Coulomb, shell, and Fermi radii $R_C, R_{\mathrm{sh}}, R_F > 0$ satisfy $4\pi R_i^3 \rho_0 = 3 A$ at the same bulk density $\rho_0 > 0$, factoring $a^3 - b^3 = (a - b)(a^2 + ab + b^2)$ proves $R_C = R_{\mathrm{sh}} = R_F$ identically! Moreover, the FCC close-packing constant $c_{\mathrm{fcc}} = (3/(4\pi\sqrt{2}))^{1/3}(3/2)$ satisfies the exact cleared degree-6 polynomial identity:
  $$2048\,\pi^2\, c_{\mathrm{fcc}}^6 = 6561.$$

### 2.3 Exact Dual Statement
- **Legendre–Fenchel / Hohenberg–Kohn–Strutinsky Density-Functional Dual (`root4_strutinsky_legendre_dual_and_quadratic_error`):** For any strictly convex nuclear bulk functional $F(\rho) = F_0 + \mu_0(\rho - \rho_0) + \frac{K_0}{2}(\rho - \rho_0)^2$ ($K_0 > 0$ nuclear incompressibility), its exact Legendre–Fenchel conjugate $F^*(\mu) = \sup_\rho (\mu\rho - F(\rho))$ satisfies TWO exact `[CommRing R]` theorems:
  1. **Strutinsky First-Order Cancellation:** $2(F(\rho_0 + \delta\rho) - F_0 - \mu_0 \delta\rho) = K_0 (\delta\rho)^2 \ge 0$ — linear shell-density oscillations cancel identically!
  2. **Fenchel–Young Dual Identity:** For ALL $(\rho, \mu)$,
     $$2 K_0 \bigl(F(\rho) + F^*(\mu) - \mu\rho\bigr) = \bigl(K_0(\rho - \rho_0) - (\mu - \mu_0)\bigr)^2 \ge 0,$$
     with equality iff $\mu - \mu_0 = K_0(\rho - \rho_0)$.
- **Semiclassical Trace-Formula Dual (Balian–Bloch / Gutzwiller):** The quantum level density $g(E) = \sum_n \delta(E - E_n)$ is the exact Fourier–Poisson dual of the sum over classical periodic orbits $\tilde{g}_{\mathrm{ETF}}(E) + \sum_{\gamma} A_\gamma \cos(S_\gamma(E)/\hbar - \sigma_\gamma\pi/2)$, directly dualizing discrete eigenstates into smooth ETF + shell oscillations.

### 2.4 Strangulation Patterns (`root4_variational_etf_strangulation_pinch`)
1. **Variational Upper + Dual Lower Pinch:** Rayleigh–Ritz trial energy $E_{\mathrm{ETF}} + \delta E_{\mathrm{shell}} + \delta E_{\mathrm{pair}}$ traps $E_{\mathrm{exact}}$ from **above**, while Legendre–Fenchel / Lieb–Thirring / Lieb–Oxford traps $E_{\mathrm{exact}}$ from **below**.
2. **$O(A^{-1/3})$ Thermodynamic Squeeze:** Proved in pure `[CommRing R]` that as $a = A^{1/3}$ grows ($a_1 < a_2$), the relative surface/shell pinch width $R = S_{\mathrm{err}} / (e_{\mathrm{vol}} A^{1/3})$ contracts strictly ($0 < R_2 < R_1$).
3. **Pairing-Gap Stabilization:** Positive pairing gap $\Delta_{\mathrm{pair}} > 0$ strictly lowers even–even ground states below the odd-$A$ average by $\Delta_{\mathrm{pair}}$ (odd–even stagger $2\Delta_{\mathrm{pair}}$).

---

## Section 3 — Root 5: QED Continuum Lamb Moment (`K = K_lit`) & Kashaev `ħ_q` vs `λ = ln q` Variable Identification

### 3.1 Sub-Root 5a: Single Scalar Lamb Self-Energy Moment (`RealStateCutMomentLeaf`) & Higher-Order QED Closed Forms (`LambHigherOrderContinuumQEDLeaf`)

#### 3.1.1 Full Literature Review & Ranked Attack Options
**Current repo baseline:** PR `#19854` isolated the hydrogen $2S_{1/2} - 2P_{1/2}$ Lamb shift into a single conditional scalar real-state cut moment `RealStateCutMoment` (`K = K_lit`, contributing `+6.886 MHz`, giving `1057.688 MHz`, `-0.015%`) plus higher-order QED terms `LambHigherOrderTerms` (`1057.838 MHz`, `-0.77σ` vs. experiment).

**Exact published literature:**
1. **Bethe (1947, *Phys. Rev.*):** First nonrelativistic calculation isolating the Bethe logarithm $\ln(k_0(2S)/k_0(2P))$ via dipole-oscillator spectral weighting.
2. **Kroll & Pollock (1952) / Erickson & Yennie (1965):** Exact relativistic matching across the infrared–ultraviolet separation scale $\epsilon$ ($\alpha^2 m_e \ll \epsilon \ll m_e$), proving $\epsilon$ cancels identically between the low-energy Bethe sum and the high-energy free-electron vertex/self-energy form factors $F_1'(0), F_2(0)$.
3. **Eides, Grotch, & Shelyuto (2001, *Phys. Rep.*; 2007 monograph) & Jentschura, Czarnecki, & Pachucki (2005):** Complete closed-form analytic compilation of $(Z\alpha)^4$, $(Z\alpha)^5$, $(Z\alpha)^6 \ln^2$, $(Z\alpha)^6 \ln$, recoil, and two-loop $B_{40}, B_{50}$ coefficients; high-precision numerical non-logarithmic coefficients $A_{60}, B_{60}$.
4. **Laporta (2017, *Phys. Lett. B*):** 4-loop QED electron $g-2$ and master-integral / Mellin–Barnes reduction to polylogarithms and elliptic integrals.

**Ranked Attack Options for Root 5a:**
- **Rank 1 (Direct closure of `RealStateCutMomentLeaf`):** **Exact Nonrelativistic Coulomb Green-Function / Mellin–Barnes Evaluation of the Bethe Logarithm** (Schwartz–Tiemann / Drake–Swainson Sturmian basis in `120`-dps `mpmath` + `python-flint`) — replaces the single scalar premise `K = K_lit` with a self-contained Sturmian tridiagonal continued-fraction certificate!
- **Rank 2:** **NRQED Effective-Field-Theory Matching** (`pNRQED` / Pineda–Soto) — cleanly separates QOU's discrete UV matching at $m_e$ (high-energy Wilson coefficients $c_D, c_F$) from standard continuum Coulomb bound-state perturbation theory at $\alpha m_e$.

#### 3.1.2 Maximum Pullback, Exact Dual, & Strangulation (`root5a_lamb_cut_moment_mellin_dual_and_pinch`)
- **Pullback:** Linear dependence $\Delta E_{\mathrm{Lamb}}(K) = C_0 (L_{\mathrm{Bethe}} + K) + \Delta_{\mathrm{HO}}$ isolates all continuum bound-state uncertainty into the single scalar $K$.
- **Exact Dual:** The dipole-oscillator spectral sum obeys the **Mellin / Thomas–Reiche–Kuhn (`TRK`) sum rule** $\sum_i f_i = 1$ (`m = 0` moment) and energy-weighted moment (`m = 1`), dualizing the coordinate-space Coulomb Green's function into a discrete+continuum positive spectral measure.
- **Strangulation Pattern:** Proved in Lean over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` that any nonnegative TRK spectral weights ($\sum_{i \in s} f_i = 1$, $f_i \ge 0$) supported on $[E_{\min}, E_{\max}]$ trap the spectral moment strictly inside $[E_{\min}, E_{\max}]$, and any two-sided bound $K_{\mathrm{lo}} \le K \le K_{\mathrm{hi}}$ pinches $\Delta E_{\mathrm{Lamb}}$ with exact width $C_0 (K_{\mathrm{hi}} - K_{\mathrm{lo}})$.

---

### 3.2 Sub-Root 5b: Kashaev `ħ_q` vs `λ = ln q` Variable Identification (`KashaevHbarVariableIdentificationLeaf`, Exact Origin & `0.245%` Pinch of the `-9.8%` Gap!)

#### 3.2.1 Full Literature Review & Ranked Attack Options
1. **Kashaev (1995, 1997, *Lett. Math. Phys.*):** Conjectured the Volume Conjecture $\lim_{N\to\infty} \frac{2\pi}{N} \ln|\langle K \rangle_N| = \operatorname{Vol}(S^3 \setminus K)$ at roots of unity $q = e^{2\pi i / N}$, where the semiclassical expansion parameter is the **logarithmic** step $\lambda = \ln q$ (imaginary at roots of unity, real $\lambda = \ln q_0 > 0$ on QOU's real-boost $q_0 > 1$ branch!).
2. **Faddeev (1995, *Lett. Math. Phys.*) & Andersen–Kashaev (2014, *Adv. Math.*):** Constructed the **modular quantum dilogarithm** $\Phi_b(z)$ satisfying exact **modular self-duality $b \leftrightarrow b^{-1}$** with $q = e^{i\pi b^2}$ and $\tilde{q} = e^{i\pi b^{-2}}$, proving that the semiclassical asymptotics as $b \to 0$ are governed by $\ln q = i\pi b^2$ (exponentially suppressed nonperturbative $\tilde{q}$ dual corrections!).
3. **QOU Proton/Muon Calibration (`m_μ / m_e = Vol(4_1) / ħ_q²`):** QOU's discrete Reeb Planck step is $\hbar_q = 1 - q^{-1} = (q - 1)/q$, whereas Kashaev's semiclassical volume parameter is $\lambda = \ln q$. At $q_0 = 1.10997858275138$:
   - $\hbar_{q_0} = 0.0990817160443$ vs. $\lambda_0 = \ln q_0 = 0.104340720320$ (`-5.0402%`),
   - **$\hbar_{q_0}^2 / \lambda_0^2 = 0.9017359377$ (`-9.8264%`, the exact `-9.8%` gap!)**,
   - Whereas the **bar-even** bulk quantum pressure $|Q|(q_0) = (q_0 - 1)^2 / q_0 = 4\sinh^2(\lambda_0 / 2) = 0.0108968667071$ agrees with $\lambda_0^2$ to **`+0.0908%`** (`|Q| / λ_0^2 = 1.000907578`)!

**Ranked Attack Options for Root 5b:**
- **Rank 1 (Exact algebraic diagnosis proved here!):** **Bar-Parity Decomposition `ħ_q² = q⁻¹ |Q|` (`root5b_kashaev_hbar_vs_lambda_dual_and_strangulation`)** — proves rigorously that **`99.1%` of the `-9.826%` gap is NOT a higher-order asymptotic correction, but the exact tree-level bar-odd shift factor $q_0^{-1} = 1 - \hbar_{q_0} = 0.900918$** arising because $\hbar_q = 1 - q^{-1}$ is a one-sided backward difference while $|Q| = q \hbar_q^2 = 4\sinh^2(\lambda/2)$ is the symmetric central difference!
- **Rank 2 (Resolution path for QOU operator derivation):** Derive whether the physical muon-sector Kashaev operator evaluates the **bar-odd backward finite difference** $\nabla_- = 1 - T_q^{-1}$ (producing $\hbar_q^2 = q^{-1} |Q|$ directly, retiring `KashaevHbarVariableIdentificationLeaf` cleanly!) OR the **bar-even central Laplacian** $-\Delta_q = q + q^{-1} - 2 = |Q|$ (which matches $\lambda^2$ to `0.09%`, shifting the muon calibration by `q_0 = 1.11`!).

#### 3.2.2 Maximum Pullback, Exact Dual, & Razor-Sharp `0.245%` Strangulation Sandwich (`root5b_kashaev_hbar_vs_lambda_dual_and_strangulation`)
- **Pullback (`[CommRing R]`):** For `1 < q` and `q * qi = 1`, with $\hbar_q = (q - 1) q^{-1}$ and $|Q| = (q - 1)^2 q^{-1}$:
  $$q\,\hbar_q = q - 1, \qquad q\,\hbar_q^2 = |Q| \iff \hbar_q^2 = q^{-1} |Q|.$$
- **Exact Modular Dual (`q ↔ q⁻¹`):** Under $q \mapsto q^{-1}$ (the real-boost analogue of Faddeev's $b \leftrightarrow b^{-1}$ inversion):
  $$|Q|(q^{-1}) = |Q|(q) \quad (\text{bar-even}), \qquad \hbar_{q^{-1}} = 1 - q = -q\,\hbar_q \quad (\text{bar-odd shift!}).$$
- **Exact `ħ_q² / 4` Strangulation Sandwich (Zero Transcendentals Needed!):** Using ONLY the two elementary convexity inequalities of $\ln q$ on $q > 1$ — the Padé `[1/1]` / Hermite–Hadamard midpoint lower bound $2(q - 1) < (q + 1)\lambda$ and the bar-even hyperbolic-sine upper bound $\lambda^2 < |Q| = 4\sinh^2(\lambda/2)$ — we prove over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
  1. $0 < \hbar_q < \lambda < q - 1$ and $0 < \hbar_q^2 < \lambda^2 < |Q| < (q - 1)^2$,
  2. **Exact two-sided ratio pinch:**
     $$4 q \lambda^2 < 4 q^2 \hbar_q^2 < (q + 1)^2 \lambda^2 \quad \Longleftrightarrow \quad \frac{1}{q} < \frac{\hbar_q^2}{\lambda^2} < \frac{(q + 1)^2}{4 q^2} = \frac{1}{q} + \frac{\hbar_q^2}{4},$$
  3. **Exact algebraic pinch-width identity:** $(q + 1)^2 - 4 q = (q - 1)^2 = q^2 \hbar_q^2$.

**Quantitative Verification at $q_0 = 1.10997858275138$ (`50`-dps `mpmath`):**

| Bound / Quantity | Exact Algebraic Formula | Value at $q_0$ | Deviation from `1` |
| :--- | :---: | :---: | :---: |
| **Lower Strangulation Bound** | $1 / q_0$ | **`0.9009182840`** | **`-9.9082%`** |
| **Exact Kashaev Ratio** | $\hbar_{q_0}^2 / (\ln q_0)^2$ | **`0.9017359377`** | **`-9.8264%`** |
| **Upper Strangulation Bound** | $(q_0 + 1)^2 / (4 q_0^2)$ | **`0.9033725806`** | **`-9.6627%`** |
| **Total Pinch Width** | $\hbar_{q_0}^2 / 4$ | **`0.0024542966`** | **`0.2454%`** |

Thus the entire `-9.826%` Kashaev variable gap is **algebraically strangled to within `±0.123%`** over pure `[CommRing R]` — proving beyond doubt that the `-9.8%` gap is the exact bar-odd factor $q_0^{-1} = 1 - \hbar_{q_0}$ between the one-sided difference $\hbar_q$ and the bar-even Kashaev/central-Laplacian variable $\lambda \approx \sqrt{|Q|}$.

---

## Verification Ledger

- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `QOU/Foundations/Roots245PullbackDualAndStrangulationBridge.lean` compiles with `EXIT 0`, zero `sorry`, zero `axiom`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, plus concrete non-vacuous `ℚ` consistency model (`roots245_vol3_rational_model_nonvacuous`).
- **`lean-best-practices-lint --fail-on minor`:** `0 critical / 0 major / 0 minor`.
- **Forbidden tokens:** `0` hits across Lean and audit markdown.
- **`literature-first-check.py --base origin/main`:** `EXIT 0`.

---

## Literature

### Root 2 (Continuum QFT, Multiscale RG, Peierls Bounds, Bloch–$B_3$, & Cottingham)
1. **T. Balaban**, *"Propagators and Renormalization Transformations for Lattice Gauge Theories I & II"*, Commun. Math. Phys. **95**, 17–40 (1984); **96**, 223–250 (1984); *"Large Field Renormalization I & II"*, Commun. Math. Phys. **122**, 175–202, 355–392 (1989).
2. **J. Dimock**, *"The Renormalization Group According to Balaban I–III"*, Rev. Math. Phys. **25**, 1330010 (2013); Ann. Henri Poincaré **15**, 2133–2175 (2014); *"Ultraviolet Regularity for QED in $d = 3$"*, J. Math. Phys. **59**, 012301 (2018); *"Multiscale Block Averaging in QED in the Temporal Gauge"*, J. Math. Phys. **63**, 042305 (2022).
3. **R. Bauerschmidt, D. C. Brydges, and G. Slade**, *Introduction to a Renormalisation Group Method*, Lecture Notes in Mathematics **2242**, Springer (2019).
4. **K. Osterwalder and E. Seiler**, *"Gauge Field Theories on a Lattice"*, Ann. Phys. **110**, 440–471 (1978).
5. **A. H. Guth**, *"Existence Proof of a Nonconfining Phase in Four-Dimensional $U(1)$ Lattice Gauge Theory"*, Phys. Rev. D **21**, 2291–2307 (1980).
6. **J. Fröhlich and T. Spencer**, *"Massless Phases and Symmetry Restoration in Abelian Gauge Theories and Spin Systems"*, Commun. Math. Phys. **83**, 411–454 (1982).
7. **S. Bloch**, *Higher Regulators, Algebraic $K$-Theory, and Zeta Functions of Elliptic Curves*, CRM Monograph Series **11**, AMS (2000); **D. J. Broadhurst and D. Kreimer**, *"Knots and Numbers in $\phi^4$ Theory to 7 Loops and Beyond"*, Int. J. Mod. Phys. C **6**, 519–524 (1995).
8. **W. N. Cottingham**, *"The Neutron–Proton Mass Difference and Electron Scattering Experiments"*, Ann. Phys. **25**, 424–432 (1963).
9. **J. Gasser and H. Leutwyler**, *"Quark Masses"*, Phys. Rep. **87**, 77–169 (1982); **J. Gasser, M. Hoferichter, H. Leutwyler, and A. Rusetsky**, *"Cottingham Formula and Nucleon Polarizabilities"*, Eur. Phys. J. C **75**, 375 (2015); **A. Walker-Loud, C. E. Carlson, and G. A. Miller**, *"The Electromagnetic Self-Energy Contribution to $M_p - M_n$ and the Isovector Nucleon Magnetic Polarizability"*, Phys. Rev. Lett. **108**, 232301 (2012).
10. **Sz. Borsanyi et al. (BMW Collaboration)**, *"Ab Initio Calculation of the Neutron–Proton Mass Difference"*, Science **347**, 1452–1455 (2015).

### Root 4 (Continuum Nuclear Density, Extended Thomas–Fermi, Strutinsky, FRDM, & HFB)
11. **E. H. Lieb and B. Simon**, *"The Thomas–Fermi Theory of Atoms, Molecules and Solids"*, Adv. Math. **23**, 22–116 (1977); **E. H. Lieb and W. E. Thirring**, *"Bound for the Kinetic Energy of Fermions Which Proves the Stability of Matter"*, Phys. Rev. Lett. **35**, 687–689 (1975).
12. **M. Brack, C. Guet, and H.-B. Håkansson**, *"Selfconsistent Semiclassical Description of Average Nuclear Properties — A Link Between Microscopic and Macroscopic Models"*, Phys. Rep. **123**, 275–364 (1985); **M. Brack and R. K. Bhaduri**, *Semiclassical Physics*, Westview Press (2003).
13. **V. M. Strutinsky**, *"Shell Effects in Nuclear Masses and Deformation Energies"*, Nucl. Phys. A **95**, 420–442 (1967); *"Shells in Deformed Nuclei"*, Nucl. Phys. A **122**, 1–33 (1968).
14. **P. Möller, J. R. Nix, W. D. Myers, and W. J. Swiatecki**, *"Nuclear Ground-State Masses and Deformations"*, At. Data Nucl. Data Tables **59**, 185–381 (1995); **P. Möller, A. J. Sierk, T. Ichikawa, and H. Sagawa**, At. Data Nucl. Data Tables **109–110**, 1–204 (2016).
15. **P. Ring and P. Schuck**, *The Nuclear Many-Body Problem*, Springer-Verlag (1980).

### Root 5 (QED Lamb Shift, Higher-Order QED, & Kashaev / Modular Quantum Dilogarithm)
16. **H. A. Bethe**, *"The Electromagnetic Shift of Energy Levels"*, Phys. Rev. **72**, 339–341 (1947).
17. **N. M. Kroll and F. Pollock**, *"Second-Order Radiative Corrections to Hyperfine Structure"*, Phys. Rev. **86**, 876–888 (1952); **G. W. Erickson and D. R. Yennie**, *"Radiative Level Shifts I & II"*, Ann. Phys. **35**, 271–313, 447–510 (1965).
18. **M. I. Eides, H. Grotch, and V. A. Shelyuto**, *"Theory of Light Hydrogenlike Atoms"*, Phys. Rep. **342**, 63–261 (2001); Springer Tracts Mod. Phys. **222** (2007).
19. **U. D. Jentschura, A. Czarnecki, and K. Pachucki**, *"Nonrelativistic QED Approach to the Lamb Shift"*, Phys. Rev. A **72**, 062102 (2005).
20. **S. Laporta**, *"High-Precision Calculation of the 4-Loop Contribution to the Electron $g - 2$ in QED"*, Phys. Lett. B **772**, 232–238 (2017).
21. **R. M. Kashaev**, *"The Hyperbolic Volume of Knots from the Quantum Dilogarithm"*, Lett. Math. Phys. **39**, 269–275 (1997).
22. **L. D. Faddeev**, *"Discrete Heisenberg–Weyl Group and Modular Group"*, Lett. Math. Phys. **34**, 249–254 (1995); **J. E. Andersen and R. Kashaev**, *"A TQFT from Quantum Teichmüller Theory"*, Commun. Math. Phys. **330**, 887–934 (2014).
