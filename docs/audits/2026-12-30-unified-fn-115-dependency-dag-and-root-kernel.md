# Audit: Unified `114`-Defined-Node (`115` `F`-Slot + `N`-Node) Cross-Table `(F1–F49 ∪ N1–N74)` Dependency DAG & Irreducible Root-Kernel Theorem

- **Date:** 2026-12-30
- **Lean Bridge (`v4.35.0`, Stage-`T2`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/UnifiedFNTable115NodeDependencyDAGAndRootKernelBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Certified Probe:** `computations/standard_model/unified_fn_115_dependency_dag_and_root_kernel_probe.py`
- **Certified Witness:** `computations/standard_model/unified-fn-115-dependency-dag-and-root-kernel.witness.json`
- **Sources of Truth Audited (Read-Only, Unmodified):**
  - `folio/meqou-foundations/introduction/intro-named-choices.md` (`46` `F`-rows + `66` `N`-rows)
  - `folio/meqou-standard-model/sm-forces-and-charges/sm-beyond-table.md` (`2` Volume II BSM rows: `F6`, `F19`)
- **Policy Invariants:** `selected = "none"`, `fitted_parameters = "0"`, `fake_retirements = "0"`, `quadrature_calls = "0"`, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha`.

---

## Executive Summary

Extending PR `#22064`'s `66`-node `N`-table DAG to the **entire QOU foundation graph `(F1–F49 ∪ N1–N74)`**, we machine-verify in pure Stage-`T2` Lean `v4.35.0` that there is **zero cross-table circularity** anywhere between the `F`-table and the `N`-table, collapse all `114` defined nodes constructively to a **`24`-node four-stratum minimal root kernel**, rank every root and bottleneck hub by exact downstream unlock impact, and raise direct Lean coverage to **`114/114` (`100.00%`: `48/48` `F` + `66/66` `N`)**:

1. **Exact Slot & Node Accounting (`fake_retirements = 0`):**
   - **Total ID slots (`F1–F49 ∪ N1–N74`):** `49 + 74 = 123` slots.
   - **Permanently unused ID slots (`9`):** `F17` (`1` unused `F`-slot) + `N55–N62` (`8` unused `N`-slots).
   - **Defined nodes:** **`114` defined nodes** (`48` defined `F`-rows = `46` in `intro-named-choices.md` + `F6, F19` in Volume II `sm-beyond-table.md`; plus `66` defined `N`-rows `N1–N54, N63–N74`). Explicitly tracking the single unassigned `F`-slot `F17` yields `49 F-slots + 66 defined N-nodes = 115`.
   - **Exact Ledger Partition (machine-checked in `fn_exact_category_counts`):**
     - **`N`-Table (`66`):** `12` active counted + `4` uncounted identifications + `3` uncounted conventions + `47` retired = `66`.
     - **`F`-Table (`48`):** `11` open SM sizes + `1` SM fit (`F2`) + `2` Vol II BSM (`F6, F19`) + `5` mass rule & calibration (`F31, F32, F33, F35, F45`) + `2` vertex readings (`F15, F16`) + `4` nuclei (`F20, F28, F37, F38`) + `7` external measured inputs (`F22–F27, F30`) + `8` imported continuum effective-theory formulas (`F29, F41–F44, F46–F47, F49`) + `8` retired (`F5, F11–F14, F18, F21, F34`) = `48`.
2. **Global Cross-Table Acyclicity Across All `167` Directed Edges (`0` Cycles, Max Rank `6`):**
   - Exact edge decomposition (machine-checked in `fn_exact_partition_and_edge_counts`):
     - **`88`** internal `N → N` edges (matching `#22064` bit-for-bit),
     - **`2`** cross-table `N → F` edges (`N12 → F39`, `N71 → F39`, verbatim from lines 5 & 92 of `intro-named-choices.md`),
     - **`39`** cross-table `F → N` edges,
     - **`38`** internal `F → F` edges,
     - **Total: `167` directed edges** (mean in-degree `167 / 114 = 1.4649`).
   - `fn_dag_strict_rank_descent` proves `∀ u v, v ∈ fnDeps u → fnRank v < fnRank u` across all `167` edges ⇒ **`fn_dag_acyclic`** (`∀ u, ¬ FNReachPlus u u`: `0` cycles!).
   - **Non-cyclic `N12 ↔ F4` separation:** `N12`'s torus-link carrier identification (`W, Z, H`) rests on `N34, N46, F39` and sits strictly upstream of `F4` (Plancherel quartic), `F18` (`N_H = 1`), and `N73` (Higgs mass sign); `N12`'s remark that the empirical $Z < H$ mass ordering uses `F4` is an a posteriori ordering check, not a circular premise of the carrier list.
3. **Constructive Universal Collapse to the `24`-Node Four-Stratum Minimal Root Kernel:**
   - `fn_dag_transitive_closure_to_root_kernel` proves every one of the `114` defined nodes reduces constructively to the exact **`24`-node zero-in-degree root kernel** (`24 / 114 = 4 / 19 = 21.05%` kernel compression), cleanly separated into four physical strata (`fn_root_kernel_four_stratum_partition`):
     - **Stratum I — Internal `N`-Table Roots (`10`):** `N1, N18, N21, N23, N29, N46, N48, N70, N72, N74` (`2` active counted `N18, N48`; `2` uncounted identifications `N72, N74`; `6` retired/derived/reading/gauge).
     - **Stratum II — Internal Algebraic / Combinatorial / Calibration `F`-Roots (`6`):** `F31` (proton relation `2, 12`), `F33` (hyperbolic volume $\mathrm{Vol}(4_1)$), `F36` (genus-4 $\alpha = q^{-1}/([9]_q [10]_q)$), `F38` (even nucleon bond split $\min(1, 3/d)$), `F39` (second doublet $V_R$ at same $q$), `F48` (4D Clifford walk sign positivity on $A_4^*$).
     - **Stratum III — Volume II BSM Extension Roots (`2`):** `F6` ($\mathrm{SU}(2)_R$ right-handed strand), `F19` (Pati–Salam $\mathrm{SU}(4)_C$ degree-4 strand).
     - **Stratum IV — Irreducible External Measured / Continuum Boundary Roots (`6`):** `F22` (2-loop EW $\Delta r/M_W$ & KNT19), `F23` (FLAG 2024 lattice QCD/PDFs), `F26` (CODATA 2022 $G_N, GM_\odot$ — 26-decade hierarchy barrier), `F27` (COBE/FIRAS $T_{\mathrm{CMB},0}$ & Planck 2018 cosmic clock $H_0$), `F29` (continuum effective-theory & macroscopic physics laws — splits into `7` downstream bridges `F41–F44, F46–F47, F49`), `F30` (PDG 2024 hadron masses & AME2020 nuclear $Q$-values).
4. **Full `114/114` (`100.00%`) Unified Direct Lean Coverage:**
   - Prior to this PR, `F`-table direct Lean coverage across `folio/quantum-observable-universe/lean/QOU/` was `43/48` (`89.58%`), missing `F28, F34, F38, F48, F49`. Theorems 8–10 provide direct Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` closures for all `5` remaining `F`-rows, bringing unified direct Lean coverage to **`48/48` `F` + `66/66` `N` = `114/114` (`100.00%`)**.

---

## Part 1: Topological Rank Stratification (`114` Defined Nodes, Max Rank `6`)

| Rank | Count | `F`-Nodes | `N`-Nodes |
|---:|---:|---|---|
| `0` (Root Kernel) | `24` | `F6`, `F19`, `F22`, `F23`, `F26`, `F27`, `F29`, `F30`, `F31`, `F33`, `F36`, `F38`, `F39`, `F48` | `N1`, **`N18`**, `N21`, `N23`, `N29`, `N46`, **`N48`**, `N70`, `N72`, `N74` |
| `1` | `21` | `F2`, `F5`, `F24`, `F34`, `F45`, `F47` | `N2`, `N3`, `N13`, `N14`, `N15`, `N16`, `N17`, `N19`, **`N20`**, `N24`, `N26`, **`N28`**, `N34`, **`N47`**, `N68` |
| `2` | `22` | `F7`, `F20`, `F37`, `F40` | **`N5`**, `N11`, `N12`, `N22`, `N25`, `N27`, `N30`, `N31`, `N33`, `N35`, `N36`, `N39`, `N40`, **`N44`**, `N49`, **`N64`**, **`N69`**, **`N71`** |
| `3` | `18` | `F8`, `F12`, `F15`, `F25`, `F28`, `F41`, `F46` | `N6`, `N7`, `N8`, `N9`, `N10`, `N37`, `N42`, **`N43`**, `N65`, `N67`, **`N73`** |
| `4` | `15` | `F11`, `F14`, `F16`, `F42`, `F43`, `F44`, `F49` | `N4`, `N32`, `N38`, `N41`, `N45`, `N50`, `N52`, `N63` |
| `5` | `9` | `F1`, `F9`, `F10`, `F13`, `F18`, `F32` | `N51`, `N53`, `N66` |
| `6` (Deepest Leaves) | `5` | `F3`, `F4`, `F21`, `F35` | `N54` |

---

## Part 2: Downstream Fan-Out Impact Ranking (Roots & Mid-Graph Hubs)

Machine-checked in Lean `fn_top_root_fanout_ranking` and cross-checked in Python:

| Priority | Root | Stratum / Status | Total Downstream | `N` Unlocked | `F` Unlocked | Active `N` + Non-Retired `F` |
|---:|---|---|---:|---:|---:|---:|
| 1 | `N46` | Internal `N` (retired/derived from `N0+W3`) | **`59`** | `36` | `23` | `6 + 19 = 25` |
| 2 | `N1` | Internal `N` (photon Reading) | **`49`** | `32` | `17` | `6 + 11 = 17` |
| 3 | **`N48`** | **Internal `N` (#1 active counted root)** | **`19`** | `8` | `11` | `2 + 10 = 12` |
| 4 | **`N18`** | **Internal `N` (#2 active counted root)** | **`18`** | `15` | `3` | `3 + 2 = 5` |
| 5 | **`F39`** | **Internal `F` (#1 open algebraic `F`-root!)** | **`14`** | `7` | `7` | `2 + 4 = 6` |
| 6 | **`F29`** | **External Boundary (#1 continuum root)** | **`7`** | `0` | `7` | `0 + 7 = 7` |
| 7 | `F31`, `F33`, `F6`, `N23`, `N70` | Calibration / BSM / Retired roots | `2` each | `0–1` | `1–2` | `1–2` |
| 8 | `F19`, `F22`, `F26`, `F30`, `N74` | BSM / External / Identification roots | `1` each | `0` | `1` | `0–1` |
| 9 | `F23`, `F27`, `F36`, `F38`, `F48`, `N21`, `N29`, `N72` | Isolated leaf-roots (`0` strict dependents) | `0` each | `0` | `0` | `0` |

**Strategic Takeaway:** Among still-open/active roots, retiring **`N48`** (`19` downstream), **`N18`** (`18` downstream), **`F39`** (`14` downstream — uniquely crossing from `F` back into `N12` and `N71`!), or **`F29`** (`7` downstream continuum bridges `F41–F44, F46–F47, F49`) produces the largest cascade across the entire `F ∪ N` ledger. Among mid-graph non-root bottlenecks, **`N26`** (`46` downstream), **`N34`** (`39`), **`N64`** (`21`), **`N47`** (`18`), and **`F20`** (`7` nuclear/continuum `F`-rows) dominate cross-table propagation.

---

## Part 3: Certified `128/120/85`-dps Dual-Engine Invariants

Evaluated at proton-pinned `q_0 = q_at(120)` with `python-flint` (`128`-dps `arb`) and `mpmath` (`with mp.workdps(120):`):
- **`14` dual-engine pairs checked:** `max_rel_diff = 7.621e-119`, `max_rel_arb_radius = 4.800e-128`, `0` quadrature calls, `0` raw JSON floats, `9/9` assertions PASS.
- `F39`/`F5`/`F4` custodial bidoublet trace: `t_F(q_0) = [2]_{q_0}^2 = 1 + [3]_{q_0} = 4.0437062085325...` (lock residual `< 10^{-115}`).
- `F36` genus-4 tree inverse coupling: `1 / α_tree(q_0) = q_0 [9]_{q_0} [10]_{q_0} = 136.82320885358...`.
- `N64`/`F14` bulk gap & gravity cell: `|Q|(q_0) = 0.010896866707122...`, `S_cell(q_0) = |Q|/q_0^2 = 0.0088444827736590...`.
- Root-kernel compression: `24 / 114 = 4 / 19 = 0.210526315789...`; external boundary share of kernel: `6 / 24 = 0.25`.

---

## Verification Gates
- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `EXIT 0` (`11` theorems + `1` zero-global-instance Tier-2 quarantine premise).
- **`lean-best-practices-lint --fail-on minor`:** `critical=0, major=0, minor=0`.
- **Forbidden tokens:** `0` hits across Lean & Audit Doc.
- **`nonexact-compute-audit`:** `{"python": {}, "lean": {}}`.
- **`ruff check`:** All checks passed.
- **`literature-first-check.py --base origin/main`:** `0` lacking.
- **Strict 2-step witness:** `commitSha == scriptCommitSha`, `allPassed = true`, `9/9`, `raw_floats = 0`.

---

## Literature

1. Kahn, A. B. (1962), *Topological sorting of large networks*, Commun. ACM **5**(11), 558–562.
2. Tarjan, R. (1972), *Depth-first search and linear graph algorithms*, SIAM J. Comput. **1**(2), 146–160.
3. Tarski, A. (1956), *Logic, Semantics, Metamathematics*, Oxford University Press.
4. Pati, J. C., & Salam, A. (1974), *Lepton number as the fourth "color"*, Phys. Rev. D **10**, 275–289.
5. Mohapatra, R. N., & Pati, J. C. (1975), *Left-right gauge symmetry and an "isoconjugate" model of CP violation*, Phys. Rev. D **11**, 566–571.
6. Chodos, A., Jaffe, R. L., Johnson, K., Thorn, C. B., & Weisskopf, V. F. (1974), *New extended model of hadrons*, Phys. Rev. D **9**, 3471–3495.
7. Thomas, A. W. (1984), *Chiral symmetry and the bag model: a new starting point for nuclear physics*, Adv. Nucl. Phys. **13**, 1–137.
8. Zemach, A. C. (1956), *Proton structure and the hyperfine shift in hydrogen*, Phys. Rev. **104**, 1771–1781; Antognini, A., et al. (CREMA, 2013), Science **339**, 417–420.
9. Mohr, P. J., et al. (CODATA 2022, 2025), *CODATA Recommended Values of the Fundamental Physical Constants: 2022*, Rev. Mod. Phys. **97**, 025002; Planck Collaboration (2020), A&A **641**, A6; Particle Data Group (2024), Phys. Rev. D **110**, 030001.
10. Awramik, M., Czakon, M., Freitas, A., & Weiglein, G. (2004), Phys. Rev. D **69**, 053006; Seng, C.-Y., et al. (2018), Phys. Rev. Lett. **121**, 241804; Futer, D., Kalfagianni, E., & Purcell, J. (2010), *Guts of Surfaces and the Colored Jones Polynomial*, Springer LNM 2069.
