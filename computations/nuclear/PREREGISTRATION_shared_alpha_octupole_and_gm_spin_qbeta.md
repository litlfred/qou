# Preregistration: Shared-$(A-4)$ Discrete $\alpha$-Peel, $2\times 2$ Parity-Projected Octupole & Polar-FCC Hexadecapole Surface Harmonics, Spin-Projected Gallagher–Moszkowski Composite $Q_{\beta^-}$, and 3D `Table 3.4a` Behrens–Bühring Half-Lives (`w8a1`)

- **Date (UTC):** `2026-12-09`
- **Branch:** `claude/w8a1-qalpha-octupole-and-qbeta-sub8-20261209`
- **Backing Stage-`T2` Lean Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/SharedClusterOctupoleAlphaAndSpinProjectedBeta.lean`
- **Probe Script (to be authored after this commit):** `computations/nuclear/shared_alpha_octupole_and_gm_spin_qbeta_probe.py`
- **Output Witness:** `computations/nuclear/shared-alpha-octupole-and-gm-spin-qbeta.witness.json`
- **Calibration & Anti-Fit Policy (`STRICT`):**
  `NO FITTING, EXCEPT CAL-1/2/3` — `fitted_parameters = 0`, `selected = "none"`.
  Every continuous scale is fixed strictly by CAL-1 ($m_e$), CAL-2 (proton-pinned $q_0 = 1.1099785827513808\dots$), and CAL-3 ($m_{\pi^\pm}$), combined with standard Mayer–Jensen subshell quantum numbers $(N_{\mathrm{osc}}, l, j)$ in `CLOSURES = (0, 2, 8, 20, 28, 50, 82, 126, 184, 258)` and `CHAMBER_ORDERED_SUBSHELLS_30`, and fixed parameter-free $\Lambda_{\mathrm{FCC}}$ cluster coordinates (`build_fcc_shell_ordering`, `build_polar_valence_fcc_ordering`). All eight candidate theoretical ablation arms (`arm_0` through `arm_7`) are declared prior to probe execution and emitted side-by-side without post-hoc arm selection.

---

## 1. Exact Zero-Fit Algebraic & Physical Mechanisms

### M1. Pre-Archimedean Shared-$(A-4)$ Discrete $(2, 2)$ $\alpha$-Peel Operator & Virial Deformation Sign (`Option A1`)

Peeling an $S = T = 0$ $\alpha$-cluster $(Z, N) \to (Z - 2, N - 2)$ ($A \to A - 4$) is a finite discrete lattice difference $\Delta_{(2,2)} f(Z, N) := f(Z, N) - f(Z - 2, N - 2)$ (not an infinitesimal $\varepsilon^2 = 0$ jet):

1. **Exact $(A - 4)$ Bulk Core Cancellation (`[CommRing R]`):**
   For $Z \ge 2, N \ge 2$, $(Z - 2) + (N - 2) + 4 = Z + N = A$, so the bulk volume term $a_{\mathrm{vol}} A - a_{\mathrm{vol}}(A - 4) = 4 a_{\mathrm{vol}}$ cancels the shared $(A - 4) a_{\mathrm{vol}}$ core identically prior to Archimedean evaluation.
2. **Exact Isospin-Excess & Wigner $\mathrm{SU}(4)$ Casimir Invariance + Discrete $1/A \to 1/(A - 4)$ Symmetry Denominator Step (`[CommRing R]`):**
   Under $(Z, N) \to (Z - 2, N - 2)$, $(N - 2) - (Z - 2) = N - Z$, so both $(N - Z)^2$ and the linear-kink form $C_{\mathrm{kink}}(Z, N) = |N - Z|(|N - Z| + 4) = 4T(T+2)$ (not the $\mathrm{SU}(4)$ Casimir $T(T+4)$) (and virial $C_{\mathrm{vir}}(Z, N) = |N - Z|(|N - Z| + 2)$) are strictly invariant, while the volume denominator steps from $1/A$ to $1/(A - 4)$:
   $$
   A\,(N - Z)^2 - (A - 4)\,(N - Z)^2 = 4\,(N - Z)^2 > 0 \qquad (N \neq Z).
   $$
   In $M(Z, N) = Z m_p + N m_n - B(Z, N)$, removing a symmetric $T = 0$ $\alpha$-cluster strictly increases the daughter's neutron-excess concentration $(N - Z)/(A - 4) > (N - Z)/A$, yielding $E_{\mathrm{sym}}(A - 4, I) - E_{\mathrm{sym}}(A, I) > 0$ and driving the isotopic decrease of $Q_\alpha$ with increasing $N - Z$.
3. **Exact Discrete Coulomb Pair Peel (`[CommRing R]`):**
   $$
   Z(Z - 1) - (Z - 2)(Z - 3) = 4 Z - 6,
   $$
   capturing the exact finite-step curvature missed by $-4 Z$ first-order differentiation. We compare the double-Yukawa Davies–Nix form factor $F_{\mathrm{DN}}(\xi)$ against the `OneDensity` single-Yukawa proton-charge convolution $F_{\mathrm{Y1}}(\xi)$ at $r_{0,\pi} = \hbar c / m_{\pi^\pm}$.
4. **Equilibrium Virial Deformation Sign & Spherical-Harmonic Coordinate Conversion (`[CommRing R]`):**
   In Legendre radius coordinates $R(\theta) = R_0\bigl(1 + \sum_L \alpha_L P_L(\cos\theta)\bigr)$, Bohr–Wheeler restoring energy is $V_{\mathrm{LD}}(\alpha_L) = C_L^{\mathrm{BW}} \alpha_L^2$, where $\alpha_L = \sqrt{\frac{2L + 1}{4\pi}}\,\beta_L$ converts to spherical-harmonic deformation $\beta_L$. Balancing linear Nilsson driving against $V_{\mathrm{LD}}$ yields positive virial binding stabilization
   $$
   \delta B_{\mathrm{def}}^{(L)}(\beta_L^{\mathrm{eq}}) = +\frac{1}{2}\,\frac{2L + 1}{4\pi}\,C_L^{\mathrm{BW}}\,(\beta_L^{\mathrm{eq}})^2 > 0
   \qquad \Bigl(\frac{5}{8\pi}\text{ for }L = 2,\; \frac{9}{8\pi}\text{ for }L = 4\Bigr),
   $$
   correcting the minus-sign penalty (`- (5 / 4π) C_2 beta_2^2`) in `isobaric_qbeta_wigner_tfs_probe.py` line 844 that artificially destabilized deformed ${}^{222}\mathrm{Rn}$ and ${}^{226}\mathrm{Ra}$.

---

### M2. Smooth $C^\infty$ Parity-Projected $2\times 2$ Octupole ($\Delta l = \Delta j = 3$, $Y_{30}$) Correlation (`Option A2`)

To avoid artificial $C^0$ static mean-field cusps across transitional Rn–Ra–Th and Ba–Sm nuclei while preserving exact spherical fixed points at magic closures:

1. **$2\times 2$ Parity-Doublet Root (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`):**
   With unperturbed $\Delta N_{\mathrm{osc}} = 1, \Delta l = \Delta j = 3$ parity-doublet splitting $\Delta E_3 := 3\,E_{\mathrm{TD}}(q_0) = \tfrac{3}{2} h_0^2 m_{\pi^\pm}^2 / m_p > 0$ and cooperative proton–neutron octupole coupling $V_{\mathrm{oct}}(Z, N)$, the lower-branch ($2 E_{\mathrm{oct}}^+ \le \Delta E_3$, equivalently $E_{\mathrm{oct}}^+ \le 0$) root of $E_{\mathrm{oct}}\bigl(E_{\mathrm{oct}} - \Delta E_3\bigr) = V_{\mathrm{oct}}^2$ gives smooth correlation binding
   $$
   B_{\mathrm{oct}}(Z, N) := -E_{\mathrm{oct}}^+(Z, N) = \frac{1}{2}\!\left(\sqrt{\Delta E_3^2 + 4 V_{\mathrm{oct}}(Z, N)^2} - \Delta E_3\right) \ge 0,
   $$
   satisfying $B_{\mathrm{oct}}(Z, N) = 0 \iff V_{\mathrm{oct}}(Z, N) = 0$ and $B_{\mathrm{oct}}(Z, N) > 0$ whenever $V_{\mathrm{oct}}(Z, N) \neq 0$.
