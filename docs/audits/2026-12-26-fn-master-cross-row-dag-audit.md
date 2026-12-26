# Master `F`-Table & `N`-Table Cross-Row Dependency DAG & Irreducible-Root Readiness Audit (2026-12-26)

- **Lean 4 Certificate:** [`QOU.StandardModel.FNTableMasterCrossRowDependencyBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/FNTableMasterCrossRowDependencyBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`; pure Stage-`T2` constructive `[CommRing R]`, `15` public theorems, `0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Matrix`, `0 Classical`, `0 by_contra`, `0` unpinned `: Prop` fields, `0` global premise instances)
- **Certified Dual-Engine Witness:** [`computations/standard_model/fn_master_cross_row_dag_probe.py`](../../computations/standard_model/fn_master_cross_row_dag_probe.py) → [`computations/standard_model/fn-master-cross-row-dag.witness.json`](../../computations/standard_model/fn-master-cross-row-dag.witness.json) (`120`-dps FLINT `arb` + `115`-dps `mpmath` + exact SymPy, `85`-dps output, `fitted_parameters = 0`, `selected = "none"`, `0` measurement-based assertions)
- **Guardrail Invariant:** `fake_retirements = 0`. Neither `intro-named-choices.md` nor `scripts/named-choices-baseline.json` was edited; all owner retirement/narrowing actions below are explicitly queued for owner-card adjudication.

---

## 1. Executive Summary: Reduced Independent-Root Count & Post-Wave-2 Accounting

Following the PR `#19344` fit-audit reopenings (`N20, N43, N44, N63, N66, N69`), **Wave 1 consolidations merged on `main`** (`#19649`: `N20`; `#19658`: `N63+N66`, `F18`, `F20`, `F27`), and **Wave 2 PRs opened on `litlfred/qou`** (`#19662`: `F3+F9+F10`; `#19663`: `N43+N44+N47`; `#19664`: `F2+F6`; `#19667`: `F7+N70`; `#19668`: `N12+N18+N32`), all **91 assigned F & N labels** partition cleanly (machine-checked in `fn_table_post_wave2_dag_exact_accounting`):

| Register | Total Assigned | Retired on `main` | Owner Merge/Retire Ready | Narrowed to 1 Bit / Falsifier / Dictionary | Conditionally Collapsible Reopened | Complete Structural Readings | Irreducible Independent Roots / Dynamical / External | Conventions & Cited |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| **`N`-Table** (`N1..N70`, `8` unused) | **62** | **42** | *(see `N44`)* | **3** (`N5, N12, N32`) | **4** (`N43, N44, N63, N69`) | — | **9** (`N18, N20, N26, N28, N34, N47, N64, N66, N70`) | **4** (`N37, N45; N13, N36`) |
| **`F`-Table** (`F1..F30`, `1` unused) | **29** | **17** *(incl. hardened `F18, F20`)* | **3** (`F1, F2, F3`) | **2** (`F9, F10`) | — | **2** (`F15, F16`) | **5** (`F4, F6, F7` dynamical/UV + `F26, F27` external) | — |
| **Combined** | **91** | **59** | **3** *(+ `N44`)* | **5** | **4** | **2** | **14** (`9` N-roots + `3` F-UV/dyn + `2` F-ext) | **4** |

### Key Structural Verdict — Exact Independent-Root Count
- **Irreducible independent `N`-table axiomatic roots: `9`** = the `6` original top-level roots (`N18, N26, N28, N34, N47, N70`) **plus `3` rows proved constructively independent** by Wave-1 countermodels (`N20` in `#19649`, `N64` continuum EFT scale, and `N66` boundary-hopping + 4D Wilson coupling in `#19658`).
- **Irreducible external `F`-table boundary inputs: `2`** (`F26` gravitational scale $G_N$; `F27` contingent cosmic-clock epoch $(T_{\mathrm{CMB},0}, H_0)$ cleanly separated from epoch-free $R_{\mu/\alpha}^{\mathrm{QOU}} \in (3.0726, 3.0728)$ in `#19658`).
- **Combined foundational independent input floor:** **`11`** (`9` irreducible N-roots + `2` irreducible external F-boundaries), plus `3` open deep-dynamical UV atoms (`F4, F6, F7`), `2` complete operator-dictionary Readings (`F15, F16`), `5` finite-bit/dictionary rows (`N32, N5, N12, F9, F10`), `3` owner-merge-ready F-rows (`F1, F2, F3`), and `4` conditionally collapsible reopened N-rows (`N44, N63, N69, N43`).

