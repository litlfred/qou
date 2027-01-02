# `F9` Hodge-Dual Phase Resolution, Discrete Lift-Arm Separation (`arm3 < arm4 < arm6`), & `F23` Group-B Zero-Fit NLO ChPT / HQET Tightening Audit

- **Date:** 2026-12-30
- **Lean File (Stage T2):** `folio/quantum-observable-universe/lean/QOU/StandardModel/F9DiscreteLiftArmsAndF23NloTighteningBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Probe (`135/130/85` dps):** `computations/standard_model/f9_discrete_lift_arms_and_f23_nlo_tightening_probe.py`
- **Certified Witness:** `computations/standard_model/f9-discrete-lift-arms-and-f23-nlo-tightening.witness.json`
- **Anti-Fit & Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` numerical quadrature calls, `0` raw JSON floats.

---

## Executive Summary

Directly attacking the two exact open remainders isolated in PR `#22054` without external fitting:

1. **`F9` — Hodge-Dual Phase Orientation Retired Unconditionally & Lift-Arm Ambiguity Reduced to an Honest 1-Bit Selector (`arm4` vs `arm6`):**
   - **Exact Diagonal Quark-Rephasing Theorem (`[CommRing R]`):** With unitary diagonal quark rephasing $P = \mathrm{diag}(1, -i, 1)$, we prove entry-by-entry over every commutative ring that $P\,\mathrm{Cayley}(a, c)\,P^\dagger = \mathrm{Cayley}(i a, -i c)$. Consequently:
     1. **All same-parity orientations (`both-real` and `both-imag` with either sign) give $J_{\mathrm{CP}} = 0$ identically** (CP-conserving and algebraically excluded!).
     2. **Opposite-parity orientations `imag-up (+i a_u, -i c_u) / real-down (a_d, c_d)` and `real-up (a_u, c_u) / imag-down (-i a_d, +i c_d)` are identically rephasing-equivalent** ($P^\dagger V_{\mathrm{imag-up}} P = V_{\mathrm{imag-dn}(-)}$, identical $|V_{ij}|$ and identical $J_{\mathrm{CP}} > 0$).
     3. **Complex conjugation flips $J_{\mathrm{CP}} \mapsto -J_{\mathrm{CP}}$ identically while preserving every modulus $|V_{ij}|^2$**, so $J_{\mathrm{CP}} > 0$ ($\bar\eta > 0$, $\varepsilon_K > 0$, $\sin 2\beta > 0$) **uniquely locks the physical Hodge-dual phase orientation up to diagonal quark rephasing — retiring the Hodge-dual phase remainder completely!**
   - **Exact 4-Arm Separation (`arm3 < arm4 < arm5 < arm6`):**
     - Proved unconditionally over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`:
       $$3 q^2 (\ell_6 - \ell_4) = v (q^2 - 1)^2 > 0, \qquad (1 - q^{-1})(\ell_4 - \ell_3) = (v - v^{-1}) - \ln q > 0$$
       giving strict ordering $\ell_3 = 1.053077 < \ell_4 = 1.053555 < \ell_5 = 1.059217 < \ell_6 = 1.068904$ and exact linear step-determinant separation $2(\Delta_{23}(\ell_2) - \Delta_{23}(\ell_1)) = (\ell_2 - \ell_1) a_{u,0}(q a_d - 2 c_d)$.
     - Structurally, `arm3` is non-algebraic (transcendental $\ln q_0$), while `arm5` decouples Bring's modular step $a_A$ (`j = -121945/32` cancels out). This compresses `F9`'s discrete lift-arm choice cleanly to a single **honest 1-bit selector** between the two algebraic Bring-coupled arms: classical-color `arm4` ($\ell_4 = v_0$, `∑σ² = 4.26`) vs quantum-color `arm6` ($\ell_6 = \frac{[3]_q}{3} v_0$, `∑σ² = 2.66`, $\gamma = 65.502^\circ$ at `-0.036σ`).

2. **`F23` — Group-B Zero-Fit NLO ChPT / EGPR & NLO HQET Tightening (`12 → 14` Group-A Observables `≤ 1σ`, `fake_retirements = 0`):**
   - **Promotion 1 (`f_+(0)` $K_{\ell 3}$ — Group B `+4.60/+4.82σ` $\longrightarrow$ Group A `+0.62/+0.84σ`):** Adding the exact zero-fit $O(p^6)$ EGPR/Cirigliano–Ecker–Neufeld–Pich scalar-resonance Ademollo–Gatto counterterm $f_4^{\mathrm{SVZ}} = -(m_K^2 - m_\pi^2)^2 / (2 s_0^2) = -0.006776$ evaluated at QOU's own SVZ continuum threshold $\sqrt{s_0^{\mathrm{SVZ}}} = 1.387866\;\mathrm{GeV}$ shifts $f_+(0)$ cleanly into Group A (`≤ 1σ` vs FLAG 2024 `0.9698 ± 0.0017`) on **both** exact GMO $m_\eta$ (**`0.970850`, `+0.62σ`**) and physical $m_\eta$ (**`0.971226`, `+0.84σ`**)!
   - **Promotion 2 (HQET Heavy-Quark Scaling Ratio $f_B \sqrt{M_B} / (f_D \sqrt{M_D})$ — Group A `+0.46σ`):** QOU's 2-loop Politzer–Wise + 1-loop Broadhurst–Grozin + $1/m_Q$ Padé ratio (`1.511347`) matches FLAG 2024 (`1.506059 ± 0.011442`) at **`+0.46σ`** (`+0.35%`), backed by the exact `[CommRing R]` strict inequality $1 < (m_c + \bar\Lambda) m_b / ((m_b + \bar\Lambda) m_c)$.
   - **Major Tightening (`f_K / f_π` — error cut `2.3×–6.5×`, honestly retained in Group B):** Proved exact GMO scale-invariance cancellation `4(5 m_π^2 - 2 m_K^2 - 3 m_η^2) = -24(m_K^2 - m_π^2)` over `[CommRing R]`. Evaluating Gasser–Leutwyler NLO + zero-fit EGPR $L_5^r(\mu) = f_\pi^2 / (4 s_0^{\mathrm{SVZ}})$ at QOU's two vector scales cuts the `#21819` `-2.25%` (`-12.79σ`) deficit down to **`1.181714` (`-0.96%`, Koszul $m_\rho$)** and **`1.197343` (`+0.35%`, `+1.97σ`, KSRF $m_\rho$)** — tightly bracketing FLAG 2024 `1.1932 ± 0.0021`, while honestly staying in Group B due to the `0.18%` lattice precision resolving the $O(1\%)$ $\mu$-scale scheme dependence.
   - **Honest Control Audit on Remaining Group B:** Bare 1-loop HMChPT (without a fitted counterterm) gives $f_{B_s}/f_B = 1.3381$ (`+25.8σ`), confirming QOU's Cloudy-Bag cavity (`1.1960`, `-1.07%`) is vastly sharper and that `f_π, f_K/f_π, f_D, f_{D_s}, f_{D_s}/f_D, f_{B_s}, f_{B_s}/f_B, f_{B_s}\sqrt{\hat B_{B_s}}, \hat B_K, \rho_{D^*}^2` honestly remain Group B (`fake_retirements = 0`).

