# Audit: Wave-6 Standard Model Row-36 Dichotomy, Multi-Loop $\bar{\theta}_{\mathrm{QCD}}$ Trace Vanishing, and `N47` Yukawa Range Drain (`qou-a43z`, `qou-hwuu`, `qou-yqvk`)

- **Date:** `2026-12-16`
- **Branch:** `claude/sm-row36-thetabar-n47-yukawa-range-2026-12-16`
- **Tracking Issue:** `#15216`
- **Beans Addressed:**
  - `qou-a43z` (*SM gap (row 36): instance or refutation / dichotomy characterization of `PhysicsSmCompletenessAgainstQouQuestion` — exclusive partition between flat IR completeness and $G_{\mathrm{SM}}$-neutral topological knot states in $\ker \rho_{G_{\mathrm{SM}}}$*)
  - `qou-hwuu` (*SM gap: radiative loop bound structure on $\bar{\theta}_{\mathrm{QCD}}$ beyond tree level — Ellis–Gaillard Hermitian trace vanishing through 2 electroweak loops and degree-6 Jarlskog commutator-cubic factorization*)
  - `qou-yqvk` (*SM gap / named choice `N47`: structural characterization of `"nuclear length = pion Compton length (rests on CAL-3)"` — Helmholtz–Yukawa pole $\mu_1 = m_\pi c / \hbar$ vs. spatial homothety dispersion bridge*)
- **Deliverables (4 net-new files only, `0` edits to existing files):**
  1. `folio/quantum-observable-universe/lean/QOU/StandardModel/Row36DichotomyThetaBarLoopAndN47Range.lean` — Stage `T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorryAx`, `0` custom axioms, `0` `Matrix`, `0` `Module`, `0` `Classical`, `0` `[Field]`, `0` `ℝ`/`ℂ`, `0` measured empirical literals).
  2. `computations/standard_model/sm_row36_thetabar_n47_probe.py` — `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` float64 literals, `0` numerical quadratures or root-finders.
  3. `computations/standard_model/sm-row36-thetabar-n47.witness.json` — generated under `QOU_WITNESS_STRICT_FLOAT64=1` in a 2-commit producer-first sequence (`0` `SELF-stale`).
  4. `docs/audits/2026-12-16-sm-row36-thetabar-n47-drain.md` — this report.

---

## 1. Part I (`qou-a43z`) — Row-36 Flat-Infrared Dichotomy & Balanced-Writhe $\ker \rho_{G_{\mathrm{SM}}}$ Skein Separation

### 1.1 Stage-`T2` `[CommRing R]` Formalization

In `QOU.StandardModel.StandardModelCompletenessAndObstructions` (`PhysicsSmCompletenessAgainstQouQuestion`), the flat-infrared mode count decomposes as
$$N_{\mathrm{IR}}^{\mathrm{QOU}} = 27 + N_{\ker} + N_{\mathrm{centre}},$$
where $27 = 12 + 15$ counts the Standard Model flat-IR gauge bosons ($8 + 3 + 1 = 12$) and chiral fermion multiplets ($3 \times 5 = 15$), $N_{\ker}$ counts surviving balanced-writhe $G_{\mathrm{SM}}$-neutral knot sectors in $\ker \rho_{G_{\mathrm{SM}}}$, and $N_{\mathrm{centre}}$ counts surviving non-Markov $Z(H_n(q))$ center observables.

