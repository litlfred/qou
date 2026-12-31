# Audit: Nuclear Rotational Bands ($R_{4/2}$ Collective Triad), Superfluid Moment of Inertia ($\mathcal{J}_{\mathrm{irrot}} < \mathcal{J}_{\mathrm{exp}} < \mathcal{J}_{\mathrm{rigid}}$), & $B(E2)$ / Grodzins Product Rule

**Date:** 2026-12-30
**Status:** Certified Stage-`T2` Lean `v4.35.0` formalization + Dual-Engine `120/100/85`-dps Zero-Fit Witness
**Anti-Fit Protocol:** `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `quadrature_calls = 0`
**Lean File:** [`QOU.Nuclear.NuclearRotationalBandsSuperfluidInertiaAndGrodzinsBridge`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearRotationalBandsSuperfluidInertiaAndGrodzinsBridge.lean)
**Probe:** [`computations/nuclear/nuclear_rotational_bands_superfluid_inertia_and_grodzins_probe.py`](../../computations/nuclear/nuclear_rotational_bands_superfluid_inertia_and_grodzins_probe.py)
**Witness:** [`computations/nuclear/nuclear-rotational-bands-superfluid-inertia-and-grodzins.witness.json`](../../computations/nuclear/nuclear-rotational-bands-superfluid-inertia-and-grodzins.witness.json)

---

## 1. Executive Summary

Extending `#22007` (sharp FCC radius $r_0^{\mathrm{FCC}} = 1.172060\;\mathrm{fm}$ and $Q_0$), `#21955` ($\beta_2, \gamma$), and `#21995` (BCS pairing gap $\Delta$), this audit establishes exact Stage-`T2` algebraic theorems and `120/100/85`-dps dual-engine numerical certification across nuclear collective rotational dynamics:

1. **Stage-`T2` Lean `v4.35.0` Formalization (`10/10` Theorems, `0` Custom Axioms, `0/0/0` Lint):**
   - **Collective $R_{4/2}$ Triad & Centrifugal Stretching:** Proves over `[CommRing R]` the exact dynamical-symmetry ratios $E_4 = 2 E_2$ (`U(5)` vibrator), $2 E_4 = 5 E_2$ (`O(6)` $\gamma$-unstable Wilets–Jean / Davydov–Filippov rotor), and $3 E_4 = 10 E_2$, $E_6 = 7 E_2$ (`SU(3)` axial rigid rotor), their strict ordering $2 < 5/2 < 10/3$, and the exact centrifugal-stretching identities $10 E_2 - 3 E_4 = 840 B_{\mathrm{stretch}}$ and $7 E_2 - E_6 = 1512 B_{\mathrm{stretch}}$ proving $R_{4/2} < 10/3$ and $R_{6/2} < 7$ strictly for $B_{\mathrm{stretch}} > 0$.
   - **Rigid vs. Irrotational Inertia Bound & BCS Superfluid Bracket:** Proves over `[LinearOrder R] [IsStrictOrderedRing R]` that $0 < \mathcal{J}_{\mathrm{irrot}} < \mathcal{J}_{\mathrm{rigid}}$ strictly for all physical nuclear deformations $0 < \beta_2 < 1/2$ ($\pi > 3$), and proves that the superfluid inertia bracket $\mathcal{J}_{\mathrm{irrot}} < \mathcal{J}_{\mathrm{exp}} < \mathcal{J}_{\mathrm{rigid}}$ enforces the reversed excitation-energy hierarchy $E(2_1^+)_{\mathrm{rig}} < E(2_1^+)_{\mathrm{exp}} < E(2_1^+)_{\mathrm{irr}}$.
   - **Exact $B(E2)$ Detailed Balance & Grodzins $\beta_2^2$-Cancellation Law:** Proves $16\pi B(E2\uparrow) = 5 Q_0^2$, $16\pi B(E2\downarrow) = Q_0^2$, quadratic scaling $160000\pi^2 B(E2\uparrow) = 9 Z^2 R_0^4 \beta_2^2 (100 + 36 \beta_2)^2$, and the exact polynomial cancellation of $\beta_2^2$ yielding $2\pi f_{\mathrm{sf}} m_N A^{1/3} E(2_1^+) B(E2\uparrow) = 3 \hbar^2 r_0^2 Z^2$ (where $f_{\mathrm{sf}} = \mathcal{J}_{\mathrm{exp}} / \mathcal{J}_{\mathrm{irrot}}$) together with strict Grodzins bracketing $E_2^{\mathrm{rig}} B(E2\uparrow) < E_2^{\mathrm{exp}} B(E2\uparrow) < E_2^{\mathrm{irr}} B(E2\uparrow)$.
   - **Zero-Global-Instance Tier-2 Quarantine:** Three explicit non-class premise structures (`ENSDFRotationalBandPremise`, `BCSSuperfluidPairingInertiaPremise`, `Pritychenko2016BE2GrodzinsPremise`; `fake_retirements = 0`).

