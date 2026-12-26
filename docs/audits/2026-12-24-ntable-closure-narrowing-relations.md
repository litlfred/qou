# N-Table & F-Table Systematic Closure, Narrowing & Cross-Row Relation Audit (2026-12-24)

**Scope:** Complete audit of all **16 active counted N-rows** (`N26, N5, N34, N12, N32, N18, N20, N70, N28, N47, N63, N69, N43, N44, N64, N66`, plus uncounted conventions `N37, N45` and the **8 top-level roots** `{N26, N34, N28, N47, N18, N20, N43, N70}`) and all **F-rows (`F1`–`F21`)** in [`intro-named-choices.md`](../../folio/quantum-observable-universe/introduction/intro-named-choices.md) against Waves 1–14 (`#18898`–`#18913`) and incoming swarm work (Worker 10 `N43` RMF, Worker 2 Wave 15 CKM `F9`, Worker 5 `#15736` `F1`/`F4`, Worker 8 `F20`).

**Companion Pure Stage-T2 Lean 4 Module (`[CommRing R]` / `[IsStrictOrderedRing R]`, `0` sorry, `0` custom axioms, `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `Classical`):**
- [`folio/quantum-observable-universe/lean/QOU/StandardModel/NTableCrossRowEquivalences.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NTableCrossRowEquivalences.lean)

**Honest Count Discipline:** Per owner ruling (2026-12-11 anti-relabel rule & `scripts/named-choices-ratchet.py`), this PR **does not** modify `scripts/named-choices-baseline.json` or retire any counted row without an explicit owner card tap (`16 counted, 18 active IDs` unchanged). Instead, it (1) proves exact Stage-T2 cross-row algebraic equivalences in Lean, (2) applies conservative narrowings and cross-row links in `intro-named-choices.md`, and (3) surfaces concrete **Category A (Can Close / Retire)** candidates for owner decision cards.

---

## 1. Executive Classification Summary

### Category A — Can Close / Retire (Owner Card Candidates; Zero Ansatz-Laundering)

| Row | Proposed Action | Proved Algebraic Basis | Why an Owner Card Is Required |
| :--- | :--- | :--- | :--- |
| **`N66` → Merge into `N32` + `N18` + `N64`** | **Merge / Conditional Retire** (`16 → 15`) | `NTableCrossRowEquivalences.n66_n32_root_flip_and_factor`, `n66_n64_dispersion_bulk_gap_lock`, `n66_n18_domain_wall_eq_slot_levels`, `n66_zero_mode_shifted_eq_n18_slot` + `ReebDomainWallGinspargWilsonChiralN66N32` (`overlap_ginsparg_wilson_noncommutative`): the chirality sign IS `N32` (`S(q⁻¹, z) = -S(q, z⁻¹)`), the bulk gap IS `N64` (`S(q,z)S(q,z⁻¹) = |Q|(|Q|+4) - (z - z⁻¹)²`), and the domain-wall zero-mode profile `q⁻¹ φ_m / φ_0 = q^{-(2m+1)} = K_m` IS the `N18` mass-tower slot level. Only the geometric reading "Reeb modular coordinate carries a half-chain boundary" remains — the same Reeb-direction clause already sitting inside `N64` (and `N18`). | Requires owner ruling confirming the Reeb half-chain boundary merges into `N64` + `N18` (`named-choices-baseline.json` `18 → 17`). |
| **`F14` → Relate / Merge into `N64` (via Thermal Step `q²`)** | **Merge into `N64` (F-table)** | `NTableCrossRowEquivalences.f14_n64_n43_n44_single_thermal_step`: `q² S_cell = |Q|`, `q³ S_cell = (q - 1)²`, `S_cell = q⁻¹ ħ_q² = n43Raw · ħ_q`. Thus `F14`'s gravity cell value `S_cell = |Q|/q²` is **exactly one thermal step `σ_q = φ_{q⁻²}` below `N64`'s bulk gap `|Q|`**, NOT an independent rational datum. What remains open is only identifying the gravity-cell Reeb weight as `−1` (same thermal-step bit as `N43(b)` and `N44`). | F-table row (does not change N-count); owner card decides whether to mark `F14` narrowed-to-Reeb-weight or merged into `N64`. |
| **`F8` → Collapse into `N34` (`Λ⁵(V ⊕ W*) ≅ 1`)** | **Merge into `N34` (F-table)** | `JointVolumeCartanF8Bridge.joint_volume_f8_branch2_unification` (`#18901`) + `NTableCrossRowEquivalences.n34_f8_n12_f4_f11_unified_lock`: from `N34`'s single joint 5D volume form `Λ⁵(V ⊕ W*) ≅ 1`, `tr_5(Q²) = 4/3` forces `a_5 = 2 sin²θ_W = 3/4` identically, and for `q > 1`, `a = 3/4 ↔ s = +1 ↔ λ_{+-} = λ_{-+} = -1 ↔` Split-Levi Branch-2 `θ_L⁵ = q⁶`. Only the trace-domain reading (`5 = V ⊕ W*`) and relative weak–colour chirality bit `s = +1` remain, both already stated inside `N34`. | F-table row; owner card decides whether to retire `F8` into `N34` (keeping `N34` as the single counted Reading). |
| **`N44` (Aether-Ring Clause)** | **Candidate Narrow-to-Close if Aether-Ring Closure Is Adopted** | `T2ThermalStepRegister.n44_aether_split_forced` (`z₂ = q² τ(e)` + unique `s⁻¹` split in `ℤ[s, s⁻¹]`) + `HigherCellStateKeyedProjectors` (`#18898`/`#18906`: 2,548-nuclide zero-fit binding `1.483%` median, `0.0127%` rest-mass median, exact `H_2`/`TL_3`/`TL_4`/`TL_6` minimal singlet collapse and exact mirror symmetry `np ↦ k - np`) + `ClosedLayer.edge_sum_eq_layerEdgeEnergy` (all `n ≥ 1` class counts proved). Only one hypothesis remains: cell factors lie in the aether ring `ℤ[s, s⁻¹]` (no colour cube root `r² = q^{1/3}`). | Honest: stays **Open** unless owner rules "no colour twist on nuclear bond cells" as a derived/adopted corollary of `N18` + `N34`. |