2. **Parameter-Free Mayer–Jensen Intruder Envelope & Scale:**
   In every spin-orbit intruder shell $[M_k, M_{k+1}]$ with $M_k \in \{28, 50, 82, 126, 184\}$ (oscillator index $N_{\mathrm{osc}} \in \{3, 4, 5, 6, 7\}$), the $\Delta N_{\mathrm{osc}} = 1, \Delta l = \Delta j = 3$ pair $(1(N_{\mathrm{osc}}+1)_{N_{\mathrm{osc}}+3/2},\, 2(N_{\mathrm{osc}}-2)_{N_{\mathrm{osc}}-3/2})$ has normal-partner degeneracy $n_* = 2 j_< + 1 = 2 N_{\mathrm{osc}} - 2$ ($4, 6, 8, 10, 12$ for $M_k = 28, 50, 82, 126, 184$). The smooth shell envelope peaking at $n = n_*$ and vanishing at $n = 0$ and $n = \Delta M := M_{k+1} - M_k$ is
   $$
   g_{\mathrm{oct}}(n; n_*, \Delta M) := \frac{n}{n_*}\left(\frac{\Delta M - n}{\Delta M - n_*}\right)^{(\Delta M - n_*)/n_*} \in [0, 1],
   $$
   with $g_{\mathrm{oct}} \equiv 0$ for shells below $M_k = 28$ or at magic boundaries $n \in \{0, \Delta M\}$. With $Y_{30}(0)^2 = \tfrac{7}{4\pi}$, BCS pair quantum $3 w_{\mathrm{tet}}(q_0)$, and surface-to-volume multipole scaling $A^{-1/3}$, the zero-fit cooperative surface octupole coupling is
   $$
   V_{\mathrm{oct}}(Z, N) := \frac{7}{4\pi}\,\frac{3\,w_{\mathrm{tet}}(q_0)}{A^{1/3}}\,g_{\mathrm{oct}}^{(p)}(Z)\,g_{\mathrm{oct}}^{(n)}(N).
   $$
   At ${}^{208}\mathrm{Pb}$ ($Z = 82, N = 126$) and ${}^{210}\mathrm{Po}$ ($Z = 84, N = 126$), $g_{\mathrm{oct}}^{(n)}(126) = 0 \implies B_{\mathrm{oct}} = 0$ identically; at ${}^{222}\mathrm{Rn}$ ($Z = 86, N = 136 = 126 + 10$) and ${}^{226}\mathrm{Ra}$ ($Z = 88 = 82 + 6, N = 138$), $\Delta_{(2,2)} B_{\mathrm{oct}} > 0$ selectively lowers over-exothermic $Q_\alpha$.