2. **Empirical Certification Across `10` Collective Landmarks (`U(5)`, `O(6)`, `SU(3)`):**
   - **Collective Triad & Centrifugal Stretching:** $^{62}\mathrm{Ni}$ locks `U(5)` at $R_{4/2} = 1.992$ (`-0.40%` from $2$), $^{194}\mathrm{Pt}$ and $^{196}\mathrm{Pt}$ lock `O(6)` at $R_{4/2} = 2.470$ and $2.465$ (`-1.2%` to `-1.4%` from $5/2$), and all `6/6` axial `SU(3)` rotors sit strictly in $(3.25, 10/3)$ with $B_{\mathrm{stretch}} > 0$ (`4.78–23.02 eV`), predicting $E(6_1^+)$ from $(E_2, E_4)$ alone to **`0.124%` median** ($^{238}\mathrm{U}$ `-0.0013%`, $^{176}\mathrm{Yb}$ `+0.0106%`).
   - **Superfluid Moment of Inertia Bracket & Zero-Fit QOU Migdal Pairing:** **`10/10` nuclei** (`6/6` axial rotors, `2/2` `O(6)`, `2/2` `U(5)`) satisfy $\mathcal{J}_{\mathrm{irrot}} < \mathcal{J}_{\mathrm{exp}} < \mathcal{J}_{\mathrm{rigid}}$ strictly; across the 6 axial rotors, $\mathcal{J}_{\mathrm{exp}} / \mathcal{J}_{\mathrm{rigid}} \in [0.455, 0.564]$ (**median `0.503`**) and $f_{\mathrm{sf}} = \mathcal{J}_{\mathrm{exp}} / \mathcal{J}_{\mathrm{irrot}}$ has **median `5.99`**. With zero free parameters, QOU's Migdal (1959) superfluid cranking formula using the Kramers tetrahedral gap $\Delta = 3 w_{\mathrm{tet}} / \sqrt{A} = 11.853 / \sqrt{A}\;\mathrm{MeV}$ predicts $E(2_1^+)$ across all 6 axial rotors to **`8.25%` median** (hitting $^{154}\mathrm{Sm}$ at **`+0.50%`** and $^{238}\mathrm{U}$ at **`-0.81%`**; vs. `27.36%` for the $2 w_{\mathrm{tet}}$ non-double-counted arm).
   - **Grodzins Universal Constancy:** Despite $E(2_1^+)$ spanning $26\times$ (`44.9` to `1,173 keV`) and $B(E2\uparrow)$ spanning $138\times$ (`0.089` to `12.30 e^2 b^2`), the normalized Grodzins product $G_{\mathrm{norm}} = E(2_1^+) B(E2\uparrow) A^{1/3} / Z^2$ stays locked at **`3.48–5.84 × 10^{-4} MeV e^2 b^2`** (axial median `4.97 × 10^{-4} MeV e^2 b^2`), strictly inside the rigid-to-irrotational bracket (`6/6` axial rotors, irrotational ceiling `27.20 × 10^{-4} MeV e^2 b^2`).

---

## 2. Certified Zero-Fit Scales & Dual-Engine Verification

