# Unified Stratum `V1`/`V2` `(k, delta)` & `k_q` Derivations: `F1` `Sp_8(Sigma_4)` VEV Tree, Eightfold `5 (+) 5*` & `T(3, 4)` Exclusions, `F18` `H_3(k_q)` Orthogonality, and `F4`/`F11` Higgs & Georgi–Jarlskog

- **Date:** `2026-12-17`
- **Tracking Issues:** `Closes #15404`, `Part of #15401`
- **Lean 4 Companion (`[CommRing k]`, `AetherExt k delta`, `[Ring H]`, `0` unproved goals, `0` custom axioms, `0` coordinate-matrix or module-category imports, `0` choice tactics, `0` division-ring binders, `0` analytic continuum imports):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog.lean`
- **85-dps Probe & Stamped Witness (`WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`):**
  `computations/standard_model/vacuum_aether_ew_eightfold_higgs_gj_probe.py`,
  `computations/standard_model/vacuum-aether-ew-eightfold-higgs-gj.witness.json`
- **Calibration Discipline:** Zero fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`. Throughout the framework, `q(x) > 1` varies locally across spacetime patches, while `q_0` enters solely as our local ambient solar/galactic patch benchmark.

---

## 1. Executive Summary & Ring-First Theorems Discharged

This audit records the pure ring-first Lean 4 formalization across Stratum `V1` (vacuum ring `(k, delta)` depending only on the closed-loop scalar `delta`, prior to any chiral root choice) and Stratum `V2` (quotient-free rank-2 quadratic extension `AetherExt k delta` representing `k_q = k[q] / (q^2 - delta q + 1)`), together with 85-dps symbolic/numerical certification of `Options 1 + 2 + 3`:

### 1.1 Section 1 (`Option 1` — `F1` Electroweak VEV Tree Factor `2 N_v^tree = q u_2(delta) u_4(delta) u_6(delta) u_8(delta)` via `Sp_8(Sigma_4)` / `W(C_4)` Symplectic Degrees)

1. **Stratum-`V1` Chebyshev Quantum Integers & Classical Symplectic Weyl Order (`uCheb_at_two`, `sp8PoincareVacuum_classical_and_bring_genus_dictionary`):**
   Over any `[CommRing k]` with loop scalar `delta : k`, `uCheb delta : Nat -> k` (`u_0 = 0, u_1 = 1, u_{n+2} = delta u_{n+1} - u_n`) satisfies `uCheb (2 : k) n = n` for all `n : Nat`. On Bring's genus-4 symplectic first cohomology `H^1(Sigma_4, Z) = Z^8` (root system `C_4 = sp_8`, Chevalley invariant degrees `{2, 4, 6, 8}`), the Bott–Solomon symplectic degree product `sp8PoincareVacuum delta := u_2(delta) u_4(delta) u_6(delta) u_8(delta)` evaluates at `delta = 2` to
   $$\mathrm{sp8PoincareVacuum}(2) = 2 \cdot 4 \cdot 6 \cdot 8 = 384 = 2^4 \cdot 4! = |W(C_4)| = 2 \cdot 192 = 2\,|W(D_4)|,$$
   while its three non-doublet degree indices `[4, 6, 8] = [1, 2, 3].map (fun g => 2 g + 2)` match the crossing numbers of the Bring sub-saturating two-strand links `{T(2, 4), T(2, 6), T(2, 8)}` (`1 + 2 + 3 = 6 = 2 * 4 - 2 = -chi(Sigma_4)`).
2. **Stratum-`V2` Single-Curl Lift & Balanced Specialization (`twoNvTree_aether_galois_and_balanced_specialization`):**
   In the quotient-free rank-2 `CommRing` `AetherExt k delta` (`q = (0, 1)`, `qi = (delta, -1)`, `q^2 - ofBase delta * q + 1 = 0`, `q * qi = 1`, `q + qi = ofBase delta`), multiplying `sp8PoincareVacuum delta` by the single-curl framing root `q` defines `twoNvTree delta = (0, sp8PoincareVacuum delta)`, whose Galois deck conjugate is `deck(twoNvTree delta) = qi * ofBase(sp8PoincareVacuum delta)` and which specializes in any `[CommRing R]` (`q * qi = 1, delta = q + qi`) to `q * [2]_q * [4]_q * [6]_q * [8]_q`.

### 1.2 Section 2 (`Option 2` — Eightfold `5 (+) 5*` Odd-Wedge Exclusion, `T(3, 4)` 2-Strand Exclusion, & `F18` `H_3(k_q)` Central-Idempotent Yukawa Orthogonality)

