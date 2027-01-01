# Audit: `F24` Inner-Crust Nuclear-Pasta Phase Sequence (`Sphere → Rod → Slab → Tube → Bubble`) & `F25` Superallowed $0^+ \to 0^+$ Isospin-Breaking $\delta_C$ Radial-Overlap Scaling

**Date:** 2026-12-30
**Status:** Certified Stage-`T2` Lean `v4.35.0` formalization (`7/7` theorems, `0` custom axioms) + Dual-Engine `120/100/85`-dps Zero-Fit Witness
**Anti-Fit Protocol:** `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `quadrature_calls = 0`
**Lean File:** [`QOU.Nuclear.F24NuclearPastaAndF25SuperallowedDeltaCBridge`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/F24NuclearPastaAndF25SuperallowedDeltaCBridge.lean)
**Probe:** [`computations/nuclear/f24_nuclear_pasta_and_f25_superallowed_delta_c_probe.py`](../../computations/nuclear/f24_nuclear_pasta_and_f25_superallowed_delta_c_probe.py)
**Witness:** [`computations/nuclear/f24-nuclear-pasta-and-f25-superallowed-delta-c.witness.json`](../../computations/nuclear/f24-nuclear-pasta-and-f25-superallowed-delta-c.witness.json)

---

## 1. Executive Summary

Directly attacking the two open nuclear remainders quarantined in `#22056` (`fake_retirements = 0`), this audit proves and certifies:

1. **Stage-`T2` Lean `v4.35.0` Formalization (`7/7` Theorems, `0` Custom Axioms, `0/0/0` Lint):**
   - **`F24` Nuclear-Pasta Virial & Universal Crossing Theorems:** Proves over `[CommRing R]` / `[IsStrictOrderedRing R]` the exact cubic excess identity $r(E(r) - E(r_0)) = c_C (r - r_0)^2 (r + 2 r_0)$ for $E(r) = c_s / r + c_C r^2$, locking the Baym–Bethe–Pethick / Ravenhall–Pethick–Wilson virial theorem **`E_surf = 2 E_Coul`** ($E_{\mathrm{tot}} = 3 E_{\mathrm{Coul}} = \frac{3}{2} E_{\mathrm{surf}}$) as the unique global minimum with zero calculus; proves exact **universality of volume-fraction phase crossings** ($E_1 < E_2 \iff \Phi_1 < \Phi_2$, completely independent of surface tension $\sigma$ and proton density $n_p$); and proves exact slab particle–hole self-duality $u'^2(1-u')^2 = u^2(1-u)^2$ ($u' = 1 - u$) and strict 5-phase ordering $0 < u_{32} < u_{21} < 1 - u_{21} < 1 - u_{32} < 1$.
   - **`F25` Damgaard / Bohr–Mottelson Radial $\delta_C$ & `CVC` Universality Theorems:** Proves strict monotonicity of radial Coulomb isospin breaking in $(Z, A^{2/3})$ and exact linear isolation of shell-model configuration mixing $\delta_{C1}$ via $\mathcal{F}t_{\mathrm{full}} - \mathcal{F}t_{\mathrm{rad}} = -ft (1 + \delta_R') \delta_{C1}$.
   - **Zero-Global-Instance Tier-2 Quarantine:** Explicit non-class quarantine premise structures `F24PastaQuantumShellAndShearPremise` and `F25HardyTowner2020DeltaC1ShellPremise`.

2. **Pillar 1 — `F24` Inner-Crust Nuclear-Pasta CLDM Sequence (`0` External NV Tables):**
   - Certified `120`-dps universal volume-fraction crossings: **`u_{32} = 0.2152518...`** (`Sphere → Rod`, `resid = 9.32e-93`), **`u_{21} = 0.3549925...`** (`Rod → Slab`, `resid = 7.32e-103`), **`1 - u_{21} = 0.6450075...`** (`Slab → Tube`), and **`1 - u_{32} = 0.7847482...`** (`Tube → Bubble`, `slab_self_duality_resid = 0`).
   - Evaluated strictly from QOU's zero-fit symmetric surface tension **`σ_0^QOU = 1.03561 MeV/fm²`** (`r_0^FCC = 1.172060 fm`, `ρ_0^FCC = 0.1483 fm^{-3}`), confirming all `5/5` ground-state phase winners across the inner-crust pasta window (`n_B ≈ 0.056–0.10 fm^{-3}`, transitions `n_{32} = 0.0620 fm^{-3}`, `n_{21} = 0.0732 fm^{-3}`) and the exact Pethick–Potekhin (1998) shear-modulus hierarchy **`μ_sphere (5.39 × 10^{30}) > μ_rod (2.48 × 10^{30}) > μ_slab = 0 dyn/cm²`**.

3. **Pillar 2 — `F25` Superallowed $0^+ \to 0^+$ $\delta_C$ & `15`-Emitter `CVC` $\mathcal{F}t$ Universality (`Hardy–Towner 2020`):**
   - Across all `15` precision Hardy–Towner (2020) emitters ($^{10}\mathrm{C}$ to $^{74}\mathrm{Rb}$), raw experimental `ft` has **`stdev = 12.453 s`** (`range = 47.29 s`), and adding outer radiative $\delta_R'$ alone leaves `stdev = 12.359 s` (`range = 48.67 s`).
   - Adding **zero-fit QOU Damgaard (1969) harmonic-oscillator radial overlap $\delta_C$** collapses `stdev` **`2.70×` down to `4.605 s`** and `range` **`3.15×` down to `14.99 s`**, capturing **`67%–78%`** of Hardy–Towner's $\delta_C$ across all heavy $fp$-shell emitters ($^{46}\mathrm{V}$ `67.6%`, $^{50}\mathrm{Mn}$ `71.4%`, $^{54}\mathrm{Co}$ `68.3%`, $^{62}\mathrm{Ga}$ `67.1%`, $^{74}\mathrm{Rb}$ **`78.0%`**; median `38.3%` across all 15 including light $p$-shell nuclei where finite Woods–Saxon tails dominate).
   - Adding **zero-fit QOU Bohr–Mottelson / Auerbach IVGMR $\delta_C$** (`Z^2 A^{2/3}`) collapses `stdev` to **`7.859 s`** (`51.9%` median capture).
   - Full Hardy–Towner (2020) achieves `stdev = 2.793 s` (`range = 7.90 s`), with shell-model configuration mixing $\delta_{C1}$ accounting for only **`6.90%` median** of $\delta_C$. Remaining finite-well Woods–Saxon surface-tail radial mismatch and shell-model $\delta_{C1}$ remain honestly quarantined (`fake_retirements = 0`).

---

## 2. Pillar 1 — Certified `F24` Nuclear-Pasta 5-Phase Table (`σ_0^QOU = 1.03561 MeV/fm²`)

| Phase (`d`, Dual?) | $u$ | $n_B$ (`fm⁻³`) | $r_{\mathrm{opt}}$ (`fm`) | $r_{\mathrm{WS}}$ (`fm`) | $E_{\mathrm{tot}}$ (`MeV/fm³`) | Virial Resid | Shear $\mu$ (`dyn/cm²`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Sphere** (gnocchi, `d=3`) | `0.150` | `0.0563` | `11.17` | `21.02` | `0.05047` | `0` | **`5.39 × 10^{30}`** |
| *Crossing `u_{32}`* | **`0.21525`** | `0.0620` | — | — | — | `9.32e-93` | — |
| **Rod** (spaghetti, `d=2`) | `0.280` | `0.0673` | `9.07` | `17.15` | `0.07730` | `0` | **`2.48 × 10^{30}`** |
| *Crossing `u_{21}`* | **`0.35499`** | `0.0732` | — | — | — | `7.32e-103` | — |
| **Slab** (lasagna, `d=1`) | `0.500` | `0.0833` | `6.77` | `13.53` | `0.09255` | `0` | **`0`** (smectic) |
| *Crossing `1 - u_{21}`* | **`0.64501`** | `0.0920` | — | — | — | `0` (dual) | — |
| **Tube** (bucatini, `d=2*`) | `0.720` | `0.0958` | `9.07` | `17.15` | `0.07730` | `0` | `2.48 × 10^{30}` |
| *Crossing `1 - u_{32}`* | **`0.78475`** | `0.0989` | — | — | — | `9.32e-93` | — |
| **Bubble** (Swiss cheese, `d=3*`) | `0.850` | `0.1016` | `11.17` | `21.02` | `0.05047` | `0` | `5.39 × 10^{30}` |

---

## 3. Pillar 2 — Certified `F25` 15-Emitter Superallowed $\delta_C$ & `CVC` $\mathcal{F}t$ Table (`Hardy–Towner 2020`)

| Transition ($Z_d, A$) | $ft_{\mathrm{exp}}$ (`s`) | $\delta_C^{\mathrm{HT}}$ (`C1 / C2`) `%` | QOU Damgaard HO `%` (`Cap.`) | QOU BM IVGMR `%` (`Cap.`) | $\mathcal{F}t_{\mathrm{Dam}}$ (`s`) | $\mathcal{F}t_{\mathrm{HT}}$ (`s`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{10}\mathrm{C} \to {}^{10}\mathrm{B}$ (`5, 10`) | `3042.4` | `0.175` (`0.010 / 0.165`) | `0.0332` (`19.0%`) | `0.0109` (`6.3%`) | `3081.78` | `3077.4` |
| $^{14}\mathrm{O} \to {}^{14}\mathrm{N}$ (`7, 14`) | `3042.23` | `0.330` (`0.055 / 0.275`) | `0.0520` (`15.8%`) | `0.0269` (`8.2%`) | `3079.99` | `3071.4` |
| $^{22}\mathrm{Mg} \to {}^{22}\mathrm{Na}$ (`11, 22`) | `3051.1` | `0.380` (`0.010 / 0.370`) | `0.1331` (`35.0%`) | `0.0900` (`23.7%`) | `3084.74` | `3077.1` |
| $^{26m}\mathrm{Al} \to {}^{26}\mathrm{Mg}$ (`12, 26`) | `3037.61` | `0.310` (`0.030 / 0.280`) | `0.1417` (`45.7%`) | `0.1197` (`38.6%`) | `3078.28` | `3073.1` |
| $^{26}\mathrm{Si} \to {}^{26m}\mathrm{Al}$ (`13, 26`) | `3045.8` | `0.435` (`0.030 / 0.405`) | `0.1664` (`38.3%`) | `0.1405` (`32.3%`) | `3077.84` | `3070.0` |
| $^{34}\mathrm{Cl} \to {}^{34}\mathrm{S}$ (`16, 34`) | `3049.43` | `0.650` (`0.100 / 0.550`) | `0.2108` (`32.4%`) | `0.2546` (`39.2%`) | `3084.28` | `3070.7` |
| $^{34}\mathrm{Ar} \to {}^{34}\mathrm{Cl}$ (`17, 34`) | `3058.0` | `0.665` (`0.030 / 0.635`) | `0.2379` (`35.8%`) | `0.2875` (`43.2%`) | `3088.21` | `3075.0` |
| $^{38m}\mathrm{K} \to {}^{38}\mathrm{Ar}$ (`18, 38`) | `3051.45` | `0.655` (`0.105 / 0.550`) | `0.2477` (`37.8%`) | `0.3471` (`53.0%`) | `3084.62` | `3072.0` |
| $^{38}\mathrm{Ca} \to {}^{38m}\mathrm{K}$ (`19, 38`) | `3062.3` | `0.745` (`0.020 / 0.725`) | `0.2760` (`37.0%`) | `0.3867` (`51.9%`) | `3091.59` | `3076.4` |
| $^{42}\mathrm{Sc} \to {}^{42}\mathrm{Ca}$ (`20, 42`) | `3047.7` | `0.665` (`0.020 / 0.645`) | `0.3678` (`55.3%`) | `0.4581` (`68.9%`) | `3081.69` | `3072.5` |
| $^{46}\mathrm{V} \to {}^{46}\mathrm{Ti}$ (`22, 46`) | `3050.33` | `0.620` (`0.075 / 0.545`) | `0.4188` (`67.6%`) | `0.5890` (`95.0%`) | `3080.36` | `3074.1` |
| $^{50}\mathrm{Mn} \to {}^{50}\mathrm{Cr}$ (`24, 50`) | `3048.4` | `0.660` (`0.035 / 0.625`) | `0.4715` (`71.4%`) | `0.7410` (`112.2%`) | `3076.59` | `3070.9` |
| $^{54}\mathrm{Co} \to {}^{54}\mathrm{Fe}$ (`26, 54`) | `3050.8` | `0.770` (`0.050 / 0.720`) | `0.5257` (`68.3%`) | `0.9154` (`118.8%`) | `3077.46` | `3069.9` |
| $^{62}\mathrm{Ga} \to {}^{62}\mathrm{Zn}$ (`30, 62`) | `3074.1` | `1.480` (`0.275 / 1.205`) | `0.9930` (`67.1%`) | `1.3364` (`90.3%`) | `3086.57` | `3071.4` |
| $^{74}\mathrm{Rb} \to {}^{74}\mathrm{Kr}$ (`36, 74`) | `3084.9` | `1.630` (`0.115 / 1.515`) | **`1.2708` (`78.0%`)** | `2.1653` (`132.8%`) | `3089.03` | `3077.8` |
| **15-Emitter `CVC` `stdev` / `range`** | **`12.45 / 47.29 s`** | **HT: `2.79 / 7.90 s`** | **`4.60 / 14.99 s`** (`2.70×` cut!) | `7.86 / 27.13 s` | — | — |

---

## 4. Verification Gates

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` `EXIT 0`; `7/7` theorems verified; `#print axioms` confirms `0` custom axioms; `0` global instances; `0` forbidden tokens.
- **`lean-best-practices-lint --fail-on minor`:** `critical=0, major=0, minor=0`.
- **Dual-Engine & Exactness Audits:** `flint (120 dps)` vs. `mpmath (100 dps)` `max_diff = 1.22e-85`, `ball_rad = 1.01e-84`, `stage_t2_resid = 0`, SymPy `5/5` (`0` defects), `QOU_WITNESS_STRICT_FLOAT64=1` `EXIT 0`, `allPassed = True` (`4/4`), `nonexact-compute-audit {}`, `probe-float64-guard --strict` clean, `ruff check` clean, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha`.

---

## Literature

1. **G. Baym, H. A. Bethe, and C. J. Pethick**, *Neutron Star Matter*, Nucl. Phys. A **175** (1971) 225–271.
2. **D. G. Ravenhall, C. J. Pethick, and J. R. Wilson**, *Structure of Matter Below Nuclear Saturation Density*, Phys. Rev. Lett. **50** (1983) 2066–2069.
3. **M. Hashimoto, H. Seki, and M. Yamada**, *Shape of Nuclei in the Crust of Neutron Star*, Prog. Theor. Phys. **71** (1984) 320–326.
4. **C. J. Pethick and A. Y. Potekhin**, *Liquid Crystals in the Mantles of Neutron Stars*, Phys. Lett. B **427** (1998) 7–12.
5. **J. Damgaard**, *Isospin Mixing in Nuclear Ground States and Fermi Transitions*, Nucl. Phys. A **130** (1969) 233–240.
6. **A. Bohr and B. R. Mottelson**, *Nuclear Structure, Vol. I: Single-Particle Motion* (W. A. Benjamin, 1969).
7. **N. Auerbach**, *Coulomb Corrections to Superallowed $\beta$ Decay in Nuclei*, Phys. Rev. C **79** (2009) 035502.
8. **J. C. Hardy and I. S. Towner**, *Superallowed $0^+ \to 0^+$ Nuclear $\beta$ Decays: 2020 Critical Survey*, Phys. Rev. C **102** (2020) 045501.
9. **QOU Corpus Upstream References:** `#21953` (unified nuclear symmetry energy $J, L, K_{\mathrm{sym}}$), `#22000` (zero-fit nuclear binding & surface tension), `#22056` (`F24`/`F25`/`F38` outer-crust BPS, weak radiative $\Delta_R^V$, & even bond split closure).