### Category B — Can Narrow Now (Applied Conservatively on This PR; Zero Count Change)

| Row | Newly Landed / Cross-Row Lean Backing | Concrete Narrowing |
| :--- | :--- | :--- |
| **`N64`** (Root) | `BringS5HyperplaneSchurQuadraticIsotropyN64`, `YukawaGenerationSplittingBridge` (`#18910`), `yukawa-generation-splitting-bridge.witness.json` (`#18913`), `NTableCrossRowEquivalences` | Gains division-free `[CommRing R]` Bring `W_4 = V_{(3,1)} ⊕ V_{(4)}` (`4 = 3 + 1`) orthogonal splitting AND acts as the central hub whose bulk gap `|Q| = q + q⁻¹ - 2` governs `N66`'s dispersion gap, `F14`'s `S_cell = |Q|/q²`, `F11`'s `[3]_q² - 9`, `F4`'s `m_H² - m_Z²` margin, and `F16`/`F9`'s Jucys–Murphy `H_5(q)` axial increments. Remains open for the long-wavelength effective action itself. |
| **`N66`** | `ReebDomainWallGinspargWilsonChiralN66N32`, `DomainWallZeroMode`, `NTableCrossRowEquivalences` | Explicitly cross-linked to `N32` (exact root-flip `S(q⁻¹,z) = -S(q,z⁻¹)`), `N64` (`|Q|(|Q|+4)` bulk gap), and `N18` (`q⁻¹ φ_m = φ_0 K_m`). Remains open only for the half-chain boundary / non-abelian chiral gauge link covariance. |
| **`N5`** | `CoendGenerationSplitting`, `YukawaGenerationSplittingBridge` (`#18910`), `NTableCrossRowEquivalences` | Explicitly cross-linked to `F15` (`[2]_q Y_{2k} = [3]_q W_FG(2k)`) and `F11` (`g² - ḡ² = [3]_q² W_FG(8)`). Remains open for the particle-dictionary assignment and Koide/volume mass reading. |
| **`N12`** | `JointVolumeCartanF8Bridge` (`#18901`), `LowQ2HadronicF3Box` (`#18905`/`#18907`), `YukawaGenerationSplittingBridge` (`#18910`), `NTableCrossRowEquivalences` | Links `N12`/`F4`'s tree-level `H`/`Z` ordering `36(m_H² - m_Z²) = v²([3]_q² - 9(g² + g'²))` directly to `F11`'s `c_{10} = [3]_q²` and `N64`'s `|Q|`, while `F15` non-vanishing `Y_8(q) > 0` closes the `T(2,8)` Higgs sandwich non-vanishing gap. Remains open for the two-component boson-triplet assignment and `F4`. |
| **`N43`** (Root) & **`N47`** (Root) | `T2ThermalStepRegister`, `FramingSpinOrbitBeltScaleBridge`, `AlphaSpectrumPreformation` (`#18911`, zero-fit 30-subshell BCS retiring `1/20`), `NTableCrossRowEquivalences` (incoming: Worker 10 `N43` RMF) | Links `N43(b, d)`'s raw Thomas coefficient `4 D_T = q⁻²(q - 1)` directly to `N47`'s pion-Compton ratio `d = 3a` (`3(μ λ_π) = 2(μ d)`), `N64`'s `|Q| = 4 q² D_T ħ_q`, and `F14`'s `S_cell = 4 D_T ħ_q`. Remains open for the vector/Lorentz channel split (`N43`) and `d = 3a` functional selection (`N47`). |
| **`N44`** | `T2ThermalStepRegister`, `StateKeyedHeckeProjectors`, `HigherCellStateKeyedProjectors` (`#18898`/`#18906`), `NTableCrossRowEquivalences` | Adds higher-cell `H_3`/`TL_4`/`TL_6` minimal singlet collapse (`[2]_q δi³ = δi²`, `(δi²)² = δi⁴`, `(δi²)³ = δi⁶`) and exact charge-conjugation mirror invariance on `k = 3, 4, 6` cells alongside the `q²` thermal-step bridge to `N43(b)` and `F14`. Remains open for the single aether-ring vs colour-twist cell-factor split. |
| **`F7`** | `FormCQDilogBridge`, `FormCModeCountAndBringRatio`, `yukawa-generation-splitting-bridge.witness.json` (`#18913`) | Narrowed to `Δ = Δ_{B_3}(q)` identification with 85-dps proton-pinned certification of `H(q_0) = [2]_{q_0}/(8π) = 0.08001104...`. |
| **`F9` & `F16`** | `BringCurveCKMHierarchy` (`#18909`), `NTableCrossRowEquivalences` (incoming: Worker 2 Wave 15 CKM `F9`) | Proves `w_23 = 0` double no-go (`|V_td| < |V_ub|` and `|V_ub|/|V_cb| ≥ |V_us|/2`), uniform `N64` Bring `A_5` equal-step moduli symmetry obstruction, and `F16` Jucys–Murphy `H_5(q)` axial increments `[k+1]_q - [k]_q` as explicit positive polynomials in `N64`'s `|Q|`, opening the `F9` step-determinant channel `a_d c_u > a_u c_d ↔ |V_td|² > |V_ub|²`. |
| **`F11` & `F15`** | `YukawaGenerationSplittingBridge` (`#18910`), `yukawa-generation-splitting-bridge.witness.json` (`#18913`), `NTableCrossRowEquivalences` | Exact `F11`–`F15`–`N5`–`N64` lock: `g² - ḡ² = [2]_q [3]_q Y_8(q) = [3]_q² W_FG(8)` and `[3]_q² - 9 = |Q|(|Q|+4)([3]_q + 3)`, closing `F15` Higgs non-vanishing (`Y_8(q_0) = 2.830729... > 0`). |
| **`F20`** | `NucleonRelativisticDiracQuenching` (`#18908`, closing axial `g_A` to `+0.26σ` & `τ_n` to `-0.9σ` while proving one-body Melosh obstruction on `μ_p/μ_n`) + incoming Worker 8 `F20` | Proves all one-body Dirac/Melosh shifts fail to close `μ_p/μ_n` toward `-1.459898`, isolating a purely isovector two-body / pion-cloud MEC requirement (`δG_req = +0.132863`), while `F20`'s three-nucleon `δG_MEC ∈ [0.00357, 0.01170]` remains a free value pending Worker 8's chiral-loop derivation. |

