# F18 ($N_H = 1$), F39 ($Y = \pm 1/2$ & Custodial $q_R = q$ Boundary), F40 (Bring–Weyl $S_5 \cong W(A_4)$), & Top-Level N-Table Dependency Audit

**Date:** `2026-12-30`  
**Lean File:** [`F18F39F40AndTopLevelNTableClosureBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/F18F39F40AndTopLevelNTableClosureBridge.lean)  
**Dual-Engine Probe:** [`f18_f39_f40_and_top_level_ntable_closure_probe.py`](../../computations/standard_model/f18_f39_f40_and_top_level_ntable_closure_probe.py)  
**Stamped Witness:** [`f18-f39-f40-and-top-level-ntable-closure.witness.json`](../../computations/standard_model/f18-f39-f40-and-top-level-ntable-closure.witness.json)  
**Honesty Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `numerical_quadrature_calls = 0`; `intro-named-choices.md` untouched; **`F26`, `F39`, `F40` honestly OPEN** (sharp algebraic reductions proved without overclaiming retirement).

---

## 1. Executive Summary & Honest Closure Status

| Target | `intro-named-choices.md` Status | What Is Proved in Stage-`T2` Lean `v4.35.0` (`[CommRing R]`) | Irreducible Remaining Open Datum (`fake_retirements = 0`) |
|---|---|---|---|
| **`F18`** ($N_H = 1$) | **Retired** (derived from `N12` on flat $d \le 4$; UV $H_2$ rung $k_H$ open) | **Three independent algebraic confirmations** beyond `N12`'s $1+2+3=6$ genus budget: (1) `#22014` one-loop unification slope $B_{\mathrm{unif}}(N_H) = \frac{110 + 5 N_H}{220 - 2 N_H}$ is strictly monotone (`1320 (N_2 - N_1)`) and uniquely locks $B_{\mathrm{unif}} = 115/218 \iff N_H = 1$; (2) custodial Veltman $\rho_0 = 1$ Diophantine equation $n(n+2) = 3 y^2$ (`n = 2I, y = 2Y`) uniquely selects the doublet $(I, |Y|) = (1/2, 1/2)$ among all $1 \le n \le 5$; (3) Glashow–Weinberg NFC $[v Y_1, Y_1] = 0$ vs. generic $N_H \ge 2$ FCNC commutator $v_2[Y_2, Y_1] \ne 0$. | UV $(2,1)$-hook doublet $H_2$ rung $k_H \in [1, k_R]$ (`rem:second-doublet-rung-not-fixed`) stays honestly OPEN. |
| **`F39`** (Second Doublet $Y = \pm 1/2$) | **OPEN** (used by `N71`, `N12`, `F1`, `F4`, `F5`) | (1) Single-doublet Yukawa invariance + SM chiral gauge/gravitational anomaly cancellation (`SU(3)^2 U(1)`, `SU(2)^2 U(1)`, `Tr(Y) = 0`) uniquely locks $y_L = -3 y_Q, y_H = 3 y_Q, y_u = 4 y_Q, y_d = -2 y_Q, y_e = -6 y_Q, y_\nu = 0$ and automatically cancels `U(1)^3`; (2) neutral VEV $Q(\phi^0) = 0$ uniquely forces $Y_H = \pm 1/2$, $W^\pm$ Goldstone $Q = \pm 1$, and $\pm 1/2$ right-handed mass-pair splitting; (3) exact custodial lock $q\,q_R([2]_{q_R} - [2]_q) = (q_R - q)(q q_R - 1)$ proves $[2]_{q_R} = [2]_q \iff q_R = q$ for $q, q_R > 1$, with strictly positive row-34 quantum-pressure defect $[2]_q^2 - 2[2]_q = [2]_q |Q| > 0$ against the bare abelian S1 pair ($q_R = 1$). | **Stays OPEN:** lifting $V_R$ from bare abelian S1 ($q_R = 1$, $\dim_q \Phi = 2[2]_q$) to $U_q(\mathfrak{sl}_2)$ ($q_R = q$, `F5`'s $[2]_q^2$) is reduced to the single scalar premise $q_R = q$. |
| **`F40`** (Bring–Weyl $S_5 \cong W(A_4)$) | **OPEN** (identification of 5 Bring coordinates with $W \oplus V$) | (1) Exact Coxeter $W(A_4)$ relations ($s_i^2 = \mathrm{id}$, distant commutation, adjacent braid) and $A_4$ simple-reflection formula $s_i(x) = x - (x_i - x_{i+1})\alpha_i$ preserve all three Bring power sums $p_1, p_2, p_3$ and enforce Newton collapse $e_1 = e_2 = e_3 = 0$; (2) Burnside sum $1^2+1^2+4^2+4^2+5^2+5^2+6^2 = 120$ + Schur orthogonality prove ONLY two 4D irreps of $S_5$ exist ($\mathbf{4}_{\mathrm{std}}, \mathbf{4}_{\mathrm{std}}\otimes\mathrm{sgn}$), and reflection trace $+2 \ne -2$ PLUS Bring cubic invariance $p_3(s_1 x) = +p_3(x)$ vs. rival $p_3(-s_1 x) = -p_3(x)$ (`-6 ≠ +6` on `(1,1,-2,0,0)`) **uniquely** select $\mathbf{4}_{\mathrm{std}} \cong H_4(A_4^*)$. | **Stays OPEN:** purely algebraic $S_5 \cong W(A_4)$ isomorphism and $\mathbf{4}_{\mathrm{std}}$ uniqueness are 100% closed; the sole remaining open piece is the external physical identification of Bring's 5 coordinates with the 5 gauge letters of $W \oplus V$. |

---

## 2. Certified Dual-Engine `128/120/85`-dps Quantitative Ledger

- **`F18` One-Loop Unification Ladder (`n_g`-independent):**
  - $N_H = 0$: $B_{\mathrm{unif}}(0) = 110/220 = 0.5000000000$ (massless $W, Z, f$)
  - **$N_H = 1$ (SM / QOU `#22014`):** $B_{\mathrm{unif}}(1) = 115/218 = 0.5275229358\dots$ (`+0.02752` above $N_H = 0$)
  - $N_H = 2$ (2HDM): $B_{\mathrm{unif}}(2) = 120/216 = 5/9 = 0.5555555556\dots$ (`+0.02803` above $N_H = 1$)
  - $N_H = 3$: $B_{\mathrm{unif}}(3) = 125/214 = 0.5841121495\dots$
  - MSSM reference: $5/7 = 0.7142857143\dots$
- **`F18` Custodial Veltman $\rho_0$ (Isolated PDG 2024 Comparison):**
  - Tree-level doublet $\rho_0 = 1$ vs. PDG 2024 $\rho_0 = 1.00031 \pm 0.00019$ (**`+1.63σ`**); complex triplet ($I = 1, Y = 1$, $\rho_0 = 1/2$) is ruled out at **`+2,633σ`**.
- **`F39` Custodial vs. Bare Abelian S1 Quantum-Pressure Defect at QOU $q_0$:**
  - At proton-anchored $q_0 = 1.10997858275\dots$: $[2]_{q_0} = 2.0108968666\dots$, $|Q(q_0)| = (q_0 - 1)^2/q_0 = 0.0108968666\dots$.
  - `F5` custodial bidoublet ($q_R = q_0$): $[2]_{q_0}^2 = 4.0437062086\dots$.
  - Bare abelian S1 hypercharge pair ($q_R = 1$): $2[2]_{q_0} = 4.0217937335\dots$.
  - Exact positive defect: $[2]_{q_0}^2 - 2[2]_{q_0} = [2]_{q_0}|Q(q_0)| = 0.02191247512\dots$ (`0.541891%` relative separation — directly governed by the bulk quantum-pressure gap $|Q|$!).

---

## 3. Top-Level `N`-Table Dependency Audit (`intro-named-choices.md` vs. `#21902` & `#21927`)

In `folio/meqou-foundations/introduction/intro-named-choices.md` (lines 1–22 and 71–75), the **12 active counted N-table choices** decompose cleanly as **`12 = 3 + 4 + 5`** (plus `4` uncounted identifications `N26, N12, N72, N74` and `3` uncounted conventions `N32, N37, N45`):

| Tier in `intro-named-choices.md` | Count | IDs | Algebraic Status After `#21902` (Merged) & `#21927` (Open) |
|---|---:|---|---|
| **Historical Top-Level Roots** | `3` | `N28`, `N47`, `N18` | `N28`: compact `SU_q(2)` spatial isotropy & `N32` deck-parity (`a=b`) proved (`#21902`); soldering scale ties to open `F26`. `N47`: `k`-strand range, simplex `d=3a`, & `27/8` FCC density proved (`#21902`). `N18`: clause (1) $\lambda>0\iff q>1$ proved (`#21902`); clause (3) proved algebraically independent of bare trace multiplicativity (`#21927`). |
| **Placed Dependents** | `4` | `N71`, `N5`, `N64`, `N73` | `N71` (nuclear isospin $W\boxtimes F$) depends on open `F39` (`q_R = q`). `N5` Koide single-volume obstruction (`m_\tau > 13.9278 m_\mu`) proved (`#21902`). `N64` root-wall Laplacian & unimodular Reeb-weight uniqueness proved (`#21927`). `N73` `lam > 0` stability dichotomy proved (`#21927`). |
| **Reopened / Unplaced** | `5` | `N20`, `N43`, `N44`, `N48`, `N69` | `N69`: complete 3-parameter `H_3` classification, algebra-level `S,N` block locks, `g_0=2`/zero Pauli form factor, and `N23` tracial uniqueness proved (`#21902`). `N20`: finite torus level degree proved (`N20QuantumTorusLevelDegree`). `N48`: global centrosymmetry iff FCC proved (`#21927`). `N44` (1-parameter obstruction) & `N43` (pure-scalar obstruction forcing $U_V > 0.19 M_N$) proved (`#21927`). |
| **Total Active Counted** | **`12`** | `3 + 4 + 5 = 12` | **Honest minimal-assumption verdict (`fake_retirements = 0`):** Every derivable structural sub-lemma across all 12 rows is now certified or sharply obstructed; retiring any active N-row or open F-row (`F26, F39, F40`) requires explicit owner ratification of its irreducible physical/identification premise. |

---

## Literature

- **S. L. Glashow & S. Weinberg (1977):** *Natural conservation laws for neutral currents*, Phys. Rev. D **15**, 1958–1965 (1977).
- **M. Veltman (1977):** *Limit on mass differences in the Weinberg model*, Nucl. Phys. B **123**, 89–99 (1977).
- **P. Sikivie, L. Susskind, M. Voloshin, & V. Zakharov (1980):** *Isospin breaking in technicolor models* (custodial $SU(2)_L \times SU(2)_R \to SU(2)_V$ symmetry and $\rho_0 = 1$), Nucl. Phys. B **173**, 189–207 (1980).
- **H. Georgi & S. L. Glashow (1972):** *Gauge theories without anomalies*, Phys. Rev. D **6**, 429–431 (1972).
- **C. Bouchiat, J. Iliopoulos, & Ph. Meyer (1972):** *An anomaly-free version of Weinberg's model*, Phys. Lett. B **38**, 519–523 (1972).
- **H. Georgi, H. R. Quinn, & S. Weinberg (1974):** *Hierarchy of interactions in unified gauge theories*, Phys. Rev. Lett. **33**, 451–454 (1974).
- **G. Amaldi, W. de Boer, & H. Fürstenau (1991):** *Comparison of grand unified theories with electroweak and strong coupling constants measured at LEP*, Phys. Lett. B **260**, 447–455 (1991).
- **W. L. Edge (1978):** *Bring's curve*, J. London Math. Soc. **s2-18**, 539–545 (1978).
- **H. W. Braden & T. P. Northover (2010):** *Bring's curve: its period matrix and the vector of Riemann constants*, SIGMA **6**, 065 (2010), `arXiv:0905.4202`.
- **W. Fulton & J. Harris (1991):** *Representation Theory: A First Course* (Section 3.1, character table and irreducible representations of $S_5$), Springer GTM **129** (1991).
- **S. Navas et al. (Particle Data Group) (2024):** *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).
- **QOU Cross-References:** `folio/meqou-foundations/introduction/intro-named-choices.md`, landed PR `#21902` (`N69N28N47ActiveNTableClosureBridge`), open PR `#21927` (Active N-Table Wave 2), and open PR `#22014` (`GenericQOUGaugeUnificationWeinbergAndStabilityBridge`).
