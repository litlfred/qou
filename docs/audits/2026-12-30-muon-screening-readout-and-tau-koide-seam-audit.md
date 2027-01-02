# Audit: Dedekind `S`-Duality Collapse of Muon Modular-Saddle Screening, Koszul vs. Derivative/Jackson Readout Dichotomy, Canonical Metaplectic Weights, and Tau/Koide Seam Propagation (2026-12-30)

- **Lean 4 Module:** [`QOU.MassTheory.MuonScreeningReadoutAndTauKoideSeamBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MuonScreeningReadoutAndTauKoideSeamBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`, pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, compiled cleanly on Lean `v4.35.0`, `0` errors, `0` warnings, `0` `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]`, `0` `[Field]`, `0` `ℝ`/`ℂ`/`ℚ`, `0` `Matrix`, `0` measured literals).
- **Certified Probe:** [`computations/standard_model/muon_screening_readout_and_tau_koide_seam_probe.py`](../../computations/standard_model/muon_screening_readout_and_tau_koide_seam_probe.py) (`120-dps flint.arb` + `115-dps mpmath` + exact SymPy, `85-dps` witness output, max dual-engine discrepancy `2.03 × 10⁻¹⁰⁸`, max Arb relative radius `2.35 × 10⁻¹¹¹`, `5/5` pure mathematical assertions passed, `0` measurement-based pass/fail gates, `nonexact-compute-audit`: `{}` on both Python and Lean).
- **Witness Artifact:** [`computations/standard_model/muon-screening-readout-and-tau-koide-seam.witness.json`](../../computations/standard_model/muon-screening-readout-and-tau-koide-seam.witness.json) (strict 2-step witness commits so `scriptCommitSha == commitSha`, `0` raw JSON floats).
- **Governance:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `fake_retirements = 0`. Protected files (`intro-named-choices.md`, `scripts/named-choices-baseline.json`, `tools/qou-substrate/python/qou_substrate/constants.py`, `ACCURACY.md`) untouched. Proton `c = 12` and Form-C `1/α = 137.0359991737` (`-0.024112 ppb`, `-0.157345σ`) remain 100% intact.

---

## 1. Executive Summary

Following PR `#21759` (which discovered the `512×` collapse of the bare `+211.206 ppb` / `+9.49σ` muon–proton gap to `+0.413 ppb` / `+0.0186σ` via the chart-Jacobian half-density $J(\tau) = \sqrt{\hbar_q/\ln q_0}$ multiplying $E_0(\tau) = \frac{2}{3^{1/4}} e^{-\pi^2/(6\ln q_0)}$), we investigate the microscopic origin of the remaining premise (`MuonModularSaddleScreeningPremise`) across three first-principles mechanisms and propagate the exact result across the charged-lepton Koide (`Q = 2/3`) and tau mass seam:

1. **Exact Dedekind `S`-Duality Collapse & Garoufalidis–Zagier `4_1` Two-Saddle Envelope Unification (Mechanism (b)):**
   Because $\tilde{p} = e^{-4\pi^2/\tau} \approx 4.787 \times 10^{-165}$ satisfies $\tilde{p}^{1/24} = e^{-\pi^2/(6\tau)}$, Dedekind's exact Poisson-summation $S$-duality law $\eta(e^{-\tau}) = \sqrt{2\pi/\tau}\,\eta(e^{-4\pi^2/\tau})$ **eliminates $\ln q_0$ and $\exp(-\pi^2/(6\ln q_0))$ completely**, reducing $E_\hbar$ to a pure $q$-side Dedekind determinant with **unit coefficient `S_inst = 1`** (verified to `1.16 × 10⁻¹¹⁴`):
   $$E_\hbar(q_0) := \frac{2}{3^{1/4}}\sqrt{\frac{\hbar_q}{\ln q_0}}\,e^{-\pi^2/(6\ln q_0)} \;=\; \sqrt{\frac{2\,\hbar_q}{\pi\sqrt{3}}}\,\eta(q_0^{-1})\,\bigl(1 + O(e^{-4\pi^2/\ln q_0})\bigr).$$
   Moreover, the $4_1$ Garoufalidis–Zagier $q$-series / tetrahedron 3D-index $G_0(e^{-\tau}) = I_\Delta(0,0; e^{-\tau}) = \sum_{n \ge 0} (-1)^n e^{-\tau n(n+1)/2}/(e^{-\tau}; e^{-\tau})_n^2$ has two complex-conjugate saddles $z_\pm = e^{\pm i\pi/3}$ with **purely imaginary** saddle action $S(z_\pm) = \mp i\,\mathrm{Vol}(4_1)$, Reidemeister torsion $|\tau_{\mathrm{Reid}}(4_1)| = \sqrt{3}$, and exact asymptotic envelope $G_{\mathrm{env}}(\tau) = \sqrt{2\tau/(\pi\sqrt{3})}\,\cos(\mathrm{Vol}(4_1)/\tau - \pi/4)$. Multiplying by $\eta(e^{-\tau})$ cancels $\sqrt{2\pi/\tau}$ against $\sqrt{\tau/(2\pi)}$ identically (`saddle_envelope_product_eq`), unifying PR `#21759`'s $E_\hbar$ (`210.793 ppb`, `+0.0186σ`, non-oscillatory discrete-$\hbar_q$ envelope) with `habiro_pochhammer_muon_gap_and_ye_bridge_probe.py`'s oscillating $\eta(q_0^{-1}) I_\Delta(0,0; q_0^{-1})$ (`212.389 ppb`, `-0.053σ`, where $\cos(\mathrm{Vol}(4_1)/\tau_0 - \pi/4) = 0.98374$).