---

### M3. Polar-FCC Axial Hexadecapole ($Y_{40} / \beta_4^{\mathrm{FCC}}$) & $L = 4$ Bohr–Wheeler Stiffness (`Option A2 + B2`)

From the cleared fourth-order Legendre polynomial $P_{4,\mathrm{cl}}(\tilde{z}, r^2) := 35 \tilde{z}^4 - 30 \tilde{z}^2 r^2 + 3 (r^2)^2 = 8 r^4 P_4(\cos\theta)$ evaluated on the centered coordinates of `polar_by_core` (subtracting the closed-core $A_{\mathrm{core}}$ baseline ratio $\bar{p}_4(A_{\mathrm{core}})$ so $\beta_4^{\mathrm{FCC}} = 0$ identically at every closed shell $Z \in \mathrm{CLOSURES}$ or $N \in \mathrm{CLOSURES}$):
$$
\beta_4^{\mathrm{FCC}}(Z, N) := \frac{6\sqrt{\pi}}{7}\bigl(\bar{p}_4(A_{\mathrm{eff}}) - \bar{p}_4(A_{\mathrm{core}})\bigr),
\qquad
C_4^{\mathrm{BW}}(Z, A) := \max\!\Bigl(0,\; a_{\mathrm{surf}} A^{2/3} - \frac{5}{27} E_C(Z, A)\Bigr),
$$
with Nilsson hexadecapole damping scale $\beta_{4,0}(A) = \sqrt{\frac{4\pi}{9}} A^{-1/3}$, $\theta_4^2 = (\beta_{4,\mathrm{eff}} / \beta_{4,0}(A))^2$, spherical-harmonic virial binding stabilization $+\tfrac{9}{8\pi} C_4^{\mathrm{BW}} \beta_{4,\mathrm{eff}}^2$ (keeping quadrupole Strutinsky damping on $\theta_2^2$), and $Y_{40}(0)^2 = \tfrac{9}{4\pi}$ midpoint Hellmann–Feynman relaxation in the shared-$A$ isobaric operator.

