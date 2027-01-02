# Track-2 Pillar 10 Audit: Generic-QOU `(r_V, N_g)` Asymptotic Freedom, 2-Loop Banks–Zaks Conformal Window, & Exponential Dimensional-Transmutation Hierarchy

- **Date:** 2026-12-30
- **Track:** Track-2 First-Principles Exhaustion Program — Pillar 10 (Confinement Phase Diagram & Scale Hierarchy)
- **Lean `v4.35.0` File:** `folio/quantum-observable-universe/lean/QOU/StandardModel/GenericQOUAsymptoticFreedomBanksZaksAndHierarchyBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Witness Script:** `computations/standard_model/generic_qou_asymptotic_freedom_banks_zaks_hierarchy_probe.py`
- **Witness JSON:** `computations/standard_model/generic-qou-asymptotic-freedom-banks-zaks-hierarchy.witness.json`
- **Anti-Fit Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `f26_verdict = "OPEN"`

---

## 1. Executive Summary & Generic-QOU Phase-Diagram Verdict

This audit develops the exact 1-loop and 2-loop gauge-sector phase diagram for a generic QOU confining group $SU(r_V)$ coupled to $N_g$ generations ($n_f = 2 N_g$ fundamental Dirac fermions) over an arbitrary `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (generic-`(r_V, N_g)` first; Standard Model `(3, 3)` and pure-glue `SU(7)_dark` `(7, 0)` as corollaries):

1. **Exact 1-Loop & 2-Loop Caswell–Jones Beta Coefficients:**
   With $C_A = r_V$, $C_F = (r_V^2 - 1)/(2 r_V)$, $T_F = 1/2$, $n_f = 2 N_g$:
   $$3 b_0(r_V, N_g) = 11 r_V - 4 N_g, \qquad 3 r_V b_1(r_V, N_g) = 34 r_V^3 - 26 r_V^2 N_g + 6 N_g.$$
   - **Asymptotic Freedom Window:** $b_0 > 0 \iff 4 N_g < 11 r_V$ (`N_g ≤ 5` at `r_V = 2`, `N_g ≤ 8` at `r_V = 3`, `N_g ≤ 13` at `r_V = 5`, `N_g ≤ 19` at `r_V = 7`).
   - **2-Loop Banks–Zaks Conformal Window ($b_0 > 0 \wedge b_1 < 0$):** $34 r_V^3 < (26 r_V^2 - 6) N_g$, producing a positive IR conformal fixed point $\alpha_* = -4\pi b_0 / b_1 > 0$ that suppresses chiral symmetry breaking and confinement (`N_g ∈ {3..5}` at `r_V = 2`, `N_g ∈ {5..8}` at `r_V = 3`, `N_g ∈ {7..13}` at `r_V = 5`, `N_g ∈ {10..19}` at `r_V = 7`).
   - **Confining Nuclear Phase ($b_0 > 0 \wedge b_1 > 0$):** `N_g ∈ {0..2}` at `r_V = 2`, `N_g ∈ {0..4}` at `r_V = 3` (SM `(3, 3)` sits deeply confining at `b_0 = 7, b_1 = 26`; `N_g = 4` sits at the razor-thin edge `b_1 = +2/3`), `N_g ∈ {0..6}` at `r_V = 5`, and `N_g ∈ {0..9}` at `r_V = 7`.

2. **Exponential Planck-to-Hadron Dimensional-Transmutation Hierarchy (Zero Fine-Tuning):**
   Using the exact 2-loop RG invariant scale
   $$\Lambda_{\mathrm{2L}} = M_{\mathrm{UV}} \exp\!\left(-\frac{2\pi}{b_0 \alpha_{\mathrm{UV}}}\right) \left(\frac{b_0 \alpha_{\mathrm{UV}}}{4\pi}\right)^{-\frac{b_1}{2 b_0^2}} \left(1 + \frac{b_1 \alpha_{\mathrm{UV}}}{4\pi b_0}\right)^{+\frac{b_1}{2 b_0^2}},$$
   at `#21778`/`#21859`'s headline unification anchor ($M_{\mathrm{GUT}} = 8.2493 \times 10^{15}\;\mathrm{GeV}$, $\alpha_{\mathrm{GUT}}^{-1} = 44.7638$), SM `(3, 3)` exponentially generates `16.94` decades in the single-threshold 2-loop running (`16.35` decades with full $m_t, m_b, m_c$ thresholds in `#21859`), proving why the `10^{19}` Planck-to-proton hierarchy is an exponential output of $b_0 \alpha_{\mathrm{UV}} \ll 2\pi$ rather than fine-tuning.