### Category C — Exact Cross-Row Relation & Equivalence Graph (Which Roots & F-Rows Collapse Together)

```mermaid
flowchart LR
  subgraph ThermalCluster["Thermal-Step q² & Bulk-Gap |Q| Cluster (4 Rows Tied)"]
    N64["N64 (Root-dep)<br/>|Q| = q + q⁻¹ - 2<br/>Bring W_4 = 3 + 1"]
    N66["N66<br/>S(q,z)S(q,z⁻¹) = |Q|(|Q|+4)-(z-z⁻¹)²<br/>q⁻¹ φ_m = φ_0 K_m"]
    F14["F14<br/>S_cell = |Q| / q² = n43Raw · ħ_q"]
    N43["N43 (Root)<br/>n43Kinetic = q² · n43Raw<br/>4 q² D_T ħ_q = |Q|"]
    N44["N44<br/>z₂ = q² · τ(e)<br/>TL_4/TL_6 mirror"]
    N47["N47 (Root)<br/>d = 3a, μλ_π = 2, μd = 3"]
  end

  subgraph ChiralDeck["Single Deck Bit q ↔ q⁻¹"]
    N32["N32<br/>Deck q ↦ q⁻¹"]
    N18["N18 (Root)<br/>Slot levels K_m = q^{-(2m+1)}"]
  end

  subgraph YukawaCKM["Yukawa, Lepton & CKM Cluster"]
    N5["N5<br/>Frohman-Gelca W_FG(g)"]
    F15["F15<br/>Y_{2k} = [3]_q (q-q⁻¹)[k]_{q²}"]
    F11["F11 (Retired)<br/>g² - ḡ² = [2]_q[3]_q Y_8"]
    F16["F16<br/>Jucys-Murphy H_5(q)"]
    F9["F9<br/>Skew-Cayley a_d c_u > a_u c_d"]
  end

  subgraph EWColour["Electroweak & Colour Cluster"]
    N34["N34 (Root)<br/>Λ⁵(V ⊕ W*) ≅ 1"]
    F8["F8<br/>a_5 = 3/4 ↔ s = +1"]
    N12["N12<br/>T(2,4/6/8), H > Z"]
    F4["F4<br/>72 λ = [3]_q²"]
  end

  N64 <-->|"q² S_cell = |Q|"| F14
  N64 <-->|"dispersion gap |Q|(|Q|+4)"| N66
  N66 <-->|"S(q⁻¹,z) = -S(q,z⁻¹)"| N32
  N66 <-->|"q⁻¹ φ_m = φ_0 K_m"| N18
  N43 <-->|"q² thermal step"| F14
  N43 <-->|"z₂ = q² τ(e)"| N44
  N43 <-->|"pion-Compton D_T, d=3a"| N47
  N64 <-->|"|Q| drives [k+1]_q-[k]_q"| F16
  F16 <-->|"breaks equal-step no-go"| F9
  N5 <-->|"[2]_q Y_{2k} = [3]_q W_FG(2k)"| F15
  F15 <-->|"g² - ḡ² = [2]_q[3]_q Y_8"| F11
  N64 <-->|"[3]_q² - 9 = |Q|(|Q|+4)([3]_q+3)"| F11
  N34 <-->|"tr_5(Q²)=4/3 ↔ Branch 2"| F8
  N34 --> N12
  N12 <-->|"36(m_H²-m_Z²)=v²([3]_q²-9g_EW²)"| F4
  F11 <-->|"shared [3]_q² = c_10"| F4
```