`Row36DichotomyThetaBarLoopAndN47Range.lean` proves:
1. **`mirrorComposite_and_figEight_inBalancedKerGsm`:** Defining the cleared 5-component Standard Model Cartan + writhe charge tuple $(2 I_3, 3 Y, 2 C_3, 6 C_8, w)$, every mirror composite $K \# \overline{K}$ and the prime amphichiral 3-strand figure-eight braid $\beta_{4_1} = \sigma_1 \sigma_2^{-1} \sigma_1 \sigma_2^{-1}$ ($w = 1 - 1 + 1 - 1 = 0$) carry identically zero gauge and writhe charges (`inBalancedKerGsm`).
2. **`figEightClearedJones_sub_unknot_factor` & `figEight_cocenter_pos_and_monotone_of_gt_one`:** Although $4_1$ and the trivial unknot $0_1$ are indistinguishable under $\rho_{G_{\mathrm{SM}}}$, their cleared Convention-D 3-strand Hecke/Jones cocenter traces $q^2 V_{4_1}(q) = q^4 - q^3 + q^2 - q + 1$ and $q^2 V_{0_1}(q) = q^2$ satisfy
   $$q^2 V_{4_1}(q) - q^2 V_{0_1}(q) = (q - 1)^2 (q^2 + q + 1).$$
   At the classical permutation boundary $q = 1$, this cocenter gap collapses to $0$; across every locally varying substrate patch $q(x) > 1$, $(q(x) - 1)^2 (q(x)^2 + q(x) + 1) > 0$ holds strictly and grows strictly across $1 < q_1 < q_2$.
3. **`row36_ir_dichotomy_characterization_and_biconsistency`:** Proves the exclusive partition $(N_{\mathrm{IR}} = 27 \leftrightarrow N_{\ker} = 0 \wedge N_{\mathrm{centre}} = 0)$ vs. $(27 < N_{\mathrm{IR}} \leftrightarrow 0 < N_{\ker} \vee 0 < N_{\mathrm{centre}})$ and exhibits explicit models of **both** branches:
   - `Row36IrFiltration.gaugeCharacterOnly` (IR projection factoring through $\rho_{G_{\mathrm{SM}}}$): witnesses Branch I `(27, 0, 0)`;
   - `Row36IrFiltration.cocenterRetaining k c` (IR projection retaining the balanced-writhe Markov cocenter invariant $V_K(q)$ on $\ker \rho_{G_{\mathrm{SM}}}$, anchored by $4_1$): witnesses Branch II `(28 + k + c, k + 1, c)` with $N_{\mathrm{IR}} \ge 28 > 27$.

### 1.2 Varying-Patch 85-dps Cocenter Separation Benchmarks (`fitted_parameters = 0`, `selected = "none"`)

Substrate deformation $q(x) > 1$ varies locally across cosmic patches, gravitational cusps ($q(x) > q_0$), and horizon boundaries ($q(x) \to 1^+$); $q_0$ is solely our local solar/galactic ambient patch benchmark:

| Patch Regime | Local $q(x)$ (first 24 digits of 85 dps) | $V_{4_1}(q(x))$ | Cleared Cocenter Gap $q^2 V_{4_1}(q) - q^2$ |
|---|---|---|---|
| Near-horizon ($38/37$) | `1.02702702702702702702703` | `1.00213421851888573457788` | `0.00225114064373338256425142` |
| Sub-ambient ($41/37$) | `1.10810810810810810810811` | `1.03175263949899382476516` | `0.0389891796916060039665749` |
| Local ambient ($q_0$) | `1.10997858275138080759167` | `1.03280934182539968964953` | `0.0404228301155799419887171` |
| Moderate cusp ($8/7$) | `1.14285714285714285714286` | `1.05389030612244897959184` | `0.0703873386089129529362766` |
| Deep cusp ($9/7$) | `1.28571428571428571428571` | `1.19450743260267069790879` | `0.321532694710537276134944` |

- Maximum 95-dps polynomial factorization residual across all five patches: `1.404502906407659498146754824157602970974507001638254994901146636158114983002199894846e-96`.

---

## 2. Part II (`qou-hwuu`) — Multi-Loop $\bar{\theta}_{\mathrm{QCD}}$ Hermitian Trace Vanishing & Degree-6 Jarlskog Cubic

### 2.1 Stage-`T2` Operator Trace Algebra (`0` Coordinate-Array Imports)

Complementing `QOU.StandardModel.StrongCPNearestNeighborSU3` (which proved tree-level $\bar{\theta}_{\mathrm{tree}} = \arg\det(M_u M_d) = 0$ alongside $J_{\mathrm{CP}} \neq 0$ and packaged `loop_shift_jarlskog_suppressed` as a conditional field), `Row36DichotomyThetaBarLoopAndN47Range.lean` proves over arbitrary `[CommRing R]` on coordinate-free 3-generation endomorphisms `End3G R` over `GaussVal R`:

1. **`gramHerm3_isHermitian`, `sandwich_isHermitian`, & `hermitian_trace_mul_im_zero`:** Every squared-mass operator $H_q = M_q M_q^\dagger$ satisfies characteristic-free Hermiticity (`IsHermitian3`), `IsHermitian3` is closed under Jordan sandwiches $A B A$ (hence $A^2, A^3, A (B A B) A$), and every two-factor Hermitian product satisfies $(\mathrm{Tr}(A B)).\mathrm{im} = 0$ unconditionally.
2. **`yukawa_traces_im_zero_through_degree_five` (1-Loop & 2-Loop Radiative Vanishing):** For arbitrary Hermitian $H_u, H_d$, **every** cyclic flavour-trace polynomial up to total degree $d \le 5$ in $(H_u, H_d)$ (up to order $Y^{10}$ in Yukawa couplings, covering all 1-loop and 2-loop electroweak + QCD diagrams) has identically zero imaginary part:
   $$\mathrm{Im}\,\mathrm{Tr}(H_u H_d) = \mathrm{Im}\,\mathrm{Tr}(H_u^2 H_d) = \mathrm{Im}\,\mathrm{Tr}(H_u H_d^2) = \mathrm{Im}\,\mathrm{Tr}(H_u^2 H_d^2) = \mathrm{Im}\,\mathrm{Tr}(H_u H_d H_u H_d) = \mathrm{Im}\,\mathrm{Tr}(H_u^3 H_d^2) = \mathrm{Im}\,\mathrm{Tr}(H_u^2 H_d H_u H_d) = 0.$$
   In particular, the alternating degree-5 trace $\mathrm{Tr}(H_u^2 H_d H_u H_d) = \mathrm{Tr}(H_u (H_d H_u H_d) H_u)$ reduces by cyclic shift to the trace of a nested Jordan sandwich and is strictly real.
3. **`commutator_cubic_trace_decomp_and_vandermonde` & `commutator_cubic_degeneracy_vanishing_and_int_witness` (Degree-6 Ellis–Gaillard–Jarlskog Threshold):** At degree $d = 6$ ($Y^{12}$, requiring $\ge 3$ electroweak loops / 4 total loops with gluon dressing):
   $$\Delta_{\mathrm{CP}}(H_u, H_d) := \mathrm{Tr}\bigl([H_u, H_d]^3\bigr) = 3\,\mathrm{Tr}\bigl(H_u^2 H_d^2 H_u H_d - H_u^2 H_d H_u H_d^2\bigr)$$
   has identically zero real part ($(\Delta_{\mathrm{CP}}).\mathrm{re} = 0$), factors in the $H_u = \mathrm{diag}(u_0, u_1, u_2)$ eigenbasis as
   $$\mathrm{Tr}\bigl([H_u, H_d]^3\bigr) = \bigl\langle 0,\; 6 (u_0 - u_1)(u_1 - u_2)(u_2 - u_0)\,\mathrm{Im}(H_{d,12} H_{d,23} H_{d,31}) \bigr\rangle,$$
   vanishes identically whenever any two up-type eigenvalues coincide ($u_i = u_j$) or any two down-type eigenvalues coincide ($H_d = c I_3 + \delta v v^\dagger$ for arbitrary complex mixing triple $v$), and is witnessed non-zero over $\mathbb{Z}$ ($\mathrm{Im}\,\mathrm{Tr}([H_u, H_d]^3) = 72 \neq 0$).

### 2.2 95/85-dps Benchmarks at Local Ambient Patch $q_0$

