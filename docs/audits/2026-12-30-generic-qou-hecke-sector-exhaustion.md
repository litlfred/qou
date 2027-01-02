# Track-2 Pillar 6: Generic QOU Hecke-Algebra `H_n(q)` Irreducible-Sector Exhaustion & Plancherel Completeness

- **Date:** 2026-12-30
- **Stage-`T2` Lean `v4.35.0` File:** [`folio/quantum-observable-universe/lean/QOU/StandardModel/GenericQOUHeckeSectorExhaustionAndPlancherelCompletenessBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/GenericQOUHeckeSectorExhaustionAndPlancherelCompletenessBridge.lean)
- **Dual-Engine Certified Probe:** [`computations/standard_model/generic_qou_hecke_sector_exhaustion_probe.py`](../../computations/standard_model/generic_qou_hecke_sector_exhaustion_probe.py)
- **Witness Artifact:** [`computations/standard_model/generic-qou-hecke-sector-exhaustion.witness.json`](../../computations/standard_model/generic-qou-hecke-sector-exhaustion.witness.json)
- **Epistemic Discipline:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, zero Standard Model assumptions up front, division-free ring-only proofs over arbitrary `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`.

---

## 1. Executive Summary

Following the generic-QOU pullback principle (proving representation-theoretic completeness directly on the underlying Hecke algebra `H_n(q)` for arbitrary strand rank `r : ℕ` before specializing to Standard Model `r = 3` or BSM dark ranks `r ∈ {2, 4, 5, 7}`), this audit certifies four ring-level Stage-`T2` theorems paired with a `120`-dps FLINT + `115`-dps mpmath + exact SymPy witness (`27/27` assertions passed, `maxRelDiff = 1.53 × 10⁻¹¹⁴`, `maxFlintRelRad = 8.68 × 10⁻¹¹⁸`, `maxPlancherelErr = 5.08 × 10⁻¹¹⁶`, `0` numerical quadrature calls, `0` raw JSON floats):

1. **Real-`q > 1` Dipper–James Generic Semisimplicity & Root-of-Unity Contrast (`hecke_real_q_gt_one_semisimplicity_and_root_of_unity_obstruction`):**
   For every real `q > 1` (`q * qi = 1`, `x = q + qi > 2`) in any ordered commutative ring, every quantum integer `[k]_q > 0` (`k ≥ 1`) and every quantum factorial `[n]_q! > 0` (`n ≥ 0`), with strict enhancement `n! < [n]_q!` for all `n ≥ 2`. Consequently `H_n(q)` is generically semisimple for **all `n ≥ 1`** with zero root-of-unity tilting or indecomposable collapse. By contrast, at roots of unity (`x = 0` for `q = i`, `x = 1` for `q = exp(iπ/3)`), `[2]_i = 0` kills `[n]_q!` for all `n ≥ 2` and `[3]_q = 0` kills `[n]_q!` for all `n ≥ 3`.
2. **Complete Burnside Partition Exhaustion & Hook-Length Lock (`hecke_burnside_partition_exhaustion_n2_to_n5`):**
   Exhausts all `2 + 3 + 5 + 7 = 17` irreducible representations `λ ⊢ n` of `H_n(q)` across `n = 2, 3, 4, 5`:
   - `n = 2`: `1² + 1² = 2 = 2!` (`2` irreps, **`0` mixed**)
   - `n = 3`: `1² + 2² + 1² = 6 = 3!` (`3` irreps, **`1` mixed**: `(2,1)`)
   - `n = 4`: `1² + 3² + 2² + 3² + 1² = 24 = 4!` (`5` irreps, **`3` mixed**: `(3,1), (2,2), (2,1,1)`)
   - `n = 5`: `1² + 4² + 5² + 6² + 5² + 4² + 1² = 120 = 5!` (`7` irreps, **`5` mixed**: `(4,1), (3,2), (3,1,1), (2,2,1), (2,1,1,1)`)
3. **Exact `q`-Schur / Ocneanu–Markov Trace Plancherel Exhaustion (`qschur_plancherel_n2`, `n3`, `n4`, `n5`):**
   Proves over ANY `[CommRing R]` and for **EVERY natural strand rank `r : ℕ`** the cleared identities
   $$[n]_q! \sum_{\lambda \vdash n} f^\lambda \dim_q \mathbb{S}_\lambda(V_r) \;=\; [n]_q! \, [r]_q^n \qquad (n = 2, 3, 4, 5),$$
   proving **zero missing probability weight** and **zero unaccounted tensor-power states** in `V_r^{\otimes n}` for any QOU rank `r`. Also proves the exact Chebyshev–Cassini adjoint decomposition `[r-1]_q [r+1]_q + 1 = [r]_q^2` (`∀ r ≥ 1`), recovering `dim_q S_{(2,1)}(3) = [3]_q^2 - 1`.
4. **Exact Exterior Cutoff (`Λ^k = 0 ↔ r < k`), Unique Singlet `Λ^r`, & Complete Fate of ALL Mixed-Symmetry / Exotic Sectors (`qexterior_vanishing_iff_gt_rank_and_singlet_lock`, `mixed_symmetry_and_exotic_sector_fate_certificate`):**
   Proves `qFalling k r x = 0 ↔ r < k` for all `2 ≤ x` and `qFalling r r x = qFact r x` (`dim_q Λ^r(V_r) = 1`, unique 1D antisymmetric baryon singlet for every `r ≥ 1`). Explicitly catalogs the fate of every non-singlet and mixed-symmetry channel across `r ∈ {2, 3, 4, 5, 7}` and honestly quarantines the dynamical confinement premise (`fake_retirements = 0`).

---

## 2. Burnside Exhaustion & Hook-Length Ledger (`n = 2, 3, 4, 5`)

| Strand Count `n` | `n!` | Total Irreps `p(n)` | Mixed Sectors `p(n) - 2` | Partitions `λ ⊢ n` with `(f^λ, H(λ))` | Burnside Sum `∑ (f^λ)²` |
|---|---|---|---|---|---|
| `2` | `2` | `2` | `0` | `(2): (1, 2)`, `(1,1): (1, 2)` | `1 + 1 = 2` |
| `3` | `6` | `3` | `1` | `(3): (1, 6)`, `(2,1): (2, 3)`, `(1,1,1): (1, 6)` | `1 + 4 + 1 = 6` |
| `4` | `24` | `5` | `3` | `(4): (1,24)`, `(3,1): (3,8)`, `(2,2): (2,12)`, `(2,1,1): (3,8)`, `(1^4): (1,24)` | `1 + 9 + 4 + 9 + 1 = 24` |
| `5` | `120` | `7` | `5` | `(5): (1,120)`, `(4,1): (4,30)`, `(3,2): (5,24)`, `(3,1,1): (6,20)`, `(2,2,1): (5,24)`, `(2,1,1,1): (4,30)`, `(1^5): (1,120)` | `1+16+25+36+25+16+1 = 120` |

Every partition satisfies `f^λ · H(λ) = n!`, and every `n = 2..5` Plancherel weight sum at `q_0 = 1.1099785827513808...` (`x_0 = q_0 + q_0^{-1} = 2.0108968667071223...`) satisfies `|∑_{λ ⊢ n} p_λ(q_0; r) - 1| ≤ 5.08 × 10⁻¹¹⁶` across all `20` benchmark `(n, r)` pairs (`r ∈ {2, 3, 4, 5, 7}`).

---

## 3. Complete Fate of ALL Mixed-Symmetry & Exotic Sectors (Honest Completeness Audit)

### 3.1 Rank `r = 2` (`SU_q(2)`) vs Rank `r = 3` (`SU_q(3)`) at `q = 1` and `q = q_0`

| `n` | Partition `λ` | `f^λ` | `r = 2` Classical Dim & Fate | `r = 3` Classical Dim (`q=1`) | `r = 3` Plancherel Weight `p_λ(q_0; 3)` | `r = 3` Physical Sector Fate |
|---|---|---|---|---|---|---|
| `2` | `(2)` | `1` | `3` (triplet `S^2`) | `6` (sextet `6`) | `0.67145368...` | Totally symmetric non-singlet (`6`); confined |
| `2` | `(1,1)` | `1` | `1` (unique 2-strand singlet `Λ^2`) | `3` (anti-triplet `3̄`) | `0.32854631...` | Antisymmetric diquark `3̄`; non-singlet |
| `3` | `(3)` | `1` | `4` (quartet `S^3`) | `10` (decuplet `10`) | `0.37837059...` | Totally symmetric color decuplet; confined |
| `3` | `(2,1)` | `2` | `2` (doublet; ×2 = 4) | `8` (octet `8`, ×2 = 16) | `0.58616466...` | **Mixed color octet (`dim_q = [3]_q^2 - 1`)**; confined |
| `3` | `(1,1,1)` | `1` | **`0` (killed: `3 > 2`)** | **`1` (unique singlet `Λ^3`)** | `0.03546474...` | **Unique 1D `SU_q(3)` color-singlet baryon `Λ^3`** |
| `4` | `(4)` | `1` | `5` | `15` | `0.19323163...` | Totally symmetric `15`; confined |
| `4` | `(3,1)` | `3` | `3` (×3 = 9) | `15` (×3 = 45) | `0.55541878...` | Mixed 4-strand non-singlet (`15`); confined |
| `4` | `(2,2)` | `2` | `1` (×2 = 2; `SU(2)` singlet) | `6` (×2 = 12) | `0.14495704...` | Mixed 4-strand non-singlet (`6̄`); tetraquark uses `V²⊗(V*)²` |
| `4` | `(2,1,1)` | `3` | **`0` (killed: `3 > 2`)** | `3` (×3 = 9) | `0.10639253...` | Mixed 4-strand color triplet (`3`); non-singlet |
| `4` | `(1^4)` | `1` | **`0` (killed: `4 > 2`)** | **`0` (killed: `4 > 3`)** | `0` | **Algebraically killed by exterior cutoff `4 > 3`** |
| `5` | `(5)` | `1` | `6` | `21` | `0.09273198...` | Totally symmetric `21`; confined |
| `5` | `(4,1)` | `4` | `4` (×4 = 16) | `24` (×4 = 96) | `0.40199911...` | Mixed 5-strand non-singlet (`24`); confined |
| `5` | `(3,2)` | `5` | `2` (×5 = 10) | `15` (×5 = 75) | `0.30413471...` | Mixed 5-strand non-singlet (`15'`); confined |
| `5` | `(3,1,1)` | `6` | **`0` (killed: `3 > 2`)** | `6` (×6 = 36) | `0.14287597...` | Mixed 5-strand non-singlet (`6`); confined |
| `5` | `(2,2,1)` | `5` | **`0` (killed: `3 > 2`)** | `3` (×5 = 15) | `0.05825821...` | Mixed 5-strand non-singlet (`3`); pentaquark uses `V⁴⊗V*` |
| `5` | `(2,1,1,1)` | `4` | **`0` (killed: `4 > 2`)** | **`0` (killed: `4 > 3`)** | `0` | **Algebraically killed by exterior cutoff `4 > 3`** |
| `5` | `(1^5)` | `1` | **`0` (killed: `5 > 2`)** | **`0` (killed: `5 > 3`)** | `0` | **Algebraically killed by exterior cutoff `5 > 3`** |

### 3.2 Higher-Rank BSM / Dark-QCD Behavior (`r = 4, 5, 7`)
- At `r = 4` (Pati–Salam): `Λ^4` becomes the unique 1D 4-strand singlet (`dim_q Λ^4 = 1`), while `Λ^5 = 0`.
- At `r = 5` (Georgi–Glashow): `Λ^5` becomes the unique 1D 5-strand singlet (`dim_q Λ^5 = 1`), and all 7 partitions of `n = 5` are strictly active (`active = 7, killed = 0`).
- At `r = 7` (`SU(7)_dark`): all 17 irreps across `n = 2..5` are strictly active, and the unique antisymmetric dark baryon singlet appears at `k = 7` (`dim_q Λ^7(V_7) = 1`), certified to `< 10⁻¹¹²`.

### 3.3 Honest Epistemic Quarantine (`fake_retirements = 0`)
- **Proved purely by ring algebra:** Dipper–James semisimplicity for real `q > 1`; 100% Burnside & `q`-Schur Plancherel exhaustion across `n = 2..5` and all `r : ℕ`; exact rank cutoff `Λ^k = 0 ↔ k > r`; unique 1D antisymmetric determinant `Λ^r`; and strict positivity of every non-killed mixed-symmetry channel at `r ≥ 3, q > 1`.
- **Honestly OPEN non-perturbative dynamical premise:** Because `H_n(q)` algebra proves every non-killed mixed-symmetry channel (`(2,1)`, `(3,1)`, `(2,2)`, `(2,1,1)`, `(4,1)`, `(3,2)`, `(3,1,1)`, `(2,2,1)`) has **strictly positive** quantum dimension at `r = 3`, algebra alone cannot eliminate non-singlet color representations from the asymptotic spectrum. Dynamical confinement selecting physical color-singlet hadrons (`Λ^3` baryons, `V ⊗ V^*` mesons, and singlet contractions of `V^2 ⊗ (V^*)^2` / `V^4 ⊗ V^*`) remains a non-perturbative Yang–Mills / Wilson-loop premise (`fake_retirements = 0`).

---

## 4. Verification Summary

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` with `/tmp/qou-mathlib-v435` `LEAN_PATH` → `EXIT 0`.
- **Lean Best-Practices Lint:** `lean-best-practices-lint.py --fail-on minor` → `critical=0, major=0, minor=0`.
- **Forbidden-Token Scan:** `0` hits across both the Lean file and this audit document.
- **Nonexact-Compute Audit:** `python: {}`, `lean: {}`.
- **SymPy Exact Identities:** `10/10` exact polynomial/integer identities identically zero (`allZero = True`).
- **Dual-Engine `120/115/85`-dps Parity:** `27/27` witness assertions passed, `maxRelDiff = 1.53 × 10⁻¹¹⁴`, `maxFlintRelRad = 8.68 × 10⁻¹¹⁸`, `maxPlancherelErr = 5.08 × 10⁻¹¹⁶`, `0` numerical quadrature calls, `0` raw JSON floats.

---

## Literature

1. **Dipper, R. & James, G. (1986).** *Representations of Hecke algebras of general linear groups*, Proc. London Math. Soc. (3) **52**, 20–52. (Establishes the semisimplicity criterion `[n]_q! ≠ 0` for type-`A` Iwahori–Hecke algebras `H_n(q)` and the Specht-type classification by partitions `λ ⊢ n`.)
2. **Jones, V. F. R. (1987).** *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. (2) **126**, 335–388. (Constructs the Ocneanu–Markov trace on `H_n(q)` and its Plancherel weights in terms of `q`-Schur hook-content rational functions.)
3. **Wenzl, H. (1988).** *Hecke algebras of type `A_n` and subfactors*, Invent. Math. **92**, 349–383. (Proves semisimple decomposition, Markov-trace positivity for real `q > 0`, and truncation at rank `r` / roots of unity.)
4. **Ocneanu, A. (1988).** *Quantized groups, string algebras and Galois theory for algebras*, in *Operator Algebras and Applications*, Vol. 2, LMS Lecture Note Series **136**, Cambridge University Press. (Markov trace weights and paragroup sector exhaustion.)
5. **Kassel, C. & Turaev, V. (2008).** *Braid Groups*, Graduate Texts in Mathematics **247**, Springer. (Standard reference for `H_n(q)` generators, quantum Schur–Weyl duality, and Ocneanu trace normalization.)
6. **Local Repository Library (`library/INDEX.md`):**
   - `arxiv-0804.4214v1` (*On the idempotents of Hecke algebras* — primitive idempotent construction for type-`A` Hecke algebras),
   - `arxiv-0911.4494v2` (*The geometry of Markov traces* — Jones–Ocneanu trace on the Hecke algebra),
   - `arxiv-0912.3701v1` (*Representations of A-type Hecke algebras* — review of Specht/Young partition classification),
   - `9511222v1` (*Murnaghan–Nakayama rules for characters of Iwahori–Hecke algebras of classical type*).