**Effective Independent Degrees of Freedom Among the 8 Top-Level Roots (`{N26, N34, N28, N47, N18, N20, N43, N70}`):**
- **Truly orthogonal roots (no cross-root algebraic collapse yet):** `N26` (pure-braid constituent rule + electron exception), `N34` (colour volume form & chirality), `N28` (coframe soldering + HS vs BM Levi-Civita), `N20` (exterior Koszul slot totality), `N70` (Bring residue pole construction).
- **Coupled / partially collapsed root pairs:**
  1. **`N43` ↔ `N47` (coupled via thermal step `q²` & pion-Compton scale):** `N43(b)` shares the single thermal-step `q²` bit with `N44` and `F14`/`N64`, and `N43(d)`'s `D_Thomas` ties directly to `N47`'s `d = 3a`, leaving only the Lorentz vector/scalar well split (`N43`) and the mean-vs-mode `d = 3a` choice (`N47`) independent.
  2. **`N18` ↔ `N66` ↔ `N64` ↔ `N32`:** `N66` is algebraically locked to `N18` (`K_m`), `N32` (root flip), and `N64` (`|Q|`); only the half-chain boundary assumption remains separate.

---

## 2. Full Row-by-Row Matrix (All 16 Active N-Rows)

| ID | Root / Dep | Status Today | Class (`A`/`B`/`C`) | Related Rows | Exact Remaining Missing Statement |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **`N26`** | Root | Open | **C** (unchanged) | `N1`, `N5`, `N64`, `N69` | Purity for words on one repeated object, and the electron `σ₀σ₁σ₀` exception. |
| **`N5`** | Dep (`N26`) | Open | **B + C** | `N26`, `N32`, `F15`, `F11` | Particle-dictionary assignment of `T(2,2g)` rungs and single mass rule (volume vs Koide); `#18910` ties `W_FG(g)` to `F15` `Y_{2k}` and `F11`. |
| **`N34`** | Root | Open (Reading) | **B + C** | `F8`, `N12`, `N37` | Colour volume form `Λ³ W ≅ 1` & colour two-strand chirality; `#18901` collapses `F8` (`a = 3/4 ↔ s = +1 ↔ Branch 2`) into `N34`. |
| **`N12`** | Dep (`N34`) | Open | **B + C** | `N34`, `F4`, `F15`, `F11` | Two-component boson-triplet assignment and `F4` (`6 m_H = [3]_q v`); `#18901`/`#18905`/`#18910` close `T(3,5)` separation and `Y_8 > 0`. |
| **`N32`** | Dep (`N26,N34`) | Open | **C** (single deck bit) | `N5`, `N66`, `N64` | Antiparticle read at `q⁻¹` (unique deck bit across `N5`, `N32`, `N66`). |
| **`N18`** | Root | Open | **C** | `N66`, `N44`, `N20` | Additivity (extensivity) on the levels `K_m = q^{-(2m+1)}` of a slot; `#18904` (Stage-4 spectral action) & `NTableCrossRowEquivalences` lock `K_m` to `N66`. |
| **`N20`** | Root | Open | **C** (unchanged) | `N18`, `N44` | Quadratic free-per-degree algebra + totality on slot levels (giving exterior `1 + xw`). |
| **`N70`** | Root | Open | **C** (unchanged) | `N64` | Construction of the Schwarz integral on Bring's surface `Σ_4` and its simple pole at `T(p,k)`. |
| **`N28`** | Root | Open | **C** (unchanged) | — | Curvature in `R_∫` equals Heckenberger–Schmüdgen Levi-Civita curvature; reason to select HS over BM compatibility. |
| **`N47`** | Root | Open | **B + C** | `N43`, `N44` | Condition selecting `d = 3a` (`d = 3/2 λ̄_π`, mean vs mode); linked to `N43` Thomas scale via `3(μλ̄_π) = 2(μd)`. |
| **`N63`** | Dep (`N26,N34`) | Open | **C** (unchanged) | `F18` | Finiteness premise: only finitely many term dimensions carry a coupling (`D ≤ 4`). |
| **`N69`** | Dep (`N26`) | Open | **C** (unchanged) | `F12`, `F13` | Criterion C2: charge part commutes with `H_3` and matches traces on `(3)` and `(1,1,1)`. |
| **`N43`** | Root | Open | **B + C** | `N47`, `N44`, `F14`, `N64` | Vector/Lorentz channel split of central well & Reeb lift polynomial `p(W)`; `N43(b)` shares the single `q²` thermal step with `N44`/`F14`; `#18911` & incoming Worker 10 RMF narrow the shell/α sector. |
| **`N44`** | Dep (`N18,N20`) | Open | **A (cand.) + B + C** | `N18`, `N43`, `F14` | Single free number: tetrahedral vs octahedral cell factor split (fixed to `s⁻¹` iff factors lie in aether ring `ℤ[s, s⁻¹]` with no colour twist); `#18898`/`#18906` prove `TL_4`/`TL_6` minimal singlet collapse & exact mirror symmetry. |
| **`N64`** | Dep (`N26`) | Open | **B + C** (central hub) | `N66`, `F14`, `F11`, `F16`, `F9`, `N43` | The long-wavelength effective action itself at finite `q_0`; `#18910` adds Bring `W_4 = 3 + 1` orthogonal splitting, and `|Q|` locks `N66`, `F14`, `F11`, `F16`, `F4`. |
| **`N66`** | Dep (`N5,N34`) | Open | **A (cand.) + B + C** | `N32`, `N18`, `N64` | Half-chain boundary along the extra Reeb direction + non-abelian chiral gauge link covariance (chirality sign = `N32`, gap = `N64`, zero-mode profile = `N18`). |