- Tree-level $|\bar{\theta}_{\mathrm{tree}}|$ residual on full bi-unitary complex skew-Cayley $M_u, M_d$: `4.574404402829087423752953820427124997676542829561723115688300105681716147936611865614e-95`.
- Maximum 95-dps $|\mathrm{Im}\,\mathrm{Tr}(\cdots)|$ across all seven degree-$\le 5$ Yukawa traces: `1.116198624299096662320101121391934530714755854319139317592896331276984996002674019214e-103` (and `0` symbolically in SymPy).
- Degree-6 commutator cubic vs. $6 \prod_{i<j}(u_i - u_j)\prod_{a<b}(d_a - d_b)\,J_{\mathrm{CP}}$ relative residual (`J_CP = 4.68548522070894...e-5`): `5.903171561710853889136452751509928603030347062044120516509637841478123714163218720320e-93`.
- Degenerate down-quark ($d_0 = d_1$) commutator cubic residual: `3.406367872006520575928042972997847078597277387448545280740040073477127062996441709028e-108`.
- Perturbative Ellis–Gaillard 3-loop scale estimate $(\alpha_s/\pi)(\alpha_W/\pi)^2 |J_{\mathrm{CP}}| y_c^2$: `6.166879458015799699698676493922186074219305449652527622791113633662054740872969205413e-15` ($\ll 10^{-10}$).

---

## 3. Literature Checked

1. **J. Ellis and M. K. Gaillard (1979)**, *Strong and weak CP violation*, Nucl. Phys. B **150**, 141–162 — vanishing of 1-loop and 2-loop electroweak radiative shifts to $\bar{\theta}_{\mathrm{QCD}}$, 3-loop finite renormalization structure, and 4-loop ($\alpha_s \alpha_W^2$) logarithmic divergence structure when tree-level $\bar{\theta} = 0$ is fixed by a symmetry/structural boundary condition.
2. **C. Jarlskog (1985)**, *Commutator of the quark mass matrices in the Standard Electroweak Model and a measure of maximal CP nonconservation*, Phys. Rev. Lett. **55**, 1039–1042 — factorization $\det[H_u, H_d] = \tfrac{1}{3}\mathrm{Tr}([H_u, H_d]^3) = 2 i \prod_{i<j}(m_{u_i}^2 - m_{u_j}^2)\prod_{a<b}(m_{d_a}^2 - m_{d_b}^2)\,J_{\mathrm{CP}}$ and 6-quark non-degeneracy theorem.
3. **I. B. Khriplovich (1986)**, *Quark electric dipole moments and induced $\theta$ term in the Kobayashi–Maskawa model*, Phys. Lett. B **173**, 193–196 (Yad. Fiz. **44**, 1019) — leading QCD-dressed multi-loop CP-odd quark/theta amplitude proportional to $\alpha_s G_F^2 J_{\mathrm{CP}}$.
4. **C. Vafa and E. Witten (1984)**, *Parity conservation in QCD*, Phys. Rev. Lett. **53**, 535–536 — vacuum energy minimization at $\bar{\theta}_{\mathrm{QCD}} = 0$ for positive real fermion mass determinants.
5. **H. Yukawa (1935)**, *On the interaction of elementary particles. I*, Proc. Phys.-Math. Soc. Jpn. **17**, 48–57; and **H. J. Krappe, J. R. Nix, and A. J. Sierk (1979)**, *Unified nuclear potential for heavy-ion elastic scattering, fusion, fission, and ground-state masses and deformations*, Phys. Rev. C **20**, 992–1013 — static radial Helmholtz–Yukawa Green's pole $\mu = m_\pi c / \hbar$ and folded-Yukawa dimensionless radius $x = R / a$.

---

## 4. Part III (`qou-yqvk` / Named Choice `N47`) & Honest Scope-(a)/(b) Classification

### 4.1 Structural Characterization of `N47` (`"nuclear length = pion Compton length (rests on CAL-3)"`)