| Scale / Certification Check | Value (`85`-dps certified, truncated) | Status |
| :--- | :--- | :--- |
| $q_0$ (proton anchor) | `1.1099785827513808...` | `q0Anchor = "proton"` |
| $r_0^{\mathrm{FCC}}$ | `1.1720601534302346... fm` | Zero-fit `#21923` / `#22007` |
| $\hbar\omega_0$ prefactor | `43.22663600872618... MeV` | Zero-fit FCC oscillator |
| $w_{\mathrm{tet}}$ / $\Delta_{\mathrm{Kramers}} = 3 w_{\mathrm{tet}}$ | `3.95112483...` / `11.85337449... MeV` | Zero-fit $q$-dilogarithm |
| Irrotational Grodzins ceiling $G_{\mathrm{irr}}$ | `2.720069... × 10^{-3} MeV e^2 b^2` | Exact $3 \hbar^2 r_0^2 / (2 \pi m_N)$ |
| `flint (120 dps)` vs. `mpmath (100 dps)` | `max_diff = 2.84e-83`, `ball_rad = 1.73e-117` | `0` quadrature calls, `0` raw floats |
| SymPy exact Stage-`T2` verification | `11 / 11` checks (`0` defects) | `max_stage_t2_resid = 0` |

---

## 3. Certified Results Across `10` Collective Landmarks (`ENSDF` & Pritychenko 2016)

| Nuclide | Regime | $R_{4/2}^{\mathrm{exp}}$ | $B_{\mathrm{stretch}}$ (`keV`) | $E(6_1^+)$ Err | $\mathcal{J}_{\mathrm{exp}}/\mathcal{J}_{\mathrm{rig}}$ | $f_{\mathrm{sf}} = \mathcal{J}_{\mathrm{exp}}/\mathcal{J}_{\mathrm{irr}}$ | $E(2_1^+)_{\mathrm{Migdal}}^{3w_{\mathrm{tet}}}$ (`Err`) | $B(E2\uparrow)_{\mathrm{FCC}}^{\mathrm{lin}}$ (`Err`) | $G_{\mathrm{norm}}^{\mathrm{exp}}$ (`10^{-4}`) |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{154}\mathrm{Sm}$ | `SU(3)` | `3.2546` | `0.02302` | `-0.929%` | `0.5636` | `5.996` | `0.08239` (**`+0.50%`**) | `3.968` (`-8.56%`) | `4.961` |
| $^{166}\mathrm{Er}$ | `SU(3)` | `3.2886` | `0.01285` | `-0.156%` | `0.5058` | `5.352` | `0.07184` (`-10.83%`) | `5.307` (`-8.97%`) | `5.583` |
| $^{168}\mathrm{Er}$ | `SU(3)` | `3.3092` | `0.00687` | `-0.093%` | `0.5012` | `5.423` | `0.07113` (`-10.86%`) | `5.267` (`-9.04%`) | `5.513` |
| $^{176}\mathrm{Yb}$ | `SU(3)` | `3.3099` | `0.00684` | **`+0.011%`** | `0.4549` | `5.981` | `0.07254` (`-11.68%`) | `4.842` (`-8.65%`) | `4.978` |
| $^{232}\mathrm{Th}$ | `SU(3)` | `3.2838` | `0.00872` | `-0.243%` | `0.4837` | `8.585` | `0.05217` (`+5.68%`) | `8.460` (`-8.84%`) | `3.475` |
| $^{238}\mathrm{U}$ | `SU(3)` | `3.3034` | `0.00478` | **`-0.001%`** | `0.5054` | `7.370` | `0.04455` (**`-0.81%`**) | `11.221` (`-8.77%`) | `4.045` |
| $^{194}\mathrm{Pt}$ | `O(6)` | **`2.4700`** | `1.01275` | `-45.6%` | `0.1014` | `5.791` | `0.16810` (`-48.8%`) | `1.503` (`-9.47%`) | `5.188` |
| $^{196}\mathrm{Pt}$ | `O(6)` | **`2.4652`** | `1.10269` | `-46.1%` | `0.0924` | `6.361` | `0.19282` (`-45.8%`) | `1.259` (`-8.23%`) | `4.659` |
| $^{62}\mathrm{Ni}$ | `U(5)` | **`1.9919`** | `5.61892` | `-108.1%` | `0.1870` | `5.663` | `0.87178` (`-25.7%`) | `0.0811` (`-8.85%`) | `5.269` |
| $^{110}\mathrm{Cd}$ | `U(5)` | `2.3449` | `2.32178` | `-55.9%` | `0.1292` | `5.087` | `0.36457` (`-44.6%`) | `0.3908` (`-8.46%`) | `5.840` |

