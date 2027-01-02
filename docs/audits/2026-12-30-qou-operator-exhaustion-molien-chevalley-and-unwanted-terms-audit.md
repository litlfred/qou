# Audit: First-Principles Molien / Hilbert-Series Operator-Basis Exhaustion of Generic QOU `(d, r_V, r_W, N_g)` and Corollarial Specialization to the Standard Model `(4, 3, 2, 3)` and `SU(7)_dark`

- **Date:** 2026-12-30
- **Lean 4 Companion (Stage `T2`):** [`QOUOperatorExhaustionMolienChevalleyAndUnwantedTermsBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/QOUOperatorExhaustionMolienChevalleyAndUnwantedTermsBridge.lean) (`QOU.StandardModel.QOUOperatorExhaustionMolienChevalleyAndUnwantedTermsBridge`)
- **Dual-Engine Certified Probe:** [`qou_operator_exhaustion_molien_chevalley_probe.py`](../../computations/standard_model/qou_operator_exhaustion_molien_chevalley_probe.py)
- **Witness Artifact:** [`qou-operator-exhaustion-molien-chevalley.witness.json`](../../computations/standard_model/qou-operator-exhaustion-molien-chevalley.witness.json)
- **Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `measurement_based_pass_fail_gates = 0`, `quadrature_calls = 0`, dual `135`-dps `python-flint` (`flint.arb`, `460`-bit balls) + `125`-dps `mpmath` + exact SymPy (`85`-dps witness output, zero raw JSON floats).

---

## 1. Methodological Motivation: Zero Physics Hints, Generic QOU First

A central methodological critique of effective-theory derivations is: *"How do we know we have enumerated **all** symmetry-allowed operators from first principles — including unwanted terms — rather than cherry-picking terms hinted by known Standard Model physics?"*

This audit answers that question **top-down from pure invariant theory**, pulling every primary Stage-`T2` `[CommRing R]` theorem all the way back to **generic QOU dimension `d ≥ 2` and arbitrary gauge ranks `(r_V, r_W, N_g)` FIRST**, and recovering the Standard Model `(d = 4, r_V = 3, r_W = 2, N_g = 3)` and QOU's `SU(7)_dark` sector (`r_V = 7`) strictly as **corollarial specializations**. Every unwanted operator allowed by symmetry alone is explicitly flagged, counted, and paired with the exact extra principle required to kill or suppress it (`fake_retirements = 0`).

---

## 2. Pillar 1: Generic QOU `A_d^*` (`S_{d+1}` on `std_d`) Universal Exhaustion for ALL `d ≥ 2`

For any QOU spacetime dimension `d ≥ 2`, the simplex lattice `A_d^*` carries the Weyl reflection group `S_{d+1}` acting on the `d`-dimensional hyperplane `std_d` (`∑_{i=1}^{d+1} x_i = 0`). By Chevalley–Shephard–Todd (1954–1955), its polynomial invariant ring `R[x_1, ..., x_{d+1}]^{S_{d+1}} / (e_1) ≅ R[e_2, e_3, ..., e_{d+1}]` has Hilbert–Molien generating function
$$H_{A_d^*}(t) = \frac{1}{D_d(t)}, \qquad D_d(t) = \prod_{k=2}^{d+1} (1 - t^k).$$

### Universal Stage-`T2` Lean Theorems (Proved by Induction for ALL `d : ℕ`!)
1. **`generic_aDStar_universal_deg0_to_deg3` (ALL `d ≥ 2`):**
   $$D_d(t)\,(1 + t^2 + t^3) \equiv 1 \pmod{t^4}$$
   proving unconditionally for **every** dimension `d = 2, 3, 4, 5, ...`:
   - `deg 1` = **`0`** (linear tadpole / dipole is strictly forbidden in every `d ≥ 2`),
   - `deg 2` = **`1`** (`e_2` isotropic quadratic kinetic/Laplacian operator is **unique** in every `d ≥ 2` — zero extra terms),
   - `deg 3` = **`1`** (**EXPLICITLY FLAGGED UNWANTED CUBIC LORENTZ-VIOLATING OPERATOR `e_3`**!). Because `S_{d+1}` never contains central inversion `x ↦ -x` for `d ≥ 2`, pure `A_d^*` symmetry *forces* a cubic invariant `e_3` in every dimension `d ≥ 2`.
2. **`generic_aDStar_deg4_stabilization_d2_vs_ge3` (`d = 2` vs ALL `d ≥ 3`):**
   - At `d = 2` (`A_2^*` hexagonal lattice): `deg 4` = **`1`** (`e_2^2` isotropic only — zero degree-4 anisotropy!).
   - For **every** `d ≥ 3`: `D_d(t)(1 + t^2 + t^3 + 2 t^4) ≡ 1 (mod t^5)`, proving `deg 4` = **`2`** (`e_2^2` isotropic + **`1` unavoidable lattice-anisotropy quartic `e_4`**, with **zero** third degree-4 operator in any `d ≥ 3`).
3. **`generic_aDStar_z2_odd_annihilation` (ALL `d ≥ 2`):**
   Imposing central inversion `ℤ_2` (`x ↦ -x`, `t ↦ -t`) yields `(D_d(t) + D_d(-t))(1 + t^2) ≡ 2 (mod t^4)`, proving universal annihilation of the unwanted cubic `e_3` (and all odd-degree invariants) across every `d ≥ 2`.

| QOU Dim `d` | Group on `A_d^*` | `S_{d+1}` counts (`deg 0..10`) | `S_{d+1} × ℤ_2` counts (`deg 0..10`) | Unwanted odd weight at `t = ℏ_q` |
| :---: | :---: | :--- | :--- | :---: |
| `2` | `S_3` on `A_2^*` | `[1, 0, 1, 1, 1, 1, 2, 1, 2, 2, 2]` | `[1, 0, 1, 0, 1, 0, 2, 0, 2, 0, 2]` | `0.09718%` |
| `3` | `S_4` on `A_3^*` | `[1, 0, 1, 1, 2, 1, 3, 2, 4, 3, 5]` | `[1, 0, 1, 0, 2, 0, 3, 0, 4, 0, 5]` | `0.09718%` |
| **`4`** | **`S_5` on `A_4^*`** | **`[1, 0, 1, 1, 2, 2, 3, 3, 5, 5, 7]`** | **`[1, 0, 1, 0, 2, 0, 3, 0, 5, 0, 7]`** | **`0.09813%`** |
| `5` | `S_6` on `A_5^*` | `[1, 0, 1, 1, 2, 2, 4, 3, 6, 6, 9]` | `[1, 0, 1, 0, 2, 0, 4, 0, 6, 0, 9]` | `0.09813%` |
| `6` | `S_7` on `A_6^*` | `[1, 0, 1, 1, 2, 2, 4, 4, 7, 7, 11]` | `[1, 0, 1, 0, 2, 0, 4, 0, 7, 0, 11]` | `0.09814%` |

---

## 3. Pillar 2: Generic Gauge-Rank `(r_V, r_W, N_g)` Laws & `SU(7)_dark` Stability

1. **Single-Multiplet Scalar Ring (`N_H = 1`, all `r_W ≥ 2`):** Under `SU(r_W) × U(1)` with `Y_H ≠ 0`, `U(1)` neutrality forces equal powers of `H` and `H†`, leaving `|H|^2 = H† H` as the unique primitive invariant: `H_{N_H=1}(t) = 1/(1 - t^2)` (exact `SU(2)` Clebsch–Gordan proof `χ_k^2 = ∑_{j=0}^k χ_{2j}` in Lean, verified via SymPy Laurent extraction through `deg 10` with zero quadrature). Thus `N_H = 1` admits **strictly 1** quadratic mass term and **strictly 1** quartic self-coupling, contrasted with `N_H = 2` (`4` bilinears, `10` quartics) and `N_H = 3` (`9` bilinears, `45` quartics).
2. **Generic Weinberg `d = 5` (`ΔL = 2`) Operator (all `r_V, r_W, N_g`):** Cleared count `2 N_5(N_g) = N_g(N_g + 1)` (`1` complex / `2` real at `N_g = 1`; `6` complex / `12` real at `N_g = 3`), strictly positive for every `N_g ≥ 1`.
3. **Generic `SU(r_V)` Baryon-Violating Operator Dimension Law (`genericBaryonViolatingDimCleared2`):**
   An `SU(r_V)` colour-singlet fermionic baryon decay operator `q^{r_V} ℓ` (odd `r_V ≥ 3`) has exact cleared mass dimension
   $$2\,d_{\Delta B = 1}(r_V) = 3(r_V + 1) \implies d_{\Delta B = 1}(r_V) = \frac{3(r_V + 1)}{2}.$$
   - For every `r_V ≥ 3`, `d_{ΔB=1}(r_V) ≥ 6 > 4` (`generic_renormalizable_baryon_conservation`), proving accidental renormalizable baryon conservation across all colour ranks `r_V ≥ 3`!
   - **SM `SU(3)_c` (`r_V = 3`):** `d = 6` (`qqqℓ`, suppressed by `Λ^{-2}`),
   - **`SU(5)` (`r_V = 5`):** `d = 9` (`q^5 ℓ`, suppressed by `Λ^{-5}`),
   - **QOU `SU(7)_dark` (`r_V = 7`):** **`d = 12`** (`q_D^7 ℓ_D`, suppressed by **`Λ^{-8}`** — explaining cosmological dark-baryon stability directly from first-principles invariant-ring exhaustion!).
4. **Generic `d = 4` Topological `θ`-Angle Census:** For `n_simple` non-abelian factors plus `U(1)`, `n_simple + 1` topological `F \tilde F` terms reduce (after trivial `π_3(U(1)) = 0` and anomalous `B + L` weak rotation) to `n_simple - 1` physical unwanted Strong-CP angles: **`1`** (`θ̄_3`) in the SM (`n_simple = 2`) and **`2`** (`θ̄_3, θ̄_7^{dark}`) in SM × `SU(7)_dark` (`n_simple = 3`), both killed only by QOU's real-`q` parity/orientation lock (`PR #21866`).

---

## 4. Pillar 3: Corollarial Specialization to 4D `A_4^*` (`d = 4`) & SM Warsaw `d = 6`

1. **Exact Cleared 120-Element `S_5` Molien Theorem (`s5_std4_molien_chevalley_identity`):**
   `D_4(t) = (1 - t^2)(1 - t^3)(1 - t^4)(1 - t^5)` is the exact polynomial LCM of all 7 conjugacy-class characteristic determinants of `S_5` on `std_4`, and
   $$\sum_{c \in \mathrm{Conj}(S_5)} |c|\,\frac{D_4(t)}{\det_4(I - t g_c)} = 120$$
   holds identically in `R[t]`.
2. **Exact `S_5 × ℤ_2` Hironaka Cohen–Macaulay Decomposition (`s5_z2_hironaka_full_corollary`):**
   Because central inversion `-I_4` is not a reflection, `R[x_1..x_5]^{S_5 × ℤ_2}/(e_1)` is a rank-2 Cohen–Macaulay ring over primary invariants `(e_2, e_4, e_3^2, e_5^2)` with Hironaka secondary basis `{1, e_3 e_5}` obeying `(e_3 e_5)^2 = (e_3^2)(e_5^2)`:
   $$H_{S_5 \times \mathbb{Z}_2}(t) = \frac{1 + t^8}{(1 - t^2)(1 - t^4)(1 - t^6)(1 - t^{10})} = 1 + t^2 + 2 t^4 + 3 t^6 + 5 t^8 + 7 t^{10} + \cdots$$
   removing `P_{10}(t) - Q_{10}(t) = t^3 + 2 t^5 + 3 t^7 + 5 t^9` (all unwanted odd-degree Lorentz-violating operators!).
3. **Exact SM Warsaw `d = 6` Polynomial Exhaustion (`smeft_dim6_polynomials_exact`):**
   - **Baryon-conserving (`ΔB = 0`):** `4 N_6^{B=0}(N_g) = 107 N_g^4 + 2 N_g^3 + 135 N_g^2 + 60` (`76` real / `59` Warsaw classes at `N_g = 1`; **`2499` real** at `N_g = 3`).
   - **UNWANTED Baryon-violating (`ΔB = ΔL = 1`):** `6 N_6^{B=1,ℂ}(N_g) = 19 N_g^4 + 3 N_g^3 + 2 N_g^2` (`4` complex / `8` real at `N_g = 1`; **`273` complex / `546` real** at `N_g = 3`).
   - **Total `d = 6` SMEFT real parameters:** **`84`** at `N_g = 1` (`9.524%` unwanted `ΔB = 1`) and **`3045`** at `N_g = 3` (**`17.931%`** unwanted `ΔB = 1`!).

---

## 5. Verification Gates
- **Lean 4 `v4.35.0`** (`-DautoImplicit=false -DwarningAsError=true`): `EXIT 0`
- **`lean-best-practices-lint.py --fail-on minor`**: `critical=0, major=0, minor=0`
- **SymPy algebraic exhaustion**: `0` defects across all generic `A_d^*` (`d = 2..6`), `S_5` Molien, `S_5 × ℤ_2` Hironaka, Higgs Weyl, `r_V = 3, 5, 7`, and SMEFT `d = 5, 6` polynomials
- **Dual-engine `135/125`-dps FLINT + mpmath**: `61` quantities, `max_rel_diff = 9.54 × 10⁻¹²⁴`, `max_arb_rad = 5.50 × 10⁻¹³⁵`, `0` raw JSON floats
- **`nonexact-compute-audit.py`**: `{}` | **`ruff check`**: pass | **`literature-first-check.py --base origin/main`**: `EXIT 0`

---

## Literature

1. **T. Molien**, "Über die Invarianten der linearen Substitutionsgruppen," *Sitzungsber. Königl. Preuss. Akad. Wiss.* **1897**, 1152–1156 (1897). (Molien group-average generating function for polynomial invariant rings.)
2. **G. C. Shephard and J. A. Todd**, "Finite unitary reflection groups," *Canad. J. Math.* **6**, 274–304 (1954). (Classification of finite reflection groups and polynomiality of their invariant rings.)
3. **C. Chevalley**, "Invariants of finite groups generated by reflections," *Amer. J. Math.* **77**, 778–782 (1955). (Free polynomial generation `R[e_2, ..., e_{d+1}]` of `S_{d+1}` invariants on `std_d`.)
4. **R. P. Stanley**, "Invariants of finite groups and their applications to combinatorics," *Bull. Amer. Math. Soc.* **1**, 475–511 (1979). (Hironaka Cohen–Macaulay decomposition for non-reflection subgroups such as `S_5 × ℤ_2`.)
5. **S. Weinberg**, "Baryon- and Lepton-Nonconserving Processes," *Phys. Rev. Lett.* **43**, 1566–1570 (1979). (Uniqueness of the dimension-5 `ΔL = 2` operator `(L H)^2` and dimension-6 `ΔB = ΔL = 1` proton-decay operators.)
6. **B. Grzadkowski, M. Iskrzyński, M. Misiak, and J. Rosiek**, "Dimension-Six Terms in the Standard Model Lagrangian," *JHEP* **10**, 085 (2010), [arXiv:1008.4884]. (Complete non-redundant `59`-class Warsaw basis for `ΔB = 0` dimension-6 SMEFT.)
7. **R. Alonso, E. E. Jenkins, A. V. Manohar, and M. Trott**, "Renormalization Group Evolution of the Standard Model Dimension Six Operators III: Gauge Coupling Dependence and Phenomenology," *JHEP* **04**, 159 (2014), [arXiv:1312.2014]. (Exact `N_g`-dependent real parameter count `2499` for `N_g = 3`.)
8. **B. Henning, X. Lu, T. Melia, and H. Murayama**, "2, 84, 30, 993, 560, 15456, 11962, 261485, ...: Higher dimension operators in the SM EFT," *JHEP* **08**, 016 (2017), [arXiv:1512.03433]. (Hilbert-series enumeration of SMEFT operators across dimensions and generations: `2/12` at `d = 5`, `84/3045` at `d = 6`.)