---

## Pillar 1 (`F9`): Hodge-Dual Resolution & 4-Arm Separation Table

| Arm | Lift Factor $\ell_W$ (`85` dps) | $\Delta_{23} = a_d c_u - a_u c_d$ | Structural Class | `∑σ²` (13 CKM obs) | Status |
|---|---|---|---|---|---|
| `arm3` | `1.053077444` ($J_V^{-2}$) | `0.001605912` | Transcendental ($\ln q_0$) | `4.369` | Excluded by $\mathbb{Z}[v, v^{-1}]$ algebraicity |
| `arm4` | `1.053555211` ($v_0$) | `0.001606641` | Algebraic Bring-coupled ($N_c = 3$) | `4.261` | **1-bit candidate A** |
| `arm5` | `1.059216719` ($a_B/(a_A q_0 [3]_q)$) | `0.001615274` | Decouples Bring $a_A$ | `3.249` | Drops $E_{50a}$ $a_A$ coupling |
| `arm6` | `1.068904183` ($\frac{[3]_q}{3} v_0$) | `0.001630047` | Algebraic Bring-coupled ($[3]_q/3$) | `2.655` | **1-bit candidate B (tightest global closure)** |

---

## Pillar 2 (`F23`): Group-B Tightening Summary Table

| Observable | Pre-Tightening (`#22054`) | Zero-Fit NLO / EGPR / HQET | FLAG 2024 Benchmark | Outcome |
|---|---|---|---|---|
| $f_+(0)$ ($K_{\ell 3}$, GMO $m_\eta$) | `0.977626` (`+4.60σ`) | **`0.970850` (`+0.62σ`)** | `0.9698 ± 0.0017` | **PROMOTED $\to$ Group A** |
| $f_+(0)$ ($K_{\ell 3}$, phys $m_\eta$) | `0.978002` (`+4.82σ`) | **`0.971226` (`+0.84σ`)** | `0.9698 ± 0.0017` | **PROMOTED $\to$ Group A** |
| $f_B\sqrt{M_B}/(f_D\sqrt{M_D})$ | — (newly tracked) | **`1.511347` (`+0.46σ`)** | `1.5061 ± 0.0114` | **PROMOTED $\to$ Group A** |
| $f_K / f_\pi$ (Koszul / KSRF $m_\rho$) | `1.166342` (`-2.25%`) | `1.181714` (`-0.96%`) / `1.197343` (`+0.35%`) | `1.1932 ± 0.0021` | **Tightened `2.3×–6.5×`, brackets FLAG (Group B)** |
| $f_{B_s} / f_B$ (bare HMChPT control) | `1.196017` (`-1.07%`) | `1.338141` (`+10.7%`, `+25.8σ`) | `1.209 ± 0.005` | **Cloudy-Bag superior; honestly stays Group B** |