---

## 3. Full Row-by-Row Matrix (All F-Rows `F1`–`F21`)

| ID | Status Today | Class (`A`/`B`/`C`) | Related Rows | Exact Status & Incoming Swarm Bearing |
| :--- | :--- | :--- | :--- | :--- |
| **`F1`** | Open | **B** (incoming Worker 5 `#15736`) | `N12`, `F4` | Bar-breaking EW VEV prefactor `q [2]_q/2 = (q²+1)/2` & fixed point `T_EW = N_v^tree + p⁻¹` (pending Worker 5 `#15736`). |
| **`F2`** | Fit | **C** | `F19`, `F5` | Seesaw exponent `k_R = 14` (stays Fit, displayed with `selected = none`). |
| **`F3`** | Open | **C** | `F10` | `O(h⁴)` doublet-mean normalisation convention in `m_{ν2}/m_{ν3} = 4 h_0²` (integer `4 = [2]_1²` proved). |
| **`F4`** | Open | **B + C** (incoming Worker 5 `#15736`) | `N12`, `F11`, `N64` | Tree-level Plancherel quartic `72 λ_Pl = [3]_q²`; `36(m_H² - m_Z²) = v²([3]_q² - 9 g_EW²)` shares `c_{10} = [3]_q²` with `F11` and `|Q|` with `N64`. |
| **`F5`** | Open | **C** | `F2`, `F6` | Weinberg period coefficient `c ∈ {0, 1, 5/2}` (Sweedler period excluded). |
| **`F6`** | Open | **C** | `F2`, `F5` | Two-stage Weinberg threshold log-lengths and multiplet counts. |
| **`F7`** | Open (narrowed) | **B** | `N64` (Bring `g = 4`) | Narrowed by `FormCQDilogBridge` + `FormCModeCountAndBringRatio` + `#18913` 85-dps witness to `Δ = Δ_{B_3}(q)` identification. |
| **`F8`** | Reading (narrowed) | **A (cand.) + B + C** | `N34` | `#18901` (`JointVolumeCartanF8Bridge`) collapses `a_5 = 3/4 ↔ s = +1 ↔ λ_{+-} = λ_{-+} = -1 ↔ Branch 2` into `N34`'s `Λ⁵(V ⊕ W*) ≅ 1`. |
| **`F9`** | Open | **B + C** (incoming Worker 2 Wave 15) | `F16`, `N64` | `#18909` (`BringCurveCKMHierarchy`) rules out `w_23 = 0` & uniform Bring steps, tying `F9` step-det `a_d c_u > a_u c_d` to `F16` Jucys–Murphy `H_5(q)` increments driven by `N64`'s `|Q|`. |
| **`F10`** | Open | **C** | `F3`, `N64` | PMNS generator pair `(t_1, t_2)`, Dirac masses, and `A_4 ⊂ Aut(Σ_4)` tri-bimaximal pattern. |
| **`F11`** | Retired (premise B) | **B + C** | `F15`, `N5`, `F4`, `N64` | `#18910` & `#18913` tie `g² - ḡ² = [2]_q [3]_q Y_8 = [3]_q² W_FG(8)` and `[3]_q² - 9 = |Q|(|Q|+4)([3]_q+3)`. |
| **`F12`** | Named (`N69`) | **C** | `N69` | Already adopted as counted choice `N69`. |
| **`F13`** | Open | **C** | `N69` | Strand bound `N` for vertex operator tower graph. |
| **`F14`** | Open | **A (cand.) + B + C** | `N64`, `N43(b)`, `N44` | `S_cell = |Q|/q² = n43Raw · ħ_q` is one thermal step below `N64`'s `|Q|`; shares the `q²` thermal-step bit with `N43(b)` and `N44`. |
| **`F15`** | Reading (narrowed) | **B + C** | `N5`, `F11`, `N12` | `#18910` & `#18913` prove exact Specht `(2,1)` evaluation `Y_{2k}`, Frohman–Gelca link to `N5`, strict hierarchy, and non-vanishing `Y_8 > 0`. |
| **`F16`** | Reading | **B + C** | `F9`, `N64` | Jucys–Murphy tower element `J_k - 1` provides the exact `H_5(q)` axial increments `[k+1]_q - [k]_q` in `|Q|` breaking `F9`'s equal-step no-go (`#18909`). |
| **`F18`** | Open | **C** | `N63`, `F21` | Single vs two Higgs-type doublets `(3)` and `(2,1)` in power-counting count. |
| **`F19`** | Fit | **C** | `F2` | Sweedler exponent `k_{4C} = 7` (stays Fit, displayed with `selected = none`). |
| **`F20`** | Free value | **B** (incoming Worker 8) | `N44`, `N43` | `#18908` proves one-body Dirac/Melosh obstructions on `μ_p/μ_n` (isolating isovector two-body/pion-cloud MEC `δG_req = +0.132863`); `δG_MEC ∈ [0.00357, 0.01170]` awaits Worker 8 derivation. |
| **`F21`** | Open option | **C** | `F18` | Second Higgs doublet with CP-odd neutral `A = h · 1` (unadopted open option). |

