# All-Orders $N^{-k}$ Kashaev Saddle Expansion for $4_1$, Amphichiral Galois-Reflection Parity, and Generic Multi-Knot `StagedCut` Separation (`2026-11-28`)

## 1. Executive Summary & Verbatim Provenance

This audit documents the formal Lean 4 architecture and 220-dps / 80-dps symbolic-numerical certification addressing three foundational questions on knot-invariant asymptotics and surreal/Lawvere cut complexity in Quantum Observable Universe (QOU):

1. **Explicit All-Orders $N^{-k}$ Saddle Expansion for $\ln J_N(4_1; e^{2\pi i/N})$ (`k = 1..9`):** Replaces heuristic bare `$O(N^{-1})$` remainders with the exact Poincaré saddle series derived from first principles via Euler–Maclaurin summation and Gaussian Wick cumulants at the geometric saddle $x_* = 5/6$:
   $$\ln J_N(4_1; e^{2\pi i/N}) = \frac{\mathrm{Vol}(4_1)}{2\pi}\,N + \frac{3}{2}\ln N - \frac{1}{4}\ln 3 + \sum_{k=1}^{K} \omega_k(4_1)\,N^{-k} + O\!\left(N^{-(K+1)}\right),$$
   certifying exact closed-form algebraic-period loop coefficients $\omega_k(4_1) = r_k\left(\frac{\pi}{\sqrt{3}}\right)^k$ ($r_k \in \mathbb{Q}_{>0}$) and unlogged Garoufalidis–Zagier / Dimofte–Garoufalidis coefficients $D_k \in \mathbb{Q}_{>0}$ (`11/72, 697/10368, 724351/11197440, ...`) through $k = 9$. Purely numerical 24-point Vandermonde/Richardson extraction on $N \in \{250, 275, \dots, 825\}$ at `WORK_DPS = 220` agrees with the exact symbolic $\omega_1(4_1) \dots \omega_8(4_1)$ to relative error $\le 2.1118031406 \times 10^{-16}$ (`7.48e-36` at $k = 1$), and at $N = 600$ the 8-loop truncation reduces $|\ln J_{600}(4_1) - S_{\le 8}(600)|$ to **`9.07669204381873073e-20`**.
2. **Exact Resolution of Amphichiral Parity (`OhtsukiTowerBarParity` & `QuadThree ℚ`):** Resolves why $\omega_{2m}(4_1) \neq 0$ in the single-saddle root-of-unity log-expansion ($\omega_2(4_1) = \frac{2\pi^2}{27} > 0$, matching `OhtsukiTowerBarParity.lean` and `OhtsukiKappaFormal.lean`), while formalizing both:
   - **Conjugate-saddle odd-series vanishing** (`even_saddle_cumulant_zero_of_symm` and `amphichiral_conjugate_saddle_split` on `PowerSeries ℚ`): under $q \mapsto q^{-1}$ ($\hbar = \frac{2\pi i}{N} \mapsto -\hbar$), the dominant geometric saddle $\sigma_+ = e^{i\pi/3}$ maps to its distinct complex-conjugate saddle $\sigma_- = e^{-i\pi/3}$, so even powers vanish identically in the antisymmetric conjugate-saddle difference $\Phi^{(\sigma_+)}(\hbar) - \Phi^{(\sigma_-)}(\hbar)$ while odd powers vanish in $\Phi^{(\sigma_+)}(\hbar) + \Phi^{(\sigma_-)}(\hbar)$.
   - **Single-saddle trace-field Galois parity** (`omega41Quad_galois_parity` on `QuadThree ℚ`): under the trace-field Galois involution $\tau(\sqrt{3}) = -\sqrt{3}$ of $\mathbb{Q}(\sqrt{-3})^+ = \mathbb{Q}$ vs $\mathbb{Q}(\sqrt{3})$, $\tau(\omega_k(4_1)/\pi^k) = (-1)^k (\omega_k(4_1)/\pi^k)$. Every **even** rung $k = 2m$ has **zero $\sqrt{3}$-irrational component** ($\omega_{2m}(4_1) \in \mathbb{Q}_{>0}\cdot \pi^{2m}$, feeding the real bar-even volume channel of `OhtsukiTowerBarParity`), whereas every **odd** rung $k = 2m+1$ has **zero rational component** ($\omega_{2m+1}(4_1) \in \mathbb{Q}_{>0}\cdot \sqrt{3}\pi^{2m+1}$, feeding the bar-odd channel).
