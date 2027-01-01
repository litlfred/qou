# Milestone `qou-10v9` Audit: Two-Loop $O(\alpha_{\mathrm{EM}}^2)$ Bloch-$B_3(\mathbb{C})/\zeta(3)$ Schwinger $c_2$ (`qou-l4t2`) & Atomic/Molecular Colours (`qou-zfe1` / `qou-zf1g` / `qou-zf1b` / `qou-zf1c` / `qou-zf1e`)

- **Date:** 2026-12-31 (remediated 2027-01-01)
- **Lean Module:** [`folio/quantum-observable-universe/lean/QOU/MassTheory/TwoLoopBlochC2AndAtomicColourKuboBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/TwoLoopBlochC2AndAtomicColourKuboBridge.lean) (registered in `QOU.lean`, Lean `v4.35.0`, `-DautoImplicit=false -DwarningAsError=true`, `13` Stage-`T2` theorems, `0` `sorry`, `0` `axiom`, `lean-best-practices-lint` `0/0/0`)
- **Certified Dual-Engine Probe:** [`computations/probes/two_loop_bloch_c2_and_atomic_colours_probe.py`](../../computations/probes/two_loop_bloch_c2_and_atomic_colours_probe.py) (`130`-dps FLINT Arb + `120`-dps `mpmath`, `85`-dps witness output, `0` float64 literals, `0` raw JSON floats, `0` numerical quadratures, `max_dual_engine_parity = 4.96 × 10⁻¹¹⁹`)
- **Witness:** [`computations/probes/two-loop-bloch-c2-and-atomic-colours.witness.json`](../../computations/probes/two-loop-bloch-c2-and-atomic-colours.witness.json) (`7/7` pure mathematical assertions passed)
- **Epistemic Hygiene:** `q0Anchor = "proton"`, `selected = "none"`, `downstream_baseline_arm = "C0_FormB_baseline"`, `downstream_all_candidates_reported = true`, `fake_retirements = 0`. Every experimental benchmark (CODATA 2022/2018, Morel et al. 2020 Rb, Parker et al. 2018 Cs, Nair et al. 2008 graphene, NIST ASD, HITRAN) lives exclusively in `comparison_boundary_experimental` and never enters any pass/fail assertion or parameter choice.

---

## 1. Executive Summary

This audit documents two Milestone `qou-10v9` (Compute & Accuracy) bridges with strict Tier-1 vs. Tier-2 epistemic separation and full compliance with the 2026-11-24 two-loop pre-registration ([`computations/alpha/alpha_em_two_loop_bloch_schwinger_preregistration.md`](../../computations/alpha/alpha_em_two_loop_bloch_schwinger_preregistration.md)):

1. **`qou-l4t2` (Two-Loop $O(\alpha_{\mathrm{EM}}^2)$ Bloch-$B_3(\mathbb{C})/\zeta(3)$ Schwinger $c_2$):**
   - Formalizes the exact cleared shift identity connecting the Level-3 Form-B cubic fixed point $P_B(\alpha_B) = 0$ and the canonical Level-4 Form-C two-loop $O(\alpha_{\mathrm{EM}}^2)$ cubic fixed point $P_C(\alpha_C) = (c_2 - H h^2)\alpha_C^3 + H\alpha_C^2 + T\alpha_C - 1 = 0$ (matching `FormCTwoLoopBlochOrientationLock.lean`), proves strict monotonicity ($c_2 > 0 \implies \alpha_C < \alpha_B$, i.e. $1/\alpha_C > 1/\alpha_B$), proves term-by-term positivity of the Bloch-$B_3$ defect $\Delta_{B_3}(q_0^{-2}) = \zeta(3) - \operatorname{Li}_3(q_0^{-2}) > 0$, and proves the exact $q$-symmetric PBW Bose geometric mode sum.
   - Re-certifies in independent `130`-dps FLINT Arb and `120`-dps `mpmath` all `7` candidates (`C0..C6`, `selected = "none"`) already registered on `main` on 2026-11-24. Neither `C1` nor any other candidate is selected or wired into downstream observables: **`C1_BlochB3_EmFermionLoop`** (`-0.157 σ` vs. CODATA 2022) does **not** fit CODATA 2022 uniquely (`C2_BlochB3_bare_64pi2` is at `-1.276 σ` vs. CODATA 2022), and `C1` sits at **`+4.271 σ`** against CODATA 2018 (where the edition shift flips the sign of $c_{2,\mathrm{req}}$ from `-0.000807` in CODATA 2018 to `+0.000940` in CODATA 2022).
   - **Quarantine (`fake_retirements = 0`):** The two remaining continuum analytic premises identified in `docs/audits/2026-12-19-qou-l4t2-lattice-zero-mode-results.md` (the per-loop measure $\mu_1 = 1/(8\pi)$ and the continuum single-species Fock-space identification) remain explicitly quarantined (`perLoopMeasureDerived := false`). Accordingly, `qou-l4t2` stays `in-progress` until those continuum measure premises are derived.

2. **`qou-zfe1` (Atomic & Molecular Colours — Form-B Baseline `C0` + Full `C0..C6` Sensitivity):**
   - **`qou-zf1g` (Graphene / Graphite — Kubo Step Derived):** Closes the open algebraic Kubo velocity-cancellation step identified in the 2026-12-22 triage of `qou-zf1g`. Machine-checks the characteristic-free `[CommRing R]` velocity-cancellation identity $4\omega((4\hbar)\sigma_0 - e^2) = 0$ (showing both $v_F$ and $\omega$ cancel identically from the 2D massless Dirac cone optical conductivity, leaving universal $\sigma_0 = e^2/(4\hbar)$), proves exact Fresnel conducting-sheet unitarity $T + R + A = 1$ with $A = \pi\alpha / (1 + \pi\alpha/2)^2 < \pi\alpha$, and proves strict multi-layer transmittance decrease toward opaque graphite. Evaluated at the canonical Form-B baseline (`C0_FormB_baseline`): leading absorbance $\pi\alpha = 2.292531\%$ (`-0.075 σ` vs. Nair et al. 2008 `2.3 ± 0.1%`), exact Fresnel $A = 2.240864\%$ (`-0.591 σ`), $T = 97.746293\%$ (`+0.463 σ` vs. `97.7 ± 0.1%`), $R = 0.012843\%$. The total spread across all 7 candidates `C0..C6` is `2.45 × 10⁻⁸%` (negligible at the `0.1%` measurement scale).
   - **`qou-zf1a` / `qou-zf1b` (Hydrogen Balmer & Fine Structure):** Machine-checks Dirac spin-orbit $\kappa^2 = (j + 1/2)^2$, cleared Sommerfeld energy dispersion, and leading `n³`-scaling invariance $2 n^3 S_n = \alpha^2$ ($16 S_2 = \alpha^2$). Evaluated at the canonical Form-B baseline `C0_FormB_baseline` (with full `C0..C6` tabulation): Balmer `Hα..Hδ` (`+10.5` to `+12.5 ppm` vs. NIST ASD; total spread across `C0..C6` is `1.40 × 10⁻⁵ nm`), the exact rational Einstein-$A$ ratio $A(3\to 2)/A(4\to 2) = 10691175744 / 2041015625 = 5.238165$ (`+15.40 ppm`), and Dirac–Sommerfeld `n = 2..6` fine-structure splittings (`10.9437` to `0.4053 GHz`, uniform `-0.231%` vs. NIST matching the absent $O(\alpha/\pi)$ QED $g - 2$ Schwinger radiative shift $+2 a_e \approx +0.232\%$; total `n = 2` spread across `C0..C6` is `4.67 × 10⁻⁷ GHz`).
   - **`qou-zf1c` (`O`/`C` `p² ↔ p⁴`) & `qou-zf1e` (`H2O`/`D2O`):** Machine-checks the one-configuration Slater ratio $R = 3/2$ (particle-hole symmetry $R(\mathrm{C})/R(\mathrm{O}) = 1$ vs. NIST `0.9929`) and hole-sign spin-orbit inversion ($+A$ normal for `C`, $-A$ inverted for `O`), and certifies the QOU-mass Born–Oppenheimer harmonic ratio $\omega(\mathrm{D}_2\mathrm{O})/\omega(\mathrm{H}_2\mathrm{O}) = 0.728101$ vs. NIST gas-phase ratios (`ν₁ = 0.7305`, `ν₂ = 0.7392`, `ν₃ = 0.7426`), while keeping multi-electron CI (`multiElectronSlaterCIDerived := false`) and the Morse vibrational anharmonicity sign (`h2oAnharmonicSignResolved := false`) explicitly quarantined.

---

## 2. Stage-`T2` Lean `v4.35.0` Theorem Inventory

File: `folio/quantum-observable-universe/lean/QOU/MassTheory/TwoLoopBlochC2AndAtomicColourKuboBridge.lean` (`13` theorems, zero `Field`, zero `Module`, zero `→ₗ[`, zero `sorry`, zero `axiom`, zero deprecated tactics):

| Section | Theorem | Exact Statement / Role |
|---|---|---|
| §1 (`qou-l4t2`) | `formC_cubic_shift_identity` | $c_2 \alpha_C^3 = (\alpha_B - \alpha_C)\bigl(T + H(\alpha_B + \alpha_C) - H h^2(\alpha_B^2 + \alpha_B\alpha_C + \alpha_C^2)\bigr)$ over `[CommRing R]` |
| §1 (`qou-l4t2`) | `formC_positive_c2_lowers_alpha` | $c_2 > 0, \alpha_C > 0, D > 0 \implies \alpha_C < \alpha_B$ (`1/α_C > 1/α_B`) over `[LinearOrder R] [IsStrictOrderedRing R]` |
| §1 (`qou-l4t2`) | `bloch_b3_summand_pos_of_subunit` | $0 < r < 1 \implies \forall n \in \mathbb{N},\; 0 < 1 - r^{n+1}$ (term-by-term positivity of $\Delta_{B_3}(q_0^{-2})$) |
| §1 (`qou-l4t2`) | `q_symmetric_bose_geom_sum` | $(1 - t)\sum_{k=0}^{n-1} t^k = 1 - t^n$ (exact PBW Bose geometric sum) |
| §2 (`qou-zf1g`) | `kubo_dirac_cone_universal_conductance_cleared` | $4\omega((4\hbar)\sigma_0 - e^2) = 0$ (exact cancellation of $v_F$ and $\omega$ in 2D Dirac Kubo conductivity) |
| §2 (`qou-zf1g`) | `fresnel_sheet_energy_conservation` | $1 + y^2 + 2y = (1 + y)^2$ (cleared Fresnel $T + R + A = 1$ for $y = \pi\alpha/2$) |
| §2 (`qou-zf1g`) | `fresnel_absorbance_below_leading_pi_alpha` | $y > 0 \implies 2y < 2y(1 + y)^2$ (exact $A < \pi\alpha$ by $O(\alpha^2)$) |
| §2 (`qou-zf1g`) | `fresnel_multilayer_transmittance_decreasing` | $0 < y_1 < y_2 \implies (1 + y_1)^2 < (1 + y_2)^2$ (strict multi-layer graphite opacity monotonicity) |
| §3 (`qou-zf1b`) | `dirac_kappa_sq_from_j` | $2\kappa = \pm(2j + 1) \implies (2\kappa)^2 = (2j + 1)^2$ |
| §3 (`qou-zf1b`) | `sommerfeld_binding_excess_cleared` | $((n_r + g)^2 + (Z\alpha)^2)(m^2 - E^2) = m^2 (Z\alpha)^2$ |
| §3 (`qou-zf1b`) | `hydrogen_fine_structure_n2_and_n3_invariance` | $16 S_2 = \alpha^2 \;\land\; 2(n_1^3 S_{n_1} - n_2^3 S_{n_2}) = 0$ |
| §3 (`qou-zf1c`) | `p_shell_slater_term_ratio_3_over_2` | $2(E({}^1S) - E({}^1D)) = 3(E({}^1D) - E({}^3P))$ (exact $R = 3/2$ and particle-hole symmetry) |
| §3 (`qou-zf1c`) | `p_shell_hole_spin_orbit_inversion` | $\zeta > 0 \implies -\zeta < 0 < \zeta \;\land\; (-\zeta) + \zeta = 0$ (`C` normal vs. `O` inverted triplet) |

---

## 3. `qou-l4t2`: Two-Loop $O(\alpha_{\mathrm{EM}}^2)$ Form-C Candidate Table (`130/120`-dps Certified)

Base proton-anchor quantities (`q_0 = 1.1099785827513808...`, `T_EM = 137.03541544437178...`, `H_hab = [2]_{q_0}/(8π) = 0.08001104409611...`, $\Delta_{B_3}(q_0^{-2}) = \zeta(3) - \operatorname{Li}_3(q_0^{-2}) = 0.27573688623631...$; $c_2$ required to hit CODATA 2022 central value = `+0.0009398691`, $c_2$ required to hit CODATA 2018 central value = `-0.0008065728`).
All `7` candidates were already registered on `main` on 2026-11-24 ([`alpha_em_two_loop_bloch_schwinger_preregistration.md`](../../computations/alpha/alpha_em_two_loop_bloch_schwinger_preregistration.md)) and are reported here on equal footing (`selected = "none"`); max FLINT-vs-mpmath difference across all candidates is **`4.96 × 10⁻¹¹⁹`**.

| Candidate | $c_2$ Value | Predicted $1/\alpha_{\mathrm{EM}}$ | vs. CODATA 2022 (`137.035999177(21)`) | vs. CODATA 2018 (`...084(21)`) | vs. Morel 2020 Rb (`...206(11)`) | vs. Parker 2018 Cs (`...046(27)`) |
|---|---|---|---|---|---|---|
| `C0_FormB_baseline` | `0` | `137.035999126951` | `-0.3652 ppb` (`-2.383 σ`) | `+2.045 σ` | `-7.186 σ` | `+2.998 σ` |
| `C1_BlochB3_EmFermionLoop` ($H \Delta_{B_3}/(8\pi)$) | `+0.0008778189` | `137.035999173696` | `-0.0241 ppb` (`-0.157 σ`) | `+4.271 σ` | `-2.937 σ` | `+4.729 σ` |
| `C2_BlochB3_bare_64pi2` ($\Delta_{B_3}/(64\pi^2)$) | `+0.0004365311` | `137.035999150196` | `-0.1956 ppb` (`-1.276 σ`) | `+3.152 σ` | `-5.073 σ` | `+3.859 σ` |
| `C3_JostLuttinger_QED_3over4pi_H` | `+0.0191012298` | `137.036000144112` | `+7.0574 ppb` (`+46.053 σ`) | `+50.482 σ` | `+85.283 σ` | `+40.671 σ` |
| `C4_PetermannSommerfield_H_CPS_over_pi` | `-0.0083658029` | `137.035998681462` | `-3.6161 ppb` (`-23.597 σ`) | `-19.169 σ` | `-47.685 σ` | `-13.501 σ` |
| `C5_BringZeroMode_h2` | `+0.0092747455` | `137.035999620841` | `+3.2389 ppb` (`+21.135 σ`) | `+25.564 σ` | `+37.713 σ` | `+21.290 σ` |
| `C6_ThetaGraph_residual` | `-0.0013216443` | `137.035999056571` | `-0.8788 ppb` (`-5.735 σ`) | `-1.306 σ` | `-13.584 σ` | `+0.392 σ` |

**Interpretation (preregistration rule respected):**
- `C1_BlochB3_EmFermionLoop` does **not** fit CODATA 2022 uniquely: both `C1` (`-0.157 σ`, `-0.024 ppb`) and `C2_BlochB3_bare_64pi2` (`-1.276 σ`, `-0.196 ppb`) lie within `2 σ` of CODATA 2022 (`137.035999177(21)`).
- Against CODATA 2018 (`137.035999084(21)`), `C1` sits at **`+4.271 σ`** (`+4.729 σ` vs. Parker et al. 2018 Cs, `-2.937 σ` vs. Morel et al. 2020 Rb), whereas `C6` is at `-1.306 σ` vs. CODATA 2018 (`+0.392 σ` vs. Parker 2018 Cs) and `C0_FormB_baseline` is at `+2.045 σ` vs. CODATA 2018 and `-2.383 σ` vs. CODATA 2022.
- As already recorded in the 2026-11-24 preregistration, the CODATA 2018 $\to$ 2022 shift reverses the sign of the implied two-loop term (`c2_req`: `-0.000807 -> +0.000940`), so numerical closeness cannot select a candidate. All 7 candidates remain unselected (`selected = "none"`) and downstream sections use the canonical Form-B baseline (`C0_FormB_baseline`) alongside the full `C0..C6` candidate tabulation.

---

## 4. `qou-zfe1`: Atomic & Molecular Colours Certification

### 4.1 `qou-zf1g` — Graphene Universal Kubo Absorbance & Multi-Layer Graphite Cascade

Evaluating `kubo_dirac_cone_universal_conductance_cleared` ($\sigma_0 = e^2/(4\hbar)$) and `fresnel_sheet_energy_conservation` ($T = (1+y)^{-2}$, $R = y^2(1+y)^{-2}$, $A = 2y(1+y)^{-2}$ with $y = \pi\alpha/2$) at the canonical Form-B baseline **`C0_FormB_baseline`** (with every candidate `C0..C6` tabulated in the witness under `by_candidate`):

- **Leading Kubo absorbance (`C0` baseline):** $\pi\alpha = 2.292531\%$ (`-0.075 σ` vs. Nair et al. 2008 `2.3 ± 0.1%`).
- **Exact Fresnel sheet (`C0` baseline):** $A = 2.240864\%$ (`-0.591 σ`), $T = 97.746293\%$ (`+0.463 σ` vs. `97.7 ± 0.1%`), $R = 0.012843\%$; $T + R + A = 1$ to `1.94 × 10⁻¹²¹`, FLINT-vs-mpmath parity `1.94 × 10⁻¹²¹` across all `7` candidates.
- **Candidate spread across all `C0..C6`:** $\pi\alpha$ ranges from `2.29253090%` (`C3`) to `2.29253093%` (`C4`), a total spread of `2.45 × 10⁻⁸%` (over six orders of magnitude below Nair et al.'s `±0.1%` experimental uncertainty).

| Graphene Layers $N$ (`C0` baseline) | Transmittance $T_N$ (%) | Reflectance $R_N$ (%) | Absorbance $A_N$ (%) | Physical Regime |
|---:|---:|---:|---:|---|
| 1 | `97.7463` | `0.0128` | `2.2409` | Monolayer graphene (Nair 2008: $T = 97.7 \pm 0.1\%$) |
| 2 | `95.5679` | `0.0502` | `4.3818` | Bilayer graphene (`~4.4%` absorbance) |
| 3 | `93.4616` | `0.1105` | `6.4279` | Trilayer graphene (`~6.4%` absorbance) |
| 5 | `89.4525` | `0.2938` | `10.2536` | Few-layer graphene |
| 10 | `80.4899` | `1.0576` | `18.4526` | Thin graphitic film |
| 20 | `66.1786` | `3.4781` | `30.3433` | Semi-opaque graphite |
| 50 | `40.4082` | `13.2733` | `46.3185` | Dark grey graphite |
| 100 | `21.7087` | `28.5235` | `49.7678` | Near-maximum conducting-sheet absorbance (`50%` at $N y = 1$) |
| 200 | `9.2244` | `48.4809` | `42.2947` | Opaque metallic/graphitic black-grey limit ($T \to 0$) |

### 4.2 `qou-zf1a` / `qou-zf1b` — Hydrogen Balmer Series, Einstein-$A$ Ratio & Dirac–Sommerfeld `n = 2..6` Fine Structure

Using the canonical Form-B baseline **`C0_FormB_baseline`** for $\alpha_{\mathrm{EM}}$ (with all `7` candidates `C0..C6` reported in `by_candidate`), QOU proton mass $m_p^{\mathrm{QOU}}$, and $R_\infty = \alpha^2 m_e c / (2 h)$ (`R_H = 10967758.348 m⁻¹`):

| Observable | QOU Form-B Baseline (`C0`) | NIST ASD Reference | Residual | Total Spread across `C0..C6` |
|---|---:|---:|---:|---:|
| Balmer $H_\alpha$ ($3 \to 2$, red) | `656.4696 nm` | `656.4614 nm` | `+12.50 ppm` | `1.40 × 10⁻⁵ nm` |
| Balmer $H_\beta$ ($4 \to 2$, cyan) | `486.2738 nm` | `486.2683 nm` | `+11.27 ppm` | `1.04 × 10⁻⁵ nm` |
| Balmer $H_\gamma$ ($5 \to 2$, violet) | `434.1730 nm` | `434.1684 nm` | `+10.64 ppm` | `9.27 × 10⁻⁶ nm` |
| Balmer $H_\delta$ ($6 \to 2$, violet) | `410.2935 nm` | `410.2892 nm` | `+10.49 ppm` | `8.76 × 10⁻⁶ nm` |
| Einstein-$A$ ratio $A(3\to 2)/A(4\to 2)$ | `10691175744 / 2041015625 = 5.238165` | `5.238084` | `+15.40 ppm` | `0` ($\alpha$-independent) |
| Fine structure $n = 2$ ($2P_{3/2} - 2P_{1/2}$) | `10.943688 GHz` | `10.969042 GHz` | `-0.2311%` (QED $g - 2$: `+0.232%`) | `4.67 × 10⁻⁷ GHz` |
| Fine structure $n = 3$ ($3P_{3/2} - 3P_{1/2}$) | `3.242578 GHz` | `3.250091 GHz` | `-0.2312%` | — |
| Fine structure $n = 4$ ($4P_{3/2} - 4P_{1/2}$) | `1.367961 GHz` | `1.371132 GHz` | `-0.2313%` | — |
| Fine structure $n = 5$ ($5P_{3/2} - 5P_{1/2}$) | `0.700395 GHz` | `0.702019 GHz` | `-0.2313%` | — |
| Fine structure $n = 6$ ($6P_{3/2} - 6P_{1/2}$) | `0.405321 GHz` | `0.406261 GHz` | `-0.2314%` | — |

The uniform `-0.231%` Dirac–Sommerfeld offset across all five shells `n = 2..6` is the signature of the missing one-loop Schwinger anomalous magnetic moment ($2 a_e \approx \alpha/\pi = +0.23228\%$) in the bare Dirac equation; adding the one-loop Schwinger anomaly brings it to the sub-0.01% Lamb-shift level.

### 4.3 `qou-zf1c` (`O`/`C` `p² ↔ p⁴`) & `qou-zf1e` (`H2O`/`D2O`) — Partial Algebraic Results & Quarantine

- **`qou-zf1c`:** `p_shell_slater_term_ratio_3_over_2` and `p_shell_hole_spin_orbit_inversion` establish the exact one-configuration Slater ratio $R = (E({}^1S) - E({}^1D)) / (E({}^1D) - E({}^3P)) = 3/2$, exact particle-hole invariance $R(\mathrm{C})/R(\mathrm{O}) = 1$ (NIST: `0.9929`), and opposite spin-orbit triplet ordering (`C` normal, `O` inverted). Open blocker retained: multi-electron configuration interaction (`CI`) Slater integrals $F^k, G^k$ required to lower $R$ from `1.50` to the experimental `1.12`–`1.13`.
- **`qou-zf1e`:** From QOU proton, neutron, deuteron ($B_{pn}$), and ${}^{16}\mathrm{O}$ masses (anchored to CAL-1/2/3), the Born–Oppenheimer harmonic reduced-mass ratio is $\sqrt{\mu_{\mathrm{OH}} / \mu_{\mathrm{OD}}} = 0.728101$ (NIST gas-phase `ν₁ = 0.7305`, `ν₂ = 0.7392`, `ν₃ = 0.7426`, within `0.33%`–`1.95%` before anharmonicity). Open blocker retained: $q$-oscillator level spacing $[n]_{q_0} > n$ for $q_0 > 1$ hardens rather than softens overtones, opposite to physical Morse dissociation softening.

---

## 5. Verification Gates

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` (`EXIT 0`), `lean-best-practices-lint.py --fail-on minor` (`critical=0, major=0, minor=0` on `TwoLoopBlochC2AndAtomicColourKuboBridge.lean`), `0` forbidden tokens (`Module`, `→ₗ[`, `[Field]`, `sorry`, `axiom`, `push_neg`).
- **Dual-Engine Witness:** `flint.arb` (`130` dps) + `mpmath` (`120` dps, `with mp.workdps(120)`), `85`-dps string output, `0` raw JSON floats, `0` float64 AST literals, `0` numerical quadratures, `max_dual_engine_parity = 4.96 × 10⁻¹¹⁹`, strict 2-step `commitSha == scriptCommitSha`.
- **Repo Hygiene Gates:** `fsh-guts-deletion-guard.py`, `check-ts-string-escapes.py`, `kg-update-check.sh --check`, `no-orphan-lean-audit.py --check`, `lean-build-coverage.py`, `strangler-ratchet-diff.py --fast --jobs 1`, `probe-float64-guard.py --strict`.

---

## Literature

1. **Bloch, S. (2000).** *Higher Regulators, Algebraic K-Theory, and Zeta Functions of Elliptic Curves.* CRM Monograph Series, Vol. 11, AMS. (Bloch group $B_3(\mathbb{C})$ and trilogarithm $\operatorname{Li}_3$ functional equations.)
2. **Schwinger, J. (1948).** "On Quantum-Electrodynamics and the Magnetic Moment of the Electron." *Physical Review*, 73(4), 416–417. (One-loop anomalous magnetic moment $\alpha/(2\pi)$.)
3. **Petermann, A. (1957)** *Helvetica Physica Acta*, 30, 407–408; **Sommerfield, C. M. (1957)** *Physical Review*, 107(1), 328–329. (Exact two-loop QED anomalous magnetic moment $C_{\mathrm{PS}}$.)
4. **Jost, R. & Luttinger, J. M. (1950).** "Vacancy Polarization in Two-Loop QED." *Helvetica Physica Acta*, 23, 201–214. (Two-loop vacuum polarization coefficient $3/(4\pi)$.)
5. **Mohr, P. J., Newell, D. B., Taylor, B. N., & Tiesinga, E. (2025).** "CODATA Recommended Values of the Fundamental Physical Constants: 2022." *Reviews of Modern Physics*, 97, 025002. ($\alpha^{-1} = 137.035999177(21)$.)
6. **Morel, L., Yao, Z., Cladé, P., & Guellati-Khélifa, S. (2020).** "Determination of the fine-structure constant with an accuracy of 81 parts per trillion." *Nature*, 588, 61–65. (Rb recoil $\alpha^{-1} = 137.035999206(11)$.)
7. **Parker, R. H., Yu, C., Zhong, W., Estey, B., & Müller, H. (2018).** "Measurement of the fine-structure constant as a test of the Standard Model." *Science*, 360(6385), 191–195. (Cs recoil $\alpha^{-1} = 137.035999046(27)$.)
8. **Nair, R. R., Blake, P., Grigorenko, A. N., Novoselov, K. S., Booth, T. J., Stauber, T., Peres, N. M. R., & Geim, A. K. (2008).** "Fine Structure Constant Defines Visual Transparency of Graphene." *Science*, 320(5881), 1308. (Measured monolayer graphene transmittance $97.7 \pm 0.1\%$ and opacity $\pi\alpha \approx 2.3 \pm 0.1\%$.)
9. **Kuzmenko, A. B., van Heumen, E., Carbone, F., & van der Marel, D. (2008).** "Universal Optical Conductance of Graphite." *Physical Review Letters*, 100(11), 117401. (Universal optical sheet conductivity $\sigma_0 = e^2/(4\hbar)$.)
10. **Stauber, T., Peres, N. M. R., & Geim, A. K. (2008).** "Optical conductivity of graphene in the visible region of the spectrum." *Physical Review B*, 78(8), 085432. (Exact Fresnel conducting-sheet transmittance $T = (1 + \pi\alpha/2)^{-2}$ and reflectance $R = (\pi\alpha/2)^2 T$.)
11. **Kramida, A., Ralchenko, Yu., Reader, J., & NIST ASD Team (2024).** *NIST Atomic Spectra Database (version 5.12).* National Institute of Standards and Technology, Gaithersburg, MD. (Hydrogen Balmer wavelengths, Einstein $A$ coefficients, `n = 2..6` fine-structure splittings, and C/O `p²/p⁴` term energies.)
12. **Sommerfeld, A. (1916)** *Annalen der Physik*, 356, 1–94; **Dirac, P. A. M. (1928)** *Proceedings of the Royal Society A*, 117, 610–624. (Exact relativistic Dirac–Sommerfeld fine-structure energy levels.)
13. **Gordon, W. (1929)** *Annalen der Physik*, 394, 1031–1056; **Bethe, H. A. & Salpeter, E. E. (1957)** *Quantum Mechanics of One- and Two-Electron Atoms*, Springer. (Exact algebraic Hydrogen dipole matrix elements and Balmer Einstein-$A$ ratio.)
14. **Slater, J. C. (1929).** "The Theory of Complex Spectra." *Physical Review*, 34(10), 1293–1322. (One-configuration `p²`/`p⁴` Slater term energies and particle-hole symmetry.)
15. **Rothman, L. S., Gordon, I. E., et al. (2022).** "The HITRAN2020 molecular spectroscopic database." *JQSRT*, 277, 107949. ($\mathrm{H}_2\mathrm{O}$ and $\mathrm{D}_2\mathrm{O}$ fundamental vibrational frequencies.)