---

## 4. Literature

1. **D. B. Kaplan**, *A method for simulating chiral fermions on the lattice*, Phys. Lett. B **288** (1992) 342–347 — `(4+1)`-dimensional domain-wall fermion localization tying bulk mass gap to a single exponentially decaying boundary zero mode (`N66` ↔ `N18` ↔ `N64`).
2. **P. H. Ginsparg and K. G. Wilson**, *A remnant of chiral symmetry on the lattice*, Phys. Rev. D **25** (1982) 2649; **M. Lüscher**, *Exact chiral symmetry on the lattice and the Ginsparg–Wilson relation*, Phys. Lett. B **428** (1998) 342–345 — algebraic evasion of Nielsen–Ninomiya via `{D, γ_5} = D γ_5 D` (`N66`).
3. **K. Bessho and M. Sato**, *Nielsen–Ninomiya theorem with bulk topology: Duality in Floquet and non-Hermitian systems*, Phys. Rev. Lett. **127** (2021) 196404 — non-Hermitian root-weighted hopping `-i(q z - q⁻¹ z⁻¹)` point-gap winding and particle–hole symmetry (`N66` ↔ `N32`).
4. **H. Georgi and C. Jarlskog**, *A new lepton-quark mass relation in a unified theory*, Phys. Lett. B **86** (1979) 297–300; **C. Frohman and R. Gelca**, *Skein modules and the noncommutative torus*, Trans. Amer. Math. Soc. **352** (2000) 4877–4888 — algebraic structure behind `F11` ↔ `F15` ↔ `N5`.
5. **V. F. R. Jones**, *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. **126** (1987) 335–388; **H. Wenzl**, *Hecke algebras of type $A_n$ and subfactors*, Invent. Math. **92** (1988) 349–383 — Temperley–Lieb / Hecke trace partitions and Jucys–Murphy axial-distance spectra (`N44`, `F15`, `F16`, `F9`).
6. **J. E. Humphreys**, *Reflection Groups and Coxeter Groups*, Cambridge University Press (1990), Ch. 2; **W. Fulton and J. Harris**, *Representation Theory: A First Course*, Springer (1991), Lecture 4 — Bring's `S_5` hyperplane `W_4` and `4 = 3 + 1` branching (`N64`, `F9`).
7. **M. Goeppert Mayer**, *On closed shells in nuclei II*, Phys. Rev. **75** (1949) 1969; **O. Haxel, J. H. D. Jensen, and H. E. Suess**, *On the "magic numbers" in nuclear structure*, Phys. Rev. **75** (1949) 1766; **J. N. Ginocchio**, *Pseudospin as a relativistic symmetry*, Phys. Rev. Lett. **78** (1997) 436 — relativistic spin–orbit coupling and scalar/vector channel balance (`N43`, `N47`).
