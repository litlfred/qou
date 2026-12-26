# Wave 32 Audit: Exact Electroweak Gauge Cancellation, Lee–Quigg–Thacker Partial-Wave Unitarity Bound & LEP-2 $e^+e^- \to W^+W^-$ Triple-Gauge Closure

- **Date:** 2026-12-24
- **Branch:** `antigravity/lean-wave32-lee-quigg-thacker-unitarity-and-ee-ww`
- **Status:** Certified zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Lean 4.24.0 Module (Stage T2, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `6` public theorems, `0 sorry`, `0` custom axioms, `0` boundary hits, `0/0/0` lint):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/LeeQuiggThackerUnitarityAndEEWWBridge.lean` (imported in `QOU.lean`)
- **120/85-dps Certified Producer & Witness (`python-flint` `arb` + `mpmath` + `SymPy`, strict 2-step SHA):**
  `computations/standard_model/lee_quigg_thacker_unitarity_and_ee_ww_probe.py`
  `computations/standard_model/lee-quigg-thacker-unitarity-and-ee-ww-bridge.witness.json`

---

## 1. Scope & Upstream Zero-Fit QOU Inputs

Wave 32 unites QOU's proton-pinned electroweak boson sector (**zero fitted parameters**, `fitted_parameters = 0`, `selected = "none"`, zero `N40`, zero numerical quadrature):
- $v_{\mathrm{weak}} = 246.21964\;\mathrm{GeV}$, $G_F = 1 / (\sqrt{2} v^2) = 1.1663788 \times 10^{-5}\;\mathrm{GeV}^{-2}$ (promoted custodial $\sigma = -1$ `#18946`),
- $m_H = 125.1930\;\mathrm{GeV}$ (custodial 1-loop Bring–Goldstone `#18929`, tree $72 \lambda_{\mathrm{Pl}} = [3]_q^2$),
- $M_W = 80.35526\;\mathrm{GeV}$ (2-loop ACFW / Plancherel `#18954`), $M_Z = 91.1876\;\mathrm{GeV}$ (boundary),
- $s_W^2(\text{on-shell}) = 1 - M_W^2/M_Z^2 = 0.223462$ and $\sin^2\hat\theta_W(M_Z) = 0.231247$ (DGG `#18954`).

All LEP-2 EWWG (`Phys. Rept. 532 (2013) 119`) and PDG 2024 values are strictly isolated in `comparison_boundary_experimental`.

---

## 2. Formalized Stage-T2 Lean Theorems (`6` Public Theorems, `0 sorry`)

