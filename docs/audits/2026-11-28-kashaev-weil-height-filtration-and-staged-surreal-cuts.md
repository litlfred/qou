# Kashaev Four-Scale Weil-Height / Mahler-Measure Filtration and Staged Surreal Lawvere Cuts (`4₁`)

**Date:** `2026-11-28`  
**Scope:** Follow-up to `#10024` (`FigureEightPachnerAndJetTranscendence.lean`) resolving (1) the exact algebraic and asymptotic relationship between the logarithmic house, logarithmic Mahler measure, absolute logarithmic Weil height, and typical Galois conjugate of the figure-eight Kashaev invariant $J_N(4_1)$, and (2) how staying out of $\mathbb{R}$ via Conway's surreal leader $\omega$ (`LaurentPolynomial R`) and staged categorical `LawvereCut`s (`StagedCut`, zero `Coev`) preserves both poles ($\omega^{+N}$), formal jets ($\omega^{-N}$), and $W_0$ vs $W_2$ complexity invariants.  
**Paired Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/Core/StagedSurrealLawvereCut.lean` (`0 sorry`, standard axioms `[propext, Classical.choice, Quot.sound]` only, `0` `[Field]` / `field_simp` hits in `base-ring-audit.py`, `0` transcendental tokens / transitive taint in `transcendental-boundary-audit.py`).  
**Paired 80-dps Proton-Pinned Probe & Witness:** `computations/probes/kashaev_weil_height_and_staged_cut_probe.py` (`WORK_DPS = 360`, `OUT_DPS = 80`, `q0Anchor = "proton"`, `probe-float64-guard --strict` clean) and `computations/probes/kashaev-weil-height-and-staged-cut-probe.witness.json` (`allPassed = true`, 5/5 assertions).

---

## 1. Exact Positivity, Integrality & Four-Scale Hierarchy of $J_N(4_1)$

### 1.1 Exact Cyclotomic Integrality and Universal Galois-Conjugate Positivity (`σ_r(J_N) ≥ 1`)

For every $N \ge 3$ and every primitive real cyclotomic embedding $(r, N) = 1$, $1 \le r < N/2$, let $c_{N,r} = 2\cos(2\pi r / N) \in (-2, 2)$ be a Galois conjugate of $c_{N,1} = \zeta_N + \zeta_N^{-1}$ in the maximal real subfield $\mathbb{Q}(\zeta_N)^+$ of degree $d_N = \varphi(N)/2$. Using the Dickson polynomials $C_j(c)$ (`QOU.Core.TarskiSignKashaev.dicksonC`, $C_j(q + q^{-1}) = q^j + q^{-j}$),

$$\sigma_r(J_N(4_1)) = J_N(4_1; e^{2\pi i r/N}) = \sum_{k=0}^{N-1} \prod_{j=1}^k \left(2 - C_j(c_{N,r})\right) = \sum_{k=0}^{N-1} \prod_{j=1}^k 4\sin^2\!\left(\frac{\pi r j}{N}\right) \in \mathbb{Z}[2\cos(2\pi/N)].$$

In `QOU/Core/StagedSurrealLawvereCut.lean` (§3), we machine-verify over any ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (zero `[Field]` binders):

1. **`one_le_kashaevFigureEight` & `one_lt_kashaevFigureEight`:** Whenever `dicksonC c (j + 1) ≤ 2` for $j < N - 1$, every summand is $\ge 0$ and the $k = 0$ empty product equals $1$, so **`1 ≤ kashaevFigureEight c N`** (and strictly `1 < kashaevFigureEight c N` for $N \ge 2, c < 2$). Across $N = 3 \dots 60$, the global minimum conjugate is $J_3(4_1) = 13 > 1$.
2. **`max_one_kashaevFigureEight_eq` & `prod_max_one_eq_prod_of_one_le`:** Because every Galois conjugate satisfies $\sigma_r(J_N) \ge 1$, the local Jensen factor $\max(1, |\sigma_r(J_N)|)$ (`MathlibExt/MahlerJensen.lean`: `mahlerMeasure_eq_leadingCoeff_mul_prod_roots`) equals $\sigma_r(J_N)$ identically ($\ln^+ \sigma_r(J_N) = \ln \sigma_r(J_N)$ at every Archimedean place, and $J_N$ is an algebraic integer so all non-Archimedean places have $v(\sigma_r(J_N)) \ge 0$). Therefore:
   - **Exact Positive Integer Field Norm:**
     $$\mathrm{Norm}_{\mathbb{Q}(\zeta_N)^+/\mathbb{Q}}\!\big(J_N(4_1)\big) = \prod_{\substack{1 \le r < N/2 \\ (r, N) = 1}} J_N(e^{2\pi i r/N}) \in \mathbb{Z}_{\ge 1},$$
     machine-proved over arbitrary `[CommRing R]` at $N = 3$ (`13`), $N = 4$ (`27`, `kashaevFigureEight_three_four`), $N = 5$ (`2096`, `kashaevFigureEight_five_norm` + `kashaevFigureEight_five_all_conjugates_gt_one`), and $N = 7$ (`1332731`, `kashaevFigureEight_seven_norm`), and dual-certified in our 360-dps probe by exact symbolic resultant over $\mathbb{Z}[c]$ (`N = 3..20`, 100% bit-exact match) and 360-dps rounding through the 275-digit prime norm at $p = 97$ (`max_norm_integrality_residual_through_p97 = 6.1851121661e-83 < 10^{-75}`).
   - **Exact Mahler-to-Weil Identity:** When $\mathbb{Q}(J_N(4_1)) = \mathbb{Q}(\zeta_N)^+$ (degree $d_N = \varphi(N)/2$), the minimal polynomial $P_{\min} \in \mathbb{Z}[X]$ is monic with Mahler measure $M(P_{\min}) = \mathrm{Norm}_{\mathbb{Q}(\zeta_N)^+/\mathbb{Q}}(J_N(4_1))$, logarithmic Mahler measure $m(J_N) = \ln \mathrm{Norm}(J_N)$, and **absolute logarithmic Weil height** ([bugeaud2004]):
     $$h_{\mathrm{Weil}}\!\big(J_N(4_1)\big) = \frac{m(J_N(4_1))}{\varphi(N)/2} = \frac{1}{\varphi(N)/2} \sum_{\substack{1 \le r < N/2 \\ (r, N) = 1}} \ln J_N(e^{2\pi i r/N}).$$

### 1.2 The Four Distinct Asymptotic Scales of $J_N(4_1)$ (Zagier 2010 + Yao–Knuth 1975 + Bettin–Drappeau 2022 + Aistleitner–Borda 2025)

A subtle conflation in naive height estimates is treating $h_{\mathrm{Weil}}(J_N)$ as $\Theta(N)$ like the maximal conjugate $r = 1$. Along the Euclidean continued-fraction expansion $r/N = [0; a_1, \dots, a_k]$ with partial-quotient sum $\Sigma_{\mathrm{CF}}(r/N) = \sum_{i=1}^k a_i$ and convergent denominators $1 = v_0 < v_1 < \dots < v_k = N$, Zagier's weight-$3/2$ quantum modularity ([zagier2010]) and Bettin–Drappeau's uniform reciprocity ([bettin-drappeau2019], *Math. Ann.* 382 (2022) Thms. 1–3 & §6 eq. `(6.12)`) decompose each conjugate as

$$\ln J_N(e^{2\pi i r/N}) = \frac{\mathrm{Vol}(4_1)}{2\pi}\,\Sigma_{\mathrm{CF}}(r/N) + \sum_{\ell=1}^k \frac{3}{2}\ln\!\left(\frac{v_\ell}{v_{\ell-1}}\right) + O\!\big(k(r/N)\big) = \frac{\mathrm{Vol}(4_1)}{2\pi}\,\Sigma_{\mathrm{CF}}(r/N) + \frac{3}{2}\ln N + O\!\big(k(r/N)\big),$$

where the weight-$3/2$ logarithmic sum **telescopes identically to $\frac{3}{2}\ln N$ for every conjugate** because $v_0 = 1$ and $v_k = N$. Combining this with Yao & Knuth ([yao-knuth1975], *PNAS* 72 (1975) 4720–4722), $\frac{1}{\varphi(N)}\sum_{(a,N)=1}\Sigma_{\mathrm{CF}}(a/N) = \frac{6}{\pi^2}(\ln N)^2 + O(\ln N(\ln\ln N)^2)$, and the 1-stable Lévy law ([bettin-drappeau2019]; [aistleitner-borda2025]) yields **four distinct asymptotic orders**:

| Invariant | Definition | Exact Asymptotic Formula ($N \to \infty$, e.g. $N = p$ prime) | Leading Constant (80-dps Witness Rounded) |
|---|---|---|---|
| **1. Logarithmic House** ($\ell^\infty$, $r = 1$) | $\ln \overline{|J_N(4_1)|} = \ln J_N(e^{2\pi i/N})$ | $\dfrac{\mathrm{Vol}(4_1)}{2\pi} N + \dfrac{3}{2}\ln N - \dfrac{1}{4}\ln 3 + \dfrac{11\pi}{36\sqrt{3}} N^{-1} + O(N^{-2})$ | $\dfrac{\mathrm{Vol}(4_1)}{2\pi} = 0.3230659472194505\dots$, $-\dfrac{1}{4}\ln 3 = -0.2746530721670274\dots$ |
| **2. Logarithmic Field Norm / Mahler Measure** | $m(J_N) = \ln \mathrm{Norm}_{\mathbb{Q}(\zeta_N)^+/\mathbb{Q}}(J_N)$ | $\dfrac{3\,\mathrm{Vol}(4_1)}{2\pi^3}\,\varphi(N)\,(\ln N)^2 + O\!\big(\varphi(N)\ln N(\ln\ln N)^2\big)$ | $\dfrac{3\,\mathrm{Vol}(4_1)}{2\pi^3} = 0.0982002725004232\dots$ |
| **3. Absolute Logarithmic Weil Height** ($\ell^1$ mean) | $h_{\mathrm{Weil}}(J_N) = \dfrac{m(J_N)}{\varphi(N)/2}$ | $\dfrac{3\,\mathrm{Vol}(4_1)}{\pi^3}\,(\ln N)^2 + O\!\big(\ln N(\ln\ln N)^2\big)$ | $\dfrac{3\,\mathrm{Vol}(4_1)}{\pi^3} = 0.1964005450008465\dots$ |
| **4. Typical Conjugate** (Galois median) | $\mathrm{median}_{(r,N)=1}\ln J_N(e^{2\pi i r/N})$ | $\dfrac{12}{\pi^2}\dfrac{\mathrm{Vol}(4_1)}{2\pi}\,\ln N \ln\ln N \,(1 + o(1))$ | $\dfrac{6\,\mathrm{Vol}(4_1)}{\pi^3} = 0.3928010900016930\dots$ |

> **Correction of 1-Loop Constant Normalization:** In `QOU/Transcendental/BraidKnotOctonion/KashaevCSigma.lean:74` (`cSigma_saddle : cSigma (5 * π / 6) = 1 / √√3`) and Bettin–Drappeau ([bettin-drappeau2019], Remark 3, $\delta_{4_1} = i\sqrt{3} \implies |\delta_{4_1}|^{-1/2} = 3^{-1/4}$), the exact 1-loop constant in $\ln J_N(4_1; e^{2\pi i/N})$ is **$-\frac{1}{4}\ln 3 = -\frac{1}{2}\ln\sqrt{3} = -0.2746530721670274\dots$** (NOT $-\frac{1}{2}\ln(3\sqrt{3}) = -\frac{3}{4}\ln 3 = -0.823959\dots$). Our probe confirms $\ln J_p(e^{2\pi i/p}) - \frac{\mathrm{Vol}(4_1)}{2\pi}p - \frac{3}{2}\ln p = -0.27325238\dots$ at $p = 397$, with $p \cdot (\text{rem} + \frac{1}{4}\ln 3) = 0.556075\dots \to \frac{11\pi}{36\sqrt{3}} = 0.55421647\dots$.

### 1.3 Representative Certified Witness Checkpoints (`WORK_DPS = 360`)

| $N$ | $d_N = \frac{\varphi(N)}{2}$ | Digits of $\mathrm{Norm}(J_N)$ | Exact $\mathrm{Norm}(J_N)$ (or prefix) | $\frac{\ln \overline{|J_N|}}{N}$ | $m(J_N) = \ln\mathrm{Norm}(J_N)$ | $h_{\mathrm{Weil}}(J_N)$ | $\frac{h_{\mathrm{Weil}}(J_N)}{N}$ | $\frac{h_{\mathrm{Weil}} - \frac{\mathrm{Vol}(4_1)}{2\pi}\overline{\Sigma}_{\mathrm{CF}}}{\ln N}$ |
|---:|---:|---:|---|---:|---:|---:|---:|---:|
| `3` | `1` | `2` | `13` | `0.85498312` | `2.56494936` | `2.56494936` | `0.85498312` | `1.45251563` |
| `4` | `1` | `2` | `27` | `0.82395922` | `3.29583687` | `3.29583687` | `0.82395922` | `1.44527247` |
| `5` | `2` | `4` | `2096` | `0.78428428` | `7.64778605` | `3.82389302` | `0.76477860` | `1.47262360` |
| `7` | `3` | `7` | `1332731` | `0.71701800` | `14.10274078` | `4.70091359` | `0.67155908` | `1.47499439` |
| `11` | `5` | `13` | `8395361885461` | `0.63068332` | `29.75870051` | `5.95174010` | `0.54106728` | `1.48507407` |
| `23` | `11` | `40` | `11288621766971198348...` | `0.51673382` | `89.92202883` | `8.17472989` | `0.35542304` | `1.49250594` |
| `47` | `23` | `106` | `22563990890516346454...` | `0.44035786` | `242.58520498` | `10.54718283` | `0.22440815` | `1.49536579` |
| `97` | `48` | `275` | `38402161999544391231...` | `0.39103716` | `632.25384415` | `13.17195509` | `0.13579335` | `1.49485212` |
| `199` | `99` | — | *(120-dps checkpoint)* | `0.36159915` | `1583.24929251` | `15.99241710` | `0.08036391` | `1.49666329` |
| `397` | `198` | — | *(120-dps checkpoint)* | `0.34498699` | `3743.39922185` | `18.90605668` | `0.04762231` | `1.50026490` |

**Implication for Diophantine Transcendence Measures ([mahler1932]; [bugeaud2004]):** Even though $h_{\mathrm{Weil}}(J_p)$ grows only polylogarithmically as $\frac{3\,\mathrm{Vol}(4_1)}{\pi^3}(\ln p)^2$ (so $\alpha_p = J_p(e^{2\pi i/p})^{1/p}$ has vanishing Weil height $h_{\mathrm{Weil}}(\alpha_p) = h_{\mathrm{Weil}}(J_p)/p = O((\ln p)^2/p) \to 0$!), $\alpha_p$ has algebraic degree $\le p(p-1)/2 = \Theta(p^2)$ while $|\alpha_p - \exp(\mathrm{Vol}(4_1)/(2\pi))| \asymp \frac{\ln p}{p}$ converges only polynomially rather than super-exponentially ($\exp(-c\,[\mathbb{Q}(\alpha_p):\mathbb{Q}]^2) \sim \exp(-c p^4)$). Thus cyclotomic Kashaev approximants alone cannot cross the Archimedean period-transcendence threshold without a new arithmetic cancellation mechanism.

---

## 2. Surreal Pole-Jet Algebra (`LaurentPolynomial R`) & Staged Categorical `LawvereCut`s Without `ℝ`

### 2.1 Why Staying Out of `ℝ` Restores Both Poles ($\omega^{+N}$) and Jets ($\omega^{-N}$)

`QOU/MassTheory/SurrealGradingPrune.lean` (`no_separation_of_standard`, `grade_blind_to_rationality`) proved a scope-(b) prune strictly about **collapsed standard reals** (`ℝ` has a single Archimedean class `ord_ω = 0`). When we refuse to apply `Coev` and evaluate the 2–3 Pachner 5-term pentagon inside `LaurentPolynomial R` (`R[T; T⁻¹]`, $T = \omega$, $T^{-1} = \varepsilon$) at the surreal infinitesimal shift $y = 1 - \omega^{-1} = 1 - T(-1)$ (`1 / (1 - y) = T(1) = ω`), all five Suslin arguments lie algebraically inside $R[T; T^{-1}]$ after clearing $x^N$:

- `pachnerLaurentPentagon_eq_T_mul_cleared` proves exact equality with `T N * clearedPachnerPentagon (P.map C) N (C x) (1 - T (-1))`.
- `pachnerLaurentPentagon_support_subset` proves all non-zero Conway grades lie in $[-N, +N]$.
- `pachnerLaurentPentagon_top_pole_leader` proves the **grade-$+N$ ($\omega^{+N}$) surreal pole leader** is `P.coeff N * (x ^ N - 1) * (1 - x) ^ N`.
- `pachnerLaurentPentagon_bottom_jet_leader` proves the **grade-$(-N)$ ($\omega^{-N} = \varepsilon^{+N}$) infinitesimal jet leader** is `(-1) ^ N * P.coeff N * (1 - x ^ N)`.
- `pachnerLaurentPentagon_pole_and_jet_nonvanishing` proves over `ℚ` at $x = 2$ that **both** extreme grades $+N$ and $-N$ are non-zero for every non-constant polynomial jet $P$, spanning $2N$ distinct Conway–Gonshor grades.

### 2.2 Resource-Graded Category `StagedCut` (`0 Coev`, `0 ℝ`) & $W_0$ vs $W_2$ Separation

In `QOU/Core/StagedSurrealLawvereCut.lean` (§2), `StagedCut` equips a tower `ℕ → QOU.Core.LawvereCut.Cut ℚ` with constructive brackets `(lo N, hi N)`, width `width N = hi N - lo N`, birthday `birthday N`, algebraic degree `algDegree N`, and stage logarithmic house `stageHeight N`:

1. **`cross_stage_ev`:** Proves `∀ M N, S.lo M ≤ S.hi N` directly from Lawvere `ev` + stage monotonicity (`max M N`), with **zero `Coev`**.
2. **`staged_liouville_rat_exclusion`:** Proves constructively over `ℤ` / `ℚ` that if $P \in \mathbb{Z}[X]$ ($\deg P \le d$) has $P_{\mathbb{Q}}(a_N) \neq 0$ (`a_N = p_N / q_N`) and $q_N^d L w_N < 1$, then **no rational root of $P$ can lie in $[a_N, b_N]$**.
3. **`no_hom_w0_to_w2`, `not_iso_w0_w2`, & `coev_collapse_erases_w0_w2_grading`:** Defines linear-distortion resource morphisms `StagedCut.Hom` (`Hom.id`, `Hom.comp`, `Iso`) and proves constructively that no morphism maps a sublinear/`O(\ln N)` $W_0$ torus-knot cut (`IsW0TorusClass`, exemplified in the witness by the trefoil $3_1$ with $\ln|J_N(3_1)| / \ln N \to 3/2$) into a linear-volume $W_2$ hyperbolic-knot cut (`IsW2HyperbolicClass`, exemplified by $4_1$ with $\ln J_N(4_1)/N \to \mathrm{Vol}(4_1)/(2\pi)$). Exhibiting `torusModelStagedCut` and `hyperbolicModelStagedCut` with identical rational intervals $[-1/(N+1), 1/(N+1)]$ proves that `Coev` point-collapse identifies them at $\{0\}$ while `StagedCut` keeps them non-isomorphic.

---

## 3. Claim Boundary Summary

| Claim | Status | Certified Artifacts |
|---|---|---|
| Surreal `LaurentPolynomial R` Pachner pentagon at $y = 1 - \omega^{-1}$ has exact top $\omega^{+N}$ pole leader & bottom $\omega^{-N}$ jet leader | **Machine-proved (`0 sorry`)** | `StagedSurrealLawvereCut.lean` (`pachnerLaurentPentagon_*`) |
| `StagedCut` cross-stage soundness, rational staged Liouville exclusion, $W_0 \not\to W_2$ non-isomorphism & `Coev` grading erasure | **Machine-proved (`0 sorry`, `0 Coev`, `0 ℝ`)** | `StagedSurrealLawvereCut.lean` (`StagedCut.*`) |
| Universal positivity $1 \le J_N(4_1; c)$ for bounded Dickson traces, algebraic Jensen equivalence $\max(1, \sigma_r) = \sigma_r$, and exact norms at $N = 3, 4, 5, 7$ (`13, 27, 2096, 1332731`) | **Machine-proved (`0 sorry`, `0 [Field]`)** | `StagedSurrealLawvereCut.lean` (`one_le_kashaevFigureEight`, `kashaevFigureEight_*_norm`) |
| Exact integer norms $\mathrm{Norm}(J_N(4_1)) \in \mathbb{Z}_{\ge 1}$ through 275-digit $p = 97$ + four-scale asymptotics ($h_{\mathrm{Weil}}(J_p) \sim \frac{3\,\mathrm{Vol}(4_1)}{\pi^3}(\ln p)^2$, 1-loop $-\frac{1}{4}\ln 3$, Zagier $3/2$ telescoping) | **Literature theorem + 360-dps / 80-dps certified** | `kashaev-weil-height-and-staged-cut-probe.witness.json` + [zagier2010], [yao-knuth1975], [bettin-drappeau2019], [aistleitner-borda2025] |
| Archimedean irrationality or transcendence of the number $\mathrm{Vol}(4_1) \in \mathbb{R}$ over $\mathbb{Q}$ / $\overline{\mathbb{Q}}$ | **Open (Kontsevich–Zagier period conjecture)** | Explicitly separated from proved formal/surreal-jet & staged-cut theorems |
