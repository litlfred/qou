# Pre-Registration: JWST Little Red Dots Differential-$q$ Redshift & Gabriel's-Horn Throat Probe (`qou-lr2s`, `LRD-1`..`LRD-5`)

**Date:** 2026-12-09  
**Bean:** `qou-lr2s` (`LRD-1`..`LRD-5`, open investigation `LRD-OI-02`)  
**Companion Stage-`T2` Lean Module:** `folio/quantum-observable-universe/lean/QOU/Observations/GabrielsHornDifferentialRedshift.lean`  
**Probe Script & Witness:** `computations/cosmology/jwst_lrd_q_throat_95dps.py` $\to$ `computations/cosmology/jwst-lrd-q-throat.witness.json`  
**Posture:** Strict zero-fit working-assumption & differential-observable probe (`NO FITTING, EXCEPT CAL-1/2/3`; `selected = none`; **zero fitted per-galaxy $\Delta q$**; owner ruling `qou-aemx` multi-arm discipline respected across Bring–Schwinger Forms A, B, and C).

---

## 1. Anti-Fit Discipline & Calibration Scope (`selected = none`)

1. **Zero new calibration constants and zero fitted per-object $\Delta q$:** The probe consumes **only** the established substrate anchor $q_0 = q_{\mathrm{proton}}$ (`q_at(105)`, `q0Anchor = "proton"`, with `q_muon_at(105)` reported alongside via `q0_comparison`). No per-galaxy throat excursion $\Delta q = q_{\mathrm{throat}} - q_0$ is fitted to any JWST Little Red Dot (LRD) spectrum (`matthee2024`, `greene2024`).
2. **`selected = none` across $\alpha_{\mathrm{EM}}(q)$ arms (`qou-aemx`):** Because the canonical two-loop electromagnetic coupling closure remains open under `qou-aemx`, the logarithmic elasticity $\kappa_\alpha(q_0) := \left.\frac{\mathrm{d}\ln \alpha_{\mathrm{EM}}(q)}{\mathrm{d}\ln q}\right|_{q_0}$ is evaluated across **all three** pre-existing zero-parameter Bring–Schwinger arms side by side with `selected = "none"`:
   - **Form A** (1-loop quadratic, $c_2 = 0$, no $h_q^2$ cubic): $\alpha_{\mathrm{EM}}^{-1}(q) = T_{\mathrm{EM}}(q) + \alpha_{\mathrm{EM}}\,H(q)$,
   - **Form B** (derived 4-topology `EmFermionLoop` cubic, `#9360`): $\alpha_{\mathrm{EM}}^{-1}(q) = T_{\mathrm{EM}}(q) + \alpha_{\mathrm{EM}}\,H(q)\,(1 - h_q^2 \alpha_{\mathrm{EM}})$,
   - **Form C** (conditional two-loop Bloch-$B_3(\mathbb{C})$ trilogarithm defect, `#9360` `C1_BlochB3_EmFermionLoop`): $\alpha_{\mathrm{EM}}^{-1}(q) = T_{\mathrm{EM}}(q) + \alpha_{\mathrm{EM}}\,H(q)\,(1 - h_q^2 \alpha_{\mathrm{EM}}) + c_{2,B_3}(q)\,\alpha_{\mathrm{EM}}^2$ with $c_{2,B_3}(q) = H(q)\,\frac{\zeta(3) - \mathrm{Li}_3(q^{-2})}{8\pi}$,
   where $T_{\mathrm{EM}}(q) = q\,[9]_q\,[10]_q + \frac{2}{3\pi}$, $H(q) = \frac{[2]_q}{8\pi}$, and $h_q = q - q^{-1}$.

---

## 2. Pre-Committed Mathematical Quantities & Precision Bar (`mp.mp.dps = 100`, $\ge 95$ dps)

All computations execute in arbitrary-precision `mpmath` at `mp.mp.dps = 100` (`>= 95` significant decimal digits, `0` IEEE-754 `float64` operations, verified by `scripts/probe-float64-guard.py --strict --diff`). Before running the probe, we pre-commit to evaluating and asserting:

1. **Exact Bring–Schwinger $\alpha_{\mathrm{EM}}(q)$ & Rydberg Logarithmic Elasticities (`LRD-OI-02`):**
   - Evaluate $\kappa_\alpha^{(X)}(q_0) = \frac{q_0}{\alpha_X(q_0)}\frac{\mathrm{d}\alpha_X}{\mathrm{d}q}(q_0)$ both by exact implicit differentiation of the defining polynomial $P_X(\alpha, q) = 0$ and by 100-dps central logarithmic finite/automatic differentiation, cross-checked to $< 10^{-85}$.
   - Verify $\kappa_\alpha^{(A)}(q_0) < 0$, $\kappa_\alpha^{(B)}(q_0) < 0$, $\kappa_\alpha^{(C)}(q_0) < 0$, and Rydberg transition-energy elasticity $\kappa_{\mathrm{Ryd}}^{(X)}(q_0) = 2\,\kappa_\alpha^{(X)}(q_0) < 0$ (`m_e` held as local unit on co-spatial ratios; conformal lapse $L$ cancels identically by `conformal_lapse_cancels_on_ratios_not_q`), establishing that an upward throat excursion $q_{\mathrm{throat}} > q_0$ lowers Rydberg photon energies ($E_{\mathrm{Ryd}}(q_{\mathrm{throat}}) < E_{\mathrm{Ryd}}(q_0)$) and therefore produces a **positive bulk Balmer redshift** $\delta z_{\mathrm{Balmer}} > 0$.