---

### M4. Clebsch–Gordan & Nordheim Spherical-to-Nilsson Spin-Projected Gallagher–Moszkowski Splitting (`Option B1`) & 3D `Table 3.4a` Half-Lives (`Option B3`)

1. **Exact Landé Clebsch–Gordan Spin-Projection & Nordheim Sign Dichotomy (`[CommRing R]`):**
   For the active odd valence nucleon occupying subshell $(N_{\mathrm{osc}}, l, j = l \pm \tfrac{1}{2})$ in `CHAMBER_ORDERED_SUBSHELLS_30` at prolate Kramers pair $k = (n_{\mathrm{occ}} + 1)/2 \in \{1, \dots, j + \tfrac{1}{2}\}$ ($2\Omega = 2k - 1$):
   $$
   (2l + 1)\,\langle j = l \pm \tfrac{1}{2}, \Omega \mid 2 s_z \mid j, \Omega \rangle = \pm 2\Omega,
   $$
   with subshell-averaged magnitudes $\bar{s}_{jj}(l, l + \tfrac{1}{2}) = \frac{l + 1}{2l + 1}$ and $\bar{s}_{jj}(l, l - \tfrac{1}{2}) = \frac{l}{2l + 1}$ satisfying $(l + 1) + l = 2l + 1$.