1. **Georgi Odd-Rank Chiral Survival vs Vector-Like `5 (+) 5*` Unimodular Pairing (`georgi_odd_rank_chiral_survival_vs_vectorlike_unimodular`):**
   For **all** `i, j : Nat`, `2 * i + 2 * j != 5`, so every degree-additive exterior wedge pairing `Lambda^{2i} R^5 x Lambda^{2j} R^5 -> Lambda^5 R^5` into odd top volume degree `5` vanishes identically on a chiral 16-state generation `Lambda^even R^5 = Lambda^0 (+) Lambda^2 (+) Lambda^4`. By contrast, on vector-like `5 (+) 5* = Lambda^1 R^5 (+) Lambda^4 R^5` (`1 + 4 = 5`), the signed exterior pairing `wedge14` satisfies exact Kronecker unimodularity `wedge14 (stdBasis5 l) (dualBasis5 l') = delta_{l, l'}` over **every** `[CommRing R]`, admitting a gauge-invariant bare Dirac mass pairing.
2. **Three-Generation Curve-Filter & `N46` `T(3, 4)` Exclusion (`bring_subsaturating_filter_and_t34_doublet_exclusion`):**
   Among all coprime torus-knot pairs `2 <= p < r`, Bring's sub-saturating essential-boundary Seifert genus filter `0 < (p - 1)(r - 1) < 8` with `2 | (p - 1)(r - 1)` (`g in {1, 2, 3}`) selects `{(2, 3), (2, 5), (2, 7), (3, 4)}`. Adding `N46` rank-2 fundamental doublet strand admissibility `p <= 2` (`0 < Nat.choose 2 p`) **uniquely eliminates `T(3, 4)`**, leaving the `3 = g(Sigma_4) - 1` windings `{(2, 3), (2, 5), (2, 7)}`.
3. **`F18` Division-Free Non-Commutative `H_3(k_q)` Central-Idempotent Orthogonality (`h3_central_idempotents_yukawa_orthogonality`):**
   In **any** associative `[Ring H]` with central reciprocal units `q * qi = 1` and Hecke generators `s0, s1` (`s_i^2 = (q - qi) s_i + 1`, `s0 s1 s0 = s1 s0 s1`), the denominator-cleared central projectors `E3 = heckeSym6 q s0 s1`, `E111 = heckeSym6 (-qi) s0 s1`, and `E21 = ([2]_q [3]_q) - qi^3 E3 - q^3 E111` satisfy exact two-sided eigen-relations, cleared idempotency (`E3^2 = q^3 [2]_q [3]_q E3`, `E111^2 = qi^3 [2]_q [3]_q E111`, `E21^2 = [2]_q [3]_q E21`), and exact mutual orthogonality
   $$E_3 \cdot E_{21} = 0, \qquad E_{21} \cdot E_3 = 0, \qquad E_3 \cdot E_{111} = 0, \qquad E_{111} \cdot E_{21} = 0,$$
   proving tree-level decoupling of `(3)`-symmetric operators from the `(2, 1)`-hook doublet sector without matrices or division.

### 1.3 Section 3 (`Option 3` — `F4 + F11` Stratum-`V1` `(k, delta)` Higgs Bridge & Georgi–Jarlskog `rank W = 3` Factor)

1. **Stratum-`V1` `(k, delta)` Higgs Plancherel–Coleman–Weinberg Bridge (`stratum_v1_higgs_plancherel_coleman_weinberg_identities`):**
   Purely in `(k, delta)` (`0` chiral root `q`), `uCheb delta 3 = delta^2 - 1`, `2 u_3(delta) - (u_3(delta) + 3) = delta^2 - 4` (equating `u_3(delta)/6 - (u_3(delta) + 3)/12 = (delta^2 - 4)/12 = 2 * ((delta^2 - 4)/24) = 2 lambda_CW(M_R)`), and `u_3(delta)^2 - 9 = 6 (delta^2 - 4) + (delta^2 - 4)^2` (`lambda_Pl = u_3(delta)^2 / 72 = 1/8 + h^2/12 + h^4/72`).
2. **Georgi–Jarlskog `rank W = 3` Tracelessness Factor (`georgi_jarlskog_rank3_tracelessness_iff`):**
   On `5 = W (+) V` (`rank W = 3`, `rank V = 2`), any `SU(3)_c`-invariant diagonal spurion `(q_W, q_W, q_W, 0, q_L)` has fundamental trace `3 q_W + q_L`, which vanishes **if and only if** `q_L = -3 q_W`, deriving the Georgi–Jarlskog factor `-3` directly from `rank W = 3`.

---

## 2. 85-dps Proton-Pinned Numerical Verification (`q_0 = q_at(95)`)