---

## 2. The Three Cross-Row Algebraic Hubs (`QOU.StandardModel.FNTableMasterCrossRowDependencyBridge`)

| Hub | Connected Rows | Generating Polynomial / Cleared Invariants | Lean Theorem(s) |
|---|---|---|---|
| **Hub 1 — Thermal-Step `q²` / Bulk-Gap `\|Q\|` / Bring–Verma** | `N64, N18, N20, N32, N43, N44, N63, N66, N70, F7, F14, F27` | $h^2 = \|Q\|(\|Q\|+4)$; $q^2 S_{\mathrm{cell}} = \|Q\| = 4q^2 D_{\mathrm{Th}}\hbar_q$; $z_2 = s^4\tau(e)$; $C_K = 2s^4\rho D_{\mathrm{Th}}$; $D_n - D_{n+1} = \|Q\|(q+1)q^n$ ($D_{15}>0>D_{16}$); $D_{-1} = q^{-2}$; $\overline{D}_{2m+1} = 1 + h K_m$; $(q^2-1)K_m = h q^{-2m}$; $E_\alpha R_{\mu/\alpha} = -E_p$ | `hub1_bulk_gap_thermal_step_and_bring_verma_unification`, `hub1_ordered_strict_hierarchy_and_n63_f27_scaling` |
| **Hub 2 — Yukawa–Lepton–CKM–PMNS–Seesaw** | `N5, N26, N32, N70, F2, F3, F5, F6, F9, F10, F11, F15, F16` | $[2]_q Y_{2k} = [3]_q C_{\mathrm{FG}}(k)W_{\mathrm{FG}}(k)$; $g\bar g = c_{10} = (3+h^2)^2$; $g^2-\bar g^2 = [3]_q^2 W_{\mathrm{FG}}(8) = [2]_q[3]_q Y_8$; $[3]_q-[2]_q = 1+\|Q\|(\|Q\|+3)$; $2s_+-1 = -(2s_--1)$; $16h^2 = 16(t_F-4)$; $115u_1 - 333u_2 + 218u_3 = -571 L_{\mathrm{UV}}$ | `hub2_yukawa_lepton_ckm_pmns_seesaw_unification`, `hub2_ordered_generation_and_bar_hierarchy` |
| **Hub 3 — Electroweak–Custodial–Colour–Nuclear** | `N12, N34, N43, N44, N47, F1, F4, F5, F8, F18, F20` | $t_F = 1+[3]_q = 4+h^2$; $72\lambda_{\mathrm{Pl}} = (t_F-1)^2$; $36(m_H^2-m_Z^2) = v^2([3]_q^2 - 9(g^2+g'^2)) > 0$; $3Y_W+2Y_V=0$; $\dim\Lambda(\mathbf 5)=32$; $P(N_H)-P(1)\ge 12$; $3C_2(m,n)=(m-n)^2+3(mn+m+n)$; $2\mu_S = Q_{\mathrm{orb}}$; $W_{\mathrm{SO}}+2M^* = 2M_N+U_{\mathrm{cent}}$; $729n_{\mathrm{FCC}}^2\bar\lambda_\pi^6 = 128$; $8(k_F r_0)^3 = 9\pi$ | `hub3_electroweak_custodial_colour_nuclear_unification`, `hub3_ordered_higgs_margin_and_f18_budget_jump` |

---

## 3. Owner-Card Readiness Ranking — All `16` Active `N`-Table Rows

| Rank | Row | Hub(s) | Readiness Tier | Wave-1 / Wave-2 Evidence | Exact Remaining Open Atom (Honest Core) | Recommended Owner-Card Action |
|---:|---|---|---|---|---|---|
| **1** | **`N44`** | Hub 1, 3 | **Tier A / C (Top Reopened Candidate)** | `#19663` (`N43N44N47AetherRingAndSpinOrbitUnificationBridge`) | Monomiality discharged constructively (`laurent_unit_forced_monomial`); `ℤ/3` excludes arbitrary `q^{1/3}` terms; `N44AetherUnitCollapsePremise` uniquely forces $w_T = w_O = s^{-1}$ without sixth-root premise. Only bond membership in `ℤ[s, s⁻¹]` (or $k=2$ degeneracy) remains. | **Ready for Owner Re-Retirement Review** (merge into `N18 + N34`) |
| **2** | **`N32`** | Hub 1, 2 | **Tier B (1 Binary Bit)** | `#19668` + `N18N32VermaShiftUniquenessAndConvergenceLock` | Single chiral root bit $q > 1$ vs $q^{-1} < 1$ (provably hidden from all bar-even $\mathbb Z[\delta]$ invariants; $q_0^6 \approx 1.870 > 1 > q_0^{-6}$). | **Decide CPT Axiom Policy** (promoting CPT mass equality retires `N32` + `F1`'s bit immediately) |
| **3** | **`N63`** | Hub 1 | **Tier C (Conditionally Collapsible)** | `#19658` (`N63N66NonCircularDerivation`) | Pole-free `ℤ[q, q⁻¹]` Laurent regularity & single-scale homogeneity proved; narrowed to `N63SingleScaleCollapsePremise` (excluding two-scale $(q-1)^{-2}$ poles & non-canonical kinetic scaling). | **Keep Narrowed / Conditional** on `N63SingleScaleInfraredTruncationPremise` |
| **4** | **`N69`** | Hub 3 | **Tier C (Conditionally Collapsible)** | `N44AndN69AlgebraicClosures` | Reduced to `N23` centre conditional expectation $E_Z$ uniqueness on $H_3(q)$ + Markov tower descent. | **Keep Narrowed / Conditional** on Markov conditional-expectation tower lift |
| **5** | **`N5`** | Hub 2 | **Tier B (Dictionary + Phase)** | `N5N26KoideEquipartitionAndMassDirectionBridge` | Identity permutation forced; $g\in\{1,2,3\}$; neutrino helicity = 1 sign bit; residual = particle dictionary & $SO(2)$-blind Koide phase $\theta_K = 0.222222\;\mathrm{rad}$. | **Keep Active Dependent** (`N1, N26`) |
| **6** | **`N12`** | Hub 3 | **Tier B (Carrier Dictionary)** | `#19668` + `N12P2TorusLinkUniquenessAndN5N26Lock` | Global $p \ge 2$ forces $(2,4,6,8)$; `F4` forces $m_Z^2 < m_H^2$; residual = carrier dictionary $\{W,Z,H\}$ & conditional `F4` quartic. | **Keep Active Dependent** (`N34`, cond. 3b) |
| **7** | **`N43`** | Hub 1, 3 | **Tier C (Continuum Bridge)** | `#19663` + `N43RmfKenyonReebSpinOrbitBridge` | Exact cleared `C_1/C_2 ↔ C_K` bridges, $W_{\mathrm{SO}}+2M^* = 2M_N+U_{\mathrm{cent}}$, closed-form $M^*/M_N = 0.5419 < 3/5$, and universal $D$-independent no-go for all soft scalar laws ($M^*/M_N \ge 3/5$); honestly retains continuum $\omega$-vector / simplicial-to-Nilsson lift. | **Keep Narrowed / Conditional** on continuum $\omega$-vector / Nilsson lift |
| **8** | **`N20`** | Hub 1 | **Tier E (Irreducible Root #7)** | `#19649` (`N20NonCircularLevelAlgebraBridge`) | Constructive 3-clause independence proved: bosonic Verma Fock space is positive/convergent on $[0,1]$ ($\ge \hbar_q > 0$), Gentile $r=2$ & rank-2 `N36` are globally total on $[0,\infty)$. | **Promote to Irreducible Active Root** (vindicates PR `#19344`) |
| **9** | **`N66`** | Hub 1 | **Tier E (Irreducible Root #8)** | `#19658` (`N63N66NonCircularDerivation`) | Non-boundary data decomposes into `N32+N18+N64`, but 4 constructive obstructions prove boundary-hopping + 4D Wilson coupling ($0 < \hbar_q < 4r$) cannot derive from `N32+N18+N64+N34`. | **Promote to Irreducible Active Root** (vindicates PR `#19344`) |
| **10** | **`N64`** | Hub 1, 2 | **Tier E (Irreducible Root #9)** | `N64A4StarIsotropyAndN34BringBridge` | Rescaled non-Reeb dispersion $\alpha\|Q\|$ ($\alpha>1$) separates from $\|Q\|$; continuum EFT lattice-spacing $a > 0$ identification. | **Keep Irreducible Continuum Root** |
| **11** | **`N47`** | Hub 3 | **Tier E (Irreducible Root #6)** | `#19663` + `N47FccTwoPionAndTouchingBagDerivation` | Unified $K_4$/touching-bag/$D_3$ FCC/$k_F$/$r_0$ polynomial locks; mean ($3a$) vs mode ($2a$) and single-Yukawa ($1+3-9=-5<0$) obstructions keep exact rational $d/\bar\lambda_\pi = 3/2$ a root. | **Keep Irreducible Nuclear-Scale Root** |
| **12** | **`N70`** | Hub 1, 2 | **Tier E (Irreducible Root #5)** | `#19667` + `N70BringTowerCeilingAndMajoranaParityBridge` | Schur scalar lock + $D_{15}>0>D_{16}$ ceiling proved; rigid residue $1$ vs $F_n > 1$ keeps Bring-residue identification a root. | **Keep Irreducible Bring-Residue Root** |
| **13** | **`N18`** | Hub 1 | **Tier E (Irreducible Root #4)** | `#19668` + `N18N32VermaShiftUniquenessAndConvergenceLock` | Shift exponent $s=2$ and slope $a=1$ uniquely locked; quadratic & saturating non-extensive countermodels keep slot-level extensivity a root. | **Keep Irreducible Readout Root** |
| **14** | **`N28`** | Hub 1 | **Tier E (Irreducible Root #3)** | `N28PalatiniPpnAndCentralSolderingBridge` | $O(h^2)$ HS-vs-BM curvature separation keeps 4D Palatini coframe soldering a root. | **Keep Irreducible Gravity Root** |
| **15** | **`N26`** | Hub 2, 3 | **Tier E (Irreducible Root #2)** | `N26BorromeanMilnorTrialityBridge` | Split-unlink gap $h^2 > 0$ & non-minimal $2+2k$ countermodels keep one-strand-per-constituent + electron non-pure exception a root. | **Keep Irreducible Constituent Root** |
| **16** | **`N34`** | Hub 3 | **Tier E (Irreducible Root #1)** | `N34Rank4LatticeUniquenessAndF8CartanBridge` | Symmetric $q=1$/Klein $\mathrm{PSL}(2,7)$ & octonion Yang–Baxter defect keep colour two-strand chirality the deepest axiomatic Reading. | **Keep Irreducible Colour-Chirality Root** |

---

## 4. Owner-Card Readiness Ranking — All `14` Tracked `F`-Table Rows

| Rank | Row | Hub(s) | Readiness Tier | Wave-1 / Wave-2 Evidence | Exact Remaining Open Atom | Recommended Owner-Card Action |
|---:|---|---|---|---|---|---|
| **1** | **`F18`** | Hub 3 | **Retired & Hardened (`main`)** | `#19658` (`F18NonCircularFlatEftSelectionBridge`) | Non-circular $\Lambda(W \oplus V)$ unique `(0,1)/(3,1)` Higgs doublet slot + $d\le 4$ scalar budget jump $+12$ + `N32` curved-$q(x)$ odd-gradient killing. | **Keep Retired (flat $d\le 4$)** |
| **2** | **`F20`** | Hub 3 | **Retired & Hardened (`main`)** | `#19658` (`F20BorromeanNucleonMomentsAndNeutronLifetimeBridge`) | Zero-fit Borromean moments, 64D $SU(6)$ sum rules, $O(1/M_n)$ CVC vanishing + universal recoil + $\tau_n$ closure. | **Keep Retired** |
| **3** | **`F2`** | Hub 2 | **Tier A (Owner Merge-Ready)** | `#19664` + `F2F6BringCeilingAndDoubletSeesaw` | Unique $k_R = 14, k_{4C} = 7$ survivor under `N70` ceiling + 2L running; single Sweedler-index identification (`F1F2F3MergeReadyCollapsePremise`). | **Merge into `N70`** |
| **4** | **`F3`** | Hub 2 | **Tier A (Owner Merge-Ready)** | `#19662` + `F3F6NeutrinoMassScaleTriadBridge` | $4 = [2]_1^2$, $[2]_q^2 r_{\mathrm{inv}} = 16(t_F - 4) = 16 h^2$ locked to `F5`/`N64`. | **Merge into `N18 + N34 + F5`** |
| **5** | **`F1`** | Hub 3 | **Tier A (Owner Merge-Ready)** | `F1F5RibbonElectroweakUnificationBridge` | Single positive chiral framing bit $n = +1$ locked to `N32`'s $q > 1$. | **Merge single bit into `N32 + F5`** |
| **6** | **`F9`** | Hub 2 | **Tier B (1-Bit Falsifier)** | `#19662` (`F3+F9+F10`) | 0 continuous params; 1 binary CKM dressing bit `(0,0,1,0)` vs `(1,1,1,0)` (Belle II / LHCb Upgrade II). | **Freeze as Pre-Registered Falsifier** |
| **7** | **`F10`** | Hub 2 | **Tier B (1-Bit Falsifier)** | `#19662` (`F3+F9+F10`) | 0 continuous params; 1 $\theta_{23}$ octant bit $s_+ + s_- = 1$ (DUNE / Hyper-K). | **Freeze as Pre-Registered Falsifier** |
| **8** | **`F15`** | Hub 2 | **Tier D (Complete Reading)** | `F15F16QuarkYukawaHierarchyAndH5PartitionBridge` | Algebraically complete on $H_3(q)/H_5(q)$, locked to `F11`/`N5`; operator-dictionary Reading only. | **Keep Complete Structural Reading** |
| **9** | **`F16`** | Hub 2 | **Tier D (Complete Reading)** | `F15F16QuarkYukawaHierarchyAndH5PartitionBridge` | Algebraically complete Jucys–Murphy $J_k - 1$ locked to `N64`; operator-dictionary Reading only. | **Keep Complete Structural Reading** |
| **10** | **`F6`** | Hub 2 | **Tier E (Dynamical/UV Atom)** | `#19664` (`F2+F6`) | Infinite-lattice `(1,1,1,0)` doublet uniqueness proved; UV intersection $\alpha_U^{-1}$ & $d=5$ mediator $c_5$ remain dynamical. | **Keep Open (Narrowed UV Dynamics)** |
| **11** | **`F7`** | Hub 1 | **Tier E (Dynamical/UV Atom)** | `#19667` (`F7+N70`) | All-rung `N70` lock $D_{-1} = q^{-2}$ & $64\pi^2 = (4\pi)^2 g_{\mathrm{Bring}}$; analytic 2-loop derivation of $1/(64\pi^2)$ on $\Sigma_4$ remains open. | **Keep Open (Narrowed 2-Loop Bring)** |
| **12** | **`F4`** | Hub 3 | **Tier E (Dynamical/UV Atom)** | `F4F1HiggsQuarticEffectiveActionBridge` | $72\lambda_{\mathrm{Pl}} = [3]_q^2 = (t_F-1)^2$ forces $m_H^2 > m_Z^2$; microscopic origin beyond spectral-action Yukawa traces remains open. | **Keep Open (Narrowed Tree Quartic)** |
| **13** | **`F26`** | Hub 1 | **Tier F (External Boundary)** | `F26N28PalatiniFeffermanHierarchyBridge` | Dimensionless rescaling invariance proved (`irreducible_external_boundaries_f26_f27_separation`); $G_N$ scale requires quantum gravity. | **Keep Irreducible External Scale ($G_N$)** |
| **14** | **`F27`** | Hub 1 | **Tier F (External Boundary)** | `#19658` (`F27EpochFreeInvariantsAndCoupledDriftBridge`) | Epoch-free invariants & $R_{\mu/\alpha}^{\mathrm{QOU}} \in (3.0726, 3.0728)$ cleanly separated; $(T_{\mathrm{CMB},0}, H_0)$ is our contingent cosmic clock. | **Keep Irreducible Cosmic-Clock Boundary** |