**Honest Scope Boundaries (`fake_retirements = 0`):**
- The axial-rotor Migdal formula (`8.25%` median on `SU(3)` rotors) naturally underpredicts $E(2_1^+)$ in `O(6)` $\gamma$-soft ($^{194,196}\mathrm{Pt}$, `-46%` to `-49%`) and `U(5)` vibrational ($^{62}\mathrm{Ni}, ^{110}\mathrm{Cd}$) nuclei because those nuclei are non-axial / vibrational rather than rigid-axis BCS cranked rotors — as also diagnosed by the huge failure of the `SU(3)` centrifugal $E(6_1^+)$ extrapolation (`-46%` to `-108%` vs. `0.124%` on `SU(3)`).
- Linear $B(E2\uparrow)$ with $r_0^{\mathrm{FCC}} = 1.172060\;\mathrm{fm}$ systematically sits at `-8.8%` vs. Pritychenko's $B(E2\uparrow)$ because Pritychenko's $\beta_2$ is extracted with $r_0 = 1.20\;\mathrm{fm}$ and $(1.17206 / 1.20)^4 - 1 = -8.99\%$; both linear (`8.80%` median) and quadratic Bohr–Mottelson (`13.49%` median) arms are reported transparently (`selected = "none"`).

---

## 4. Verification Gates

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` `EXIT 0`; `10/10` theorems verified; `#print axioms` confirms zero custom axioms; `0` global instances; `0` forbidden tokens.
- **`lean-best-practices-lint --fail-on minor`:** `critical=0, major=0, minor=0`.
- **Precision & Static Audits:** `QOU_WITNESS_STRICT_FLOAT64=1` `EXIT 0`, `allPassed = True` (`7/7` assertions), `nonexact-compute-audit {}`, `probe-float64-guard --strict` clean, `ruff check` clean, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha`.

---

## Literature

1. **A. Bohr and B. R. Mottelson**, *Nuclear Structure, Vol. II: Nuclear Deformations* (W. A. Benjamin, 1975).
2. **L. Wilets and M. Jean**, *Surface Oscillations in Even–Even Nuclei*, Phys. Rev. **102** (1956) 788–796.
3. **A. S. Davydov and G. F. Filippov**, *Rotational States in Even Atomic Nuclei*, Nucl. Phys. **8** (1958) 237–249.
4. **A. B. Migdal**, *Superfluidity and the Moments of Inertia of Nuclei*, Nucl. Phys. **13** (1959) 655–674.
5. **S. T. Belyaev**, *Effect of Pairing Correlations on Nuclear Properties*, Mat. Fys. Medd. Dan. Vid. Selsk. **31** (1959) No. 11.
6. **L. Grodzins**, *The Uniform Behavior of Electric Quadrupole Transition Probabilities from First $2^+$ States in Even–Even Nuclei*, Phys. Lett. **2** (1962) 88–91.
7. **R. F. Casten**, *Nuclear Structure from a Simple Perspective*, 2nd ed. (Oxford University Press, 2000).
8. **B. Pritychenko, M. Birch, B. Singh, and M. Horoi**, *Tables of E2 Transition Probabilities from the First $2^+$ States in Even–Even Nuclei*, At. Data Nucl. Data Tables **107** (2016) 1–139; **ENSDF** Evaluated Nuclear Structure Data File (NNDC/BNL).
9. **QOU Corpus Upstream References:** `#21955` (multi-multipole nuclear deformation $\beta_2, \gamma$), `#21995` (nuclear BCS pairing gap & odd–even staggering), `#22007` (sharp FCC radius $r_0^{\mathrm{FCC}}$ & Bohr–Mottelson intrinsic/spectroscopic quadrupole moments).
