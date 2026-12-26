# Wave-3 Zero-Fit Nuclear Quadrupole Deformations ($\beta_2$), Intrinsic Moments ($Q_0$), $B(E2; 0_1^+ \to 2_1^+)$, Rotational Collectivity ($R_{4/2}$), & Grodzins Product Bridge

**Date:** 2026-12-25  
**Branch:** `antigravity/wave3-nuclear-quadrupole-be2-rotational`  
**Lean Companion:** [`QOU/Nuclear/Wave3QuadrupoleBE2AndRotationalBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/Wave3QuadrupoleBE2AndRotationalBridge.lean)  
**Producer Script:** [`computations/nuclear/wave3_quadrupole_be2_rotational_probe.py`](../../computations/nuclear/wave3_quadrupole_be2_rotational_probe.py)  
**Witness Artifact:** [`computations/nuclear/wave3-quadrupole-be2-rotational.witness.json`](../../computations/nuclear/wave3-quadrupole-be2-rotational.witness.json)  
**Calibration Discipline:** Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`), derived solely from $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$; all empirical data strictly isolated at the comparison boundary.

---

## 1. Executive Summary

Extending the zero-fit Wave-2 nuclear binding (`#18947`: `0.1145%` binding, `9.87 ppm` rest-mass) and nuclear charge-radius/superheavy (`#18936`: `0.628%` charge radii, `r_{0,FCC} = 1.172060 fm`, `2π`-diffuseness `a_diff = 0.706908 fm`) frameworks, this audit evaluates the **zero-fit Strutinsky–Nilsson + QOU Rayleigh–Bohr–Wheeler macroscopic–microscopic quadrupole landscape** and **Migdal (1959) superfluid moment of inertia** across `20` benchmark even–even nuclei spanning:

- **6 spherical doubly-magic closures** ($^{16}\mathrm{O}$, $^{40}\mathrm{Ca}$, $^{48}\mathrm{Ca}$, $^{90}\mathrm{Zr}$, $^{132}\mathrm{Sn}$, $^{208}\mathrm{Pb}$),
- **3 $N = 90$ shape-phase transitional nuclei** ($^{150}\mathrm{Nd}$, $^{152}\mathrm{Sm}$, $^{154}\mathrm{Gd}$),
- **6 well-deformed rare-earth axial rotors** ($^{156}\mathrm{Gd}$, $^{160}\mathrm{Dy}$, $^{164}\mathrm{Dy}$, $^{166}\mathrm{Er}$, $^{168}\mathrm{Er}$, $^{174}\mathrm{Yb}$),
- **5 well-deformed actinide axial rotors** ($^{232}\mathrm{Th}$, $^{234}\mathrm{U}$, $^{236}\mathrm{U}$, $^{238}\mathrm{U}$, $^{240}\mathrm{Pu}$).

### Key Zero-Fit Findings (`Arm A`: Walecka QHD-I RMF `C_SO^RMF` + QOU LDM + `#18936` `2π`-diffuseness $R_{\mathrm{eq}}$ + `#18947` Kramers $\Delta = 3 w_{\mathrm{tet}}/\sqrt{A}$)