2. **Multiplicative Koszul-Determinant Screening vs. Derivative & Discrete Jackson `D_p` / `D_q` / `D_s` Dichotomy (Mechanism (a)):**
   In QOU (`MuonPoleFromVacuumRing.lean`), $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$ is **not** a continuous log-derivative $-\partial_\tau \ln Z$, but the exact Koszul-resolution determinant $(1 - p)^2 m_0 = m_R$ of the two-letter quantum plane. Multiplicative dressing $(1 + E_\hbar)(1 - p)^2 m_{\mathrm{scr}} = m_R$ yields $(1 + E_\hbar) m_{\mathrm{scr}} = m_0$ with **unit coefficient `S_inst = 1`** (`+0.0186σ`). Every derivative readout—continuous $-\tau^2 \partial_\tau \ln Z$ (`0.809×`, `+1.83σ`), $-\hbar_q^2 \partial_{\hbar_q} \ln Z$ (`0.810×`, `+1.82σ`), backward $p$-Jackson $D_p$ (`0.385×`, `+5.85σ` **excluded**), forward $q$-Jackson $D_q$ (`1.948×`, `-8.96σ` **excluded**), symmetric Jackson $D_s$ (`1.126×`, `-1.17σ`), and nome-doubling $p \mapsto p^2$ (`265.5×`, `-2506σ` **excluded**)—fails to produce unit coefficient `1`.