`QOU/StandardModel/LeeQuiggThackerUnitarityAndEEWWBridge.lean` compiles over pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0` boundary hits, `0/0/0` lint):

1. `wl_wl_order_s2_and_s1_gauge_higgs_cancellation` — Proves:
   - Exact $O(s^2)$ contact + $\gamma/Z$ cancellation $g^2 - (g^2 s_W^2 + g^2 c_W^2) = 0 \iff s_W^2 + c_W^2 = 1$ (Yang–Mills sum rule $g_{WW\gamma}^2 + g_{WWZ}^2 = g^2$),
   - Exact $O(s)$ residual gauge + $s/t$-channel Higgs cancellation: $(s - m_H^2)(t - m_H^2)(s + t) - s^2(t - m_H^2) - t^2(s - m_H^2) = -m_H^2\bigl(s(t - m_H^2) + t(s - m_H^2)\bigr)$, eliminating all $O(s^2 t, s t^2, s^2, t^2)$ growth identically.
2. `lqt_coupled_channel_4x4_eigen_decomposition` — Matrix-free proof over `[CommRing R]` (with $r^2 = 2$) that the coupled-channel Lee–Quigg–Thacker $4 \times 4$ $J = 0$ scattering operator on $(W_L^+ W_L^-, Z_L Z_L/\sqrt{2}, HH/\sqrt{2}, Z_L H)$ has exact eigenvalues **`3, 1, 1, 1`** (trace `6`, characteristic polynomial $(u - 3)(u - 1)^3$).
3. `lqt_unitarity_bounds_and_qou_perturbative_margin` — Exact cleared unitarity equivalences ($2 a_{\max} \le 1 \iff 3 m_H^2 \le 8 P v^2$, $a_{\max} \le 1 \iff 3 m_H^2 \le 16 P v^2$), exact `3/2` tightening over single-channel $W_L^+ W_L^-$, and exact QOU custodial tree identity $192 P a_{\max} = [3]_q^2$ proving `36 a_max < 1` (`> 18×` below `1/2` purely algebraically for $P > 3, [3]_q < 4$).
4. `ee_ww_triple_gauge_high_energy_cancellation` — Exact cleared identities $(s - M_Z^2)(1 + C_L) = -M_Z^2(1 - 2 s_W^2)$ and $(s - M_Z^2) C_R = 2 s_W^2 M_Z^2$, proving $O(1)$ cancellation for both chiralities as $s \to \infty$ and exact constant $O(1)$ failure $1 + C_L^{(\gamma)} = 1 - 2 s_W^2 > 0$ when $WWZ$ is omitted.
5. `nonvacuity_int_witnesses` — Concrete `ℤ` satisfiability witnesses.
6. `wave32_lqt_unitarity_and_ee_ww_capstone_package` — Unified Wave-32 capstone certificate.

---

## 3. Certified 120/85-dps Predictions & LEP-2 Triple-Gauge Proof

All `8/8` assertions pass, `6/6` `SymPy` Stage-T2 defects are identically `0` (including exact cancellation of all $(1-\beta^2)^{-2}$ and $(1-\beta^2)^{-1}$ poles in the rational part of $I_{TT} - I_{ST} + I_{SS} \equiv -20$!), and independent 120-dps `flint.arb` vs 105-dps `mpmath` cross-check agrees to **`< 10⁻¹⁰⁰`**.

### A. Lee–Quigg–Thacker Unitarity Bounds & QOU Higgs Margin
- **QOU Higgs Coupled-Channel Eigen-Amplitude:** $|a_0^{\max}| = \frac{3 m_H^2}{16\pi v^2} = \mathbf{0.015430}$ (**`32.40×`** below the coupled-channel $|\mathrm{Re}\,a_0| \le 1/2$ ceiling; **`64.81×`** below $|a_0| \le 1$!).
- **Exact Unitarity Ceilings (from QOU $v = 246.21964\;\mathrm{GeV}$):**
  - Coupled-channel $|\mathrm{Re}\,a_0| \le 1/2$: $m_H^{\mathrm{LQT}}(1/2) = \sqrt{8\pi/3}\,v = \mathbf{712.66\;\mathrm{GeV}}$.
  - Coupled-channel $|a_0| \le 1$: $m_H^{\mathrm{LQT}}(1) = \sqrt{16\pi/3}\,v = \mathbf{1007.85\;\mathrm{GeV}}$ (`1.0 TeV` classic LQT bound).
  - Single-channel $W_L W_L$ $|\mathrm{Re}\,a_0| \le 1/2$: $\sqrt{4\pi}\,v = \mathbf{872.83\;\mathrm{GeV}}$.
  - **Higgsless Unitarity Breakdown Scale:** $\sqrt{s_c} = \sqrt{8\pi}\,v = \mathbf{1234.36\;\mathrm{GeV}}$ ($|\mathrm{Re}\,a_0| = 1/2$) / $\sqrt{16\pi}\,v = \mathbf{1745.65\;\mathrm{GeV}}$ ($|a_0| = 1$).

### B. Exact Closed-Form Alles–Boyer–Buras $e^+e^- \to W^+W^-$ & LEP-2 Triple-Gauge Falsification

| $\sqrt{s}$ (GeV) | SM Born (pb) | SM ISR-Approx (pb) | LEP-2 Data (pb) | No-$WWZ$ ($\nu+\gamma$) Born (pb) | No-TGC ($\nu$-only) Born (pb) | LEP-2 Exclusion (no-$WWZ$ / $\nu$-only, ISR-dressed) |
|---:|---:|---:|---:|---:|---:|---|
| `182.7` | `18.887` | `15.49` | `15.36 ± 0.33` | `25.188` | `30.497` | **`+16.0σ` / `+29.2σ`** |
| `188.6` | `19.350` | `16.25` | `16.05 ± 0.21` | `27.576` | `34.563` | **`+33.9σ` / `+61.8σ`** |
| `199.5` | `19.427` | `17.10` | `17.07 ± 0.29` | `30.996` | `40.961` | **`+35.2σ` / `+65.4σ`** |
| `206.6` | **`19.187`** | **`17.13`** | **`17.13 ± 0.24`** | `32.765` (`1.71×`) | `44.553` (`2.32×`) | **`+50.5σ` / `+94.4σ`!** |
| `500.0` | **`7.178`** *(turnover!)* | — | — | `71.480` (`9.96×`) | `133.063` (`18.54×`) | High-energy $O(s/M_W^4)$ divergence |

---

## 4. Literature

1. B. W. Lee, C. Quigg, and H. B. Thacker, *Weak interactions at very high energies: The role of the Higgs-boson mass*, Phys. Rev. D **16**, 1519 (1977); Phys. Rev. Lett. **38**, 883 (1977).
2. W. Alles, Ch. Boyer, and A. J. Buras, *W boson production in $e^+e^-$ collisions in the Weinberg-Salam model*, Nucl. Phys. B **119**, 125 (1977).
3. W. Beenakker and A. Denner, *Standard Model predictions for W-pair production in electron-positron collisions*, Int. J. Mod. Phys. A **9**, 4837 (1994) [hep-ph/9406344].
4. ALEPH, DELPHI, L3, OPAL Collaborations and LEP Electroweak Working Group, *Electroweak measurements in electron-positron collisions at W-boson-pair energies at LEP*, Phys. Rept. **532**, 119–244 (2013) [arXiv:1302.3415].
5. S. Navas et al. (Particle Data Group), Phys. Rev. D **110**, 030001 (2024).
6. Upstream QOU PRs: `#18929` ($m_H$), `#18946` ($\sigma = -1$ $v_{\mathrm{weak}}, G_F$), `#18954` ($M_W, \sin^2\hat\theta_W$), `#19040` ($\Gamma_W$).