1. **Exact Spherical Doubly-Magic Closures (`6/6` exact):** Every doubly-magic nucleus ($^{16}\mathrm{O}$, $^{40}\mathrm{Ca}$, $^{48}\mathrm{Ca}$, $^{90}\mathrm{Zr}$, $^{132}\mathrm{Sn}$, $^{208}\mathrm{Pb}$) yields exact equilibrium $\varepsilon_2 = 0$, $\beta_2 = 0$, $Q_0 = 0$, and $\Delta E_{\mathrm{def}} = 0.00\;\mathrm{MeV}$ under both Walecka QHD-I RMF (`Arm A`) and Kenyon–Reeb $C_K(q_0)$ (`Arm C`), matching their non-rotational empirical collectivity $R_{4/2}^{\mathrm{exp}} \in [1.058, 1.497] < 2.0$. *(Note: $^{16}\mathrm{O}$ has a $4\mathrm{p}\text{--}4\mathrm{h}$ intruder $2_1^+$ state at $6.917\;\mathrm{MeV}$ with tiny $B(E2) = 0.0040\;e^2\mathrm{b}^2$; its static ground state is spherical.)*
2. **Prolate Sign & Quadrupole Deformation Accuracy (`14/14` prolate, `7.04%` median $|\Delta\beta_2|/\beta_2$):** All `14/14` rare-earth and actinide benchmarks naturally minimize at strictly **prolate** ($\varepsilon_2 > 0$, $Q_0 > 0$) equilibria with **`7.04%` median error on $\beta_2$** (`9.50%` mean RMF / `9.12%` mean Kenyon–Reeb) and **`13.82%` median error on $B(E2; 0_1^+ \to 2_1^+)$**.
3. **Zero-Fit Grodzins Product $E(2_1^+) \cdot B(E2)$ (`4.91%` median error across all `14` deformed rotors):** Combining the zero-fit equilibrium $\varepsilon_2^*$ and `#18947` Kramers pairing gap $\Delta_{\mathrm{QOU}} = 3 w_{\mathrm{tet}} / \sqrt{A} = 11.853 / \sqrt{A}\;\mathrm{MeV}$ in Migdal's (1959) analytical superfluid cranking formula gives **`4.91%` median error on the Grodzins product** (`5.77%` mean RMF / `5.44%` mean Kenyon–Reeb) and **`15.69%` median error on $E(2_1^+)$** (`4.45%` median across the 5 mid-shell rare-earth rotors $^{160,164}\mathrm{Dy}, ^{166,168}\mathrm{Er}, ^{174}\mathrm{Yb}$; `1.31%` on sharp-surface `Arm B`).
4. **Universal Bohr–Mottelson Superfluid Bracket (`14/14`) & Collective Regime Separation (`20/20`):** All `14/14` deformed nuclei strictly obey $\mathcal{I}_{\mathrm{irrot}} < \mathcal{I}_{\mathrm{exp}}, \mathcal{I}_{\mathrm{Migdal}} < \mathcal{I}_{\mathrm{rig}}$, and the zero-fit deformation barrier $\Delta E_{\mathrm{def}}$ cleanly separates spherical magic (`0.00 MeV`, $R_{4/2} < 1.5$), $N=90$ shape-phase transitional ($R_{4/2} \in [2.93, 3.01]$), and well-deformed axial rotors ($R_{4/2} \in [3.24, 3.31]$, within `0.98%` median of the exact Bohr–Mottelson rotor limit $R_{4/2} = 10/3$).
5. **Diagnostic Ablation (`Arm A` vs `Arm B`, `Arm C`, `Arm D`, `selected = "none"`):**
   - Replacing `#18936` `2π`-diffuseness $R_{\mathrm{eq}}^2 = R_0^2 + 5 a_{\mathrm{diff}}^2$ (`Arm A`: `13.82%` $B(E2)$, `4.91%` Grodzins) with sharp-surface $R_0 = r_{0,\mathrm{FCC}} A^{1/3}$ (`Arm B`: `19.77%` $B(E2)$, `6.46%` Grodzins) cleanly isolates the physical `~12–15%` surface-diffuseness enhancement of $B(E2)$.
   - Replacing Walecka QHD-I RMF `C_SO^RMF` (`Arm A`) with Kenyon–Reeb $C_K(q_0)$ (`Arm C`) yields identical medians (`7.04%` $\beta_2$, `13.82%` $B(E2)$, `4.91%` Grodzins) across all 20 nuclei.
   - Comparing against direct `#18947` PN3 oscillator-volume minimization without Strutinsky LDM smoothing (`Arm D`: `12.54%` $\beta_2$, `21.23%` $B(E2)$) explicitly confirms Strutinsky's theorem: pure harmonic-oscillator volume conservation is $\sim 3\times$ stiffer than the true macroscopic liquid-drop surface-minus-Coulomb stiffness in actinides, whereas Strutinsky LDM separation recovers the physical actinide deformations cleanly.

---

## 2. Zero-Fit Theoretical Architecture

All parameters are fixed solely by `(Cal_e, Cal_q, Cal_pi)` (`q0Anchor = "proton"`):