2. **Smooth $jj$-to-Nilsson Interpolation (Sub-Centroid Control vs. Centroid + Triplet Ground-State Lowering):**
   Interpolating smoothly with quadrupole deformation $\theta_{2,\mathrm{mid}}^2$:
   $$
   \sigma_{\mathrm{proj}}(s_{jj}; \theta_{2,\mathrm{mid}}^2) := \frac{|s_{jj}| + \theta_{2,\mathrm{mid}}^2}{1 + \theta_{2,\mathrm{mid}}^2} \in \bigl[|s_{jj}|,\, 1\bigr].
   $$
   Because $(2S + 1)$-weighted spin averaging over $S = 0$ ($\boldsymbol{\sigma}_p \cdot \boldsymbol{\sigma}_n = -3$) and $S = 1$ ($\boldsymbol{\sigma}_p \cdot \boldsymbol{\sigma}_n = +1$) vanishes ($\tfrac{1(-3) + 3(+1)}{4} = 0$), $\delta_{np}^{(0)}(A) = \frac{6 w_{\mathrm{tet}}(q_0)}{A}$ is the spin-averaged centroid. We retain both signs side-by-side (`selected = "none"`):
   - **Sub-centroid spin attenuation control (`arm_6`):** $\delta_{np}^{\mathrm{sub}} = \sigma_{\mathrm{proj}}(s_z^{(2)}(p); \theta_{2,\mathrm{mid}}^2)\,\sigma_{\mathrm{proj}}(s_z^{(2)}(n); \theta_{2,\mathrm{mid}}^2)\,\frac{6 w_{\mathrm{tet}}(q_0)}{A}$.
   - **Centroid + Gallagher–Moszkowski $S = 1$ spin-triplet ground-state lowering (`arm_7`):** $\delta_{np}^{\mathrm{GM}} = \frac{6 w_{\mathrm{tet}}(q_0)}{A}\bigl(1 + \eta_{\mathrm{Nord}}\,\sigma_{\mathrm{proj}}(\bar{s}_{jj,p}; \theta_{2,\mathrm{mid}}^2)\,\sigma_{\mathrm{proj}}(\bar{s}_{jj,n}; \theta_{2,\mathrm{mid}}^2)\bigr)$, adding the $jj$-attenuated / Nilsson-restored spin-triplet attraction above the centroid (with $\eta_{\mathrm{Nord}} = 1$ for Nordheim spin-parallel `aligned_p != aligned_n` and $\eta_{\mathrm{Nord}} = \frac{1 + 2\theta_{2,\mathrm{mid}}^2}{2(1 + \theta_{2,\mathrm{mid}}^2)}$ for `aligned_p == aligned_n`).
3. **End-to-End 3D Evaluation of the 6 `Table 3.4a` Benchmark Emitters (`3H, 14C, 60Co, 90Sr, 137Cs, 210Bi`):**
   Evaluate the 3D shared-$A$ operator (`3H -> 3He` exact $K_3$ Watson–FCC Coulomb split + TFS; `14C, 60Co, 90Sr, 137Cs, 210Bi` shared-$A$ Cottingham + Wigner + LN + GM spin-projected operator, alongside `JM4` `reg12` few-body comparison) against the legacy `71.66%` (`88.47%` gs) 1D transfer-matrix baseline, and integrate 85-dps Dirac–Coulomb + Behrens–Bühring `1u` shape factor ($C_{1\mathrm{u}}(W) \propto p_e^2 \lambda_2 + q_\nu^2$ on `90Sr` $0^+ \to 2^-$ and `137Cs` $7/2^+ \to 11/2^-$ `94.70%` branch to the `0.661657 MeV` isomer, allowed GT on `3H, 14C, 60Co`, and non-unique first-forbidden `RaE` on `210Bi`) + volume FNS + Sirlin outer + QOU short-distance EW inner radiative corrections at both experimental and 3D-derived endpoints.

---

## 2. Pre-Registered Eight-Arm Zero-Fit Ablation Matrix (`selected = "none"`, `v1.2` Guardrail-5 & Signed-Nordheim Audit)

*Amendment note (`v1.2`):* (1) Retains `k_skew = 4` trans-lead Strutinsky cliff skewness (`Guardrail 5`) on the primary shared-$(A-4)$ peel arms while keeping the `sym_1h` 8-shell FCC-star surface as an explicit negative control (`arm_5`) demonstrating the `2.94 MeV` ${}^{210}\mathrm{Po}$ collapse when cubic skewness is omitted; (2) weights equilibrium hexadecapole amplitude on the $Q_\alpha$ surface by the parameter-free Bohr–Wheeler multipole compliance ratio $\frac{(5/4\pi) C_2^{\mathrm{BW}}}{(9/4\pi) C_4^{\mathrm{BW}}}$; and (3) retains Nordheim's opposite Clebsch–Gordan sign $s_{jj}(l, l - \tfrac{1}{2}) = -\frac{l}{2l + 1}$ vs. $s_{jj}(l, l + \tfrac{1}{2}) = +\frac{l + 1}{2l + 1}$ in the signed Heisenberg spin-exchange factor $\Sigma_{pn}^{\mathrm{Nord}}(\theta_2^2) = \frac{s_{jj}(p)\,s_{jj}(n) + \theta_2^2}{1 + \theta_2^2} \in [-1, 1]$ (`\delta_{np}^{\mathrm{GM}} = \frac{6 w_{\mathrm{tet}}}{A}(1 + \frac{1}{3}\Sigma_{pn}^{\mathrm{Nord}})` in `arm_7`, side-by-side with sub-centroid attenuation control `arm_6`; `fitted_parameters = 0`, `selected = "none"`).

