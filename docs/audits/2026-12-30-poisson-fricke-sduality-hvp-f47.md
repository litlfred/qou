# Audit Note: Poisson / Fricke `S`-Duality Discrete-to-Continuum Hadronic VP Bridge (`qou-d0g7` / `F47`)

**Date:** 2026-12-30  
**Scope:** Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`) Lean `v4.35.0` formalization + 140/130/85-dps dual-engine (`FLINT arb`/`acb`/`arb_series` + `mpmath` + exact `SymPy`) zero-fit audit (`selected = "none"`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` raw JSON floats, `0` external `e⁺e⁻` dispersion data).  
**Artifacts:**
- **Tier-1 Lean `v4.35.0` Module:** [`PoissonFrickeSDualityHvpBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/PoissonFrickeSDualityHvpBridge.lean) (registered in `QOU.lean`, compiled with `-DautoImplicit=false -DwarningAsError=true`: **EXIT 0**, `0` errors, `0` warnings, `0` `sorry`, `lean-best-practices-lint --fail-on minor`: **`0/0/0`**, pure `[CommRing R]` / `[IsStrictOrderedRing R]` with `0` forbidden-token or non-exact hits)
- **Tier-2 Dual-Engine Producer:** [`poisson_fricke_sduality_hvp_f47_probe.py`](../../computations/standard_model/poisson_fricke_sduality_hvp_f47_probe.py) (`nonexact-compute-audit`: `{}` on both Python and Lean)
- **Certified 85-dps Witness:** [`poisson-fricke-sduality-hvp-f47.witness.json`](../../computations/standard_model/poisson-fricke-sduality-hvp-f47.witness.json) (`6/6` pure mathematical assertions passed, `16/16` exact SymPy Groebner defects `= 0`, `max |FLINT - mpmath| = 3.73 × 10⁻¹⁰¹`, `max Arb rel rad = 1.38 × 10⁻¹¹⁶`, `GL-48 vs GL-64 = 5.93 × 10⁻⁹⁸`, `commitSha == scriptCommitSha`, `witness-parity.py --run`: `PASS`)

---

## 1. Executive Summary

Building directly on landed `#21827`'s level-5 `Γ₀(5)` Fricke / Poisson `S`-duality for QOU's `A₄*` core lattice ($\Theta_{A_4^*}(-1/\tau) = \sqrt{5}(-i\tau)^2 \Theta_{A_4}(\tau)$) and `#21837`'s discrete radial Regge pole-sum result ($a_\mu^{\mathrm{HVP,LO}}(\mathrm{D3}) = 705.76 \times 10^{-10}$, `-0.32σ` BMW20), we derive explicit closed-form analytic formulas and rigorous two-sided bounds connecting QOU's UV discrete spectral sum to its dual IR vector-meson ($\rho/\omega/\phi$) pole sum and the continuum `RχT–GS` + 3-loop pQCD benchmark (`#21813` `K2`: $708.05 \times 10^{-10}$, `#21767` Arm B: $\alpha_{\overline{\mathrm{MS}}}^{-1}(M_Z) = 127.9533$):

1. **Pillar 1 — Exact Level-5 Fricke Fixed Point, Self-Dual Epstein `s = 1` Golden Regulator & 4D `A₄* ↔ A₄` Bessel-`K₀` VP Bridge:**
   - At the exact Fricke fixed point $\tau_* = i/\sqrt{5}$ ($W_5(\tau_*) = -1/(5\tau_*) = \tau_*$), $X(\tau_*) = (\eta(\tau_*)/\eta(5\tau_*))^6 = 5\sqrt{5}$ locks $\Theta_{A_4}(i/\sqrt{5}) = \sqrt{5}\,\Theta_{A_4^*}(i\sqrt{5})$ (`< 10⁻¹¹⁸`) and Ramanujan's quintic $1 - R(\tau_*)^{10} = 2\varphi^5 R(\tau_*)^5$ (`1.27 × 10⁻¹¹⁶`).
   - At the self-dual Mellin point $s = 1$, $L(0, \chi_5) = 0$ cancels the simple pole of $\zeta(s)$ in the factorized Epstein zeta functions, yielding the exact finite golden-ratio regulators:
     $$Z_{A_4}(1) = -10\,\varphi\ln\varphi, \qquad Z_{A_4^*}(1) = \sqrt{5}\,Z_{A_4}(1) = -10\sqrt{5}\,\varphi\ln\varphi.$$
   - Applying $\Theta_{A_4^*}(i t) = \frac{\sqrt{5}}{t^2}\Theta_{A_4}(i/t)$ to the 4D Euclidean `A₄*` discrete UV propagator sum yields the **exact Fricke Bessel-`K₀` Vacuum Polarization Bridge** (verified against the `E₁`-separated Ewald–Fricke split at $t_* = 1/\sqrt{5}$ to **`1.96 × 10⁻¹⁰⁹`**):
     $$\frac{1}{\sqrt{5}}\sum_{w \in A_4^*}\!\left[\frac{1}{(a + \pi\|w\|^2)^2} - \frac{1}{(a + b + \pi\|w\|^2)^2}\right] = \ln\!\left(1 + \frac{b}{a}\right) + 2\sum_{n=1}^\infty c_{A_4}(n)\Bigl[K_0\!\bigl(2\sqrt{2\pi n a}\bigr) - K_0\!\bigl(2\sqrt{2\pi n(a + b)}\bigr)\Bigr].$$
     Every dual `A₄` shell is strictly positive (`c_{A₄}(1) = 20` gives the strict lower bound $40[K_0(2\sqrt{2\pi a}) - K_0(2\sqrt{2\pi(a+b)})]$), UV artifacts at $Q = M_Z$ vanish exponentially ($K_0(589.65) < 10^{-256}$), and at confinement scale $m_{\mathrm{IR}} = \Lambda = m_\rho$ (`a = 1`) the dual `A₄` remainder is `+0.180944` (`80.42%` in the first root shell, shifting $\Delta\alpha_{\mathrm{had}}^{(ud)}$ by `+0.0002335`). Conversely, taking $m_{\mathrm{IR}} = m_\pi \ll m_\rho$ (`a = 0.0324`) blows up the Euclidean heat-kernel remainder to `+423.0`, showing honestly that a 4D Euclidean `A₄*` lattice sum cannot replace Minkowski $\pi\pi$ unitarity below $m_\rho$.

2. **Pillar 2 — Exact 1D Radial Binet–Poisson `S`-Duality & Rigorous Two-Sided Bounds:**
   - Applying 1D Poisson summation to the discrete radial tower $M_{V,n}^2 = m_V^2(1 + n d)$ ($n \ge 1$) converts the UV sum into the exact continuum logarithm plus closed-form Binet–Poisson remainder with proved two-sided bounds ($z = 1/d > 0$):
     $$\psi(1+b) - \psi(1+a) = \ln\!\left(\frac{b}{a}\right) - \frac{1}{2}\left(\frac{1}{a} - \frac{1}{b}\right) + B(a) - B(b), \qquad \frac{1}{12 z^2} - \frac{1}{120 z^4} < B(z) < \frac{1}{12 z^2},$$
     $$\frac{1}{d}\psi_1\!\left(1 + \frac{1}{d}\right) = 1 - \frac{1}{2} + \frac{1}{d}B_1\!\left(\frac{1}{d}\right), \qquad \frac{1}{6 z^3} - \frac{1}{30 z^5} < B_1(z) < \frac{1}{6 z^3}.$$
   - The exact zero-remainder Poisson matching thresholds are $\lambda_{0,\alpha}^*(d) = d\,e^{\psi(1+1/d)}$ and $\lambda_{0,\mu}^*(d) = d/\psi_1(1+1/d)$:
     - At Veneziano $d = 2$: $\lambda_{0,\alpha}^*(2) = \frac{1}{2}e^{2-\gamma_E} = 2.07433$ ($\sqrt{s_0^*} = 1.1166\text{ GeV}$) and $\lambda_{0,\mu}^*(2) = \frac{4}{\pi^2 - 8} = 2.13949$ ($\sqrt{s_0^*} = 1.1340\text{ GeV}$).
     - At Sakurai $d = \pi$ / `q`-Koszul $d = 3.170$: $\sqrt{s_0^*(\Delta\alpha)} = \mathbf{1.2758\text{ / }1.2795\text{ GeV}}$ — matching `#21767`'s SVZ threshold $\sqrt{s_{0,ud}^{\mathrm{SVZ}}} = \mathbf{1.2845\text{ GeV}}$ to **`0.39%`**!

3. **Pillar 3 — Exact 4-Term Discrete-vs-`RχT–GS` Remainder Decomposition (Uncovering the Exact Cancellation Behind `#21837` `D3` = `705.76 × 10⁻¹⁰`):**
   - Decomposing `P1` (`#21837` `D3` = `705.756 × 10⁻¹⁰`, `-0.32σ` BMW20) minus `P4` (`#21813` continuum `RχT–GS` `K2` = `708.052 × 10⁻¹⁰`, `+0.10σ` BMW20) with `0e-112` / `0e-120` telescoping defect reveals that the tiny `-2.296 × 10⁻¹⁰` (`-0.32%`) net difference in $a_\mu^{\mathrm{HVP,LO}}$ is an **exact 4-term cancellation**:
     - **Term 1 (`T1`, IR $\rho/\pi\pi$ finite-width `RχT–GS` cut; $\omega/\phi$ cancel identically):** **`-34.738 × 10⁻¹⁰`** in $a_\mu$, **`+0.0002056`** in $\Delta\alpha_{\mathrm{had}}^{(5)}$ (**`-0.02817`** in $\alpha_{\overline{\mathrm{MS}}}^{-1}(M_Z)$).
     - **Term 2 (`T2`, light $u,d,s$ radial $n \ge 1$ Poisson sum vs bare LO continuum at SVZ $s_0$):** **`+20.354 × 10⁻¹⁰`** in $a_\mu$ (leading closed-form $\frac{\pi^2}{4} - 2 - \frac{1}{\lambda_0}$ gives `+21.638 × 10⁻¹⁰`), **`+0.0004440`** in $\Delta\alpha_{\mathrm{had}}^{(5)}$ (**exact `0e-121`** match to our Binet–Poisson formula; **`-0.06085`** in $\alpha_{\overline{\mathrm{MS}}}^{-1}(M_Z)$).
     - **Term 3 (`T3`, missing 3-loop pQCD radiative dressing on light $u,d,s$ continuum):** **`-6.979 × 10⁻¹⁰`** in $a_\mu$, **`-0.0008356`** in $\Delta\alpha_{\mathrm{had}}^{(5)}$ (**`+0.11451`** in $\alpha_{\overline{\mathrm{MS}}}^{-1}(M_Z)$).
     - **Term 4 (`T4`, heavy $c,b$ chiral Regge $n \ge 0$ overshoot vs 3-loop OS continuum):** **`+19.067 × 10⁻¹⁰`** in $a_\mu$ (driven by the exact analytic multiplier $\frac{1}{2}\psi_1(\frac{1}{2}) - 1 = \frac{\pi^2}{4} - 1 = +1.46740 \Rightarrow +20.603 \times 10^{-10}$ at LO!), **`+0.0013731`** in $\Delta\alpha_{\mathrm{had}}^{(5)}$ (LO Regge excess `+0.002001` from $\gamma_E - \ln 2 + 5/3 = +1.55074$ minus `-0.000628` missing heavy 3L pQCD; **`-0.18817`** in $\alpha_{\overline{\mathrm{MS}}}^{-1}(M_Z)$).
   - Removing the unphysical heavy-quark Regge overshoot (`P2`, `P3`) exposes the true irreducible discrete-vs-`RχT–GS` light-sector finite-width remainder (`-34.74 × 10⁻¹⁰` bare IR, or `-11.99 × 10⁻¹⁰` net in 3L-dressed `P3 = 696.06 × 10⁻¹⁰`).

---

## 2. Complete Benchmark & 4-Term Remainder Tables (`selected = "none"`, `fitted_parameters = 0`)

### 2.1 Zero-Fit Discrete vs Continuum Arms (`a_μ^{HVP,LO}`, `Δα_had^{(5)}(M_Z²)`, `α_MSbar⁻¹(M_Z)`)

| Arm (`selected = "none"`) | `a_μ^{HVP,LO}` (`10⁻¹⁰`) | `σ` vs BMW20 (`707.5±5.5`) | `σ` vs WP2025 (`713.2±6.1`) | `Δα_had^{(5)}(M_Z²)` | `α_MSbar⁻¹(M_Z)` | `σ` vs PDG24 (`127.951±0.009`) |
|---|---:|---:|---:|---:|---:|---:|
| `P1`: `#21837` `D3` Bare Discrete (`q`-Koszul `n=0`, `d=2` light & heavy) | `705.756` | **`-0.32σ`** | `-1.22σ` | `0.028671` | `127.8089` | `-15.79σ` |
| `P2`: Discrete Light (`n=0` + `n≥1`) + Exact OS LO Heavy `(c,b)` | `685.638` | `-3.97σ` | `-4.52σ` | `0.026670` | `128.0831` | `+14.68σ` |
| `P3`: Discrete Light `n=0` + 3L-Dressed `n≥1` + 3L OS Heavy `(c,b)` | `696.059` | `-2.08σ` | `-2.81σ` | `0.028133` | `127.8826` | `-7.60σ` |
| **`P4`: Continuum `RχT–GS` `K2` (`#21813` `q`-Koszul + 3L pQCD)** | **`708.052`** | **`+0.10σ`** | **`-0.84σ`** | `0.027484` | `127.9716` | `+2.29σ` |
| `P5`: Continuum `RχT–GS` `K1` (`#21813` Sakurai `α_ρ=2` + 3L pQCD) | `703.221` | `-0.78σ` | `-1.64σ` | `0.027443` | `127.9772` | `+2.91σ` |
| `P6`: Narrow VMD (`#21767` Arm B exact reference) | — | — | — | `0.027625` | **`127.9522`** | **`+0.13σ`** |

### 2.2 Exact 4-Term Remainder Budget (`P1 − P4`, Telescoping Defect `0e-112` / `0e-120`)

| Remainder Term (`P1 − P4`) | `δa_μ^{HVP,LO}` (`10⁻¹⁰`) | Analytic Formula (`a_μ`) | `δΔα_had^{(5)}(M_Z²)` | Analytic Formula (`Δα`) | `δα_MSbar⁻¹(M_Z)` |
|---|---:|---:|---:|---:|---:|
| **`T1`**: IR `n = 0` NW vs finite-width `RχT–GS` (`ω,φ` cancel) | **`-34.738`** | Strict `< 0` (`1/s²` Jensen) | **`+0.0002056`** | Finite-`s₀` `2π` cut | `-0.02817` |
| **`T2`**: Light `u,d,s` radial `n ≥ 1` vs bare LO cont (`s₀`) | **`+20.354`** | `+21.638` ($\frac{\pi^2}{4} - 2 - \frac{1}{\lambda_0}$) | **`+0.0004440`** | **`+0.0004440`** (`0e-121` exact Binet–Poisson!) | `-0.06085` |
| **`T3`**: Missing 3-loop pQCD radiative dressing (`u,d,s`) | **`-6.979`** | `−(α_s/π + c₂(α_s/π)²)` | **`-0.0008356`** | `−(5/3)i_{ud} − (1/3)i_s` | `+0.11451` |
| **`T4`**: Heavy `(c,b)` Regge `n ≥ 0` vs 3L OS continuum | **`+19.067`** | `+20.603` ($\frac{\pi^2}{4} - 1$ at LO) | **`+0.0013731`** | `+0.002001` ($\gamma_E - \ln 2 + \frac{5}{3}$ at LO) | `-0.18817` |
| **Total (`T1 + T2 + T3 + T4 = P1 − P4`)** | **`-2.296`** | Exact sum (`0e-112`) | **`+0.0011872`** | Exact sum (`0e-120`) | **`-0.16268`** |

### 2.3 4D `A₄* ↔ A₄` Fricke Bessel-`K₀` Physical Scale Scan (`Q = M_Z`, `Λ = m_ρ = 775.311 MeV`)

| Scale Point | $a = (m_{\mathrm{IR}}/\Lambda)^2$ | Continuum $\ln(1 + Q^2/m_{\mathrm{IR}}^2)$ | Dual `A₄` Remainder $\mathcal{R}_{A_4^*}$ | 1st Shell $c_{A_4}(1) = 20$ Lower Bound (Share) | Implied $\delta\Delta\alpha_{\mathrm{had}}^{(ud)}$ | UV Arg $2\sqrt{2\pi(a+b)}$ |
|---|---:|---:|---:|---:|---:|---:|
| `L1`: $m_{\mathrm{IR}} = m_\rho$ | `1.0000` | `9.5349` | `0.180944` | `0.145515` (`80.42%`) | `+0.0002335` | `589.65` ($K_0 < 10^{-256}$) |
| `L2`: $m_{\mathrm{IR}} = m_p/3$ | `0.1627` | `11.3505` | `15.5143` | `4.43265` (`28.57%`) | `+0.02002` | `589.64` ($K_0 < 10^{-256}$) |
| `L3`: $m_{\mathrm{IR}} = m_\pi$ | `0.0324` | `12.9642` | `423.003` | `19.3983` (`4.59%`) | `+0.54587` | `589.63` ($K_0 < 10^{-256}$) |

---

## 3. Explicit Tier-1 vs Tier-2 Boundary & Honest `qou-d0g7` (`F47`) Verdict (`fake_retirements = 0`)

- **Tier-1 Unconditional QOU Algebra (Lean `v4.35.0`, `0 sorry`, `0` warnings):** Exact level-5 Fricke fixed-point ratio $\Theta_{A_4}(i/\sqrt{5}) = \sqrt{5}\,\Theta_{A_4^*}(i\sqrt{5})$, Rogers–Ramanujan self-dual golden quintic $1 - r_5^2 = 2\varphi^5 r_5$, self-dual Epstein $s = 1$ golden-ratio regulator $Z_{A_4^*}(1) = \sqrt{5}\,Z_{A_4}(1) = -10\sqrt{5}\,\varphi\ln\varphi$, Ewald–Fricke UV/IR continuum extraction, generic $SU(r_V)$ nonet radial duality normalization, Binet–Poisson pole & UV-log cancellation, exact 4-term discrete-vs-`RχT–GS` telescoping decomposition, linear $\Delta\alpha_{\mathrm{had}} \to \alpha_{\overline{\mathrm{MS}}}^{-1}(M_Z)$ transfer, cleared two-sided Binet–Poisson bounds on $B(a) - B(b)$ and $B_1(z)$, first-shell `c_{A₄}(1) = 20` positivity/lower bound, SVZ-vs-Poisson sign theorem, and heavy-quark Regge overshoot / IR-deficit masking theorem.
- **Honest `qou-d0g7` (`F47`) Status — REMAINS OPEN (`fake_retirements = 0`):**
  1. **Closed by Poisson / Fricke `S`-Duality:** The UV discrete-to-continuum radial bridge ($n \ge 1$) is now analytically controlled to `< 10⁻¹²⁰` in $\Delta\alpha_{\mathrm{had}}$ and bounded exponentially in 4D on `A₄*`, explaining `#21767`'s SVZ threshold $\sqrt{s_{0,ud}} = 1.2845\text{ GeV}$ from the exact Binet–Poisson matching scale $\sqrt{s_0^*} = 1.276\text{–}1.280\text{ GeV}$ (`0.39%`).
  2. **Irreducible Open Continuum Remainders (Preventing Premature Retirement):**
     - **IR finite-width $2\pi$ unitarity + Gounaris–Sakurai continuum cut (`T1`):** `-34.738 × 10⁻¹⁰` in $a_\mu^{\mathrm{HVP,LO}}$, `+0.0002056` in $\Delta\alpha_{\mathrm{had}}^{(5)}$, `-0.02817` in $\alpha_{\overline{\mathrm{MS}}}^{-1}(M_Z)$.
     - **Dynamical QOU derivation of `g_{ργ}`:** choosing between Sakurai $8\pi$ and `q`-Koszul $12\pi [2]_q/[3]_q$ directly from QOU's Borromean/chiral action.
     - **Heavy-quark `(c,b)` Coulombic threshold matching:** a chiral Regge $n \ge 0$ tower overshoots by $\frac{\pi^2}{4} - 1 = +1.46740$ (`+19.07 × 10⁻¹⁰` in $a_\mu$) and $\gamma_E - \ln 2 + \frac{5}{3} = +1.55074$ (`+0.00200` at LO in $\Delta\alpha_{\mathrm{had}}^{(5)}$).

---

## Literature

1. J. H. Conway and N. J. A. Sloane, *Sphere Packings, Lattices and Groups*, 3rd ed., Springer (1999) (theta series of $A_4$ and $A_4^*$ and level-5 Fricke duality).
2. M. E. Peskin and D. V. Schroeder, *An Introduction to Quantum Field Theory*, Addison-Wesley (1995); J. Schwinger, *On Gauge Invariance and Vacuum Polarization*, Phys. Rev. **82**, 664–679 (1951).
3. E. T. Whittaker and G. N. Watson, *A Course of Modern Analysis*, 4th ed., Cambridge University Press (1927) (Binet's integral representations and Poisson summation for $\psi(z)$ and $\psi_1(z)$).
4. M. A. Shifman, A. I. Vainshtein, and V. I. Zakharov, *QCD and Resonance Physics. Theoretical Foundations*, Nucl. Phys. B **147**, 385–447 (1979) (SVZ quark–hadron duality).
5. S. Peris, M. Perrottet, and E. de Rafael, *Matching long and short distances in large-$N_c$ QCD*, JHEP **05**, 011 (1998); M. Shifman, *Quark–Hadron Duality*, arXiv:hep-ph/0009131 (radial Regge towers and digamma vacuum polarization).
6. G. J. Gounaris and J. J. Sakurai, *Finite-Width Corrections to the Vector-Meson-Dominance Prediction for $\rho \to e^+e^-$*, Phys. Rev. Lett. **21**, 244–247 (1968).
7. G. Ecker, J. Gasser, A. Pich, and E. de Rafael, *The role of resonances in chiral perturbation theory*, Nucl. Phys. B **321**, 311–342 (1989).
8. S. J. Brodsky and E. de Rafael, *Suggested Boson–Lepton Pair Couplings and the Anomalous Magnetic Moment of the Muon*, Phys. Rev. **168**, 1620–1622 (1968).
9. G. Degrassi, S. Fanchiotti, and A. Sirlin, *Relations between the on-shell and $\overline{\mathrm{MS}}$ frameworks and the $m_W$–$m_Z$ interdependence*, Nucl. Phys. B **351**, 49–69 (1991); J. Erler, Phys. Rev. D **59**, 054008 (1999).
10. T. Aoyama et al. (Muon $g-2$ Theory Initiative), Phys. Rept. **887**, 1–166 (2020) (`WP2020`); Sz. Borsányi et al. (BMW Collaboration), Nature **593**, 51–55 (2021) (`BMW2020`); R. Aliberti et al., Phys. Rept. **1143** (2025), arXiv:2505.21476 (`WP2025`).
11. S. Navas et al. (Particle Data Group), *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).
12. QOU internal precedents: PR `#21767` (zero-fit running $\alpha_{\overline{\mathrm{MS}}}^{-1}(M_Z) = 127.9533$ & SVZ thresholds), PR `#21804` (quantum Koszul $m_\rho = 775.311\text{ MeV}$), PR `#21805` & PR `#21813` (unitary `RχT–GS` `K1`/`K2`), PR `#21827` (level-5 $\Gamma_0(5)$ $A_4^*/A_4$ Fricke theta & Epstein bridge), and PR `#21837` (discrete radial Regge pole sum `D3 = 705.76 × 10⁻¹⁰`).