1. **Stretched-Coordinate Nilsson Single-Particle Spectrum:**
   $$H(\varepsilon_2) = \hbar\omega_0(\varepsilon_2)\left[\left(N + \frac{3}{2}\right) - \frac{1}{3}\varepsilon_2 \hat{Q} - C_{\mathrm{SO}}\,\mathbf{l}\cdot\mathbf{s} - D\,(\mathbf{l}^2 - \langle\mathbf{l}^2\rangle)\right],$$
   with constant-volume frequency scaling $\omega_0(\varepsilon_2)/\omega_0(0) = \bigl((1 + \varepsilon_2/3)^2(1 - 2\varepsilon_2/3)\bigr)^{-1/3}$, axis ratio $\lambda = c/a = (1 + \varepsilon_2/3)/(1 - 2\varepsilon_2/3)$, zero-fit Walecka QHD-I RMF spin–orbit $C_{\mathrm{SO}}^{\mathrm{RMF}} = 0.067044$ (and Kenyon–Reeb cross-check $C_K(q_0) = 0.067107$), and Thomas orbit–orbit $D(q_0) = 0.022316$.
2. **Macroscopic–Microscopic Strutinsky–QOU Energy Surface:**
   $$E_{\mathrm{tot}}(Z, N; \varepsilon_2) = E_S^{(0)}(Z, N)\bigl(B_S(\varepsilon_2) - 1\bigr) + E_C^{(0)}(Z, A)\bigl(B_C(\varepsilon_2) - 1\bigr) + \bigl(\delta E_{\mathrm{sh}}^{(p)}(Z; \varepsilon_2) + \delta E_{\mathrm{sh}}^{(n)}(N; \varepsilon_2)\bigr)\,\hbar\omega_0(A),$$
   where $E_S^{(0)}(Z, N)$ and $E_C^{(0)}(Z, A)$ are the exact zero-fit QOU closed-$T_d$ FCC simplicial surface and uniform-site Coulomb energies from `#18947`, $B_S(\varepsilon_2), B_C(\varepsilon_2)$ are the exact prolate/oblate spheroid surface and Coulomb integrals, and $\delta E_{\mathrm{sh}}$ is the exact Hermite-4 ($\gamma = 1.2\hbar\omega_0$) Strutinsky shell energy computed in 105-dps `flint.arb`.
3. **Intrinsic Quadrupole Moment $Q_0$, $B(E2)$, & Diffused Charge Radius:**
   $$Q_0 = \frac{2}{5} Z R_{\mathrm{eq}}^2 \bigl(\lambda^{4/3} - \lambda^{-2/3}\bigr), \qquad R_{\mathrm{eq}}^2 = r_{0,\mathrm{FCC}}^2 A^{2/3} + 5 a_{\mathrm{diff}}^2, \qquad B(E2; 0_1^+ \to 2_1^+) = \frac{5}{16\pi} Q_0^2.$$
4. **Migdal (1959) Superfluid Moment of Inertia & Exact Grodzins Cancellation:**
   $$\mathcal{I}_{\mathrm{rig}} = \frac{1}{5} A M_N R_{\mathrm{eq}}^2 (\lambda^{4/3} + \lambda^{-2/3}), \qquad \mathcal{I}_{\mathrm{irrot}} = \mathcal{I}_{\mathrm{rig}}\left(\frac{\lambda^{4/3} - \lambda^{-2/3}}{\lambda^{4/3} + \lambda^{-2/3}}\right)^2,$$
   $$\mathcal{I}_{\mathrm{Migdal}} = \mathcal{I}_{\mathrm{rig}}\left[1 - g(\kappa) + \frac{\mathcal{I}_{\mathrm{irrot}}}{\mathcal{I}_{\mathrm{rig}}} g(\kappa)\right], \qquad \kappa = \frac{|\varepsilon_2|\hbar\omega_0}{2\Delta_{\mathrm{QOU}}}, \qquad g(\kappa) = \frac{\operatorname{arsinh}\kappa}{\kappa\sqrt{1+\kappa^2}},$$
   with zero-fit Kramers pairing gap $\Delta_{\mathrm{QOU}} = 3 w_{\mathrm{tet}} / \sqrt{A}$ (and non-double-counted $2 w_{\mathrm{tet}} / \sqrt{A}$ reported beside it). In the irrotational superfluid limit, the deformation factor $(\lambda^{4/3} - \lambda^{-2/3})^2$ cancels identically in $E_{\mathrm{irrot}}(2_1^+) \cdot B(E2) = \frac{3\hbar^2 Z^2 R_{\mathrm{eq}}^2 (\lambda^{4/3} + \lambda^{-2/3})}{4\pi A M_N}$, establishing the Grodzins scaling law $E(2_1^+) \cdot B(E2) \propto Z^2 / A^{1/3}$ from first principles.