3. **Rigorous Three-Tier Growth Hierarchy & Generic Multi-Knot `StagedCut` Separation (`0 sorry`, `0 ℝ`):** Formalizes `CrudeLogGrowth`, `SaddleAsymptoticEquiv`, and `PoincareAllOrdersJet` constructively over `ℚ` (proving constructive uniqueness of `(V, c₀)` and of every loop coefficient $\omega_k$, $k \ge 1$), and proves `no_bounded_hom_of_strict_slope_gap` + `five_canonical_knots_pairwise_nonisomorphic` separating the five canonical QOU knots/links $3_1 < 4_1 < 5_2 < 5^2_1 < B_3$ in the category of unit-rate `GenericKnotStagedCut` pro-objects, together with the bounded-degree Liouville–Mahler refinement criterion `AdmitsBoundedDegreeRefinement` and `no_rat_point_of_not_admits_deg_one`.

### Authoritative Artifact Trio

| Surface | Path | Status |
|---|---|---|
| Lean 4 formalization (`0 sorry`, `pure`, `0` `[Field]`/`field_simp`) | `folio/quantum-observable-universe/lean/QOU/Core/AllOrdersSaddleAndGenericKnotCuts.lean` | Compiled, standard axioms `[propext, Classical.choice, Quot.sound]` only |
| Pre-registered 220-dps / 80-dps probe (`0` `float64`) | `computations/probes/all_orders_kashaev_saddle_and_knot_cuts_probe.py` | Clean (`probe-float64-guard.py --strict`) |
| Proton-pinned witness (`q0Anchor = "proton"`, 5/5 assertions) | `computations/probes/all-orders-kashaev-saddle-and-knot-cuts-probe.witness.json` | `allPassed = true` |

---

## 2. First-Principles Derivation & Certification of $\omega_1(4_1) \dots \omega_9(4_1)$ and $D_1 \dots D_9$

### 2.1 Euler–Maclaurin + Gaussian Saddle Wick Expansion at $x_* = 5/6$