| Arm ID | Target A ($Q_\alpha$ & $B$ Surface) | Target B (Shared-$A$ $Q_{\beta^-}$ Operator) | Purpose |
|---|---|---|---|
| `arm_0_w7a5_shared_a_baseline` | Wave-7 `#13327` `arm_10` (`TFCG`, `-y20_norm` sign trap, `DN` Coulomb) | `#13327` `arm_10` (centroid `dnp = 6 w_tet / A`, `Y1` Coulomb) | Exact baseline reproduction |
| `arm_1_shared_a4_peel_virial_y20_tfcg` | Shared-$(A-4)$ discrete peel + virial `+(5/8π) C_2 beta_2^2` (`TFCG`, `skew4_1h`, `DN`) | Same as `arm_0` | Isolates `Option A1` + $Y_{20}$-converted virial sign fix |
| `arm_2_shared_a4_plus_octupole_y30_parity_doublet` | `arm_1` + $A^{-1/3}$-scaled $2\times 2$ parity-projected $\Delta l = \Delta j = 3$ octupole $B_{\mathrm{oct}}(Z, N)$ | Same as `arm_0` | Isolates smooth $Y_{30}$ octupole lowering on ${}^{222}\mathrm{Rn}/{}^{226}\mathrm{Ra}$ |
| `arm_3_shared_a4_octupole_y30_hexadecapole_y40` | `arm_2` + compliance-weighted polar-FCC hexadecapole $\beta_4^{\mathrm{FCC}}$ & `+(9/8π) C_4 beta_{4,eq}^2` (`DN`) | `arm_0` + $L=4$ Bohr–Wheeler midpoint relaxation | Full `A1 + A2(Y30 + Y40)` on double-Yukawa $r_{0,\pi}$ |
| `arm_4_shared_a4_y1_coulomb_octupole_hexadecapole` | `arm_3` with `OneDensity` single-Yukawa Coulomb peel $F_{\mathrm{Y1}}(\xi)$ | Same as `arm_3` | Full `A1 + A2` with `OneDensity` single-Yukawa Coulomb peel |
| `arm_5_fcc_star_sym_shell_no_skew_control` | 8-shell FCC-star droplet core + `sym_1h` (`k_skew = 0`) + $Y_{30}$ octupole (`DN`) | Same as `arm_0` | Guardrail-5 control showing ${}^{210}\mathrm{Po}$ drop without $k_{\mathrm{skew}} = 4$ |
| `arm_6_gm_subcentroid_spin_attenuation_control` | `arm_4` ($A-4$ peel + $Y_{30} + Y_{40}$ + `Y1` Coulomb) | Sub-centroid orbital-$\Omega$ spin attenuation $\Pi_{\mathrm{GM}} \frac{6 w_{\mathrm{tet}}}{A}$ + $\beta_4^{\mathrm{FCC}}$ | Explicit control falsifying sub-centroid GM attenuation |
| `arm_7_gm_signed_lande_nordheim_spin_projected` | `arm_4` ($A-4$ peel + $Y_{30} + Y_{40}$ + `Y1` Coulomb) | Signed Landé–Nordheim Heisenberg GM $\frac{6 w_{\mathrm{tet}}}{A}(1 + \frac{1}{3}\Sigma_{pn}^{\mathrm{Nord}})$ + $\beta_4^{\mathrm{FCC}}$ | Full joint `A1 + A2 + B1 + B2 + B3` (`selected = "none"`) |