3. **Sharp Honest `SU(7)_dark` Coupling Diagnosis vs. GeV-Scale Dark-Baryon Window (`#22098` `4.38–5.63 GeV`):**
   - Pure-glue `SU(7)_dark` (`r_V = 7, N_g = 0`, `b_0 = 77/3`, `b_1 = 1666/3`) has `b_0` larger than QCD's `b_0 = 7` by the exact ratio `11/3 = 3.6667×`.
   - At unified $\alpha_{\mathrm{UV}} = \alpha_{\mathrm{GUT}} = 1/44.7638$, pure-glue `SU(7)_dark` confines at **$5.363 \times 10^{11}\;\mathrm{GeV}$** (`1.466 × 10^{12} × Λ_QCD`, near the LR seesaw scale $M_R$ — NOT at GeV!).
   - Moreover, we prove in Lean (`su7_confining_cannot_match_qcd_b0`) that for EVERY confining `SU(7)` flavor count ($0 \le N_g^{\mathrm{dark}} \le 9$), $3 b_0 \ge 41 > 21 = 3 b_0(\mathrm{QCD})$ (even at the `N_g = 9` confining edge, $\Lambda_{\mathrm{2L}} = 1.072 \times 10^7\;\mathrm{GeV}$). Adding more flavors to lower $b_0$ crosses into the $N_g \ge 10$ Banks–Zaks conformal window!
   - Therefore, landing pure-glue `SU(7)_dark` at the GeV scale (`#22098` `4.38–5.63 GeV`) from $M_{\mathrm{GUT}}$ strictly requires a weaker dark UV coupling $\alpha_{SU(7)}^{-1}(M_{\mathrm{GUT}}) \approx 143.1\text{–}149.7$ (1-loop; strictly bracketed between QOU's `1/α_0 = 137.04` giving `131.7 GeV` and `(11/3)/α_GUT = 164.13` giving `186.8 MeV`!).

4. **Honest `F26` Quarantine (`fake_retirements = 0`):**
   Stage-1 QCD dimensional transmutation (`16.35–16.94` decades) plus QOU's gravity cell inverse `1/S_{cell,4} = 113.065` (`2.05` decades) leave a single irreducible `O(2.61104)` (`0.417 dex`) Planck-clock dilation prefactor (`R̄_UV · S_{cell,4}`), which remains explicitly **OPEN** in `GenericQOUConfinementSystem`.

---

## 2. Exact Generic-`(r_V, N_g)` Phase Diagram & Banks–Zaks Census

### 2.1 Phase Windows Across `r_V ∈ {2, 3, 5, 7}`

| Gauge Group | Confining Phase ($b_0 > 0, b_1 > 0$) | Banks–Zaks IR Conformal Window ($b_0 > 0, b_1 < 0$) | Landau Pole / IR-Free ($b_0 \le 0$) |
| :--- | :---: | :---: | :---: |
| $SU(2)$ ($r_V = 2$) | $N_g \in \{0, 1, 2\}$ | $N_g \in \{3, 4, 5\}$ | $N_g \ge 6$ |
| $SU(3)$ ($r_V = 3$, SM color) | $N_g \in \{0, 1, 2, 3, 4\}$ | $N_g \in \{5, 6, 7, 8\}$ | $N_g \ge 9$ |
| $SU(5)$ ($r_V = 5$) | $N_g \in \{0, \dots, 6\}$ | $N_g \in \{7, \dots, 13\}$ | $N_g \ge 14$ |
| $SU(7)$ ($r_V = 7$, dark) | $N_g \in \{0, \dots, 9\}$ | $N_g \in \{10, \dots, 19\}$ | $N_g \ge 20$ |

### 2.2 Detailed $SU(3)$ ($r_V = 3$) Phase & Banks–Zaks Fixed-Point Table (`130`-dps FLINT + mpmath)

| $N_g$ | $n_f = 2N_g$ | $b_0$ | $b_1$ | Phase | $\alpha_* = -4\pi b_0 / b_1$ |
| :---: | :---: | :---: | :---: | :--- | :--- |
| 0 | 0 | `11` | `102` | Confining | — |
| 1 | 2 | `29/3` | `230/3` | Confining | — |
| 2 | 4 | `25/3` | `154/3` | Confining | — |
| **3 (SM)** | **6** | **`7`** | **`26`** | **Confining (SM)** | — |
| 4 | 8 | `17/3` | `2/3` | Confining (edge) | — |
| 5 | 10 | `13/3` | `-74/3` | Banks–Zaks conformal | `2.20760564846850` |
| 6 | 12 | `3` | `-50` | Banks–Zaks conformal | `0.75398223686155` |
| 7 | 14 | `5/3` | `-226/3` | Banks–Zaks conformal | `0.27801704899024` |
| 8 | 16 | `1/3` | `-302/3` | Banks–Zaks (perturbative) | `0.04161049872304` |
| 9 | 18 | `-1` | `-126` | Landau pole (AF lost) | — |

---

## 3. Dimensional-Transmutation Hierarchy & Non-Fitted `SU(7)_dark` UV Census (`selected = "none"`)

### 3.1 Exponential Sensitivity Across Confining `(r_V, N_g)` at Unified $\alpha_{\mathrm{UV}} = \alpha_{\mathrm{GUT}} = 1/44.7638323$ ($M_{\mathrm{GUT}} = 8.24927 \times 10^{15}\;\mathrm{GeV}$)

| Sector `(r_V, N_g)` | $b_0$ | $b_1$ | $\Lambda_{\mathrm{2L}}$ (`GeV`) | $\log_{10}(M_{\mathrm{GUT}} / \Lambda_{\mathrm{2L}})$ |
| :--- | :---: | :---: | :--- | :---: |
| `SU(2)`, $N_g = 0$ | `22/3` | `136/3` | `1.13792` | `15.860` |
| `SU(2)`, $N_g = 2$ | `14/3` | `38/3` | `2.22522 × 10⁻¹⁰` | `25.569` |
| `SU(3)`, $N_g = 0$ | `11` | `102` | `3.42870 × 10⁵` | `10.381` |
| **`SU(3)`, $N_g = 3$ (SM)** | **`7`** | **`26`** | **`0.09390`** (`0.3658` w/ thresholds) | **`16.944`** (`16.353`) |
| `SU(3)`, $N_g = 4$ (edge) | `17/3` | `2/3` | `2.40637 × 10⁻⁶` | `21.535` |
| `SU(5)`, $N_g = 0$ | `55/3` | `850/3` | `7.68049 × 10⁹` | `6.031` |
| `SU(5)`, $N_g = 3$ | `43/3` | `2318/15` | `9.92842 × 10⁷` | `7.920` |
| **`SU(7)_dark`, $N_g = 0$** | **`77/3`** | **`1666/3`** | **`5.36256 × 10¹¹`** | **`4.187`** |
| `SU(7)_dark`, $N_g = 3$ | `65/3` | `7858/21` | `7.04150 × 10¹⁰` | `5.069` |
| `SU(7)_dark`, $N_g = 9$ (edge) | `41/3` | `250/21` | `1.07183 × 10⁷` | `8.886` |

### 3.2 Pure-Glue `SU(7)_dark` (`b_0 = 77/3, b_1 = 1666/3`) Non-Fitted UV-Coupling Census (`selected = "none"`)

| Arm | Canonical QOU UV Coupling at $M_{\mathrm{GUT}}$ | $\alpha_{\mathrm{UV}}^{-1}$ | $\Lambda_{\mathrm{2L}}^{SU(7)}$ (`GeV`) | $\Lambda_{\mathrm{2L}}^{SU(7)} / \Lambda_{\mathrm{QCD}}^{(3)}$ |
| :--- | :--- | :---: | :--- | :--- |
| Arm 1 | `#21778` $\alpha_{\mathrm{GUT}}$ | `44.7638` | `5.36256 × 10¹¹` | `1.466 × 10¹²` |
| Arm 2 | $\hbar_{q_0}^2$ | `101.8622` | `6.39184 × 10⁵` | `1.747 × 10⁶` |
| Arm 3 | $S_{\mathrm{cell}, 4}$ | `113.0648` | `4.29945 × 10⁴` | `1.175 × 10⁵` |
| Arm 4 | $\alpha_0$ (Form C) | `137.0360` | `131.715` | `360.06` |
| Arm 5 | $(11/3)\,\alpha_{\mathrm{GUT}}^{-1}$ (equal-$L$ lock) | `164.1341` | `0.18679` | `0.5106` |

Required 1-loop $\alpha_{SU(7)}^{-1}(M_{\mathrm{GUT}})$ to bracket W12's `#22098` `4.38–5.63 GeV` dark-baryon window: `149.710` (for $\Lambda = 1\;\mathrm{GeV}$) and `143.135` (for $\Lambda = 5\;\mathrm{GeV}$).

---

## 4. Verified Lean `v4.35.0` Theorems & Verification Gates

- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `EXIT 0` (`caswell_jones_b1_from_casimirs`, `asymptotic_freedom_iff`, `b0_strict_monotonicity`, `asymptotic_freedom_ceilings_r2_r3_r5_r7`, `banks_zaks_sign_flip_iff`, `banks_zaks_fixed_point_pos`, `banks_zaks_phase_boundaries_r2_r3_r5_r7`, `sm_and_su7_dark_exact_coefficients`, `one_loop_log_hierarchy_ratio_cleared`, `su7_dark_vs_qcd_hierarchy_and_coupling_lock`, `su7_confining_cannot_match_qcd_b0`, `smConfinement_int_model`, `su7DarkConfinement_int_model`)
- **`lean-best-practices-lint --fail-on minor`:** `0 critical / 0 major / 0 minor`
- **Forbidden tokens:** `0` hits across Lean, Python, and audit markdown
- **`ruff check`:** `All checks passed!`
- **`nonexact-compute-audit`:** `{}` (Python & Lean), `0` AST floats, `0` raw JSON floats
- **Dual-engine `130`-dps FLINT + mpmath parity:** `max |FLINT - mpmath| / |mpmath| = 5.658e-142` (`18/18` assertions passed)
- **`witness-parity.py --run`:** `PASS` (`commitSha == scriptCommitSha`)
- **`literature-first-check.py --base origin/main`:** `EXIT 0`

---

## Literature

1. **Gross, D. J., & Wilczek, F. (1973).** *Ultraviolet Behavior of Non-Abelian Gauge Theories.* Physical Review Letters, 30(26), 1343–1346.
2. **Politzer, H. D. (1973).** *Reliable Perturbative Results for Strong Interactions?* Physical Review Letters, 30(26), 1346–1349.
3. **Caswell, W. E. (1974).** *Asymptotic Behavior of Non-Abelian Gauge Theories to Two-Loop Order.* Physical Review Letters, 33(4), 244–246.
4. **Jones, D. R. T. (1974).** *Two-loop diagrams in Yang–Mills theory.* Nuclear Physics B, 75(3), 531–538.
5. **Banks, T., & Zaks, A. (1982).** *On the phase structure of vector-like gauge theories with massless fermions.* Nuclear Physics B, 196(2), 189–204.
6. **Particle Data Group — Navas, S., et al. (2024).** *Review of Particle Physics (Quantum Chromodynamics section).* Physical Review D, 110(3), 030001.