2. **Hecke 2-Strand, Backward Reeb & Spin-Orbit Differential Lever Arms:**
   - Exact Hecke 2-strand skein elasticity $\kappa_{\mathrm{Hecke}}(q_0) = \frac{D_{\ln}(h_q)}{h_q}\Big|_{q_0} = \frac{d(q_0)}{h(q_0)} = \frac{q_0 + q_0^{-1}}{q_0 - q_0^{-1}} > \frac{19}{2}$ (matching Stage-`T2` `hecke_lever_arm_gt_nine`).
   - Exact backward Reeb / reduced-quantum elasticity $\kappa_{\mathrm{Reeb}}(q_0) = \frac{1}{q_0 - 1}$.
   - Metric-independent signed differential lever arm $\Delta\kappa_{\mathrm{Hecke}-\mathrm{Ryd}}^{(X)}(q_0) = \kappa_{\mathrm{Hecke}}(q_0) - \kappa_{\mathrm{Ryd}}^{(X)}(q_0) > +23$, plus spin-orbit ribbon-twist elasticities $\kappa_{\mathrm{twist}}(\ell) = 2\ell + 1$ for $\ell \in \{0, 1, 2, 3\}$ (`ribbon_twist_spin_orbit_elasticity`).
3. **Zero-Fit $\Delta q$-Eliminated Intra-Object Slope Ratios & Pre-Fixed $\Delta q / q_0$ Diagnostic Grid:**
   - Parameter-free $\Delta q$-eliminated first-order differential redshift/velocity slope ratio
     $$R_{\mathrm{Hecke/Balmer}}^{(X)}(q_0) := \lim_{\Delta q \to 0} \frac{\delta z_{\mathrm{Hecke}}(\Delta q)}{\delta z_{\mathrm{Balmer}}^{(X)}(\Delta q)} = \frac{-\kappa_{\mathrm{Hecke}}(q_0)}{-\kappa_{\mathrm{Ryd}}^{(X)}(q_0)} = \frac{\kappa_{\mathrm{Hecke}}(q_0)}{2\,\kappa_\alpha^{(X)}(q_0)},$$
     which depends **solely** on $q_0$ (`0` free parameters, `0` per-galaxy $\Delta q$ dependence at linear order).
   - Non-perturbative evaluation on the pre-fixed diagnostic excursion grid
     $$\frac{\Delta q}{q_0} \in \{10^{-4},\; 5\times 10^{-4},\; 7.3\times 10^{-4},\; 10^{-3}\}$$
     of exact nonlinear transition shifts $\delta z_{\mathrm{Balmer}}^{(X)}$, $\delta z_{\mathrm{Hecke}}$, apparent rest-frame velocity widths $\Delta v_{\mathrm{Balmer}} = c \cdot \delta z_{\mathrm{Balmer}}$ (using exact SI $c = 299\,792.458\;\mathrm{km\,s^{-1}}$ for unit conversion only), and $q$-exponential Gabriel's-horn wing FWHM / Lorentzian-kurtosis inflation factors across throat shell depths.
   - **Phase-1 VLT/Keck Outer-Rim Quasar Constraint Guard:** Verify that on the relaxed Phase-1 outer halo rim $\Delta q / q_0 \le 10^{-6}$, the induced fine-structure variation satisfies $|\Delta\alpha_{\mathrm{EM}} / \alpha_{\mathrm{EM}}| < 10^{-5}$ (specifically $|\Delta\alpha_{\mathrm{EM}}/\alpha_{\mathrm{EM}}| \approx 6.83 \times 10^{-6} < 10^{-5}$ at the boundary $\Delta q / q_0 = 10^{-6}$, and $\le 6.83 \times 10^{-7}$ at $\Delta q / q_0 \le 10^{-7}$), consistent with VLT/Keck narrow absorption-line bounds.

---

## 3. Falsification Criteria

- If $\kappa_\alpha(q_0)$ had been positive rather than negative across Bring–Schwinger Forms A/B/C, $q_{\mathrm{throat}} > q_0$ would produce a Balmer *blueshift* rather than a redshift, falsifying the $q_{\mathrm{throat}} > q_0$ orientation.
- If two co-spatial Hecke-governed and Rydberg-governed lines in a spatially resolved JWST LRD throat fail to exhibit the fixed opposite-sign differential shift ratio $R_{\mathrm{Hecke/Balmer}}(q_0) \approx -0.703804$ (after removing common cosmological + gravitational lapse $1 + z_{\mathrm{metric}}$), the local $\Delta q$ throat-gradient mechanism is falsified without recourse to adjusting $\Delta q$.