For the figure-eight knot $4_1$, Habiro's cyclotomic evaluation at $\zeta_N = e^{2\pi i/N}$ gives the positive real sum
$$J_N(4_1; e^{2\pi i/N}) = \sum_{m=0}^{N-1} \prod_{j=1}^{m} \left(4\sin^2\frac{\pi j}{N}\right) = \sum_{m=0}^{N-1} \exp\!\left(\sum_{j=1}^{m} g\!\left(\frac{j}{N}\right)\right), \qquad g(x) = 2\ln(2\sin(\pi x)).$$
Applying the all-orders Euler–Maclaurin summation formula to the inner exponent around the unique interior maximum $x_* = 5/6$ ($g(5/6) = 0$, $g'(5/6) = -2\pi\sqrt{3} < 0$), with local coordinate $u = m/N - 5/6 = y\,\varepsilon$ ($\varepsilon = N^{-1/2}$) and shifted density
$$f(5/6 + u) = g(5/6 + u) = 2\ln\!\left(\cos(\pi u) - \sqrt{3}\sin(\pi u)\right) = -2\pi\sqrt{3}\,u^2 + \frac{8\pi^3\sqrt{3}}{9}\,u^3 - \frac{4\pi^4}{3}\,u^4 + \cdots,$$
yields the exact formal perturbation series in $t_N = N^{-1} = \varepsilon^2$ by integrating against the Gaussian measure $\int_{-\infty}^{\infty} e^{-\pi\sqrt{3}\,y^2} y^{2r}\,dy = \frac{(2r)!}{r!\,(4\pi\sqrt{3})^r} 3^{-1/4}$:
$$\sum_{j=1}^{m} g\!\left(\frac{j}{N}\right) = N\frac{\mathrm{Vol}(4_1)}{2\pi} + \frac{1}{2}\ln N + \frac{1}{2}g(x) + \sum_{r=1}^{\infty} \frac{B_{2r}}{(2r)!} N^{1-2r} g^{(2r-1)}(x) + C_{\mathrm{EM}},$$
where $C_{\mathrm{EM}}$ supplies the exact 1-loop constant $\ln N - \frac{1}{4}\ln 3$ (total logarithmic prefactor $\frac{3}{2}\ln N - \frac{1}{4}\ln 3$, matching `KashaevCSigma.lean`). Taking the formal logarithm $\ln Z^{\mathrm{pert}}(N^{-1}) = \sum_{k=1}^{\infty} \omega_k(4_1)\,N^{-k}$ separates connected Wick cumulants $\omega_k(4_1)$ from disconnected Garoufalidis–Zagier / Dimofte–Garoufalidis partition coefficients $Z^{\mathrm{pert}}(N^{-1}) = 1 + \sum_{k=1}^{\infty} D_k \left(\frac{2\pi}{\sqrt{3}N}\right)^k$.

### 2.2 Exact Symbolic & Verbatim 80-dps Table of $\omega_k(4_1)$ and $D_k(4_1)$ ($k = 1..9$)

| Loop order $k$ | Closed-form $\omega_k(4_1)$ | $r_k = \frac{\omega_k(4_1)}{(\pi/\sqrt{3})^k}$ | Unlogged GZ/DG $D_k$ | $\tau(\sqrt{3})=-\sqrt{3}$ sign | Verbatim 80-dps value of $\omega_k(4_1)$ |
|---:|---|---|---|---|---|
| $1$ | $\dfrac{11\sqrt{3}\,\pi}{108}$ | $\dfrac{11}{36}$ | $\dfrac{11}{72}$ | $-1$ ($\sqrt{3}$-odd) | `0.55421647240489989879263502316843647375346468691722628697968706359081541645527480` |
| $2$ | $\dfrac{2\pi^2}{27}$ | $\dfrac{2}{9}$ | $\dfrac{697}{10368}$ | $+1$ ($\sqrt{3}$-free) | `0.73108180748810063843218451850934452854175551164746597232691476860889220906808928` |
| $3$ | $\dfrac{1081\sqrt{3}\,\pi^3}{21870}$ | $\dfrac{1081}{2430}$ | $\dfrac{724351}{11197440}$ | $-1$ ($\sqrt{3}$-odd) | `2.6545270569495453476090155781598993449320272977588591902777138759549834335083955` |
| $4$ | $\dfrac{98\pi^4}{729}$ | $\dfrac{98}{81}$ | $\dfrac{278392949}{3224862720}$ | $+1$ ($\sqrt{3}$-free) | `13.094774926381671946736834847041290675546369541732745302831070260928866714360858` |
| $5$ | $\dfrac{110011\sqrt{3}\,\pi^5}{688905}$ | $\dfrac{110011}{25515}$ | $\dfrac{244284791741}{1625330810880}$ | $-1$ ($\sqrt{3}$-odd) | `84.642165605038443527528313029247471616689573338166951784595164863933641519905274` |
| $6$ | $\dfrac{207892\pi^6}{295245}$ | $\dfrac{207892}{10935}$ | $\dfrac{1140363907117019}{3510714551500800}$ | $+1$ ($\sqrt{3}$-free) | `676.94667896410503149278186109769472003015660332207130715582723083690918297895602` |
| $7$ | $\dfrac{32729683\sqrt{3}\,\pi^7}{26572050}$ | $\dfrac{32729683}{328050}$ | $\dfrac{212114205337147471}{252771447708057600}$ | $-1$ ($\sqrt{3}$-odd) | `6443.5688635499864954044092377152720572795242071764189657482531250526352352012021` |
| $8$ | $\dfrac{139418294\pi^8}{18600435}$ | $\dfrac{139418294}{229635}$ | $\dfrac{367362844229968131557}{145596353879841177600}$ | $+1$ ($\sqrt{3}$-free) | `71120.638137046042830428956925194041022861647942535813234847260576038911721513177` |
| $9$ | $\dfrac{860118209659\sqrt{3}\,\pi^9}{49718962755}$ | $\dfrac{860118209659}{204604785}$ | $\dfrac{44921192873529779078383921}{5189054052277539569664000}$ | $-1$ ($\sqrt{3}$-odd) | `893193.52095156335751115632575846348837588231816610213519036216327419939152138676` |

### 2.3 Independent 220-dps Numerical Verification (Truncation Remainder + 24-Point Richardson)

1. **Order-by-Order Truncation Decay (`N = 60, 100, 200, 300, 400, 600`):**
   Defining $S_{\le K}(N) = \frac{\mathrm{Vol}(4_1)}{2\pi}N + \frac{3}{2}\ln N - \frac{1}{4}\ln 3 + \sum_{k=1}^K \omega_k(4_1) N^{-k}$, the exact remainder $|\ln J_N(4_1) - S_{\le K}(N)|$ collapses across truncation orders $K = 1 \dots 8$:
   - At $N = 200$: drops from `1.86173209207727545e-5` ($K = 1$) to **`1.87786552107039013e-15`** ($K = 8$);
   - At $N = 400$: drops from `4.61125823186259351e-6` ($K = 1$) to **`3.53212598787457071e-18`** ($K = 8$), with $400^9(\ln J_{400} - S_{\le 8}(400)) = 925925.634965\dots$ matching $\omega_9(4_1) = 893193.520951\dots$ within the next-loop $O(\omega_{10}/(400\,\omega_9)) \approx 3.66\%$ term;
   - At $N = 600$: $|\ln J_{600} - S_{\le 8}(600)| =$ **`9.07669204381873073e-20`**, with relative difference from $\omega_9(4_1)/600^9$ equal to `0.0241021789519`.
2. **Purely Numerical 24-Point Vandermonde / Neville–Richardson Extraction (`N = 250..825`):**
   Solving the $24 \times 24$ Vandermonde system on pure 220-dps evaluations of $\ln J_N(4_1)$ with zero knowledge of the symbolic formula recovers $\omega_1 \dots \omega_8(4_1)$ to:
   - $k = 1$: `rel_error = 7.47912232682e-36` (`abs_error = 4.14505279265e-36`)
   - $k = 2$: `rel_error = 7.21847610431e-32` (`abs_error = 5.27729655765e-32`)
   - $k = 3$: `rel_error = 1.2061717198e-28` (`abs_error = 3.20181546553e-28`)
   - $k = 4$: `rel_error = 9.40660607872e-26` (`abs_error = 1.23177389422e-24`)
   - $k = 5$: `rel_error = 3.98479444718e-23` (`abs_error = 3.37281631501e-21`)
   - $k = 6$: `rel_error = 1.03320029121e-20` (`abs_error = 6.99421505836e-18`)
   - $k = 7$: `rel_error = 1.77088447221e-18` (`abs_error = 1.14108160461e-14`)
   - $k = 8$: `rel_error = 2.1118031406e-16` (`abs_error = 1.50192786979e-11`).

---

## 3. Resolution of Amphichiral Parity: Conjugate-Saddle Vanishing vs Single-Saddle Galois Parity

A natural question is whether amphichirality $J_N(4_1; q^{-1}) = J_N(4_1; q)$ forces $\omega_{2m}(4_1) = 0$ in $\ln J_N(4_1; e^{2\pi i/N})$. Both QOU's existing formal Ohtsuki modules (`QOU/Nuclear/OhtsukiTowerBarParity.lean` and `QOU/BringsSurface/OhtsukiKappaFormal.lean`, which record $\kappa_2(4_1) = \frac{2\pi^2}{27} \neq 0$) and the 220-dps computation above (`rel_error = 7.22e-32` against $\frac{2\pi^2}{27}$) prove that **$\omega_{2m}(4_1) > 0$ is strictly non-zero at the single dominant saddle $\sigma_+ = e^{i\pi/3}$**, and pin down the exact two-part mechanism:

1. **Conjugate-Saddle Exchange under $\hbar \mapsto -\hbar$ (`amphichiral_conjugate_saddle_split`):**
   On the $A$-polynomial curve of $4_1$, complex conjugation / inversion $q = e^{\hbar} \mapsto q^{-1} = e^{-\hbar}$ ($\hbar = \frac{2\pi i}{N}$) exchanges the geometric saddle $\sigma_+ = e^{i\pi/3}$ ($\mathrm{Vol} = +2.02988\dots$) with its **distinct** conjugate saddle $\sigma_- = e^{-i\pi/3}$ ($\mathrm{Vol} = -2.02988\dots$):
   $$\Phi^{(\sigma_-)}(N^{-1}) = \Phi^{(\sigma_+)}(-N^{-1}).$$
   Consequently:
   - In any **antisymmetric conjugate-saddle observable** $\Phi^{(\sigma_+)} - \Phi^{(\sigma_-)}$ (or any formal odd series `reflectSeries F = -F` around an amphichiral fixed point such as $q = 1$, where $J(4_1; e^{-h}) = J(4_1; e^{h})$ is strictly even in $h$), **all even cumulants vanish identically** (`even_saddle_cumulant_zero_of_symm`).
   - Conversely, in the symmetric conjugate-saddle sum $\Phi^{(\sigma_+)} + \Phi^{(\sigma_-)}$, **all odd cumulants vanish identically** (`odd_saddle_cumulant_zero_of_even`).
2. **Single-Saddle Trace-Field Galois Parity (`omega41Quad_galois_parity`):**
   At the single dominant root-of-unity saddle $\sigma_+$, the local potential $f_s(u) = 2\ln(\cos(\pi u) - s\sin(\pi u))$ ($s = \sqrt{3}$) satisfies the combined reflection-Galois symmetry $f_{-s}(-u) = f_s(u)$. Sending $N \mapsto -N$ simultaneously sends $s \mapsto -s$, forcing exact Galois parity in $\mathbb{Q}(\sqrt{3})$:
   $$\tau\!\left(\frac{\omega_k(4_1)}{\pi^k}\right) = (-1)^k \frac{\omega_k(4_1)}{\pi^k}, \qquad \tau(a + b\sqrt{3}) = a - b\sqrt{3}.$$
   Therefore:
   - **Even rungs $k = 2m$ are purely rational multiples of $\pi^{2m}$ ($\sqrt{3}$-free, $\omega_{2m} \in \mathbb{Q}_{>0}\pi^{2m}$):** Under the imaginary Chern–Simons continuation $N^{-1} \mapsto \frac{\hbar}{2\pi i} = \frac{t}{2\pi i}$, $(i)^{-2m} = (-1)^m$ is real, so $\omega_{2m}$ feeds the **real bar-even volume shift** (`OhtsukiTowerBarParity`: $\mathrm{Im}((it)^{2m}\kappa_{2m}) = 0$).
   - **Odd rungs $k = 2m+1$ are purely $\sqrt{3}$-irrational multiples of $\pi^{2m+1}$ ($\omega_{2m+1} \in \mathbb{Q}_{>0}\sqrt{3}\pi^{2m+1}$):** Under $N^{-1} \mapsto \frac{t}{2\pi i}$, $(i)^{-(2m+1)}$ is purely imaginary, feeding the **bar-odd Chern–Simons phase channel** (while at the real positive cyclotomic point $\zeta_N = e^{2\pi i/N}$ where $N \in \mathbb{N}_{>0}$ is real, both sub-towers add positively inside $\ln J_N(4_1) \in \mathbb{R}_{>0}$!).
   - Furthermore, `omega41Quad_k1_sq_rel_k2` proves over `QuadThree ℚ` (with zero `[Field]` binders) the exact 1-loop/2-loop relation $288\,\omega_1(4_1)^2 = 121\,\omega_2(4_1) \cdot \pi^0$ (`288 * (11√3/108)² = 288 * 363 / 11664 = 121 * (2/27)`), matching `OhtsukiKappaFormal.kappa_relation_formal`.

---

## 4. Three-Tier Growth Hierarchy & Generic Multi-Knot `StagedCut` Separation (`0 ℝ`)

### 4.1 Three-Tier Constructive Growth Hierarchy (`AllOrdersSaddleAndGenericKnotCuts.lean` §1)

To eliminate informal `"grows exponentially like"` prose without importing `ℝ`, `Real.log`, or `Filter.Tendsto`, §1 defines three progressively sharper constructive predicates on rational stage log-observables $L : \mathbb{N} \to \mathbb{Q}$:

1. **Tier 1 — `CrudeLogGrowth L volLo volHi`:** Two-sided linear slope bracket `volLo * N - errLo N ≤ L N ≤ volHi * N + errHi N` up to constructive sublinear rational error (`IsSublinearRat`: $\forall \varepsilon \in \mathbb{Q}_{>0}, \exists M_0, \forall N \ge M_0, f(N) \le \varepsilon N$). Captures leading hyperbolic volume bounds uniformly across knots whose 1-loop torsion $O(\ln N)$ differs.
2. **Tier 2 — `SaddleAsymptoticEquiv L V p logSeq c₀`:** Sharp 1-loop saddle law $|L(N) - (V N + p\,\mathrm{logSeq}(N) + c_0)| \le C / N$. Theorem `SaddleAsymptoticEquiv.unique_slope_and_const` proves constructively that $(V, c_0)$ is uniquely pinned by $L$, and `SaddleAsymptoticEquiv.toCrudeLogGrowth` proves Tier 2 $\implies$ Tier 1 whenever $|\mathrm{logSeq}|$ is sublinear.
3. **Tier 3 — `PoincareAllOrdersJet L V p logSeq c₀ ω`:** Arbitrary-order Poincaré expansion $\forall K \in \mathbb{N}, \exists C_K, N_K, \forall N \ge \max(1, N_K), |L(N) - (V N + p\,\mathrm{logSeq}(N) + c_0 + \sum_{k=1}^K \omega_k N^{-k})| \le C_K / N^{K+1}$. Theorem `PoincareAllOrdersJet.toSaddleAsymptoticEquiv` proves Tier 3 $\implies$ Tier 2 ($K = 0$), and theorem **`PoincareAllOrdersJet.unique_jet_coeffs`** proves by constructive induction on $K$ that **every loop coefficient $\omega_k$ ($k \ge 1$) is uniquely determined**.

### 4.2 Generic Multi-Knot `StagedCut` Separation (`3_1 < 4_1 < 5_2 < 5^2_1 < B_3`)

Section §3 defines `GenericKnotStagedCut` and unit-rate morphisms `UnitRateHom K₁ K₂` (`UnitRateHom.id`, `UnitRateHom.comp`, `UnitRateIso`) permitting arbitrary bounded colour lag $\mathrm{reindex}(N) \le N + \mathrm{lagD}$ and arbitrary sublinear $o(N)$ house overhead (including $O(\ln N)$ 1-loop Reidemeister torsion differences).

- **Theorem `no_bounded_hom_of_strict_slope_gap`:** Whenever `K₁.volHi < K₂.volLo`, `UnitRateHom K₁ K₂ → False` (`0 sorry`, `0 ℝ`, `0 Coev`).
- **Theorem `five_canonical_knots_pairwise_nonisomorphic`:** Certifies both $\forall i < j \in \mathrm{Fin}\,5, \neg\mathrm{Nonempty}(\mathrm{UnitRateHom}(K_i, K_j))$ and $\forall i \neq j, \neg\mathrm{Nonempty}(\mathrm{UnitRateIso}(K_i, K_j))$ across the five canonical QOU knots/links certified at 80 dps in the witness:

| Index | Knot / Link | Certified Bracket $[V^-, V^+] \subset \mathbb{Q}$ | Verbatim 80-dps Hyperbolic Volume $\mathrm{Vol}(K)$ |
|---:|---|---|---|
| `0` | Trefoil $3_1$ ($W_0$ torus base) | $[0, 0]$ | `0.0` |
| `1` | Figure-Eight $4_1$ | $[202/100,\,203/100]$ | `2.0298832128193072500424051085490405718833786150605995840349782135531949525164880` |
| `2` | Three-Twist $5_2$ | $[282/100,\,283/100]$ | `2.8281220883307831627638988092766349427709813173006494770435203272588025483224716` |
| `3` | Whitehead Link $5^2_1$ ($4G$) | $[366/100,\,367/100]$ | `3.6638623767088760602184140597295364430965974971266885370659924784870520791050191` |
| `4` | Borromean Rings $B_3$ ($8G$) | $[732/100,\,733/100]$ | `7.3277247534177521204368281194590728861931949942533770741319849569741041582100382` |

### 4.3 Bounded-Degree Refinement Criterion (`AdmitsBoundedDegreeRefinement`)

For any `StagedCut` with rational lower-endpoint denominators $S.\mathrm{lo}(N) = p_N / q_N$ ($q_N > 0$), `AdmitsBoundedDegreeRefinement S pSeq qSeq d₀` captures the exact Liouville–Mahler survival condition for degree-$\le d_0$ rational/algebraic candidates (`1 ≤ q_N^{d₀} * (L * S.width N)` whenever $P(S.\mathrm{lo}(N)) \neq 0$). Theorem `no_rat_point_of_not_admits_deg_one` proves constructively (`0 ℝ`) that `¬ AdmitsBoundedDegreeRefinement S pSeq qSeq 1` excludes **every** rational number $r \in \mathbb{Q}$ from $\bigcap_N S_N$ (`∀ r : ℚ, ¬ S.InAllStages r`).

---

## 5. Proton-Pinned QOU Scale Bridge (`q0Anchor = "proton"`, 80 dps) & Claim Boundaries

At the strictly proton-pinned fundamental scale (`q_at(220)`, zero fitting, zero muon-pin columns per `2026-11-28` owner ruling):
- `q0_proton_80dps` = `1.1099785827513808075916690956107688798744991218735787360728142401817989635744830`
- `hbar_q0 = ln(q0_proton)` = `0.10434072031951951231590627997307239705374428082898430325086225895200129757583535`
- 2-term bar-even volume sub-tower $-\hbar_{q_0}^2 \omega_2(4_1) + \hbar_{q_0}^4 \omega_4(4_1)$ = `-0.0064071999948223744526749296800337898031898726752638241967142534426299207433824327`
- 2-term bar-odd phase sub-tower $\hbar_{q_0} \omega_1(4_1) - \hbar_{q_0}^3 \omega_3(4_1)$ = `0.054811920131812970610183620449328164844984617666881052122634278550618459095769059`.

### Claim Boundaries (What Is Proved vs Open)

- **Proved in Lean 4 (`0 sorry`, `pure`, standard axioms only):** Constructive 3-tier growth hierarchy and uniqueness of $(V, c_0)$ and all $\omega_k$ ($k \ge 1$) over $\mathbb{Q}$; formal `PowerSeries ℚ` reflection parity (`even_saddle_cumulant_zero_of_symm`, `odd_saddle_cumulant_zero_of_even`, `amphichiral_conjugate_saddle_split`); exact `QuadThree ℚ` Galois parity of $\omega_1 \dots \omega_8(4_1)$ (`omega41Quad_galois_parity`) and $288\omega_1^2 = 121\omega_2$ (`omega41Quad_k1_sq_rel_k2`); strict slope-gap obstruction (`no_bounded_hom_of_strict_slope_gap`) and pairwise non-isomorphism of $(3_1, 4_1, 5_2, 5^2_1, B_3)$ (`five_canonical_knots_pairwise_nonisomorphic`); and constructive rational exclusion (`no_rat_point_of_not_admits_deg_one`).
- **Certified Symbolically & at 220 dps / 80 dps:** Exact Euler–Maclaurin + Gaussian Wick derivation of $\omega_1 \dots \omega_9(4_1)$ and $D_1 \dots D_9(4_1)$, matching 24-point Vandermonde/Richardson extraction on $J_N(4_1)$ to $\le 2.11 \times 10^{-16}$ across $k = 1..8$.
- **Open Number-Theoretic Boundary (Honest Framing):** Irrationality and transcendence of $\mathrm{Vol}(4_1) = 2\,\mathrm{Im}\,\mathrm{Li}_2(e^{i\pi/3})$ remain open problems in number theory; `no_rat_point_of_not_admits_deg_one` and `AdmitsBoundedDegreeRefinement` isolate the exact constructive Diophantine width-vs-height threshold (`q_N^{d₀} * width_N < 1/L`) required to exclude degree-$\le d_0$ candidates without assuming unproved number-theoretic conjectures.

## References

- `[zagier2010]` D. Zagier, *Quantum modular forms*, Clay Math. Proc. **11** (2010), 659–675.
- `[dimofte-garoufalidis-2013]` T. Dimofte and S. Garoufalidis, *The quantum content of the gluing equations*, Geom. Topol. **17** (2013), 1253–1315.
- `[bettin-drappeau2019]` S. Bettin and S. Drappeau, *Modularity and value distribution of quantum invariants of hyperbolic knots*, Math. Ann. **382** (2022), 1631–1679.
- `[garoufalidis-zagier2023]` S. Garoufalidis and D. Zagier, *Knots, perturbative series and quantum modularity*, Res. Math. Sci. **10** (2023), Paper No. 32.
- `[lawvere1973]` F. W. Lawvere, *Metric spaces, generalized logic, and closed categories*, Rend. Sem. Mat. Fis. Milano **43** (1973), 135–166.
- `[bugeaud2004]` Y. Bugeaud, *Approximation by Algebraic Numbers*, Cambridge Tracts in Mathematics **160**, CUP (2004).