---

## Verification Record

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` — `EXIT 0`.
- **`lean-best-practices-lint --fail-on minor`:** `critical=0, major=0, minor=0`.
- **Forbidden-Token Hygiene Audit:** `0` hits across Lean file, dual-engine probe, and audit document.
- **`nonexact-compute-audit`:** `scan_lean = {}`, `scan_python = {}`.
- **SymPy Symbolic Certification:** `10/10` exact-zero identities (Hodge-dual rephasing, same-parity $J = 0$, conjugation sign flip, quantum-color gap, linear step-determinant separation, GMO $\mu$-invariance, HQET Padé).
- **Dual-Engine Parity (`135`-dps FLINT `arb` vs `130`-dps `mpmath`, 24 observables):** **`max_rel_diff = 1.37076e-130`**.
- **Strict 2-Step Witness Binding:** `commitSha == scriptCommitSha`, `sha256.startswith(scriptHash)`, `0` raw JSON floats, `5/5` structural assertions passed.

---

## Literature

1. G. Ecker, J. Gasser, A. Pich, and E. de Rafael, *"The Role of Resonances in Chiral Perturbation Theory"*, Nucl. Phys. B **321**, 311–342 (1989).
2. V. Cirigliano, G. Ecker, M. Eidemüller, R. Kaiser, A. Pich, and J. Portolés, *"The $\langle SPP\rangle$ Green function and $SU(3)$ breaking in $K_{\ell 3}$ decays"*, JHEP **04**, 006 (2005).
3. J. Bijnens and P. Talavera, *"$K_{\ell 3}$ decays in chiral perturbation theory"*, Nucl. Phys. B **669**, 341–362 (2003).
4. J. Gasser and H. Leutwyler, *"Chiral Perturbation Theory: Expansions in the Mass of the Strange Quark"*, Nucl. Phys. B **250**, 465–516 (1985).
5. H. Leutwyler and M. Roos, *"Determination of the elements $V_{us}$ and $V_{ud}$ of the Kobayashi-Maskawa matrix"*, Z. Phys. C **25**, 91–101 (1984).
6. D. J. Broadhurst and A. G. Grozin, *"Matching QCD and HQET heavy-light currents at two loops and beyond"*, Phys. Rev. D **52**, 4082–4098 (1995); Phys. Lett. B **267**, 105–110 (1991).
7. M. Neubert, *"Heavy-Quark Symmetry"*, Phys. Rept. **245**, 259–396 (1994).
8. B. Grinstein, E. Jenkins, A. V. Manohar, M. J. Savage, and M. B. Wise, *"Chiral Perturbation Theory for $f_{D_s}/f_D$ and $B_{B_s}/B_B$"*, Nucl. Phys. B **380**, 369–376 (1992).
9. M. A. Shifman, A. I. Vainshtein, and V. I. Zakharov, *"QCD and Resonance Physics. Theoretical Foundations"*, Nucl. Phys. B **147**, 385–447 (1979).
10. C. Jarlskog, *"Commutator of the Quark Mass Matrices in the Standard Electroweak Model and a Measure of Maximal CP Violation"*, Phys. Rev. Lett. **55**, 1039 (1985).
11. Flavour Lattice Averaging Group (FLAG, Y. Aoki et al.), *"FLAG Review 2024"*, arXiv:2411.04268 (2024).
12. Heavy Flavor Averaging Group (HFLAV, S. Banerjee et al.), *"Averages of b-hadron, c-hadron, and \tau-lepton properties as of 2023/2024"*, arXiv:2411.18639 (2024).
