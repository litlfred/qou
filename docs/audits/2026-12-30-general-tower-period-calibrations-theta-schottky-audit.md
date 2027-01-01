# General Tower Pillar T1: Dual Surface Tower (`B_N` & `H_g`) Period Matrices, Calibration-Channel Count `2g`, Theta-Characteristic & Schottky Exhaustion

- **Date:** 2026-12-30
- **Stage-`T2` Lean `v4.35.0` File:** [`folio/quantum-observable-universe/lean/QOU/BringsSurface/GeneralTowerPeriodMatrixCalibrationsThetaAndSchottkyBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/GeneralTowerPeriodMatrixCalibrationsThetaAndSchottkyBridge.lean)
- **Dual-Engine Certified Probe:** [`computations/standard_model/general_tower_period_calibrations_theta_schottky_probe.py`](../../computations/standard_model/general_tower_period_calibrations_theta_schottky_probe.py)
- **Witness Artifact:** [`computations/standard_model/general-tower-period-calibrations-theta-schottky.witness.json`](../../computations/standard_model/general-tower-period-calibrations-theta-schottky.witness.json)
- **Epistemic Discipline:** Zero Standard Model assumptions up front; `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` numerical quadrature calls, `0` AST floats, `0` raw JSON floats, division-free ring-only Stage-`T2` Lean proofs over arbitrary `[CommRing R]` / `ℕ` / `ℤ`.

---

## 1. Executive Summary

Following the owner directive (**"Yes do general tower"**), Pillar T1 establishes the exact period-matrix, calibration-channel (`2g`), theta-characteristic, pluricanonical Hilbert-series, and Schottky-codimension accounting across **both** branches of the General QOU Surface Tower — starting purely from algebraic geometry of curves and Abelian varieties with zero Standard Model assumptions:

1. **Branch A — Symmetric Power-Sum Complete-Intersection Tower `B_N ⊂ P^{N-1}` (`N ≥ 3`):**
   - Proves the exact all-`N` adjunction identity `4(g(B_N) - 1) = (N - 2)! (N² - 5N + 2)` (`bringTowerGenus_exact_adjunction_all_N`), producing `g = 0, 0, 4, 49, 481, 4681, 47881` (`N = 3..9`) and cohomological calibration-channel counts `b_1 = 2g = 0, 0, 8, 98, 962, 9362, 95762`.
   - Proves `g(B_N) = 0 ↔ N ≤ 4` and **`g(B_N) = 4 ↔ N = 5`**: Bring's surface `B_5` is the unique minimal hyperbolic genus in the symmetric power-sum tower (`bringTowerGenus_unique_min_hyperbolic`).
2. **Siegel Upper-Half-Space `H_g`, Torelli Moduli `M_g`, & Unique `g = 4` Schottky Lock (`schottky_decomposition_and_unique_g4_lock`):**
   - Proves `dim M_g + schottkyCodim g = dim H_g` for all `g ≥ 2` and the cleared ring identity `g(g + 1) = 2(3g - 3) + (g - 2)(g - 3)` over arbitrary `[CommRing R]`.
   - Proves `schottkyCodim g = 0 ↔ g ∈ {2, 3}` and **`schottkyCodim g = 1 ↔ g = 4`**: Bring's genus `g = 4` is the **UNIQUE** genus in all of algebraic geometry where the Torelli image `M_g ⊂ H_g` is cut out by **exactly one** Schottky equation (`dim H_4 = 10`, `dim M_4 = 9`, `Schottky = 1`). At higher `B_N`, the Schottky codimension explodes factorially (`1,081` at `B_6`, `114,481` at `B_7`).
3. **Branch B — 1-Base Hyperelliptic Branched-Cover Tower `H_g → P^1` (`g = 0..6`):**
   - Proves `hyperellipticModuli g + hyperellipticCodim g = moduliDim g` (`(2g - 1) + (g - 2) = 3g - 3`) and `hyperellipticCodim g = 0 ↔ g = 2` (for `g ≥ 2`), with `2g + 2` branch points and linear calibration growth `2g = 0, 2, 4, 6, 8, 10, 12`.
4. **All-`g` Theta-Characteristic & Pluricanonical Hilbert-Series Exhaustion (`theta_characteristic_exhaustion_all_g`, `pluricanonical_hilbert_series_generating_identity`):**
   - Proves `N_even(g) + N_odd(g) = 2^{2g}` and `N_even(g) - N_odd(g) = 2^g` for ALL `g ≥ 1`, certifying `g = 1..6` and proving **`N_odd(4) = 120 = 5! = |S_5|`** (`N_even(4) = 136`, `total = 256`).
   - Proves the exact palindromic Gorenstein pluricanonical generating identity over ANY `[CommRing R]` for ALL `M ≥ 2`:
     $$(1 - t)^2 \sum_{m=0}^{M} h^0(K_C^{\otimes m})\, t^m \;=\; \bigl(1 + (g - 2) t + (g - 2) t^2 + t^3\bigr) - (2M + 1)(g - 1) t^{M+1} + (2M - 1)(g - 1) t^{M+2}.$$
5. **Symmetry Rigidity Hierarchy & Honest Quarantine (`moduli_rigidity_hierarchy_ge_four`):**
   - Proves `0 < 2g - 1 < 3g - 3 < g(g + 1)/2` for ALL `g ≥ 4` (e.g., `0 < 7 < 9 < 10` at `g = 4`), contrasting Bring's `0`-dimensional rigid `S_5`-invariant locus against generic continuous moduli while honestly quarantining transcendental period computation for non-hyperelliptic `B_N` at `N ≥ 6` (`fake_retirements = 0`).

---

## 2. Dual-Tower Comparison Tables

### 2.1 Branch A — Symmetric Power-Sum Complete-Intersection Tower `B_N ⊂ P^{N-1}` (`N = 3..9`)

| `N` | Genus `g(B_N)` | Calibrations `2g` | Siegel `dim H_g` | Torelli `dim M_g` | Schottky Codim | Schottky Fraction of `H_g` | Period Matrix Status |
|---|---|---|---|---|---|---|---|
| `3` | `0` | `0` | `0` | `0` | `0` | `0` | Rational (`P^1`) |
| `4` | `0` | `0` | `0` | `0` | `0` | `0` | Rational (`P^1`) |
| **`5` (Bring)** | **`4`** | **`8`** | **`10`** | **`9`** | **`1` (UNIQUE)** | **`0.10000...`** | **Rigid `S_5` point (`dim = 0`); Braden–Northover 2012** |
| `6` | `49` | `98` | `1,225` | `144` | `1,081` | `0.88245...` | Open transcendental (`fake_retirements = 0`) |
| `7` | `481` | `962` | `115,921` | `1,440` | `114,481` | `0.98758...` | Open transcendental (`fake_retirements = 0`) |
| `8` | `4,681` | `9,362` | `10,958,221` | `14,040` | `10,944,181` | `0.99872...` | Open transcendental (`fake_retirements = 0`) |
| `9` | `47,881` | `95,762` | `1,146,318,961` | `143,640` | `1,146,175,321` | `0.99987...` | Open transcendental (`fake_retirements = 0`) |

### 2.2 Branch B — 1-Base Hyperelliptic Tower `H_g → P^1` & Theta Characteristics (`g = 0..6`)

| `g` | Branch Pts `2g + 2` | Calibrations `2g` | `dim H_g^{hyp} = 2g - 1` | `dim M_g` | Hyp Codim `g - 2` | `dim H_g^{Siegel}` | Schottky Codim | `(N_even, N_odd)` | `4^g` |
|---|---|---|---|---|---|---|---|---|---|
| `0` | `2` | `0` | `0` | `0` | `0` | `0` | `0` | `—` | `1` |
| `1` | `4` | `2` | `1` | `1` | `0` | `1` | `0` | `(3, 1)` | `4` |
| `2` | `6` | `4` | `3` | `3` | `0` | `3` | `0` | `(10, 6)` | `16` |
| `3` | `8` | `6` | `5` | `6` | `1` | `6` | `0` | `(36, 28)` | `64` |
| **`4`** | **`10`** | **`8`** | **`7`** | **`9`** | **`2`** | **`10`** | **`1`** | **`(136, 120 = |S_5|)`** | **`256`** |
| `5` | `12` | `10` | `9` | `12` | `3` | `15` | `3` | `(528, 496)` | `1,024` |
| `6` | `14` | `12` | `11` | `15` | `4` | `21` | `6` | `(2,080, 2,016)` | `4,096` |

---

## 3. Verification Summary

- **Lean `v4.35.0`** (`-DautoImplicit=false -DwarningAsError=true`, `/tmp/qou-mathlib-v435` `LEAN_PATH`): `EXIT 0`.
- **Lean best-practices lint** (`--fail-on minor`): `critical=0, major=0, minor=0`.
- **Forbidden tokens** (`Lean` + `Audit MD`): `0` hits.
- **Nonexact-compute audit** (`Python` + `Lean`): `{}` and `{}`.
- **AST float literals**: `0`, **Ruff**: `All checks passed!`.
- **Dual-engine `130/125/85`-dps parity**: `10/10` exact SymPy identities (`allZero=True`), `6/6` witness assertions passed, `maxRelDiff = 4.73 × 10⁻¹²⁴`, `maxFlintRelRad = 5.64 × 10⁻¹³⁰`, `maxHilbertResid = 0`, `0` numerical quadrature calls, `0` raw JSON floats.

---

## Literature

1. **Bring, E. S. (1786).** *Meletemata quaedam mathematica circa transformationem aequationum algebraicarum*, Lund University. (Introduces the quintic Tschirnhaus reduction defining the `S_5`-symmetric power-sum locus `B_5`.)
2. **Riemann, B. (1857).** *Theorie der Abel'schen Functionen*, J. Reine Angew. Math. **54**, 115–155. (Establishes the `3g - 3` moduli count, the `2g` homology period channels, and the Riemann–Roch theorem.)
3. **Schottky, F. (1888).** *Zur Theorie der Abel'schen Functionen von vier Variabeln*, J. Reine Angew. Math. **102**, 304–352. (Discovers the unique codimension-1 Schottky relation cutting out `M_4` inside the `10`-dimensional Siegel upper half-space `H_4`.)
4. **Mumford, D. (1983).** *Tata Lectures on Theta I & II*, Progress in Mathematics **28 / 43**, Birkhäuser. (Theta-characteristic parity counts `2^{g-1}(2^g ± 1)`, hyperelliptic Jacobians, and the Schottky problem.)
5. **Farkas, H. M. & Kra, I. (1992).** *Riemann Surfaces* (2nd ed.), Graduate Texts in Mathematics **71**, Springer. (Pluricanonical dimensions `h^0(K^{\otimes m}) = (2m - 1)(g - 1)`, hyperelliptic codimension `g - 2`, and theta constants.)
6. **Braden, H. W. & Northover, T. P. (2012).** *Bring's Curve: its Period Matrix and the Vector of Riemann Constants*, SIGMA **8**, 065 (`arXiv:1203.1128`; local library entry `sigma12-065`). (Explicit rigid `S_5`-equivariant period matrix of `B_5`.)
7. **Riera, G. & Rodríguez, R. E. (1992).** *The period matrix of Bring's curve*, Pacific J. Math. **154**(1), 179–200 (local library entry `pjm-v154-n1-p09-s`).
8. **Local Repository Library (`library/INDEX.md`):** `sigma12-065`, `pjm-v154-n1-p09-s`, `s40879-023-00706-0` (*Bring's curve: old and new*), `arxiv-2402.08782v1` (*Hecke–Farey coordinates for Bring's surface*).