From exact SI defining rationals ($h, c, e$ in CODATA 2022), $\hbar c = 197.326980459302465890894\dots\;\mathrm{MeV\cdot fm}$, giving from `CAL-3` ($m_{\pi^\pm} = 139.57039\;\mathrm{MeV}$):
- Pion reduced Compton length $\bar{\lambda}_\pi = \hbar c / m_\pi = 1.41381693107902375203576\dots\;\mathrm{fm}$ (`> \bar{\lambda}_K = 0.39970868\dots\;\mathrm{fm} > \bar{\lambda}_{\mathfrak{p}} = 0.21030891\dots\;\mathrm{fm}$);
- Strand-pair ($p = 2$, `StrandPairBondRange`) Yukawa bond range $a_2 = \bar{\lambda}_\pi / 2 = 0.70690846553951187601788\dots\;\mathrm{fm}$;
- Close-packed nuclear spacing $d = \tfrac{3}{2}\bar{\lambda}_\pi = 2.12072539661853562805364\dots\;\mathrm{fm}$.

`Row36DichotomyThetaBarLoopAndN47Range.lean` proves:
1. **`pion_lightest_meson_longest_compton_range` & `n47_dimensionless_yukawa_invariants_and_fcc_gap`:** Under `CAL-1/2/3` (`0` fourth empirical constant), the lightest meson (`CAL-3`) uniquely controls the longest Compton screening tail ($\lambda_{\mathfrak{p}} < \lambda_K < \lambda_\pi$), $\bar{\lambda}_\pi$ cancels identically out of all dimensionless strong-contact invariants ($3 a_2 = d$, $\mu_2 d = 3$, $x_2(A) = \mu_2 R(A) = 2 A^{1/3}$), and the $D_3$ FCC close-packed lattice separates all 6 fundamental $K_4$ $\alpha$-tetrahedron edges ($2 s^2$) from octahedral cross-diagonals ($4 s^2$) across $2 s^2 < 3 s^2 < 4 s^2$.
2. **`n47_spatial_homothety_invariance_vs_energy_scaling` (Why `N47` Remains an Honest Adopted Bridge on the `N`-Table):** Rescaling spatial nuclear lengths $(a_2, d, R) \mapsto (\kappa a_2, \kappa d, \kappa R)$ (`\kappa \mu_2' = \mu_2`) by any $\kappa > 0$ preserves **every** dimensionless strong-interaction Yukawa product (`7.49e-96` residual at $\kappa = 8/7$), while shifting inverse-length Coulomb energies ($E_C(^{16}\mathrm{O}) = 13.5808\;\mathrm{MeV}$ shifts by $1.6976\;\mathrm{MeV}$ at $\kappa = 8/7$) unless $\kappa = 1$. Thus `N47` ($\kappa = 1$) cannot be derived from dimensionless Hecke/folded-Yukawa ratios alone: it is sharply characterized as the static $E = 0$ relativistic dispersion identification $p^2 = -\hbar^2 \mu_1^2 \leftrightarrow E^2 - p^2 c^2 = m_\pi^2 c^4$ equating the spatial Yukawa pole $\mu_1$ with `CAL-3`'s mass eigenvalue $m_\pi c / \hbar$.

### 4.2 Summary of Remaining Conditional Premises

- **`qou-a43z` (Row 36):** Both branches `(27, 0, 0)` and `(28 + k + c, k + 1, c)` are proved bi-consistent; collapsing `PhysicsSmCompletenessAgainstQouQuestion` to a global instance requires an explicit dynamical IR mass-gap / decoupling theorem on $\ker \rho_{G_{\mathrm{SM}}}$.
- **`qou-hwuu` ($\bar{\theta}_{\mathrm{QCD}}$ loops):** Exact vanishing of all degree-$\le 5$ Hermitian Yukawa traces and degree-6 Jarlskog commutator-cubic factorization are proved unconditionally over `[CommRing R]`; numerical smallness of $\bar{\theta}_{\mathrm{eff}}$ at the IR neutron-EDM scale remains conditional on UV boundary renormalization preserving the tree-level nearest-neighbor skew-Cayley reality condition at $\Lambda_{\mathrm{UV}}$ (without arbitrary finite UV counterterms).
- **`qou-yqvk` (`N47`):** Zero-fourth-parameter reduction to `CAL-3` and homothety non-derivability from dimensionless strong ratios are proved at Stage `T2`; retiring `N47` from `intro-named-choices.md` awaits an unconditional derivation of the relativistic spatial propagator pole $\hbar \mu_1 = m_\pi c$ from discrete Reeb/skein dynamics.
