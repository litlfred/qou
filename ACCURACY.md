# Observational Accuracy & Precision Scorecard

Every object in *The Mechanics and Elements of Quantum Observable Universes* (QOU) is a mathematical construction evaluated in arbitrary-precision arithmetic (`80` decimal places, `mp.dps = 80`). Empirical physics enters strictly at the comparison boundary where a derived model quantity is set against experimental metrology (CODATA 2022, PDG 2024, NIST, and AME2020).

This scorecard is deterministically generated from the repository's machine-verified computation witnesses by [`scripts/generate-accuracy-scorecard.py`](scripts/generate-accuracy-scorecard.py) and gated in continuous quality assurance (`compute-qa`, site rendering, and post-merge publishing).

- **Anti-fit discipline:** Only **three physical calibration inputs** enter the model — the electron mass $m_e$ (fixing the overall MeV energy unit), the proton-to-electron mass ratio $m_p / m_e$ (fixing the deformation parameter $q_0 > 1$), and the charged-pion mass $m_{\pi^\pm}$ (fixing the meson-sector scale). Nuclear, electroweak, Coulomb, and molecular expressions use no continuous fitted parameter and the canonical Markov trace parameter $z = q^3/(q^2+1)$, with these qualifications. The proton identity $m_p/m_e = 2(\operatorname{Vol}(4_1)/\hbar_q^2)F_{\mathrm{Bor}} - 12$ that fixes $q_0$ carries the integer $12$ and the factor $2$ as structural readings, not derivations (issues #8967, #8809). The water latent heat $L_{\mathrm{vap}}$ uses the empirical literal $E_{\mathrm{OH}} = 458.9\;\mathrm{kJ/mol}$. The Gamow WKB rows of Table 3.5a take the measured $Q_\alpha^{\mathrm{AME}}$ as input.
- **Active $q_0$ pin (proton-pinned; muon pin on hold):** Every active observable in this scorecard is evaluated at the proton-pinned deformation parameter $q_0$ solved from $m_p / m_e$. The historical muon-ratio $q_0$ pin ($m_\mu / m_e = \operatorname{Vol}(4_1)/\hbar_q^2$) is on hold until that relation is rederived under the current lepton braid words, so $m_\mu$ is scored here at proton $q_0$. Its formula is that muon-ratio relation, which the owner ruled a calibration (#9952), so the row is **Conditional**, not Derived: its `+211.21 ppb` is the residual of the proton identity (the $12$ would need to be $11.99955$), not an independent test.
- **Two statuses per row:** every compared row carries how its value was made (Calibration, Derived, Conditional, Selected, which is a fit, or Unclassified) and how well it agrees (by construction, within 1σ, within 3σ, discrepant, or not compared). The two are independent: a close agreement does not make a value derived. Each status word links to its definition in the [estimate-status glossary block](folio/quantum-observable-universe/notation/glossary-estimate-status.md); the terms are the concepts of the `estimate-status` SKOS scheme in [`folio-assistant-sci`](https://github.com/litlfred/folio-assistant-sci/blob/main/glossary/estimate-status.glossary.json), the labels come from [`computations/scorecard_epistemic_status.py`](computations/scorecard_epistemic_status.py), and agreement is read off the pull by that witness's rule. "Open" means agreement is discrepant.
- **Full-spectrum reporting:** Both sub-part-per-billion successes and large multi-percent structural deficits are reported side by side so that open mathematical derivations remain visible and falsifiable.

---

## 1. Calibration Baseline & the `1 ppQ` ($10^{-15}$) Precision Floor

One **part per quadrillion** (`1 ppQ`) denotes a fractional residual of
$$1\;\mathrm{ppQ} = 10^{-15} = 10^{-6}\;\mathrm{ppb} = 10^{-9}\;\mathrm{ppm} = 10^{-13}\%.$$

Because every dimensional mass prediction $O(m_e, q_0, m_{\pi^\pm})$ scales linearly with $m_e$ or $m_{\pi^\pm}$ and depends smoothly on $q_0$, experimental input uncertainties propagate into every model prediction via the 80-dps Fréchet–Jacobian covariance law $\Sigma_O = J\,\Sigma_\theta\,J^\top$:

| Quantity | Symbol | Value (`80-dps` truncated) | Experimental $1\sigma$ | Relative Floor (`ppb`) | Relative Floor (`ppQ`) | Structural Role |
|---|---|---:|---:|---:|---:|---|
| Electron mass | $m_e$ | `0.51099895069 MeV` | `1.60e-10 MeV` | `0.3131` | `3.131e+5` | Calibration input 1 (overall MeV unit) |
| Proton/electron ratio | $m_p / m_e$ | `1836.152673426` | `3.20e-8` | `0.01743` | `1.743e+4` | Calibration input 2 (dimensionless baryon ratio) |
| Charged-pion mass | $m_{\pi^\pm}$ | `139.57039 MeV` | `0.00018 MeV` | `1289.7` | `1.290e+9` | Calibration input 3 (meson-sector scale) |
| Deformation parameter | $q_0$ | `1.109978582751380808` | `9.213e-13` | `0.000830` | `830.0` | Solved from $m_p / m_e$ (tightest framework anchor) |
| Canonical Markov weight | $z = q_0^3/(q_0^2+1)$ | `0.612688037146465252` | `9.642e-13` | `0.001574` | `1573.7` | Derived Hecke–Markov trace parameter |
| Quantum Planck & Hecke step | $\hbar_q,\; h_A$ | `0.099081716044, 0.209060298796` | `7.48e-13, 1.67e-12` | `0.0075` | `7547.0` | $\hbar_q = 1 - q_0^{-1},\; h_A = q_0 - q_0^{-1}$ |

### Implications for `1 ppQ` Comparisons

1. **Internal mathematical identities (`< 1 ppQ`):** Exact algebraic and numerical round-trip identities (such as the proton mass-identity root inversion at $q_0$, Koide resolvent polynomial identities, and Lanczos/CG eigensolver residuals in few-body $K_A$ plaquettes) hold to `< 10^{-50} ppb` (`< 10^{-44} ppQ`), well beyond `1 ppQ`.
2. **Empirical comparison floor (`830 ppQ` to `1.29e9 ppQ`):** The tightest dimensionless anchor in the framework is $q_0$ itself, whose propagated CODATA uncertainty is `830.0 ppQ` (`0.000830 ppb`). Every dimensional mass expressed in MeV inherits at minimum the CODATA electron-mass uncertainty floor of `3.131e+5 ppQ` (`0.3131 ppb`), confirmed across $A = 1\text{--}238$ (`0.313–0.316 ppb`). Even the most precisely measured non-anchor quantity in physics used here — the fine-structure constant $\alpha_{\mathrm{EM}}^{-1}$ — has a CODATA $1\sigma$ uncertainty of `1.532e+5 ppQ` (`0.1532 ppb`).
3. **Bottom-line `1 ppQ` verdict:** **Zero non-anchor observables are empirically testable at or close to `1 ppQ` today.** Current experimental metrology sits $10^5\text{--}10^9\times$ above `1 ppQ` on dimensional observables; in the additive Schwinger Form B arm (conditional on the additive form itself; with $h_A = q - q^{-1}$, the 4-topology vertex-pair scalar $-h_A^2$ is proved over $\mathbb{Q}(q)$ by the `EmFermionLoop` skein sum and `barOdd_eq`, and its use as the `(1 - h_A^2 α)` loop factor is the 2026-11-28 bar-odd ruling), $\alpha_{\mathrm{EM}}^{-1}$ stands at `3.65e+5 ppQ` (`-0.365 ppb`, `-2.38`$\sigma_{\mathrm{exp}}$), while the conditional two-loop Bloch-$B_3(\mathbb{C})$ Form C evaluation stands at `2.41e+4 ppQ` (`-0.024 ppb`, `-0.16`$\sigma_{\mathrm{exp}}$).

---

## 2. Executive Scorecard Across All Five Categories

| Category | Regime / Observable Scope | $N$ | Mean $\|\Delta\|/O_{\mathrm{exp}}$ | Median $\|\Delta\|/O_{\mathrm{exp}}$ | Typical `ppQ` Error Scale | Within $\le 1\sigma_{\mathrm{exp}}$ | Within $\le 3\sigma_{\mathrm{exp}}$ | Observational Verdict | `1 ppQ` ($10^{-15}$) Verdict | Epistemic Status | Within $\le 1\sigma_{\mathrm{exp}}$, Derived rows only |
|---|---|---:|---:|---:|---:|---:|---:|---|---|---|---:|
| **1. Mass** (Elementary & Hadrons) | $m_\mu, m_\tau/m_e, m_K/m_\pi, m_K, m_n$ (+ 3 pins) | `6` (+3 pins) | `81.1 ppm` (`136 ppb` excl. $m_n, m_\tau$) | `30.6 ppm` (`211 ppb` $m_\mu$) | `5.14e+07` to `4.86e+11` | **`3 / 6`** ($m_K/m_\pi, m_K, m_\tau/m_e$) | **`3 / 6`** ($m_K/m_\pi, m_K, m_\tau/m_e$) | **High** on selected $m_K/m_\pi$ (`+51.428 ppb`, `<0.002σ`), $m_\mu$ (`+211 ppb`), & cond. $m_\tau/m_e$ (`+0.92σ` / `+0.44σ` PDG-24); $m_n$ (`-486 ppm`) open | **Not at `1 ppQ`** (input floor `3.13e5 ppQ`) | Selected ($m_K/m_\pi$, $m_K$); Conditional ($m_\mu$, $m_\tau/m_e$, $m_n$, $\Delta m_{np}$) | **`0 / 6`** |
| **1. Mass** (Nuclear Rest Mass $A \ge 2$) | Symbolic Q-CLT `m_symbolic_MeV` vs AME2020 | `2542` | `0.569%` | `0.578%` | `5.78e+12` | `0 / 2542` | `0 / 2542` | **`~99.4%` bulk accuracy** (constituent $Z m_p + N m_n$); `~0.57%` residual from binding | **Not at `1 ppQ`** (`~5.8e12 ppQ`) | Unclassified (1D Q-CLT proxy) | `0 / 2542` |
| **2. Binding Energy** ($A = 2\text{--}4$ & $A \ge 2$) | 3D $K_A$ plaquette ($A \le 4$) & 1D Q-CLT ($A \ge 2$) | `4` ($K_A$) / `2542` (Q-CLT) | `7.13%` ($K_A$) / `68.6%` (Q-CLT) | `4.96%` ($K_A$) / `68.9%` (Q-CLT) | `3.65e+13` ($K_4$) to `6.89e+14` | `0 / 2542` | `0 / 2542` | **Few-body $K_4$ (selected cell)** (`+1.8%` ${}^2\mathrm{H}$, `+3.65%` ${}^4\mathrm{He}$); **$A \ge 5$ underbound `~69%`** | **Not at `1 ppQ`** | Selected ($K_A$, $A \le 4$: grid cell nearest AME, Table 3.2a note); Open saturation ($A \ge 5$) | `0 / 2542` |
| **3. Charge, $\alpha_{\mathrm{EM}}$, $R_\infty$ & Geometry** | $Q$, $\alpha_{\mathrm{EM}}^{-1}$ (Form B/C & Seifert), $R_\infty h c$, Coulomb (`8`), VSEPR (`7`) | `22` | `0` ($Q$), `-0.365 ppb` (Form B) / `-0.024 ppb` (Form C), `+0.725 ppb` ($R_\infty$) | `0.20%` (across non-exact) | `0` ($Q$), `24112.2` (Form C), `365225.8` (Form B) | `5 / 22` ($Q$, Form C $\alpha_{\mathrm{EM}}$, Form C $R_\infty$, $\mathrm{CH_4, CO_2}$) | `7 / 22` (+ Form B $\alpha_{\mathrm{EM}} \& R_\infty$) | **Exact** $Q$; **cond. Form B** (`-2.38σ`, vertex-pair scalar $-h^2$ proved, $h = q - q^{-1}$), **cond. Form C** (`-0.16σ`), **Seifert CS** (`-24.5 ppb`), **$R_\infty$** (`+0.725 ppb`) | $Q$ exact (`0 ppQ`); Form B `3.65e5 ppQ`, Form C `2.41e4 ppQ` | Derived ($Q$); Selected ($\theta(\mathrm{H_2S})$); Conditional (Form B $\alpha_{\mathrm{EM}}$, Form C $\alpha_{\mathrm{EM}}$, Seifert $\alpha_{\mathrm{EM}}$, Form B $R_\infty$, Form C $R_\infty$); Unclassified (CS $\alpha_{\mathrm{EM}}$, VSEPR); vertex-pair scalar $-h_A^2$ proved (`barOdd_eq`), its use as the loop factor ruled | **`1 / 22`** ($Q$) |
| **4. Weak $\beta$-Decay & $v_{\mathrm{weak}}$** | $v_{\mathrm{weak}}$ ($N_v$), free $n$, `6` TM skein, `1009` composite $\beta^-$ | `1011` | `-29.37 ppb` ($v_{\mathrm{weak}}$), `-58.4%` ($n$), `93.0%` (table) | `71.7%` (TM), `92.7%` (table) | `2.94e+07` ($v_{\mathrm{weak}}$) to `9.27e+14` | `1 / 1011` ($v_{\mathrm{weak}}$, `-0.11σ`) | `1 / 1011` ($v_{\mathrm{weak}}$) | **Sub-`30 ppb` $v_{\mathrm{weak}}$ (`-0.11σ`)**; keV–MeV TM (`-8.1%` ${}^{14}\mathrm{C}$); isobaric table (`1009/1009` exo.) | **Not at `1 ppQ`** (`2.94e7 ppQ` on $v_{\mathrm{weak}}$) | Cond. ($v_{\mathrm{weak}}$, `C1–C3` on $n$); Open ($A \ge 2$) | **`0 / 1011`** |
| **5. $\alpha$-Decay & Fission** | `7` WKB emitters ($Q_{\mathrm{exp}}$), $N=126$ ${}^{210}\mathrm{Po}$, `1051` derived $Q_\alpha$ | `1051` (+7 WKB) | `0.35 dex` (WKB @ $Q_{\mathrm{exp}}$); `584.5%` ($Q_\alpha$) | `0.27 dex` (`+0.044 dex` ${}^{210}\mathrm{Po}$ MJ); `320.3%` ($Q_\alpha$) | `3.20e+15` | `0 / 1051` | `0 / 1051` | **Strong WKB + $N=126$ preformation** (`10.6%` $T_{1/2}$); **derived heavy $Q_\alpha$ open** (`3–48 dex`) | **Not at `1 ppQ`** | WKB/MJ at measured $Q_\alpha^{\mathrm{AME}}$ (input, not derived); Open heavy $Q_\alpha$ | `0 / 1051` |

*Dependent rows in the counts.* $R_\infty h c$ (Form B and Form C) is $\tfrac{1}{2}m_e c^2\alpha^2$, so its error is $-2\times$ the $\alpha_{\mathrm{EM}}^{-1}$ error. $m_K$ is $(m_K/m_\pi)\times m_\pi$, so its error is the $m_K/m_\pi$ error. The within-$1\sigma$ and within-$3\sigma$ counts of Categories 1 and 3 include these as dependent rows, not as independent tests. The $\mathrm{CH_4}$ and $\mathrm{CO_2}$ hits in Category 3 are fixed angles with no $q$ (Table 3.3b).

---

## 3. Category-by-Category Detailed Tables (Low-$A$ vs High-$A$)

### 3.1 Category 1 — Particle & Nuclear Masses

#### Table 3.1a: Elementary Leptons, Mesons, and Baryons (Proton-Anchored $q_0$)

| Observable | Predicted (`80-dps` trunc.) | Experimental Reference | $\sigma_{\mathrm{pred}}$ (from inputs) | Relative Error | $\|\Delta\|/O_{\mathrm{exp}}$ (`ppQ`) | Pull $z_{\mathrm{exp}}$ | Beats $100\times\,\sigma_{\mathrm{exp}}$? | Status |
|---|---:|---:|---:|---:|---:|---:|---|---|
| Electron $m_e$ | `0.51099895069 MeV` | `0.51099895069 ± 1.6e-10 MeV` | `1.60e-10 MeV` | `0` | `0` | `0.00σ` | Anchor (input) | **[Calibration](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: calibration input 1; agreement [by construction](folio/quantum-observable-universe/notation/glossary-estimate-status.md) |
| Muon $m_\mu$ | `105.65839781 MeV` | `105.65837550 ± 2.3e-6 MeV` | `3.31e-8 MeV` | `+211.206 ppb` | `2.11e+8` | `9.70σ` | No | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** on the muon-ratio relation $m_\mu/m_e = \operatorname{Vol}(4_1)/\hbar_q^2$ (ruled a calibration, #9952) and on the proton identity fixing $q_0$; the residual is that identity's (the $12$ would need to be $11.99955$); agreement [discrepant](folio/quantum-observable-universe/notation/glossary-estimate-status.md) |
| Tau/electron $m_\tau / m_e$ | `3477.442306` | `3477.23 ± 0.23` | `—` | `+61.06 ppm` (`+22.16 ppm` PDG-24) | `6.11e+10` | **`+0.92σ`** (`+0.44σ` PDG-24) | No | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**, agreement [within 1σ](folio/quantum-observable-universe/notation/glossary-estimate-status.md), on `KoideTopologicalProtectionHypothesis` (`< 1σ`; narrowed to `UntwistedYukawaProjectorBridge`, which reduces to one premise, that the generation weight is tracial on all open-strand operators: `OpenStrandTraceUniqueness.tracial_weight_balance`) and on the muon-ratio relation $m_\mu/m_e = \operatorname{Vol}(4_1)/\hbar_q^2$ (ruled a calibration), which feeds the scored resolvent `R2a`. `R2a` is scored over the measured-$m_\mu$ resolvent `R1` by the owner's proton-default directive (a row that evaluates an observable pins $q_0$ on the proton and predicts $m_\mu$; `docs/audits/2026-12-01-tau-tie-breaker-and-koide-bridge.md`); `R1` shows the same Koide residual (`+61 ppm`) |
| Charged pion $m_{\pi^\pm}$ | `139.57039000 MeV` | `139.57039000 ± 1.8e-4 MeV` | `1.80e-4 MeV` | `0` | `0` | `0.00σ` | Anchor (input) | **[Calibration](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: calibration input 3; agreement [by construction](folio/quantum-observable-universe/notation/glossary-estimate-status.md) |
| Meson ratio $m_{K^\pm}/m_{\pi^\pm}$ | `3.537118621` | `3.537118439 ± 9.3e-5` | `1.16e-12` | `+51.428 ppb` | `5.14e+7` | `0.00σ` | Yes (`0.20x`) | **[Selected](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** (the $(3,4)$ fusion pair is scan-selected; `< 0.002σ`); agreement [within 1σ](folio/quantum-observable-universe/notation/glossary-estimate-status.md) |
| Charged kaon $m_{K^\pm}$ | `493.67702539 MeV` | `493.67700000 ± 0.013 MeV` | `6.37e-4 MeV` | `+51.428 ppb` | `5.14e+7` | `0.00σ` | Yes | **[Selected](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** (dependent row, not an independent test: $m_K/m_\pi$ times the $m_\pi$ pin, same error; `< 0.002σ`); agreement [within 1σ](folio/quantum-observable-universe/notation/glossary-estimate-status.md) |
| Proton $m_p$ | `938.27208943 MeV` | `938.27208943 ± 2.9e-7 MeV` | `2.94e-7 MeV` | `0` | `0` | `0.00σ` | Anchor (input) | **[Calibration](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: calibration input 2 ($q_0$ pin); agreement [by construction](folio/quantum-observable-universe/notation/glossary-estimate-status.md) |
| Neutron $m_n$ | `939.10852231 MeV` | `939.56542194 ± 4.8e-7 MeV` | `2.95e-7 MeV` | `-486.29 ppm` | `4.86e+11` | `-951874.24σ` | No | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** ($m_p + m_e + Q_{\beta^-}$); **calibration cross-check**, fails $\times 2.404$ ($Q_\beta$ is the numerical proxy of the second calibration, the neutron $\beta$-decay width, owner ruling 2026-06-26; that calibration's modulus is pinned here by $m_p/m_e$, so reproducing $Q_\beta$ from $q_0$ is a cross-check, not an independent prediction); the gap sits in the `C1` trace normalisation $|\operatorname{tr} V^3|/[2]_q^3$; $E_0$, the tower factor and `C3` cannot carry it; agreement [discrepant](folio/quantum-observable-universe/notation/glossary-estimate-status.md) |
| Nucleon split $\Delta m_{np}$ | `0.836432879 MeV` | `1.293332510 ± 3.8e-7 MeV` | `2.62e-10 MeV` | `-35.33%` | `3.53e+14` | `-1202367.45σ` | No | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** (`C1–C3`); **calibration cross-check**, fails $\times 2.404$ ($Q_\beta$ is the numerical proxy of the second calibration, the neutron $\beta$-decay width, owner ruling 2026-06-26; that calibration's modulus is pinned here by $m_p/m_e$, so reproducing $Q_\beta$ from $q_0$ is a cross-check, not an independent prediction); the gap sits in the `C1` trace normalisation $|\operatorname{tr} V^3|/[2]_q^3$; $E_0$, the tower factor and `C3` cannot carry it; agreement [discrepant](folio/quantum-observable-universe/notation/glossary-estimate-status.md) |

*Assessment (Elementary & Hadron Sector):* Holding $q_0$ fixed at the proton-to-electron anchor reproduces the charged-kaon to charged-pion ratio $m_{K^\pm}/m_{\pi^\pm}$ to `+51.428 ppb` (`+0.0020`$\sigma_{\mathrm{exp}}$, beating the $100\times$ experimental precision target of `263.6 ppb`) (a **Selected** row: the $(3,4)$ fusion pair and the EM factor were chosen from a scan against this target, `docs/audits/2026-11-20-mk-mpi-derivation-status.md`, so the agreement is not evidence of derivation) and the muon mass $m_\mu$ to `+211.21 ppb` (`+9.70`$\sigma_{\mathrm{exp}}$; a **Conditional** row on the muon-ratio relation and the proton identity, whose residual this is; equivalent to an `+11.61 ppb` shift relative to the on-hold muon-ratio $q_0$ pin). Conditional on topological protection of the classical $q \to 1$ singlet–doublet Koide equipartition ($Q = 2/3$, `KoideTopologicalProtectionHypothesis`), the monic quadratic resolvent welded to $(m_e, m_\mu^{\mathrm{QOU}} = m_e \mathrm{Vol}(4_1)/\hbar_{q_0}^2)$ yields $m_\tau / m_e = 3477.4423$ (`+61.06 ppm`, `+0.92`$\sigma_{\mathrm{exp}}$ vs CODATA 2022 `3477.23 ± 0.23`; `+22.16 ppm`, `+0.44`$\sigma_{\mathrm{exp}}$ vs PDG 2024 $1776.93 \pm 0.09\;\mathrm{MeV}$ — within $1\sigma_{\mathrm{exp}}$ across both benchmarks and saturating the $\sim 3.9$-digit experimental uncertainty ceiling), whereas un-dressed finite-$q_0$ Temperley–Lieb trace weights shift $Q(q_0)$ by `-1.07%` and remain falsified without protection. The free neutron mass $m_n$ (`-486.3 ppm`) inherits the `-0.4569 MeV` shortfall of the conditional $Q_{\beta^-}$ weight-trace split.

#### Table 3.1b: Nuclear Rest Masses $M_{\mathrm{nuc}}(Z, N)$ Across Mass-Number Bands ($A \ge 2$)

Comparison joins `computations/mass-table-comprehensive.witness.json` (`m_symbolic_MeV`, zero-fit symbolic 1D Q-CLT proxy) against all `2,542` non-estimated $A \ge 2$ nuclides in AME2020 ($M_{\mathrm{nuc}}^{\mathrm{exp}} = Z m_p + N m_n - B_{\mathrm{AME}}$):

| Mass-Number Band | Nuclides $N$ | Mean $\|\Delta M\|/M_{\mathrm{exp}}$ | Median $\|\Delta M\|/M_{\mathrm{exp}}$ | Median Error (`ppQ`) | Min / Max $\|\Delta M\|/M_{\mathrm{exp}}$ | Within $\le 1\sigma_{\mathrm{exp}}$ / $\le 3\sigma_{\mathrm{exp}}$ | Regime Behaviour |
|---|---:|---:|---:|---:|---:|---:|---|
| Very Low-$A$ ($2\text{--}16$) | `65` | `0.332%` | `0.346%` | `3.46e+12` | `0.013% / 0.594%` | `0 / 0` | Light cluster regime; 1D chain misses 3D plaquettes |
| Low/Mid-$A$ ($17\text{--}56$) | `327` | `0.575%` | `0.603%` | `6.03e+12` | `0.106% / 0.659%` | `0 / 0` | Approach to iron peak ($B_{\mathrm{AME}}/A \to 8.79\;\mathrm{MeV}$) |
| High-$A$ Med ($57\text{--}150$) | `1083` | `0.610%` | `0.609%` | `6.09e+12` | `0.541% / 0.659%` | `0 / 0` | Shell-saturated plateau; nucleonic rest mass dominates $M$ |
| Very High-$A$ ($\ge 151$) | `1067` | `0.539%` | `0.542%` | `5.42e+12` | `0.474% / 0.584%` | `0 / 0` | Coulomb-softened heavy regime ($B_{\mathrm{AME}}/A \approx 7.6\;\mathrm{MeV}$) |
| **All Measured ($A \ge 2$)** | `2542` | `0.569%` | `0.578%` | `5.78e+12` | `0.013% / 0.659%` | `0 / 0` | Uniform `~0.57%` mass accuracy from constituent $(m_p, m_n)$ |

#### Table 3.1c: Representative Nuclide Mass & Binding Benchmarks ($A = 2 \to 238$)

| Nuclide | $(Z, N, A)$ | $M_{\mathrm{pred}}$ (MeV) | $M_{\mathrm{exp}}$ (MeV) | Mass Error (`%`) | Input Floor $\sigma_{\mathrm{pred}}$ (`ppb`) | $B_{\mathrm{pred}}^{\mathrm{Q\text{-}CLT}}$ (MeV) | $B_{\mathrm{AME}}$ (MeV) | Binding Error (`%`) |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| ${}^2\mathrm{H}$ | `(1, 1, 2)` | `1875.3096` | `1875.6129` | `-0.016%` | `0.3139` | `2.071` | `2.225` | `-6.90%` |
| ${}^3\mathrm{H}$ | `(1, 2, 3)` | `2810.9747` | `2808.9211` | `+0.073%` | `0.3144` | `5.514` | `8.482` | `-34.99%` |
| ${}^4\mathrm{He}$ ($K_4$ `M3a`) | `(2, 2, 4)` | `3725.4322` | `3727.3794` | `-0.052%` | `0.3159` | `29.329` | `28.296` | `+3.65%` |
| ${}^{12}\mathrm{C}$ | `(6, 6, 12)` | `11238.3712` | `11174.8633` | `+0.568%` | `0.3161` | `25.912` | `92.162` | `-71.88%` |
| ${}^{16}\mathrm{O}$ | `(8, 8, 16)` | `14983.5958` | `14895.0808` | `+0.594%` | `0.3162` | `35.449` | `127.619` | `-72.22%` |
| ${}^{40}\mathrm{Ca}$ | `(20, 20, 40)` | `37454.9437` | `37214.6980` | `+0.646%` | `0.3164` | `92.669` | `342.052` | `-72.91%` |
| ${}^{56}\mathrm{Fe}$ | `(26, 30, 56)` | `52433.2782` | `52089.7770` | `+0.659%` | `0.3165` | `135.052` | `492.260` | `-72.56%` |
| ${}^{120}\mathrm{Sn}$ | `(50, 70, 120)` | `112346.6161` | `111662.6454` | `+0.613%` | `0.3164` | `304.585` | `1020.539` | `-70.15%` |
| ${}^{208}\mathrm{Pb}$ | `(82, 126, 208)` | `194726.1736` | `193687.1243` | `+0.536%` | `0.3162` | `539.812` | `1636.430` | `-67.01%` |
| ${}^{238}\mathrm{U}$ | `(92, 146, 238)` | `222808.9482` | `221695.8938` | `+0.502%` | `0.3160` | `621.928` | `1801.690` | `-65.48%` |

* Note on ${}^3\mathrm{He}$ and ${}^4\mathrm{He}$: `mass-table-comprehensive.witness.json` omits six light proton-rich/closed-cluster rows (`4H, 5H, 6H, 3He, 4He, 4Li`); ${}^4\mathrm{He}$ is evaluated directly in the exact $K_4$ tetrahedral plaquette model below (`Table 3.2a`), and constituent uncertainty propagation covers all $A = 1\text{--}238$ benchmarks in `master-atlas-80dps.witness.json`.

---

### 3.2 Category 2 — Nuclear Binding Energy ($B(Z, N)$)

#### Table 3.2a: Few-Body Complete-Graph $K_A$ Plaquette & Variational Models ($A = 2, 3, 4$)

| Model / Formulation | ${}^2\mathrm{H}$ $B$ (MeV) [Err] | ${}^3\mathrm{H}$ $B$ (MeV) [Err] | ${}^3\mathrm{He}$ $B$ (MeV) [Err] | ${}^4\mathrm{He}$ $B$ (MeV) [Err] | Scaling $B_3 / B_2$ (chart-free) | Scaling $B_4 / B_2$ (chart-free) | Status |
|---|---:|---:|---:|---:|---:|---:|---|
| AME2020 Experimental Reference | `2.22457` | `8.48180` | `7.71804` | `28.29566` | `3.813` (`3H`) | `12.720` | Reference |
| 1D Symbolic Hecke Chain (`mass-table`) | `2.071` (`-6.90%`) | `5.514` (`-34.99%`) | `—` (omitted) | `—` (omitted) | `2.663` | `3.000` (asymptotic) | **[Unclassified](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** |
| Ruled trace pipeline ($K_A$ γγ $V^3$ bonds, tower $E_0$, $p=n$ cell) | `0.006` (`-99.71%`) | `0.019` (`-99.78%`) | `0.019` (`-99.76%`) | `0.037` (`-99.87%`) | `2.944` (`-22.78%`, `3H`) | `5.775` (`-54.60%`) | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** |
| Derived colour-fidelity tower (provisional; γγ $V^3$ bonds, $p=n$ cell) | `0.126` (`-94.34%`) | `0.252` (`-97.03%`) | `0.252` (`-96.74%`) | `0.378` (`-98.67%`) | `2.000` (`-47.54%`, `3H`) | `3.000` (`-76.41%`) | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** |
| 3D $K_A$ Plaquette Exact (`M3a`, $E_{\mathrm{osc}}$) | `2.265` (`+1.81%`) | `9.014` (`+6.27%`) | `9.014` (`+16.79%`) | `29.329` (`+3.65%`) | `3.980` | `12.950` | **[Selected](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** |
| Analytic Hoefsmit Plaquette Cumulant (`M5a`) | `2.265` (`+1.81%`) | `8.557` (`+0.89%`) | `8.557` (`+10.87%`) | `24.794` (`-12.37%`) | `3.778` | `10.948` | **[Selected](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** |
| Self-Bound Jacobi Variational (Hall–Post $\eta_2$) | `2.265` (`+1.81%`) | `10.938` (`+28.96%`) | `10.938` (`+41.72%`) | `26.020` (`-8.04%`) | `4.830` | `11.489` | **[Selected](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** |
| Self-Bound Jacobi Variational (Unrestricted $\eta_A^*$) | `2.265` (`+1.81%`) | `11.833` (`+39.51%`) | `11.833` (`+53.31%`) | `30.546` (`+7.95%`) | `5.225` | `13.487` | **[Selected](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** |

**Derived colour-fidelity tower (provisional, owner 2026-11-30).** $M(W) = \sum_{k \ge 1} \tau(P_k)\,\bigl(f(1/\hat R_k(W)) - f(1)\bigr) \le 0$ with $\tau(P_k) = [k+1]/[2]^k$, $f(x) = -\mathrm{Li}_2^q(-x)$, vacuum $0$ (the form $S$, ruled 2026-12-01 to match the adopted stretch principle), and $\hat R_k = [k+1]^n J_k(W^\dagger W)/J_k(W)^2$; $B = M(\text{free}) - M(\text{bound})$ over the γγ $V^3$ bond pieces, in the $p = n$ cell, unit $Q_\beta(n) = m_n - m_p - m_e$. The unit is a **measured anchor**: $Q_\beta(n)$, the second calibration's modulus, taken at its measured value (owner 2026-11-30; declared a measured anchor under option B′, 2026-12-01), so the MeV binding does not test the scale and only the chart-free ratios test the tower; the same $B$ in two unscored alternative units: tower $E_0$ (posited; the ruled row unit): ${}^2\mathrm{H}$ `0.6801`, ${}^4\mathrm{He}$ `2.0404` MeV; $m_e$: ${}^2\mathrm{H}$ `0.0822`, ${}^4\mathrm{He}$ `0.2466` MeV. The fidelity chart $\hat R_k$ is presentation-dependent, not a braid-class invariant (it is not conjugation-invariant at real $q$), so these values hold for the fixed nucleon and bond words recorded in the witness; no stabilisation move occurs in them. The scored vacuum form is $S$; the form $D = -S$ (masses $\ge 0$, scored until 2026-12-01) and the unsubtracted form $F$ are kept in the witness as flagged, unscored backups, with $B_S = B_F = -B_D$. In this cell $S$ binds every nucleus and $D$ would unbind every one: the sign of the tower functional is ruled, not derived. Every ruled-but-underived principle used here (the stretch principle, the vacuum form, the measure $\tau(P_k)$, the normalised Markov state, the bond premise, the energy unit) is a relaxable assumption. Proved no-go (PR #10573): under cluster decomposition, no choice of sign or energy unit reaches ${}^4\mathrm{He}$ at $28.3\;\mathrm{MeV}$ together with ${}^2\mathrm{H}$. Rulings carried with the row: the binding obeys cluster decomposition bond by bond (hence the ratios $2$ and $3$ below); the stretch principle (binding grows with the excess resistance of the bound word) is adopted and under test; the cable full-twist couplers T1/T2, the candidate route to non-pairwise binding, fail decisively (PR #10560). Nothing is fitted. The sum is cut at $K = 20$; the Lean bound `QOU.MassTheory.MTower.ColourTailBound` gives a truncation error of at most `3.7e-5` per bond, i.e. `2.9e-5` MeV on ${}^2\mathrm{H}$ and `8.7e-5` MeV on ${}^4\mathrm{He}$. The binding is piece-local, a sum of per-bond terms, so in this cell $B_3/B_2 = 2$ and $B_4/B_2 = 3$ exactly at every $K$, so the chart-free test fails by construction (`QOU.MassTheory.AmeBindingNotPairwise`: no sum of pairwise terms reproduces light-nuclear binding); the typed $p/n$ cell gives ${}^2\mathrm{H}$ `-0.0017` MeV with ratios `2.000` and `-7.496`. Witness `computations/mtower-colour-fidelity.witness.json`; derivation note `docs/audits/2026-11-30-mtower-colour-fidelity-production.md`.

**Chart-free test.** A single energy chart multiplies every $B_A$ and cancels in $B_3/B_2$ and $B_4/B_2$, so no choice of energy unit can move those two columns. On them the ruled trace pipeline gives `2.944` and `5.775` against AME `3.813` (${}^3\mathrm{H}$) and `12.720`. `QOU.Nuclear.UniversalScaleMinimax.no_scale_within_minimax` turns this into a bound on every chart at once: ${}^2\mathrm{H}$ and ${}^4\mathrm{He}$ need different scales $B_{\mathrm{AME}}/B_{\mathrm{pred}}$, so no single energy scale, fitted or not, brings both within `37.6%`.

**Scope of this table (owner ruling 2026-11-25).** The $K_A$ and variational rows are not the ruled binding pipeline. The ${}^2\mathrm{H}$ value $2.265\;\mathrm{MeV}$ that every $K_A$ row starts from is one cell of PR #9221's pre-registered grid of 6 models × 4 energy charts (`computations/probes/w4_colour_reconn_stokes_aomega/w4_colour_reconn_stokes_aomega_probe.witness.json`): model `G2_intra_casimir` with `V2_allpairs_fierz` bonds, read in the $E_{\mathrm{osc}} = m_e/(q_0-1)^2$ chart ($10.09\,E_0$). The chart is a pre-registered definition and was not tuned. The cell was reported because it is the one nearest AME, so the headline is a selection against the target. The Fierz bonds are not γγ-selected. In the $E_0$ chart, which every trace-pipeline row uses, the same model gives $0.224\;\mathrm{MeV}$ ($-89.9\%$). With the ruled γγ bond $V^3$, the same plaquette model gives ${}^2\mathrm{H}$ $0.08$–$1.4\;\mathrm{keV}$, and the full-strand trace pipeline on $K_A$ ($1, 3, 6$ $V^3$ bonds at $A = 2, 3, 4$ on $6, 9, 12$ strands, passing multi-level character positivity at every level $m = 1\ldots 3A$) gives ${}^2\mathrm{H}$ $6.36\;\mathrm{keV}$ ($-99.71\%$), $A = 3$ $18.72\;\mathrm{keV}$ ($-99.78\%$ vs ${}^3\mathrm{H}$, $-99.76\%$ vs ${}^3\mathrm{He}$), and ${}^4\mathrm{He}$ $36.71\text{--}36.73\;\mathrm{keV}$ ($-99.87\%$, scaling $B_3/B_2 = 2.944$, $B_4/B_2 = 5.775$; typed `uud`/`udd` nucleon blocks fail level-$3,4$ character positivity and unbind), shown as the *Ruled trace pipeline* row above. That row reads its 80-digit trace ratios from `computations/gg-hadron-datum-table.witness.json` (cross-checked at $A = 2$ against `computations/probes/gg_deuteron_bond/gg-deuteron-bond.witness.json`) and its tower $E_0$ from `per-observable-100x-status.witness.json`; its bare $V^3$ nucleon cell has $p = n$, so ${}^3\mathrm{H}$ and ${}^3\mathrm{He}$ share one predicted value. See `docs/audits/2026-11-25-binding-error-budget.md` §3.

#### Diagnostic routes for light-nuclear binding (unscored)

Unscored: no value below enters a count. Each row cites its canonical source. Witness `computations/mtower-diagnostics.witness.json`.

| Route | PR | Verdict | Key number | Canonical source | Lean |
|---|---|---|---|---|---|
| whole-word bound under cluster decomposition | #10573 | NEGATIVE | 4He AME / upper bound (Q_beta, D): `14.45` | `docs/audits/2026-11-30-mtower-open-questions.md` | `QOU/MassTheory/MTower/WholeWordRatioBound.lean (cluster_binding_le, cluster_binding_le_D, tail_le)` |
| ports per nucleon and per pair (stretch sign) | #10576 (F9c-F9e) | NEGATIVE | B(2H) per nucleon, per pair (T1, tower): `-4.339056, -0.5854363` | `computations/probes/mtower/briefs/f9e_port_colours_register.md` | `computations/probes/mtower/f9d_port_cluster.lean (F9d.port_cluster, F9d.condExp_unique)` |
| Nahm multi-slot sum (pentagon / quantum exponential) | #10607 (F18) | NEGATIVE | 4He/2H (lambda = 1/2): `5.3267` | `docs/audits/2026-12-01-mtower-f18-dilog-routes.md` | `computations/probes/mtower/f18_overunder_eps.lean (F18.eps3_borromean, F18.eps3_braid_rel)` |
| glued modes (PSD glue between nucleon modes) | #10620 (F15c) | NEGATIVE | max 4He/2H over the grid: `5.99872232481` | `computations/probes/mtower/mx0b/logdet_submodular_result.md` | `QOU/MassTheory/MTower/LogDetSubmodular.lean (sub_pairwise, group_diminishing)` |
| cable full-twist couplers T1/T2 on the whole nucleus word | #10560 (F10j(c)) | NEGATIVE | 4He/2H (T1, K = 30): `3.17803` | `computations/probes/mtower/briefs/f10j_c_block_register.md` | `none in the library (probe-local f10j_cable.lean, f10j_fusion.lean)` |
| slot constant f(1) (Weber closed form) | #10607 | DERIVED | f(1): `0.823051314580334` | `docs/audits/2026-12-01-mtower-f18-dilog-routes.md` | `none (asserted numerically to e^(-pi^2/ln q))` |
| orientation identity f(x) + f(1/x) (Gaussian) | #10607 | DERIVED | max residual: `6.94e-42` | `docs/audits/2026-12-01-mtower-f18-dilog-routes.md` | `none (asserted numerically to e^(-pi^2/ln q))` |
| q-Koide value Q(q0) = (1 + sech(2 ln q))/3 = d^2/(3(d^2 - 2)), d = [2]_q | #10623 | DIAGNOSTIC | shift from 2/3: `-1.0693%` | `docs/audits/2026-12-01-tau-open-strand-premise-memo.md` | `QOU/StandardModel/KoideQVersion.lean (koide_Q); QOU/StandardModel/KoideFibreDimension.lean (koide_from_dimension)` |
| neutron heavier than proton (tower) | #10610, #10619 | DIAGNOSTIC | Delta D (K = 20, tower): `0.161700417017326` | `computations/probes/mtower/f10o_results.md` | `computations/probes/mtower/f10o_free_neutron.lean (termwise_sign) [#10610]; computations/probes/mtower/f10o2_first_order.lean (leading_gap_pos) [#10619]` |

#### Table 3.2b: Symbolic 1D Q-CLT Binding Proxy Across Mass-Number Bands ($A \ge 2$)

| Mass-Number Band | Nuclides $N$ | Bound ($B_{\mathrm{pred}} > 0$) | Mean $\|\Delta B\|/B_{\mathrm{AME}}$ | Median $\|\Delta B\|/B_{\mathrm{AME}}$ | Median Error (`ppQ`) | Mean $B_{\mathrm{pred}}/A$ (MeV) | Mean $B_{\mathrm{AME}}/A$ (MeV) |
|---|---:|---:|---:|---:|---:|---:|---:|
| Very Low-$A$ ($2\text{--}16$) | `65` | `65/65 (100%)` | `57.16%` | `63.00%` | `6.30e+14` | `2.173` | `5.510` |
| Low/Mid-$A$ ($17\text{--}56$) | `327` | `327/327 (100%)` | `69.44%` | `71.19%` | `7.12e+14` | `2.420` | `8.026` |
| High-$A$ Med ($57\text{--}150$) | `1083` | `1083/1083 (100%)` | `70.28%` | `70.22%` | `7.02e+14` | `2.509` | `8.446` |
| Very High-$A$ ($\ge 151$) | `1067` | `1067/1067 (100%)` | `67.38%` | `67.58%` | `6.76e+14` | `2.557` | `7.844` |
| **All Measured ($A \ge 2$)** | `2542` | `2542/2542 (100%)` | `68.62%` | `68.93%` | `6.89e+14` | `2.509` | `8.064` |

*Assessment (Low-$A$ vs High-$A$ Binding):* In the few-body regime ($A \le 4$), replacing the 1D chain with the 3D complete-graph $K_A$ colour-flux plaquette (`M3a` exact Lanczos ground state in the $E_{\mathrm{osc}}$ chart) captures the tetrahedral jump from deuteron to $\alpha$-particle ($B_4/B_2 = 12.950$ vs AME2020 `12.720`, giving $B({}^4\mathrm{He}) = 29.329\;\mathrm{MeV}$, `+3.65%`). Across $A \ge 5$, the production mass table falls back to the 1D factorized symbolic Q-CLT chain, whose per-nucleon binding approaches $b_2 \approx 2.071\;\mathrm{MeV}$ asymptotically rather than the empirical $\sim 7.5\text{--}8.8\;\mathrm{MeV}$ nuclear saturation curve, producing a uniform `-67%` to `-70%` binding deficit across medium and heavy nuclei.

---

### 3.3 Category 3 — Charge, Hypercharge, $\alpha_{\mathrm{EM}}$, Coulomb Splits & Molecular Geometry

#### Table 3.3a: Electroweak / Electromagnetic Couplings & Mirror-Nuclei Coulomb Systematics

| Observable / Test | Predicted Value | Experimental Reference | Relative Error | `ppQ` Error Scale | Pull / Scatter | Status & Scope |
|---|---:|---:|---:|---:|---:|---|
| Electric charge quantization $Q(p), Q(n)$ | `+1, 0` ($c = 1/2$) | `+1, 0` ($\|Q_p + Q_e\|/e < 10^{-21}$) | `0` (exact) | `0` | Exact | **[Derived](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: proved topological writhe $Q = \tfrac{1}{2}\operatorname{writhe}(H)$ |
| Fine-structure $\alpha_{\mathrm{EM}}^{-1}$ (Schwinger Form B, 4-topology) | `137.035999127` | `137.035999177 ± 2.1e-8` | `-0.365 ppb` | `365225.8` | `-2.38σ` | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** on the additive form $1/\alpha = q[9]_q[10]_q + 2/(3\pi) + \alpha H(1 - h^2\alpha)$, $H = [2]_q/(8\pi)$, $h = q - q^{-1}$, with the $[10]_q$ tree coefficient and the $H$ normalisation; $2/(3\pi)$ and the 4-topology vertex-pair scalar $-h^2$ (`barOdd_eq`) are proved, its use as the $\alpha^2$ coefficient is the 2026-11-28 bar-odd ruling, and `ArchimedeanLimit`, `BlochSuslinUniqueness`, `BringZeroModeBlochClass` no longer gate it (`docs/audits/2026-11-28-form-b-alpha-premise-status.md`) |
| Fine-structure $\alpha_{\mathrm{EM}}^{-1}$ (2-loop Bloch-$B_3$ Form C) | `137.035999174` | `137.035999177 ± 2.1e-8` | `-0.024 ppb` | `24112.2` | **`-0.16σ`** | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: two-loop Bloch-$B_3(\mathbb{C})$ trilogarithm defect (within $1\sigma_{\mathrm{exp}}$!) |
| Fine-structure $\alpha_{\mathrm{EM}}^{-1}$ ($8\times 8$ Seifert $\kappa_{\mathrm{Seifert}}$) | `137.035995815` | `137.035999177 ± 2.1e-8` | `-24.53 ppb` | `2.45e+7` | `-160.1σ` | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: homological $b_1(\Sigma_4)=8$ Seifert pairing (`19.1x` closer than Witten $2\times 2$) |
| Fine-structure $\alpha_{\mathrm{EM}}^{-1}$ (legacy Witten $2\times 2$ CS) | `137.035935094` | `137.035999177 ± 2.1e-8` | `-467.64 ppb` | `4.68e+8` | `-3051.6σ` | **[Unclassified](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: legacy $2\times 2$ Chern–Simons baseline (`-0.468 ppm` gap vs Form B) |
| Rydberg constant $R_\infty h c$ (Schwinger Form B) | `13.605693133 eV` | `13.605693123 ± 1.5e-11 eV` | `+0.725 ppb` | `724872.2` | `+2.31σ` ($z_{\mathrm{comb}}$) | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: dependent row, not an independent test (error is $-2\times$ the Form B $\alpha^{-1}$ error); $\tfrac{1}{2}m_e c^2 \alpha_{\mathrm{EM}}^2$ with Form B $\alpha$ ($\sigma_{\mathrm{pred}} = 0.313\;\mathrm{ppb}$ from $m_e$) |
| Rydberg constant $R_\infty h c$ (2-loop Bloch-$B_3$ Form C) | `13.605693124 eV` | `13.605693123 ± 1.5e-11 eV` | `+0.043 ppb` | `42644.9` | **`+0.14σ`** ($z_{\mathrm{comb}}$) | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: dependent row, not an independent test (error is $-2\times$ the Form C $\alpha^{-1}$ error); two-loop Bloch-$B_3$ Rydberg (within $1\sigma_{\mathrm{comb}}$!) |
| Bare topological ${}^3\mathrm{H}\text{--}{}^3\mathrm{He}$ Coulomb | `0.0452 MeV` | `0.7638 MeV` | `-94.09%` (`5.9%` covered) | `9.41e+14` | `16.91x` short | **[Unclassified](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: zero-fit $\tanh(\ln q_0) B_{pp}$ on the ruled nucleon word; scope-limited negative, nuclear-geometry factor open |
| Mirror-nuclei Coulomb systematics ($N=8$, $A=3\text{--}39$) | Ratio `0.9748` | `1.0000` (AME2020 splits) | `-2.52%` mean | `2.52e+13` | `±8.87%` RMS | **[Unclassified](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: uniform-sphere Coulomb with $R=(\hbar c/m_\pi)A^{1/3}$ (coefficient 1 on $\hbar c/m_\pi$ selected, $A^{1/3}$ assumed; not $r_0=1.2$ fm); ratio rises with $A$, `0.806` at $A=3$, so quote per $A$ |

#### Table 3.3b: $q$-Weighted VSEPR Molecular Geometry & Condensed-Matter Benchmarks

| Molecule / Observable | Symmetry / Weighting | Predicted | Experimental | Residual | Relative Error | `ppQ` Error Scale | Pull $z_{\mathrm{exp}}$ |
|---|---|---:|---:|---:|---:|---:|---:|
| $\theta(\mathrm{CH_4})$ | Fixed $T_d$ angle $\arccos(-1/3)$, no $q$ | `109.4712°` | `109.4712°` | `0.0000°` | `+5.796 ppb` | `5.80e+6` | `0.00σ` |
| $\theta(\mathrm{CO_2})$ | Fixed $D_{\infty h}$ angle $180°$, no $q$ | `180.0000°` | `180.0000°` | `0.0000°` | `0` | `0` | `0.00σ` |
| $\theta(\mathrm{NH_3})$ | $C_{3v}$ $AX_3E_1$ ($q$ bond vs $q^3$ lone pair) | `106.8802°` | `106.6700°` | `+0.2102°` | `+0.20%` | `1.97e+12` | `+4.20σ` |
| $\theta(\mathrm{H_2O})$ | $C_{2v}$ $AX_2E_2$ ($2\times q$ vs $2\times q^3$) | `104.7195°` | `104.4776°` | `+0.2419°` | `+0.23%` | `2.31e+12` | `+24.19σ` |
| $\theta(\mathrm{C_2H_4})$ | $C_{2v}$ planar $AX_3$ ($q^2$ double vs $q$ single) | `117.2322°` | `116.6000°` | `+0.6322°` | `+0.54%` | `5.42e+12` | `+6.32σ` |
| $\theta(\mathrm{H_2S})$ | **[Selected](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: fixed $90°$, no $q$: the pure-$p$ base is chosen per molecule (not the $AX_2E_2$ model used for $\mathrm{H_2O}$), and where the sp$^3$/pure-$p$ switch sits is open | `90.0000°` | `92.1100°` | `-2.1100°` | `-2.29%` | `2.29e+13` | `-42.20σ` |
| $L_{\mathrm{vap}}(\mathrm{H_2O})$ | $2h_A^2 E_{\mathrm{OH}}$ ($h_A = q - q^{-1}$) with empirical $E_{\mathrm{OH}} = 458.9\;\mathrm{kJ/mol}$ | `40.1136 kJ/mol` | `40.6570 kJ/mol` | `-0.5434 kJ/mol` | `-1.34%` | `1.34e+13` | `-27.17σ` |

*Note on Table 3.3b.* $\mathrm{CH_4}$, $\mathrm{CO_2}$ and $\mathrm{H_2S}$ are the fixed angles $\arccos(-1/3)$, $180°$ and $90°$, with no $q$ (`computations/master_atlas_jacobian_80dps.py`). $\mathrm{H_2S}$ uses $90°$ although $\mathrm{H_2O}$ uses the $q$-weighted $AX_2E_2$ model. That $90°$ is the pure-$p$ base, chosen per molecule for the third row (`computations/molecular_angle_master_table.py`), and where the sp$^3$/pure-$p$ switch sits is open (`computations/hybridization_sp_gap_braid.py`), so the row is labelled Selected. Only $\mathrm{NH_3}$, $\mathrm{H_2O}$ and $\mathrm{C_2H_4}$ depend on $q$. $L_{\mathrm{vap}}(\mathrm{H_2O}) = 2h_A^2 E_{\mathrm{OH}}$ uses the empirical literal $E_{\mathrm{OH}} = 458.9\;\mathrm{kJ/mol}$.

*Assessment (Charge & EM Sector):* Electric charge quantization is exact ($0\;\mathrm{ppQ}$) from topological writhe $Q(H) = \tfrac{1}{2}\operatorname{writhe}(H)$. In the additive Schwinger Form B cubic, `QOU.Archimedean.EmFermionLoopFourTopology` proves symbolically over $\mathbb{Q}(q)$ that summing all four signed chiral 2-vertex crossing topologies $(\epsilon_1,\epsilon_2)\in\{+,-\}^2$ on $U_q(\mathfrak{sl}_2)$ `EmFermionLoop` cancels the $\pm h_A m(\sigma_2)$ chiral tadpoles identically to $-1\cdot h_A^2$ ($h_A = q - q^{-1}$); taking that scalar as the $\alpha^2$ coefficient is the 2026-11-28 bar-odd ruling, not a proof. The resulting cubic reproduces $\alpha_{\mathrm{EM}}^{-1}$ to `-0.365 ppb` (`-2.38`$\sigma_{\mathrm{exp}}$) and the hydrogenic Rydberg constant $R_\infty h c = \tfrac{1}{2}m_e c^2 \alpha_{\mathrm{EM}}^2$ to `+0.725 ppb` ($z_{\mathrm{comb}} = +2.31\sigma$ once the `0.313 ppb` CODATA $m_e$ uncertainty is propagated). Adding the zero-parameter weight-3 Bloch-$B_3(\mathbb{C})$ trilogarithm defect $c_2^{\mathrm{Bloch}} = H(q_0)(\zeta(3)-\operatorname{Li}_3(q_0^{-2}))/(8\pi)$ (`QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger`, conditional on `AlphaEmTwoLoopBlochSchwingerClass`) brings $\alpha_{\mathrm{EM}}^{-1}$ to `-0.024 ppb` (`-0.16`$\sigma_{\mathrm{exp}}$) and $R_\infty h c$ to `+0.043 ppb` ($z_{\mathrm{comb}} = +0.14\sigma$). On the Chern–Simons arm, replacing Witten's legacy $2\times 2$ baseline (`-467.64 ppb`) with the $8\times 8$ homological Seifert pairing $\kappa_{\mathrm{Seifert}}(q_0) = q_0^8/(\Delta_{2,9}(q_0)\Delta_{3,5}(q_0))$ on $H_1(\Sigma_4;\mathbb{Z})\cong\mathbb{Z}^8$ narrows the residual $19.1\times$ to `-24.53 ppb`. In nuclear isospin doublets, the bare topological ratio $\tanh(\ln q_0) = 0.103964$ accounts for only `5.9%` of the ${}^3\mathrm{H}\text{–}{}^3\mathrm{He}$ split without nuclear-radius input (a scope-limited negative on the ruled nucleon word), while canonical nuclear-radius Coulomb across $8$ mirror pairs ($A = 3\text{--}39$) matches AME2020 splits with mean ratio `0.9748` ($\pm 8.87\%$ RMS). Molecular bond angles agree to `0–5.8 ppb` for $\mathrm{CH_4}$ and $\mathrm{CO_2}$, which are fixed angles with no $q$; the $q$-weighted lone-pair and double-bond models ($\mathrm{NH_3}, \mathrm{H_2O}, \mathrm{C_2H_4}$) are within `0.20%–0.54%`, and the fixed $90°$ for $\mathrm{H_2S}$ misses by `2.29%`.

---

### 3.4 Category 4 — Weak $\beta$-Decay ($Q_{\beta^-}$ & Weak Scale)

#### Table 3.4a: Free-Neutron Conditional Split, Bare Monotone Transfer-Matrix Benchmarks, & Weak Scale

| Transition / Observable | Formulation | Predicted | Experimental | Relative Error | `ppQ` Error Scale | Pull $z_{\mathrm{exp}}$ | Status |
|---|---|---:|---:|---:|---:|---:|---|
| Free neutron $n \to p e^- \bar\nu_e$ | Conditional $T^3$ weight-trace split (`V^3`) | `0.32543 MeV` | `0.78233 MeV` | `-58.40%` | `5.84e+14` | `-1202367.3σ` | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: Conditional (`C1–C3`); **calibration cross-check**, fails $\times 2.404$ (owner ruling 2026-06-26) |
| ${}^3\mathrm{H} \to {}^3\mathrm{He}$ | Bare monotone transfer-matrix skein shift | `0.03675 MeV` | `0.01861 MeV` | `+97.50%` | `9.75e+14` | `+1814.4σ` | **[Unclassified](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: Zero-fit TM proxy |
| ${}^{14}\mathrm{C} \to {}^{14}\mathrm{N}$ | Bare monotone transfer-matrix skein shift | `0.14379 MeV` | `0.15648 MeV` | `-8.11%` | `8.11e+13` | `-317.3σ` | **[Unclassified](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: Zero-fit TM proxy (`-8.11%`) |
| ${}^{60}\mathrm{Co} \to {}^{60}\mathrm{Ni}$ | Bare monotone transfer-matrix skein shift | `0.08553 MeV` | `0.31817 MeV` | `-73.12%` | `7.31e+14` | `-1789.5σ` | **[Unclassified](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: Zero-fit TM proxy |
| ${}^{90}\mathrm{Sr} \to {}^{90}\mathrm{Y}$ | Bare monotone transfer-matrix skein shift | `0.05482 MeV` | `0.54590 MeV` | `-89.96%` | `9.00e+14` | `-7015.4σ` | **[Unclassified](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: Zero-fit TM proxy |
| ${}^{137}\mathrm{Cs} \to {}^{137}\mathrm{Ba}$ | Bare monotone transfer-matrix skein shift | `0.15314 MeV` | `0.51400 MeV` | `-70.21%` | `7.02e+14` | `-1718.4σ` | **[Unclassified](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: Zero-fit TM proxy |
| ${}^{210}\mathrm{Bi} \to {}^{210}\mathrm{Po}$ | Bare monotone transfer-matrix skein shift | `0.52314 MeV` | `1.16270 MeV` | `-55.01%` | `5.50e+14` | `-10659.3σ` | **[Unclassified](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: Zero-fit TM proxy |
| Electroweak VEV $v_{\mathrm{weak}}$ ($N_v = 262.418169$) | Bring–Schwinger fixed point $1/\alpha_v = T_{\mathrm{EW}} - \alpha_v H(1 - \hbar_q^2 \alpha_v)$ | `246.219644 GeV` | `246.219651 ± 6.3e-5 GeV` | **`-29.37 ppb`** | `2.94e+7` | **`-0.11σ`** | **[Conditional](folio/quantum-observable-universe/notation/glossary-estimate-status.md)**: Bring–Schwinger fixed point ($G_F$ within $1\sigma_{\mathrm{exp}}$!) |

*Note on Table 3.4a.* The transfer-matrix rows use form (a), $Q = |\log_q(P_{\mathrm{dau}}/P_{\mathrm{par}})|\,\hbar_q\,m_e/3$ (`computations/spectral_decomposition_qvalue_d.py`). Form (b), $|\ln(P_{\mathrm{dau}}/P_{\mathrm{par}})|\,m_e/3$, is the deprecated normalisation; it differs from (a) only by the constant $\hbar_q/\ln q$. Form (c), the $q$-weighted channel model of `appendix-mass-binding-algorithms/qvalue-derivation-chain.md`, is a separate model and is not adopted. The scale constant $c$ in $Q = c\,|\ln(P_{\mathrm{dau}}/P_{\mathrm{par}})|$ is chosen, not derived: `QOU.Nuclear.LogFormUniqueness.eq_mul_log_of_mul_add` forces the $c\log$ form and leaves $c$ free.

#### Table 3.4b: Isobaric Mass-Difference $Q_{\beta^-} = M(Z, N) - M(Z+1, N-1) - m_e$ Across Measured $\beta^-$ Emitters

Evaluated across all `1,010` non-estimated exothermic $\beta^-$ transitions ($Q_{\beta^-}^{\mathrm{AME}} > 10\;\mathrm{keV}$) present in `mass-table-comprehensive.witness.json`:

| Mass-Number Band | Transitions $N$ | Predicted Exothermic ($Q_{\mathrm{pred}} > 0$) | Mean $\|\Delta Q\|/Q_{\mathrm{AME}}$ | Median $\|\Delta Q\|/Q_{\mathrm{AME}}$ | Median Error (`ppQ`) | Physical Diagnosis |
|---|---:|---:|---:|---:|---:|---|
| Free Neutron ($A = 1$) | `1` | `1/1` | `58.4%` | `58.4%` | `5.84e+14` | Exothermic (`0.325` vs `0.782 MeV`, `-58.4%`) |
| Very Low-$A$ ($2\text{--}16$) | `27` | `27/27` | `95.8%` | `98.0%` | `9.80e+14` | Missing 3D cluster + symmetry energy |
| Low/Mid-$A$ ($17\text{--}56$) | `175` | `175/175` | `91.9%` | `96.3%` | `9.63e+14` | Missing Pauli asymmetry + Coulomb shift |
| High-$A$ Med ($57\text{--}150$) | `514` | `514/514` | `90.9%` | `93.9%` | `9.39e+14` | Isobaric parabola absent in 1D Q-CLT chain |
| Very High-$A$ ($\ge 151$) | `293` | `293/293` | `97.2%` | `84.7%` | `8.47e+14` | Large $Z$ Coulomb gradient omitted |
| **All Measured ($A \ge 1$)** | `1010` | `1010/1010` | `93.0%` | `92.7%` | `9.27e+14` | Ruled-law $B$: sign from the $T_z$-even bond, flat $Q$ until Coulomb / $T(T+1)$ terms land |

*Assessment ($\beta$-Decay & Weak Scale):* On the single-nucleon baseline, the $T^3$ weight-trace split on the cost-minimal $\gamma\gamma$-reachable Borromean braid $V^3 = (\sigma_1 \sigma_2^{-1})^3$ (conditional on conjectures `C1–C3`) gives $Q_{\beta^-}(n) = 0.325434\;\mathrm{MeV}$ (`-58.40%` vs `0.782334 MeV`). For composite nuclei ($A \ge 2$), bare monotone transfer-matrix skein shifts (`Table 3.4a`) land in the physical keV–MeV window (best at ${}^{14}\mathrm{C}$, `-8.11%`), whereas direct mass-table subtraction $M(Z,N) - M(Z+1,N-1) - m_e$ (`Table 3.4b`) predicts `1,009 / 1,009` exothermic composite transitions on the ruled log-law binding (free baseline subtracted, $T_z$-even bond; PR #9675). The sign is fixed but $Q$ is the same for every nucleus, because the 1D chain still has no Coulomb repulsion $\propto Z(Z-1)/A^{1/3}$ and no $T(T+1)$ / neutron-excess term $\propto (N-Z)^2/A$. Before the repair every composite row gave the same $-1.793\;\mathrm{MeV}$ (`composite_beta_sign_decomposition_probe.py`). On the electroweak scale fixing $G_F$, the Bring–Schwinger fixed point $1/\alpha_v = T_{\mathrm{EW}}(q_0) - \alpha_v H(q_0)(1 - \hbar_{q_0}^2 \alpha_v)$ (`QOU.StandardModel.ElectroweakBringSchwingerBridge`) yields $N_v = 262.418169$ and $v_{\mathrm{weak}} = 246.219644\;\mathrm{GeV}$ (`-29.37 ppb`, `-0.11`$\sigma_{\mathrm{exp}}$ vs PDG $G_F$, within $1\sigma_{\mathrm{exp}}$), leaving discharge of its conditional hypothesis class and nuclear Fermi / Gamow–Teller matrix elements for unconditional $\Gamma_\beta$ half-lives.

---

### 3.5 Category 5 — $\alpha$-Decay & Heavy / Composite Fission

#### Table 3.5a: Gamow WKB $\alpha$-Tunneling at Experimental $Q_\alpha$ & $N = 126$ Shell Preformation

| Emitter / Mechanism | $(Z, N, A)$ | $Q_\alpha^{\mathrm{AME}}$ (MeV) | $T_{1/2}^{\mathrm{exp}}$ (s) | $T_{1/2}^{\mathrm{model}}$ (s) | $\log_{10}(T_{\mathrm{model}}/T_{\mathrm{exp}})$ (dex) | Factor Error | Notes |
|---|---|---:|---:|---:|---:|---:|---|
| `8Be` (bare WKB, $S_\alpha=1$) | `(4, 4, 8)` | `0.0918` | `8.19e-17` | `6.29e-16` | `+0.885` | `7.68x` | 81.9 as (resonance) |
| `212Po` (bare WKB, $S_\alpha=1$) | `(84, 128, 212)` | `8.9542` | `2.94e-7` | `1.32e-7` | `-0.350` | `2.24x` | 294.4 ns (open shell, N=128) |
| `214Po` (bare WKB, $S_\alpha=1$) | `(84, 130, 214)` | `7.8335` | `1.64e-4` | `1.19e-4` | `-0.139` | `1.38x` | 163.6 us (open shell, N=130) |
| `222Rn` (bare WKB, $S_\alpha=1$) | `(86, 136, 222)` | `5.5904` | `3.30e+5` | `4.60e+5` | `+0.144` | `1.39x` | 3.8215 d (open shell, N=136) |
| `210Po` (bare WKB, $S_\alpha=1$) | `(84, 126, 210)` | `5.4075` | `1.20e+7` | `6.61e+5` | `-1.257` | `18.08x` | Closed $N=126$ shell ($S_\alpha^{\mathrm{emp}} = 0.0553$) |
| `226Ra` (bare WKB, $S_\alpha=1$) | `(88, 138, 226)` | `4.8707` | `5.05e+10` | `7.81e+10` | `+0.189` | `1.55x` | 1600 y (open shell, N=138) |
| `238U` (bare WKB, $S_\alpha=1$) | `(92, 146, 238)` | `4.2699` | `1.41e+17` | `3.58e+17` | `+0.405` | `2.54x` | 4.468 Gy (open shell, N=146) |
| **`210Po` + Mayer–Jensen $S_\alpha^{\mathrm{MJ}}=1/20$** | `(84, 126, 210)` | `5.4075` | `1.20e+7` | `1.32e+7` | **`+0.044`** | **`1.11x`** | Parameter-free $(1h_{9/2}, 3p_{1/2}/2g_{9/2})$ shell preformation |

- **Measured inputs:** every WKB row takes $Q_\alpha^{\mathrm{AME}}$ from AME2020, a measured input, so these rows test the barrier kinematics and not a derived $Q_\alpha$ (that is Table 3.5b). The Mayer–Jensen preformation $S_\alpha^{\mathrm{MJ}} = 1/20$ is applied only to ${}^{210}\mathrm{Po}$; every other row uses $S_\alpha = 1$.

- **Composite Generation Fission Threshold (`gap3b`):** Machine-checked Hecke algebra identities prove $\sigma_1^9 = P_6(h_0)\sigma_1^3 + h_3 \cdot 1$ and strict super-additivity $Q_3 = E(9) - 3E(3) > 0$ for all $q > 1$ across all four subtracted torus functionals, opening the 3-body decay cut $T(2,9) \to 3\,T(2,3)$ on the second Riemann sheet ($\operatorname{Im} z_{\mathrm{pole}} = -\Gamma_9/2 < 0$) and algebraically excluding a stable fourth odd-torus generation at winding $n = 9$ (Fock-space continuum embedding carried as explicit hypothesis `CompositeT29DecayExclusionHypothesis`).

#### Table 3.5b: Fully Derived $Q_\alpha$ Across Measured Exothermic $\alpha$-Emitters ($N = 1,051$) & Heavy-Emitter Sensitivity

| Regime / Model | Sample / Nuclide | Exothermic ($Q_\alpha^{\mathrm{pred}} > 0$) | $Q_\alpha^{\mathrm{pred}}$ vs $Q_\alpha^{\mathrm{AME}}$ | Relative / `dex` Error | Median Error (`ppQ`) | Tunneling Assessment |
|---|---|---:|---:|---:|---:|---|
| High-$A$ Med ($57\text{--}150$, mixed: chain + $K_4$ ${}^4\mathrm{He}$) | `N = 178` | `178/178 (100%)` | Med `19.79` vs `1.73 MeV` | Med `1043.2%` (Mean `1265.2%`) | `1.04e+16` | 1D chain underbinds parent/daughter slope $\Delta B/\Delta A$ |
| Very High-$A$ ($\ge 151$, mixed: chain + $K_4$ ${}^4\mathrm{He}$) | `N = 873` | `873/873 (100%)` | Med `19.79` vs `5.41 MeV` | Med `265.7%` (Mean `445.7%`) | `2.66e+15` | Over-exothermic ($Q_\alpha^{\mathrm{pred}} \approx 21\;\mathrm{MeV}$) without shell/Coulomb |
| **All Measured Exothermic ($A \ge 6$, mixed)** | `N = 1051` | `1051/1051 (100%)` | Med `19.79` vs `4.71 MeV` | Med `320.3%` (Mean `584.5%`) | `3.20e+15` | All `1,051` exothermic; ~93% of the $Q_\alpha$ error is inherited from the binding slope |
| **Chain only, self-consistent ($A \ge 6$)** | `N = 1051` | `0/1051` | Med `-2.70` vs `4.71 MeV` | Med `157.3%` (Mean `193.3%`) | `1.57e+15` | Chain ${}^4\mathrm{He}$ (extrapolated) = `6.84 MeV`; one $\alpha$-line slope for every pair, so $Q_\alpha$ is constant (`AlphaQInheritance.lean`) |
| FCC $k=12$ cluster model (`H2_FCC_k12_std`) | `210Po` | `Yes` | `2.18` vs `5.41 MeV` | `-59.7%` (`+32.80 dex` in $T_{1/2}$) | `5.97e+14` | Gamow sensitivity `-5.37 dex/MeV` |
| FCC $k=12$ cluster model (`H2_FCC_k12_std`) | `212Po` | `Yes` | `2.09` vs `8.95 MeV` | `-76.6%` (`+48.24 dex` in $T_{1/2}$) | `7.66e+14` | Gamow sensitivity `-2.39 dex/MeV` |
| FCC $k=12$ cluster model (`H2_FCC_k12_std`) | `238U` | `Yes` | `3.97` vs `4.27 MeV` | `-7.1%` (`+3.15 dex` in $T_{1/2}$) | `7.13e+13` | Gamow sensitivity `-8.52 dex/MeV` |

*Assessment ($\alpha$-Decay):* The barrier-penetration kinematics are quantitatively sound: Gamow WKB tunneling at the measured $Q_\alpha^{\mathrm{AME}}$, with FCC touching radii and no fitted parameter, reproduces half-lives across **24 orders of magnitude** ($10^{-17}\;\mathrm{s}$ to $10^{17}\;\mathrm{s}$) within `0.14–0.89 dex` on open-shell emitters, and the $N=126$ magic-shell suppression in ${}^{210}\mathrm{Po}$ (`-1.26 dex` bare) is closed to **`+0.044 dex` (`10.6%` in $T_{1/2}$)** by the parameter-free Mayer–Jensen combinatorial preformation factor $S_\alpha^{\mathrm{MJ}} = \tfrac{1}{10}\times\tfrac{2}{10} = \tfrac{1}{20}$. On the open-shell emitters, Racah seniority-$0$ coherent-pair preformation $W(k,\Omega) = k(\Omega - k + 1)$ (`QOU.Nuclear.AlphaSeniorityPreformation`, PR #10004) brings ${}^{212}\mathrm{Po}$ / ${}^{214}\mathrm{Po}$ from `+1.65` / `+1.86 dex` under literal single-pair counting to `+0.161` / `+0.168 dex` ($S = 25/81$, $40/81$); this is still slightly worse than bare WKB on ${}^{214}\mathrm{Po}$ (`-0.139 dex`), and ${}^{222}\mathrm{Rn}$, ${}^{226}\mathrm{Ra}$, ${}^{238}\mathrm{U}$ need $S_\alpha > 1$, so no admissible preformation closes them (`QOU.Nuclear.AlphaPreformationBound`): their miss is on the barrier side. Conversely, when $Q_\alpha$ is computed purely from unclosed heavy-nuclide Q-CLT masses (`Table 3.5b`), multi-MeV parent/daughter binding errors are exponentially amplified by the Gamow sensitivity $|\partial \log_{10} T_{1/2}/\partial Q_\alpha| \approx 2.4\text{--}10\;\mathrm{dex/MeV}$, yielding `3.15–48.2 dex` half-life offsets until $A \ge 5$ binding saturation is derived.

### 3.6 Pin Sensitivity — Error at the Held Muon Pin

#### Table 3.6a: Error at the Active Proton Pin vs at the Held Muon Pin

Both columns are computed by the generator from `pred` and `pred_at_muon_pin` in `computations/master-atlas-80dps.witness.json` (80-dps `mpmath`). The two pins differ by $\Delta q_0/q_0 = +11.61\;\mathrm{ppb}$; a shift of this size moves the sub-ppb rows by tens to hundreds of ppb, so their agreement depends on which pin is held.

| Observable | Error at proton pin (active) | Error at muon pin (held) | Shift | Note |
|---|---:|---:|---:|---|
| Muon $m_\mu$ | `+211.206 ppb` | `0.0 ppb` | `-211.2 ppb` | the muon pin itself; $0$ by construction |
| Proton $m_p$ | `-0.003 ppb` | `-243.9 ppb` | `-243.9 ppb` | the proton pin itself; $0$ at the active pin |
| Meson ratio $m_{K^\pm}/m_{\pi^\pm}$ | `+51.428 ppb` | `+56.0 ppb` | `+4.6 ppb` | independent row |
| Charged kaon $m_{K^\pm}$ | `+51.428 ppb` | `+56.0 ppb` | `+4.6 ppb` | dependent: same error as $m_K/m_\pi$ |
| $\alpha_{\mathrm{EM}}^{-1}$ (Form B) | `-0.365 ppb` | `+79.0 ppb` | `+79.4 ppb` | independent row |
| $\alpha_{\mathrm{EM}}^{-1}$ (Form C) | `-0.024 ppb` | `+79.3 ppb` | `+79.4 ppb` | Form B plus the two-loop Bloch-$B_3$ term |
| $R_\infty h c$ (Form B) | `+0.725 ppb` | `-158.0 ppb` | `-158.7 ppb` | dependent: $-2\times$ the Form B $\alpha^{-1}$ error |
| $R_\infty h c$ (Form C) | `+0.043 ppb` | `-158.7 ppb` | `-158.7 ppb` | dependent: $-2\times$ the Form C $\alpha^{-1}$ error |
| $v_{\mathrm{weak}}$ | `-29.374 ppb` | `-216.4 ppb` | `-187.0 ppb` | independent row |

---

## 4. Symbolic Q-CLT Proxy Justification & Formal Scope Boundary

Why does the comprehensive nuclear table achieve `~0.57%` rest-mass accuracy across `2,542` measured nuclides while missing `~68.6%` of total nuclear binding energy and failing isobaric $Q_\beta$ / $Q_\alpha$ differences? Both the justification of the symbolic proxy and the exact mathematical reason for its $A \ge 5$ saturation deficit are **machine-checked theorems in Lean 4**:

| Lean 4 Module | Key Machine-Checked Declarations | Mathematical Statement & Physical Consequence |
|---|---|---|
| `QOU.CategoricalMassMarkov` | `CategoricalMassMarkov.ofHecke`, `ofHecke_Φ_apply`, `ofHecke_φ_zero`, `ofHecke_φ_succ` | Constructs the exact categorical mass endomorphism and proves compatibility of the canonical Markov trace $z = q^3/(q^2+1)$ across inductive Hecke tower inclusions $H_n(q) \hookrightarrow H_{n+1}(q)$. Justifies evaluating composite braid traces algebraically without free parameters. |
| `QOU.Observations.QCltMarkovSecondMoment`, `QOU.Observations.QCltCut` | `QCltMarkovSecondMoment.tau_S_sq`, `QCltCut.q_eq_one_of_fourth_limit`, `QCltCut.not_qCltCut_of_classical_fourth`; `ClassicalClt` (open hypothesis class, no instance) | Proves the exact second moment $\tau_n(S_n^2) = n(\delta\varepsilon - \varepsilon^2)$ of the centred generator sum, and that a classical fourth-moment limit $3v^2$ forces $q = 1$ in the cut-form $q$-CLT class. With the exact fourth-moment probe ($m_4/m_2^2 \to 3$ at $q = 11/10,\,3/2,\,2$; `docs/audits/2026-11-27-qclt-fourth-moment-classical.md`) this gives **no $q$-Gaussian limit at $q \ne 1$**: the fluctuation limit under $\mathrm{tr}_M$ is classical. The classical CLT for $\mathrm{tr}_M$ is open, as is an error-controlled averaging theorem licensing approximate evaluation of $\mathrm{tr}_M$ at large strand count. The binding proxy $-\alpha \ln\lvert\tau_M\rvert$ rests on the factorised-log-sum ansatz (Conditional), not on a CLT theorem. |
| `QOU.MassTheory.AmeBindingNotPairwise` | `ame_b3_ne_zero`, `ame_not_isPairwise` | Proves from $B({}^2\mathrm{H}), B({}^3\mathrm{H}), B({}^4\mathrm{He})$ that the irreducible 3-body cumulant is strictly nonzero ($b_3 \neq 0$): **no pairwise two-body graph Hamiltonian can reproduce light-nuclear binding.** Explains why higher-order $K_A$ plaquette cumulants (`Table 3.2a`) are mathematically mandatory. |
| `QOU.MassTheory.ChainBindingNoSaturationPeak` | `chainPerNucleon_eq_hyperbola`, `chain_no_saturation_peak` | Proves that any 1D nearest-neighbor chain satisfies $B_{\mathrm{chain}}(A)/A = b_2(1 - 1/A)$, which is strictly increasing and bounded above by $b_2 \approx 2.071\;\mathrm{MeV}$ with **no local maximum at $A \approx 56$**. Certifies that `mass-table-comprehensive` (`principled-derivation (Q-CLT proxy)`) is a rigorous 1D baseline, not a complete 3D nuclear shell/cluster theory. |

---

## 5. Open Mathematical Derivations & Deterministic Witness Provenance

### 5.1 Ranked Frontier of Open Derivations

| Priority | Open Problem | Current Quantitative Gap | Downstream Impact When Closed |
|---:|---|---|---|
| **1** | **Muon–Proton $q_0$ Residual ($\Delta_{\mu p}$; Muon Pin On Hold)** | $m_\mu$ residual `+211.21 ppb` ($9.70\sigma_{\mathrm{exp}}$) at active proton $q_0$, equivalent to $\Delta q_0 / q_0 = +11.61\;\mathrm{ppb}$ relative to the on-hold muon-ratio pin | Rederives the muon-ratio relation under current lepton braid words, unifying lepton and baryon $q_0$ anchors below CODATA $1\sigma$ (`21.8 ppb`). |
| **2** | **Prove the Form B Additive Form, Discharge the Form C Bloch-$B_3$ Class & $\alpha_{\mathrm{EM}}^{-1}$ Arm Selection** | Form B, conditional on the additive form $1/\alpha = q[9]_q[10]_q + 2/(3\pi) + \alpha H(1 - h^2\alpha)$, $h = q - q^{-1}$ (with the $[10]_q$ tree coefficient and the $H = [2]_q/(8\pi)$ normalisation), is at `-0.365 ppb` (`-2.38`$\sigma_{\mathrm{exp}}$), conditional 2-loop Bloch-$B_3$ Form C is at `-0.024 ppb` (`-0.16`$\sigma_{\mathrm{exp}}$), and $8\times 8$ Seifert CS is at `-24.53 ppb` | Removes the additive-form premise of Form B and `AlphaEmTwoLoopBlochSchwingerClass` of Form C, and selects a unique parameter-free electromagnetic coupling across QED, Rydberg, and hadron sectors. |
| **3** | **Unconditional Free-Neutron $Q_{\beta^-}$ & $\Delta m_{np}$ Sign** | Conditional $T^3$ weight-trace split gives `0.3254 MeV` vs `0.7823 MeV` (`-58.40%`); $m_n - m_p$ underpredicts by `-0.4569 MeV` | Discharges conjectures `C1–C3`, fixes $m_n$ to sub-ppm accuracy, and anchors the $A=1$ weak-decay threshold. |
| **4** | **$A \ge 5$ 3D Cluster, Pauli & Coulomb Saturation** | 1D Q-CLT proxy underbinds $A \ge 5$ by `~68.6%` (`2.07` vs `~8.5 MeV/A`), leaving composite $Q_{\beta^-}$ flat at the free-neutron value for every nucleus (sign repaired, PR #9675) and shifting $Q_\alpha$ by `3–45 MeV` | Simultaneously closes medium/heavy nuclear binding $B(Z,N)$, composite $\beta$-stability valleys, and derived heavy-emitter $\alpha$ half-lives. |
| **5** | **Discharge Conditional Bring–Schwinger Fixed-Point Class for $N_v$ & $\beta$-Rate Matrix Elements** | Conditional Bring–Schwinger fixed point gives $N_v = 262.418169$, $v_{\mathrm{weak}} = 246.219644\;\mathrm{GeV}$ (`-29.37 ppb`, `-0.11`$\sigma_{\mathrm{exp}}$ vs PDG $G_F$); nuclear Fermi / Gamow–Teller matrix elements remain open | Discharges the conditional electroweak fixed-point class and enables unconditional first-principles prediction of weak decay rates ($\Gamma_\beta, \tau_n, \tau_\mu$) from $(m_e, q_0)$ alone. |

### 5.2 Redisplay, Regeneration & QA Gate Commands

```bash
# Redisplay the rendered scorecard to stdout (no file writes):
python3 scripts/generate-accuracy-scorecard.py --print

# Regenerate ACCURACY.md after upstream witness updates:
python3 scripts/generate-accuracy-scorecard.py --write

# Run the strict QA gate (witness health + drift check + hygiene + README link):
python3 scripts/generate-accuracy-scorecard.py --check --qa-report

# Run via the unified compute-QA harness:
python3 scripts/compute-qa.py --gate accuracy-scorecard
```

### 5.3 Deterministic Upstream Witness Provenance

`ACCURACY.md` intentionally omits transient git `HEAD` commit hashes and wall-clock timestamps so that the document changes **if and only if** an upstream witness or reference dataset moves:

| Upstream Witness / Dataset | SHA-256 (`[:12]`) | Gate Status | Scorecard Sections Fed |
|---|---:|---|---|
| [`computations/master-atlas-80dps.witness.json`](computations/master-atlas-80dps.witness.json) | `6046a80c1f13` | `allPassed: true` | §1, §2, §3.1, §3.3, §3.4 |
| [`computations/per-observable-100x-status.witness.json`](computations/per-observable-100x-status.witness.json) | `d23402ff5cf4` | `allPassed: true` | §2, §3.1a, §3.2a (tower E_0), §3.4a |
| [`computations/alpha-em-schwinger-ladder.witness.json`](computations/alpha-em-schwinger-ladder.witness.json) | `ea2dde2dea79` | `allPassed: true` | §1, §2, §3.3a, §5.1 |
| [`computations/alpha/alpha_em_two_loop_bloch_schwinger_probe.witness.json`](computations/alpha/alpha_em_two_loop_bloch_schwinger_probe.witness.json) | `648a4b8f74ff` | `allPassed: true` | §1, §2, §3.3a, §5.1 |
| [`computations/alpha/alpha-em-seifert-kappa-pairing.witness.json`](computations/alpha/alpha-em-seifert-kappa-pairing.witness.json) | `5ddbb194b6c7` | `allPassed: true` | §3.3a, §5.1 |
| [`computations/atom-electron-mass.witness.json`](computations/atom-electron-mass.witness.json) | `f58f4af4309f` | `allPassed: true` | §3.3a |
| [`computations/probes/electroweak-bring-schwinger-bridge.witness.json`](computations/probes/electroweak-bring-schwinger-bridge.witness.json) | `d39e8c3c3fb5` | `allPassed: true` | §2, §3.4a, §5.1 |
| [`computations/mass-table-comprehensive.witness.json`](computations/mass-table-comprehensive.witness.json) | `68fa90cae3e7` | `allPassed: true` | §2, §3.1b–c, §3.2b, §3.4b, §3.5b, §4 |
| [`computations/data/ame2020.json`](computations/data/ame2020.json) | `a74f4204c189` | Reference dataset (`3558` entries) | §2, §3.1b–c, §3.2a–b, §3.4b, §3.5b |
| [`computations/probes/gap1b_4he_tetrahedral_k4_flux_ring/gap1b-4he-tetrahedral-k4-flux-ring.witness.json`](computations/probes/gap1b_4he_tetrahedral_k4_flux_ring/gap1b-4he-tetrahedral-k4-flux-ring.witness.json) | `a304aef07c94` | `allPassed: true` | §2, §3.2a, §3.5b |
| [`computations/probes/gap2b_mtau_s3_circulant_koide_test/gap2b-mtau-s3-circulant-koide-probe.witness.json`](computations/probes/gap2b_mtau_s3_circulant_koide_test/gap2b-mtau-s3-circulant-koide-probe.witness.json) | `cf26dc3f95b7` | `allPassed: true` | §2, §3.1a |
| [`computations/probes/gap3b_t29_composite_decay_threshold/gap3b-t29-composite-decay-threshold.witness.json`](computations/probes/gap3b_t29_composite_decay_threshold/gap3b-t29-composite-decay-threshold.witness.json) | `9b70d2c86ec5` | `allPassed: true` | §2, §3.5a |
| [`computations/u1-hypercharge-assignment.witness.json`](computations/u1-hypercharge-assignment.witness.json) | `a2b8923c9cc0` | `allPassed: true` | §2, §3.3a |
| [`computations/charge-coulomb-tn3he-derived.witness.json`](computations/charge-coulomb-tn3he-derived.witness.json) | `37b4cc873f59` | `allPassed: true` | §2, §3.3a |
| [`computations/mirror-nuclei-coulomb-systematics.witness.json`](computations/mirror-nuclei-coulomb-systematics.witness.json) | `b65c675e1c9a` | `allPassed: true` | §2, §3.3a |
| [`computations/beta-decay-from-q.witness.json`](computations/beta-decay-from-q.witness.json) | `ef3831a0add5` | Audit witness (`verified`) | §2, §3.4a, §5.1 |
| [`computations/probes/alpha_decay_n126_and_derived_qalpha/alpha_decay_n126_qalpha_probe.witness.json`](computations/probes/alpha_decay_n126_and_derived_qalpha/alpha_decay_n126_qalpha_probe.witness.json) | `481b4b13b78a` | `allPassed: true` | §2, §3.5a–b |
| [`computations/probes/gg_deuteron_bond/gg-deuteron-bond.witness.json`](computations/probes/gg_deuteron_bond/gg-deuteron-bond.witness.json) | `21d99eb9cffd` | `allPassed: true` | §3.2a (ruled trace-pipeline A=2 cross-check) |
| [`computations/gg-hadron-datum-table.witness.json`](computations/gg-hadron-datum-table.witness.json) | `d1a17bc99a50` | `allPassed: true` | §3.2a (ruled trace-pipeline A=2..4 K_A rows) |
| [`computations/scorecard-epistemic-status.witness.json`](computations/scorecard-epistemic-status.witness.json) | `10cc9608de1e` | `allPassed: true` | §2, §3.1a, §3.2a, §3.3a, §3.4a (row labels) |
| [`computations/mtower-colour-fidelity.witness.json`](computations/mtower-colour-fidelity.witness.json) | `d753f7fa6ebc` | `allPassed: true` | §3.2a (derived colour-fidelity tower, provisional) |
| [`computations/mtower-diagnostics.witness.json`](computations/mtower-diagnostics.witness.json) | `d4d5854e5874` | `allPassed: true` | §3.2a diagnostic routes (unscored) |
