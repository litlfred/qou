# Wave-7 Eightfold Way & Multi-Level Binding Audit: Discrete Plaquette Wilson Area Law (`qou-1jqd`), Three-Level Character Ratios (`qou-gpb5`), and `τ`-Lepton `lk = 3` Grading (`qou-dsmi`)

**Date:** `2026-12-16`  
**Epics:** `qou-8lxd` (*Eightfold Way*), `qou-10v9` (*Precision & Multi-Level Binding*)  
**Beans addressed:**
- `qou-1jqd` (*GAP: no Wilson-loop / area-law object (string tension)*)
- `qou-gpb5` (*Implement the multi-level character ratio: quark and nuclear-jet levels*)
- `qou-dsmi` (*What is $\tau$: lepton word via linking-number generation grading*)  
**Tracking issue:** `#15226`  
**Deliverables (`4` net-new files only; zero edits to existing files):**
- `folio/quantum-observable-universe/lean/QOU/EightfoldWay/WilsonAreaLawMultiLevelRatioAndTauGrading.lean` (Stage `T2` over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorryAx`, `0` custom axioms, `0` array/matrix or module tokens, `0` classical tactics, `0` field/division-ring typeclasses, `0` real/complex imports, `0` measured literals)
- `computations/eightfold_way/wilson_arealaw_multilevel_tau_probe.py` (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `0` float64 literals)
- `computations/eightfold_way/wilson-arealaw-multilevel-tau.witness.json` (`6/6` assertions passed, `scriptCommitSha = 2460d7bc841cd1eac64b1df2c4b6a214444b8de3`, `0` `SELF-stale`)

---

## 1. Executive Summary

1. **`qou-1jqd` (Discrete Rectangular Plaquette Wilson Loop & Area-Law String Tension):**
   Prior modules `MesonFluxTubeReduction.lean` (`qou-qpj9`, topological `B_2` commutativity and `D`/`K` winding-label collision) and `confinement-curvature-rank.md` (which equated string tension to the GB-filtration curvature 2-cocycle) contained no Wilson-loop expectation functional or area-law observable. `WilsonAreaLawMultiLevelRatioAndTauGrading.lean` constructs the discrete rectangular $R_t \times R_x$ plaquette-tiling Wilson-loop expectation under character-orthogonality internal-link sewing (`wilsonRectAreaExpectation_eq_pow_area`: $W(R_t, R_x) = u_{\mathrm{plaq}}^{R_t \cdot R_x}$), proves horizontal and vertical strip-sewing multiplicativity, and proves the cleared Creutz-ratio identity (`creutz_ratio_cleared_isolates_uPlaq`: $W(R_t+1, R_x+1) W(R_t, R_x) = u_{\mathrm{plaq}} W(R_t+1, R_x) W(R_t, R_x+1)$) cancelling arbitrary perimeter ($v^{2(R_t + R_x)}$) and corner ($c_{\mathrm{corner}}$) self-energy factors while vanishing identically ($u_{\mathrm{plaq}} = 1$) on screened perimeter laws. It further links single-plaquette confinement ($0 < u_{\mathrm{plaq}}(q) < 1$) to local $q(x)$-pressure $P_{\mathrm{press}}(q) = (q - 1)(1 - q^{-1})$ where $q(x) > 1$ varies locally across spacetime patches (with $q_0$ our local ambient patch benchmark), and isolates the zero-instance `PhysicalStringTensionScalePremise` (`selected = "none"`, zero fitting against lattice or Particle Data Group $\sqrt{\sigma}$).
2. **`qou-gpb5` (Three-Level Quark $\times$ Nucleon $\times$ Nuclear-Jet Character Ratio):**
   Over `[CommRing R]`, `three_level_character_ratio_telescopes` proves exact cleared cancellation of intermediate constituent normalisers, $(\mathrm{tr}_{\mathrm{jet}} / \mathrm{tr}_{\mathrm{nuc}}) (\mathrm{tr}_{\mathrm{nuc}} / \mathrm{tr}_{\mathrm{quark}}) (\mathrm{tr}_{\mathrm{quark}} / \mathrm{tr}_{\mathrm{free}}) = \mathrm{tr}_{\mathrm{jet}} / \mathrm{tr}_{\mathrm{free}}$, whenever all three levels use **one common trace functional**, and `three_level_sub_unity_drives_product_down` proves $0 < r_{\mathrm{jet}} r_{\mathrm{nuc}} r_{\mathrm{quark}} < r_{\mathrm{nuc}} < 1$ for sub-unity ratios. On $H_3(R, q)$, `borromean_quark_markov_ratio_exact` proves the exact fourth-order Brunnian skein formula for the Borromean quark closure $\beta_{\mathrm{Bor}} = (\sigma_0 \sigma_1^{-1})^3$:
   $$R_{\mathrm{quark}}^{\mathrm{Bor}}(q) = \frac{\mathrm{tr}_M\bigl((\sigma_0 \sigma_1^{-1})^3\bigr)}{\mathrm{tr}_M(1)} = 1 - \frac{(q - q^{-1})^4 [3]_q}{[2]_q^2} = \frac{-P_{12}(q)}{q^4 (q^2 + 1)^2},$$
   evaluating at our local patch benchmark $q_0 = 1.10997858275\dots$ to $0.99856216383678726595\dots < 1$. Finally, `wedderburn_vs_markov_pn_dichotomy` proves the exact $O((q - q^{-1})^2)$ Wedderburn weight-sum deficit on $H_3(R, q)$ and proves algebraically why mixing Convention-D Markov weights ($y_{(1,1,1)} = 0 \neq y_{(3)}$) at the quark/nucleon levels with Wedderburn nuclear-jet weights ($w_{(1,1,1)} = w_{(3)} = 1/[3]_q!$) breaks telescoping on the $pn$ interface.
3. **`qou-dsmi` ($\tau$-Lepton `lk = 3` Grading, `K5`/`K7` Two-Way Survivors & Gauge Blindness):**
   `wordWrithe_eq_twiceLinking_add_self` proves the universal 3-strand decomposition $w = 2\,\mathrm{lk} + s$, and `lepton_linking_gradings_and_c0_exclusion` certifies $\mathrm{lk}(e) = 1$ ($w = 3, s = +1$), $\mathrm{lk}(\mu) = 2$ ($w = 3, s = -1$), $\mathrm{lk}(\mathrm{K5}) = 3$ ($\sigma_0^6\sigma_1^{-1}$, $w = 5, s = -1$), $\mathrm{lk}(\mathrm{K7}) = 3$ ($\sigma_0^5\sigma_1\sigma_0$, $w = 7, s = +1$), and $\mathrm{lk}(\mathrm{C0}) = 0 \neq 3$ (excluding legacy Whitehead `C0` = $\sigma_0^2\sigma_1^{-1}\sigma_0\sigma_1^{-1}$, $w = 1$). `charge_not_linear_in_writhe` refutes any linear `charge ~ writhe` law across generations, `tau_k5_and_k7_share_t26_markov_mass` proves `K5` and `K7` share the exact $T(2, 6)$ Markov-class mass $(q^2 + 1)(q^4 + 1)(q^8 - q^2 + 1) / q^{18}$, and `lepton_gauge_couplings_generation_blind` proves $(\gamma, Z_L, Z_R, W^\pm \to \nu_\ell)$ strand-fibre couplings are identical across `(e, μ, K5, K7)`, leaving `TauWordK5VsK7SelectionPremise` uninstantiated (`selected = "none"`).

---

## 2. Detailed Mathematical & 85-dps Witness Results

### 2.1 `qou-1jqd`: Discrete Plaquette Area Law & Local $q(x)$-Pressure Candidates at $q_0$

At our local ambient patch benchmark $q_0 = 1.10997858275138080759\dots$ (where $P_{\mathrm{press}}(q_0) = (q_0 - 1)(1 - q_0^{-1}) = 0.01089686670712229975\dots$):

| Plaquette Ratio Candidate (`selected = "none"`) | Exact Algebraic Relation | $u_{\mathrm{plaq}}(q_0)$ | Dimensionless Tension $\hat{\sigma}(q_0) = -\ln u_{\mathrm{plaq}}(q_0)$ |
| --- | --- | ---: | ---: |
| `U1` Strand-to-loop trace ratio | $(q + q^{-1}) u_{D} = 2$, $(q + q^{-1})(1 - u_D) = P_{\mathrm{press}}(q)$ | `0.99458109120983111199` | `0.00543364433422856662` |
| `U2` Direct linear pressure law | $u_{\mathrm{lin}} = 1 - P_{\mathrm{press}}(q)$ | `0.98910313329287770025` | `0.01095667241922051319` |
| `U3` $\mathrm{SU}(3)_c$ fundamental Casimir resolvent ($C_2(\mathbf{3}) = 4/3$) | $(1 + \frac{4}{3} P_{\mathrm{press}}(q)) u_{\mathbf{3}} = 1$ (vs adjoint $C_2(\mathbf{8}) = 3$: $u_{\mathbf{8}} = 0.96834425\dots$) | `0.98567891762482887786` | `0.01442461876628971889` |

Across all tested loop dimensions $(R_t, R_x) \in \{1, 2, 3, 5\} \times \{1, 2, 4, 6\}$, the dressed Creutz residual $|W(R_t+1, R_x+1) W(R_t, R_x) - u_{\mathrm{plaq}} W(R_t+1, R_x) W(R_t, R_x+1)|$ is $\le 2.82 \times 10^{-96}$ (`0` at 85 dps), and the pure-perimeter ($u_{\mathrm{plaq}} = 1$) Creutz determinant residual is $\le 9.36 \times 10^{-97}$.

### 2.2 `qou-gpb5`: Three-Level Character Ratio & Markov-vs-Wedderburn Dichotomy at $q_0$

- **Borromean quark-level Convention-D Markov ratio ($H_3(q_0)$):**
  $\chi_{(2,1)}\bigl((\sigma_0 \sigma_1^{-1})^3\bigr) = 1.99418581297996408673\dots$, $y_{(3)}(q_0) = 0.50540422650393080319\dots$, $y_{(2,1)}(q_0) = 0.24729788674803459841\dots$, $y_{(1,1,1)}(q_0) = 0$, giving
  $$R_{\mathrm{quark}}^{\mathrm{Bor}}(q_0) = 0.99856216383678726595\dots, \qquad 1 - R_{\mathrm{quark}}^{\mathrm{Bor}}(q_0) = \frac{(q_0 - q_0^{-1})^4 [3]_{q_0}}{[2]_{q_0}^2} = 0.00143783616321273405\dots$$
- **Common-functional $A = 2$ deuteron benchmark (`R_jet(A = 2) = 1` by `jet-filtered-knot-factor.md`):**
  $R_{\mathrm{quark}}^2 = 0.99712639504640677422\dots$, $R_{\mathrm{nuc}}^{(pn)} = z_D(q_0) - h_0 / 2 = 0.50815788774864559388\dots$, $R_{\mathrm{jet}}(A = 2) = 1$, telescoping with `0.0` residual to $R_{\mathrm{tot}} = 0.50669764272520361552\dots < R_{\mathrm{nuc}}^{(pn)}$ (confirming the $+0.144\%$ per-core upward shift in $-\ln R$, which cannot by itself close the $-69.3\%$ nucleon-only shortfall on ${}^4\mathrm{He}$).
- **Wedderburn vs Markov $pn$-interface functional mismatch:**
  $w_{(3)}(q_0) = w_{(1,1,1)}(q_0) = 0.16338322805625739104\dots$, $w_{(2,1)}(q_0) = 0.66067377366117294704\dots$ ($\sum_\lambda w_\lambda = 0.98744022977368772912\dots$). On $X_{pn} = \sigma_0 - h_0 / 2$, the Wedderburn extremal sum vanishes identically (`0.0`), whereas the Markov extremal contribution is $y_{(3)}(q_0)(q_0 - h_0/2) = 0.50815788774864559388\dots > 0$.

### 2.3 `qou-dsmi`: Charged-Lepton `lk` Grading, `K5`/`K7` $T(2, 6)$ Mass & Coupling Ledger

| Candidate Word | Length | Closure Components | Writhe $w$ | $2\,\mathrm{lk}$ ($\mathrm{lk} = g$) | Self-Writhe $s$ | $\mathrm{tr}\,\rho_{(2,1)}(w)\big|_{q_0}$ | Ring Mass $m_{q_0}(w)$ | Gauge Tuple $(6 Q_\gamma, 6 g_L^Z, 6 g_R^Z, g_W)\big|_{s_W^2 = 3/8}$ |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | --- |
| `electron` ($\sigma_0\sigma_1\sigma_0$) | `3` | `2` | `3` | `2` (`g = 1`) | `+1` | `0` | `3.00513830639827906989` | `(-6, -3/4, +9/4, 1)` |
| `muon` ($\sigma_0^4\sigma_1^{-1}$) | `5` | `2` | `3` | `4` (`g = 2`) | `-1` | `-0.66412918225861751856` | `2.29104532127517075178` | `(-6, -3/4, +9/4, 1)` |
| `tau_K5` ($\sigma_0^6\sigma_1^{-1}$) | `7` | `2` | `5` | `6` (`g = 3`) | `-1` | `-0.93002710244325127904` | `1.78035329723727167567` | `(-6, -3/4, +9/4, 1)` |
| `tau_K7` ($\sigma_0^5\sigma_1\sigma_0$) | `7` | `2` | `7` | `6` (`g = 3`) | `+1` | `-0.42725783060631219849` | `1.78035329723727167567` | `(-6, -3/4, +9/4, 1)` |
| `legacy_C0` ($\sigma_0^2\sigma_1^{-1}\sigma_0\sigma_1^{-1}$) | `5` | `2` | `1` | `0` (`lk = 0 ≠ 3`) | `+1` | `+0.23687135165230532007` | `4.08909807383838509974` | Excluded by `G1` (`lk = 0 ≠ 3`) |

---

## 3. Literature Checked

1. **Wilson, K. G. (1974).** *Confinement of quarks*, Phys. Rev. D **10** (1974) 2445–2459 — lattice plaquette gauge action, character-orthogonality internal-link integration tiling minimal surfaces, and the area-law criterion $-\ln\langle W(C)\rangle \propto \mathrm{Area}(C)$ for linear string tension.
2. **Creutz, M. (1980).** *Monte Carlo study of quantized $\mathrm{SU}(2)$ gauge theory*, Phys. Rev. D **21** (1980) 2308–2315 — the $2 \times 2$ Creutz ratio $\chi(R_t, R_x) = -\ln\bigl[\frac{W(R_t+1, R_x+1) W(R_t, R_x)}{W(R_t+1, R_x) W(R_t, R_x+1)}\bigr]$ isolating the pure area-law plaquette tension from perimeter self-energy and corner divergences.
3. **Jones, V. F. R. (1987).** *Hecke algebra representations of braid groups and link polynomials*, Annals of Mathematics **126** (1987) 335–388 — Ocneanu–Markov trace weights on $H_n(q)$, Wenzl two-row specialisation annihilating $(1,1,1)$ on $H_3(q)$, and Markov stabilisation invariance on $T(2, 2g)$ closures.
4. **Morton, H. R. (1986)**, *Seifert circles and knot polynomials*, Math. Proc. Camb. Phil. Soc. **99** (1986) 107–109; **Franks, J. & Williams, R. F. (1987)**, *Braids and the Jones polynomial*, Trans. Amer. Math. Soc. **303** (1987) 97–108 — the Morton–Franks–Williams braid-index / writhe inequality bounding `w = 2 lk + s` on 3-strand closures of $T(2, 2g)$.

---

## 4. Framed Owner Decision (Bean Disposition Across `qou-1jqd`, `qou-gpb5`, and `qou-dsmi`)

**Decision:** Choose whether to land these four net-new Wave-7 Stage-`T2` Lean, 85-dps witness, and audit files as scoping reductions while keeping `qou-1jqd` (physical $\mathrm{GeV}^2$ string-tension scale and `confinement-curvature-rank.md` prose decision), `qou-gpb5` (multi-level nuclear binding closure beyond the $+0.144\%$ single-core Borromean Markov shift and functional mismatch), and `qou-dsmi` (conjectural $\tau = T(2, 6)$ identification and neutrino flavour pairing) **open**, or to close `qou-gpb5` as an honest negative on the raw three-level product as written in `prf:confined-knot-binding`.

### Option 1 (Recommended — Judgement): Merge the 4 net-new Wave-7 files and keep `qou-1jqd`, `qou-gpb5`, and `qou-dsmi` open with narrowed scopes
- **What it means:** Lands the Stage-`T2` discrete plaquette area-law & Creutz-ratio formalisation (`qou-1jqd`), the Borromean quark-level Markov ratio $1 - (q - q^{-1})^4 [3]_q / [2]_q^2$ & Markov-vs-Wedderburn dichotomy (`qou-gpb5`), and the `lk = 3` `K5`/`K7` $T(2, 6)$ equivalence & gauge-blindness proofs (`qou-dsmi`), while keeping all three beans open for their remaining physics/prose decisions (`PhysicalStringTensionScalePremise` + `confinement-curvature-rank.md` wording for `qou-1jqd`; $3A$-strand colour-reconnection + $\mathrm{SU}(4)$ spin-isospin coupling for `qou-gpb5`; neutrino flavour pairing for `qou-dsmi`).
- **What it costs:** Zero edits to existing chapters, `confinement-curvature-rank.md`, `ACCURACY.md`, or existing Lean files (`0` lines touched outside these 4 net-new files).
- **What it risks:** None; preserves `NO FITTING, EXCEPT CAL-1/2/3`, respects the explicit note in `qou-1jqd` not to edit `confinement-curvature-rank.md` without an owner prose ruling, and avoids prematurely closing active research threads.
- **What it commits to:** Keeps `PhysicalStringTensionScalePremise` and `TauWordK5VsK7SelectionPremise` uninstantiated (`selected = "none"`).

### Option 2: Close `qou-gpb5` on merge as an honest negative on the factorised three-level trace product while keeping `qou-1jqd` and `qou-dsmi` open
- **What it means:** Records that `borromean_quark_markov_ratio_exact` ($R_{\mathrm{quark}}^{\mathrm{Bor}}(q_0) = 0.998562\dots$, a $+0.144\%$ per-core shift) plus `wedderburn_vs_markov_pn_dichotomy` and the $A \ge 3$ quotient-word ordering ambiguity in `jet-filtered-knot-factor.md` complete the measurement `qou-gpb5` asked for (showing the factorised three-level ratio as written cannot close ${}^4\mathrm{He}$'s $-69.3\%$ nucleon-only shortfall), and closes `qou-gpb5` while routing $3A$-strand hidden-colour binding to its dedicated nuclear bean.
- **What it costs:** One bean status update on `cat/cat-harness/beans` (~2 minutes; zero paper or `ACCURACY.md` edits).
- **What it risks:** Could orphan the remaining note at the bottom of `qou-gpb5` (`2026-11-23` W4 note on coupling $S_{\mathrm{col}}^{[A,A,A]}$ to the $\mathrm{SU}(4)$ Wigner supermultiplet sector) unless tracked under a separate nuclear bean.
- **What it commits to:** Marks the factorised three-level character-ratio route in `prf:confined-knot-binding` formally retired as a standalone nuclear binding mechanism.

- **Default (no action beyond merging or holding this Draft PR):** All existing paper chapters (including `confinement-curvature-rank.md`, `confined-knot-binding.md`, and `tau-lepton.md`) and `ACCURACY.md` remain untouched; holding in draft leaves `main` unchanged.
- **Blast radius:** Zero consumers in `ACCURACY.md`, `accuracy-dashboard.md`, or chapter `.md` prose blocks read these 4 net-new files until explicitly imported into `QOU.lean` or `UPSTREAM_SPECS`.
- **Recommendation (Judgement):** **Option 1** — merge the 4 net-new Wave-7 files and keep `qou-1jqd`, `qou-gpb5`, and `qou-dsmi` open with their narrowed algebraic scopes until each remaining premise/prose decision is explicitly ruled.