---

## 3. Machine-Checked Stage-`T2` Lean Formalization

`QOU/Nuclear/Wave3QuadrupoleBE2AndRotationalBridge.lean` proves all structural algebraic and order identities over arbitrary `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (zero `ℝ`/`ℂ`, zero `[Field]`, zero `Classical`, zero `sorry`, zero custom axioms):
- Stretched Nilsson cleared-27 volume cubic `(3 + ε₂)²(3 - 2ε₂) = 27 - ε₂²(9 + 2ε₂)`, strict AM-GM compression, and strict prolate/oblate axis-ratio ordering;
- Exact `β₂ = 0` doubly-magic vanishing of `Q₀` and `B(E2)`, strict prolate/oblate `Q₀` sign preservation, `B(E2)(-Q₀) = B(E2)(Q₀)`, and `2π`-diffuseness radius enhancement;
- Exact Bohr–Mottelson axial-rotor ratios `3 E(4⁺₁) = 10 E(2⁺₁)` (`R₄/₂ = 10/3`), `R₆/₂ = 7`, `R₈/₂ = 12`, detailed balance `5 B(E2; 2→0) = B(E2; 0→2)`, and exact Alaga intensity ratios `7 B(E2; 4→2) = 10 B(E2; 2→0)` (`10/7`), `225/143`, `28/17`;
- Strict Bohr–Mottelson superfluid inertia bracket `ℐ_irrot < ℐ_Migdal < ℐ_rig` and energy bracket `E_rig(2⁺) < E_Migdal(2⁺) < E_irrot(2⁺)`, plus exact polynomial cancellation of `(u² - v)²` in the Grodzins product;
- Exact Rayleigh–Bohr–Wheeler cubic prolate-lowering asymmetry `ΔE_LDM(+β₂) < ΔE_LDM(-β₂)`.

---

## 4. Literature & Experimental Comparison References

1. A. Bohr and B. R. Mottelson, *Nuclear Structure, Vol. II: Nuclear Deformations*, W. A. Benjamin (1975), Ch. 4.
2. G. Alaga, K. Alder, A. Bohr, and B. R. Mottelson, *Intensity Rules for Beta and Gamma Transitions to Nuclear Rotational States*, Dan. Mat. Fys. Medd. **29** (1955), no. 9.
3. S. G. Nilsson, *Binding States of Individual Nucleons in Strongly Deformed Nuclei*, Dan. Mat. Fys. Medd. **29** (1955), no. 16.
4. V. M. Strutinsky, *Shell effects in nuclear masses and deformation energies*, Nucl. Phys. A **95** (1967), 420–442; M. Brack et al., Rev. Mod. Phys. **44** (1972), 320–405.
5. A. B. Migdal, *Superfluidity and the moments of inertia of nuclei*, Nucl. Phys. **13** (1959), 655–674.
6. L. Grodzins, *The uniform behavior of electric quadrupole transition probabilities from first $2^+$ states in even–even nuclei*, Phys. Lett. **2** (1962), 88–91.
7. S. Raman, C. W. Nestor Jr., and P. Tikkanen, *Transition probability from the ground to the first-excited $2^+$ state of even–even nuclides*, At. Data Nucl. Data Tables **78** (2001), 1–128.
8. B. Pritychenko, M. Birch, B. Singh, and M. Horoi, *Tables of E2 transition probabilities from the first $2^+$ states in even–even nuclei*, At. Data Nucl. Data Tables **107** (2016), 1–139.
9. N. Bohr and J. A. Wheeler, *The Mechanism of Nuclear Fission*, Phys. Rev. **56** (1939), 426–450.