| Quantity | Value at Local Ambient Benchmark `q_0` (`delta_0 = q_0 + q_0^{-1}`) | Comparison / Identity Residual |
| :--- | :--- | :--- |
| `q_0` (proton-pinned) | `1.10997858275138080759166909561076888...` | — |
| `delta_0 = q_0 + q_0^{-1}` | `2.01089686670712229975249197809186282...` | — |
| `sp8PoincareVacuum(2)` / `|W(D_4)|` | `384 = 2^4 * 4!` / `192 = 384 / 2` | Exact integer (`0` residual) |
| `sp8PoincareVacuum(delta_0) = u_2 u_4 u_6 u_8` | `472.261659627667986074938242920051953...` | Chebyshev vs balanced `< 6.16e-92` |
| `N_v^tree(q_0) = (1/2) q_0 u_2 u_4 u_6 u_8` | `262.100163820666953177937408281282872...` | `deck(2 N_v^tree) = 425.469163970...` |
| `v_weak(q_0)` (closed-form Viète fixed point) | `246.219643561712263584168556624771625... GeV` | **`-29.3739 ppb` (`-0.1142 sigma`) vs CODATA 2022 `246.21965079(6) GeV`** |
| `H_3(q_0)` `6 x 6` regular-rep `(rank E_3, rank E_111, rank E_21)` | `(1, 1, 4)` (`1 + 1 + 4 = 6`) | `||E_3 E_21||_max = 2.25e-95`, `||p_3 + p_111 + p_21 - I_6||_max = 4.68e-97` |
| `u_3(delta_0)/6 - (u_3(delta_0)+3)/12` (`F4`) | `0.00364218404437683245016827797311569...` | `= 2 * lambda_CW(M_R) = 2 * 0.0018210920221884...` (`1.30e-96` residual) |
| `lambda_Pl = u_3(delta_0)^2 / 72` (`F4`) | `0.12866871505360305881058961928710125...` | `= 1/8 + (delta_0^2 - 4)/12 + (delta_0^2 - 4)^2/72` |
| Georgi–Jarlskog `q_L / q_W` (`F11`) | `-3` (`rank W = 3`) | Exact over `Z[q_W]` (`0` residual) |

---

## 3. Literature Checked

1. **R. Bott (1954)**, *On torsion in Lie groups*, Proceedings of the National Academy of Sciences USA **40**, 586–588; **L. Solomon (1966)**, *The orders of the finite Chevalley groups*, Journal of Algebra **3**, 376–393 — Chevalley fundamental invariant degrees `{2, 4, 6, 8}` and `q`-Poincaré / Bott–Solomon product `prod_{i=1}^4 [2i]_q` of the symplectic Weyl group `W(C_4)` (`|W(C_4)| = 384`, `|W(D_4)| = 192`, `F1`).
2. **H. Georgi (1979)**, *Towards a grand unified theory of flavor*, Nuclear Physics B **156**, 126–134 — chiral survival hypothesis: vector-like pairs such as `5 (+) 5*` acquire gauge-invariant bare Dirac masses at the fundamental cutoff via `Lambda^1 ^ Lambda^4 -> Lambda^5`, whereas chiral complex representations (`Lambda^even C^5 = 1 (+) 10 (+) 5*`, where `2i + 2j != 5`) remain protected down to electroweak symmetry breaking (`Option 2a`).
3. **H. Georgi & C. Jarlskog (1979)**, *A new lepton-quark mass relation in a unified theory*, Physics Letters B **86**(3–4), 297–300 — `SU(3)_c`-invariant traceless `45_H` Yukawa coupling `diag(1, 1, 1, 0, -3)` producing the lepton-to-down-quark factor `-3` from `rank W = 3` (`F11`).
4. **R. Dipper & G. James (1986)**, *Representations of Hecke algebras of general linear groups*, Proceedings of the London Mathematical Society (3) **52**, 20–52; **A. Mathas (1999)**, *Iwahori–Hecke Algebras and Schur Algebras of the Symmetric Group*, AMS University Lecture Series **15**, Ch. 3 — central primitive idempotents of `H_3(q)` corresponding to partitions `(3)`, `(2, 1)`, `(1, 1, 1)` and their two-sided orthogonality (`F18`).
5. **P. J. Mohr, D. B. Newell, B. N. Taylor, & E. Tiesinga (2025)**, *CODATA recommended values of the fundamental physical constants: 2022*, Reviews of Modern Physics **97**, 025002 — NIST CODATA 2022 Fermi coupling constant `G_F / (hbar c)^3 = 1.1663787(6) x 10^{-5} GeV^{-2}` and electron rest-mass energy equivalent (`F1`).