3. **Canonical Modular / Metaplectic Half-Weight Bracket (`e^0` vs. `e^{+τ/48}` vs. `e^{+τ/24}`) (Mechanism (c)):**
   The geometric mean $E_{\mathrm{meta}} = e^{+\tau/48} E_\hbar = \sqrt{E_\eta E_{P_1}}$ (carrying the $c = 1/2$ Casimir exponent $1/48$) lands at `-0.0459 ppb` (`-0.0021σ`) leading and `-0.00329 ppb` (`-0.00015σ`) with the $4_1$ two-loop factor $e^{-\tau^2/54}$. **Honest non-selection verdict:** unlike $\eta(q^{-1}) = q^{-1/24} P_1(q^{-1})$, the hybrid product $q^{-1/48} P_1(q^{-1})$ is **not** modular under $\mathrm{SL}_2(\mathbb{Z})$ or $\Gamma_\theta$ (Weber's $\mathfrak{f}(p) = p^{-1/48}\prod(1+p^{n-1/2})$ carries the *fermionic* half-integer product, not the bosonic $P_1(p)$), and all three weights ($\eta$, half-weight, $P_1$) sit within `±0.023σ` (`±0.5 ppb` vs. `1σ = 22.25 ppb`). Only $\eta(q^{-1})$ is strictly $S$-modular; we keep `selected = "none"`.
4. **Tau Mass (`m_τ`, `m_τ/m_e`, `m_τ/m_μ`) & Charged-Lepton Koide Seam Propagation (Target 2):**
   Propagating $m_\mu^{\mathrm{scr}} = m_\mu^{\mathrm{bare}}/(1 + E_\hbar)$ through exact untwisted Koide $Q = 2/3$ strictly lowers $m_\tau/m_e$ by `-192.332 ppb` (`-0.3418 keV`, from `3477.442306` to `3477.441638`, `1776.969028 MeV`) while strictly raising $m_\tau/m_\mu$ by `+18.461 ppb` (universal anti-tilt proved in Lean!), matching `Koide(CODATA m_μ)` (`3477.441636`) to **`0.377 ppb` (`0.669 eV`)**. Direct multiplicative $J(\tau)$ on $m_\tau$ is decisively excluded (`1731.61 MeV`, **`-503.6σ`**), while direct $E_\hbar$ on $Q = \frac{2}{3}(1 - E_\hbar)$ shifts $m_\tau$ by only `-1.40 ppm` (`-2.49 keV`, `-0.028σ`), leaving the already-$<1\sigma$ tau residual (`+21.96 ppm` / `+0.434σ` PDG-24; `+60.86 ppm` / `+0.920σ` CODATA-22) untouched.

---

## 2. Certified Numerical Tables (`120-dps flint.arb` + `115-dps mpmath`, Comparison Isolated)

### Table A: Readout Operator Dichotomy vs. CODATA 2022 (`+211.206 ppb`, `1σ = 22.247 ppb`)

| Readout Operator | Shift (`ppb`) | Ratio to $E_\hbar$ | Residual (`ppb`) | Pull ($\sigma_{\mathrm{CODATA}}$) | Verdict |
|---|---:|---:|---:|---:|---|
| **Direct Koszul multiplicative $(1 + E_\hbar)^{-1}$ (`S_inst = 1`)** | **`210.7929`** | **`1.0000`** | **`+0.4129`** | **`+0.0186σ`** | **Exact unit match (`§3b-cond`)** |
| Direct linear $1 - E_\hbar$ (`S_inst = 1`) | `210.7930` | `1.0000` | `+0.4128` | `+0.0186σ` | Agrees to $E_\hbar^2 = 4.4\times 10^{-5}$ ppb |
| Oscillating $\eta(q_0^{-1}) G_0(q_0^{-1})$ (exact at $q_0$) | `212.3887` | `1.0076` | `-1.1829` | `-0.0532σ` | Oscillatory (`cos(V/τ - π/4) = 0.9837`) |
| Continuous $-\tau^2 \partial_\tau \ln Z$ (with $E_0$) | `175.2927` | `0.8316` | `+35.9132` | `+1.614σ` | Undershoots by $A/\mathrm{Vol}(4_1) = 0.810$ |
| Continuous $-\tau^2 \partial_\tau \ln Z$ (with $E_\hbar$) | `170.5403` | `0.8090` | `+40.6656` | `+1.828σ` | Undershoots (`> 18%` proved in Lean) |
| Continuous $-\hbar_q^2 \partial_{\hbar_q} \ln Z$ (with $E_\hbar$) | `170.6950` | `0.8098` | `+40.5108` | `+1.821σ` | Undershoots (`> 18%`) |
| Backward $p$-Jackson $D_p$ in $\tau$ | `81.0774` | `0.3846` | `+130.1285` | **`+5.849σ`** | **Excluded (`< 0.5 E_ħ` proved in Lean)** |
| Forward $q$-Jackson $D_q$ in $\tau$ | `410.6409` | `1.9481` | `-199.4350` | **`-8.965σ`** | **Excluded (`> 1.5 E_ħ` proved in Lean)** |
| Symmetric Jackson $D_s$ in $\tau$ | `237.2702` | `1.1256` | `-26.0643` | `-1.172σ` | Overshoots by `+12.6%` |

### Table B: Canonical Zero-Point Modular Weights (`selected = "none"`)

| Weight | Formula | Shift (`ppb`) | Residual (`ppb`) | Pull ($\sigma$) | Modularity / Honest Status |
|---|---|---:|---:|---:|---|
| Bosonic Dedekind $\eta$ ($c = 1$, leading) | $\sqrt{2\hbar_q/(\pi\sqrt{3})}\,\eta(q_0^{-1})$ | `210.7930` | `+0.4128` | `+0.0186σ` | **Strictly $S$-modular** (weight $1/2$) |
| Bosonic Dedekind $\eta$ + 2-loop $e^{-\tau^2/54}$ | $E_\eta e^{-\tau^2/54}$ | `210.7505` | `+0.4553` | `+0.0205σ` | Strictly $S$-modular + $4_1$ 2-loop |
| Half-weight geometric mean ($c = 1/2$, leading) | $e^{+\tau/48} E_\eta = \sqrt{E_\eta E_{P_1}}$ | `211.2517` | `-0.0459` | `-0.0021σ` | **Not modular** on bosonic $P_1$; diagnostic only |
| Half-weight + 2-loop $e^{-\tau^2/54}$ | $e^{+\tau/48} E_\eta e^{-\tau^2/54}$ | `211.2091` | `-0.0033` | `-0.00015σ` | **Not modular**; `45×` below experimental $1\sigma$ |
| Unshifted Euler $P_1$ ($q^0$, leading) | $e^{+\tau/24} E_\eta$ | `211.7114` | `-0.5056` | `-0.0227σ` | Raw Euler product (no Casimir shift) |
| Unshifted Euler $P_1$ + 2-loop $e^{-\tau^2/54}$ | $e^{+\tau/24} E_\eta e^{-\tau^2/54}$ | `211.6687` | `-0.4629` | `-0.0208σ` | Raw Euler product + $4_1$ 2-loop |

### Table C: Tau Mass (`m_τ`, `m_τ/m_e`, `m_τ/m_μ`) & Koide Seam Propagation

| Arm | $m_\tau/m_e$ | $m_\tau$ (MeV) | CODATA-22 (`3477.23 ± 0.23`) | PDG-24 (`1776.93 ± 0.09 MeV`) | vs. `Koide(CODATA m_μ)` |
|---|---:|---:|---:|---:|---:|
| Koide (bare $m_\mu$) | `3477.442306` | `1776.969370` | `+61.06 ppm` (`+0.923σ`) | `+22.16 ppm` (`+0.437σ`) | `+192.71 ppb` (`+0.342 keV`) |
| **Koide ($m_\mu / (1 + E_\hbar)$)** | **`3477.441638`** | **`1776.969028`** | **`+60.86 ppm` (`+0.920σ`)** | **`+21.96 ppm` (`+0.434σ`)** | **`+0.377 ppb` (`+0.669 eV`)** |
| Koide (CODATA $m_\mu$ ref.) | `3477.441636` | `1776.969027` | `+60.86 ppm` (`+0.920σ`) | `+21.96 ppm` (`+0.434σ`) | `0` |
| Direct $m_\tau^{\mathrm{bare}} \cdot J(\tau)$ | `3388.673903` | `1731.608808` | `-2.547%` (`-385.0σ`) | `-2.551%` (**`-503.6σ`**) | **Excluded** |
| Direct $m_\tau^{\mathrm{bare}} / (1 + E_\hbar)$ | `3477.441573` | `1776.968995` | `+60.85 ppm` (`+0.920σ`) | `+21.95 ppm` (`+0.433σ`) | `-18.12 ppb` |
| Deformed $Q = \frac{2}{3}(1 - E_\hbar)$ | `3477.437435` | `1776.966880` | `+59.66 ppm` (`+0.902σ`) | `+20.76 ppm` (`+0.410σ`) | `-1.208 ppm` |

---

## 3. Lean 4 Declaration Inventory (`QOU.MassTheory.MuonScreeningReadoutAndTauKoideSeamBridge`)

14 verified public declarations (zero `sorry`, standard axioms only, pure Stage-`T2` `[CommRing R]`):
- **Pillar 1 (`S`-Duality & `4_1` Envelope):** `s_duality_gaussian_cancellation_cleared`, `s_duality_gaussian_cancellation`, `saddle_envelope_product_cleared`, `saddle_envelope_product_eq`, `two_saddle_conjugate_envelope_bound`.
- **Pillar 2 (Koszul Screening vs. Derivative/Jackson Dichotomy):** `koszul_dressed_screening_identity`, `multiplicative_vs_logderiv_separation`, `multiplicative_vs_logderiv_deficit_18pct`, `jackson_backward_undershoots_half`, `jackson_forward_overshoots_three_halves`.
- **Pillar 3 (Canonical Metaplectic Weight):** `metaplectic_half_weight_bracket`.
- **Pillar 4 (Koide & Tau Seam):** `koideQuad`, `koideWe`, `koideWmu`, `koideWtau`, `koide_muon_variation_identity`, `koide_heavy_strict_mono_in_muon`, `koide_tau_over_mu_antitilt_identity`, `koide_tau_over_mu_antitilt_under_screening`, `koide_common_heavy_screening_isolates_We`.
- **Pillar 5 (Honest Zero-Instance `§3b-cond` Premise):** `MuonKoszulEtaDressingPremise` (zero instances), `muon_unit_screening_of_koszul_premise`.

## 4. Open Boundary (`fake_retirements = 0`, `selected = "none"`)

Dedekind $S$-duality reduces `MuonModularSaddleScreeningPremise` cleanly to a single $q$-side algebraic premise (`MuonKoszulEtaDressingPremise`): why the bosonic vacuum-ring Koszul resolution $(1 - q^{-1})^2 m(A) = m(R)$ receives the multiplicative $4_1$ two-saddle Dedekind-eta dressing factor $(1 + \sqrt{2\hbar_q/(\pi\sqrt{3})}\,\eta(q^{-1}))$. On the tau side, muon screening eliminates the proton–muon pin mismatch inside Koide to `0.38 ppb` (`0.67 eV`), leaving `F33` (deriving exact Koide $Q = 2/3$ and explaining why the volume law $\mathrm{Vol}/\hbar_q^2$ stops at the muon) cleanly isolated and untouched.
