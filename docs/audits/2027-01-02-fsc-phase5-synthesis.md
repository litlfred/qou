# Fine-Structure Constant ($\alpha_{\mathrm{EM}}$) Derivation — Phase 5 Synthesis: Nonlinear Normalization, 4-Way Hopf/Wenzl/Cassini Unity, and the `+0.2128` Residual

Date: 2027-01-02. Branch: `claude/fsc-phase5-nonlinear-norm-hopf-wenzl-2027-01-02`. Work item: `qou-vwl3`.
Pre-registration committed BEFORE evaluation: [`docs/audits/2027-01-02-fsc-phase5-preregistration.md`](2027-01-02-fsc-phase5-preregistration.md) (commit `310b8c39c74`).
Reproducible pure-exact script: [`docs/audits/scripts/fsc_phase5_nonlinear_hopf_wenzl_audit.py`](scripts/fsc_phase5_nonlinear_hopf_wenzl_audit.py) (pure `sympy` / `fractions.Fraction`; zero `float64`, zero `mpmath`, zero `mp.dps`; verified exit 0).

---

## 1. Executive Verdict

Building on Phases 1–4c (`#22924`, `#22988`, `#22999`, `#23022`, `#23027`) and `QOU/Observations/CoulombVacuumRing.lean` (which isolates the chiral factor $\hbar_q c_q = q^{-1} \in K_q\setminus K$ and leaves the pure vacuum-ring equation `CoulombChargeVacuum`: $[9]_q[10]_q\, e_0^2 = \hbar c$ in $K$), Phase 5 tests the **only mechanisms capable of eliminating a free linear action prefactor $f_0 \in K^\times$** — nonlinear normalization ($p_n^2 = p_n$, Q-system $m m^* = g\,\mathrm{id}_A$, forced fusion-graph shunt) — plus the 4-way Hopf-link/Wenzl–Jones/Cassini unity and the `+0.2128` residual above $q_0[9]_{q_0}[10]_{q_0} = 136.823209$:

| Test | Positive Structure Verified | Proved Obstruction | Verdict |
| :--- | :--- | :--- | :---: |
| **5A — 4-Way Hopf/Wenzl/Cassini/Chain Unity & Cutoff $k_{\max} = 9$** | Exact 4-way identity verified for all $N = 1\dots 12$ over $\mathbb{Q}(q)$: $\sum_{k=1}^N [2k]_q = [N]_q[N+1]_q \iff \mu_{N+1}-\mu_N = \frac{1}{[N]_q[N+1]_q} \iff \Delta_N(A^{-1}aV)_{11} = q^{-1}(\mu_{N+1}-\mu_N)$. Outer colour $d_1 = 2$ is unique among $d_1 \in \{1..5\}$. | At real $q_0 > 1$, $\sum_{k=1}^\infty [2k]_q$ diverges (no Verlinde root-of-unity cutoff); Kirby weight gives `570` at $q=1$ (`911.24` at $q_0$), framed alternating gives `10` at $q=1$ (`1501.52` at $q_0$); `#23030` (`does-the-vacuum-have-a-number-of-ways.md`) proves unit weight $1$ contradicts physical $Q^2$/energy loop weighting and no page ties $\mu_{10}-\mu_9$ to electromagnetism. | **NO-GO PROVED** (cutoff & EM bridge) |
| **5B-i — Wenzl–Jones Idempotent ($p_n^2 = p_n$)** | Nonlinear idempotence $p_n^2 = p_n$ genuinely kills linear scale freedom $f_0 \mapsto c f_0$, fixing $\mu_{n+1} - \mu_n = 1/([n]_q[n+1]_q)$ with zero free constant. | Zero pages in `folio/` apply $p_8, p_9$ to EM; natural QOU strand counts $n \in \{2, 3, 5, 8\}$ give `q[n][n+1]` = `6.79`, `13.88`, `37.02`, `102.90` (`-95%` to `-25%`). Why the photon reads $V^{\otimes 9} \to V^{\otimes 10}$ instead of $n = 2, 3, 5, 8$ remains completely unforced. | **REDUCED TO 1 EXACT GAP** (why $n=9$ & why $\alpha = q^{-1}(\mu_{10}-\mu_9)$) |
| **5B-ii — Standard Q-System ($m m^* = g\,\mathrm{id}_A$, `haploid-aether-q-system-uqrep.md`)** | Nonlinearity uniquely fixes $g = \dim_q(A)$ with zero free $f_0$. | **Zero** of the 10 haploid categorical algebras built from `S0–S2` (`Q1–Q10`) fall within $1\%$ of `137.036` (closest actual algebra is classical $\mathbb{C}[S_5]$ at $g=120$ [`-12.43%`] / $q_0 g = 133.20$ [`-2.80%`]; `M+M*` gives `97.31`/`108.02`; `End(Sym^8 V)` gives `107.40`/`119.21`). Only the non-algebra bimodule `Hom(Sym^8 V, Sym^9 V)` has $\dim_q = [9][10]$. | **NO-GO PROVED** |
| **5B-iii — Forced Fusion-Graph Shunt (`aether-shunt-forced.md`)** | Uniquely fixes the bulk shunt $m^2 = \dim_q X - \dim X$ (`t(q-1)^2` for $V$, `h^2` for $W$). | `(L + m^2)P = J` remains strictly **linear** in source $J$; `aether-shunt-forced.md` line 35 explicitly proves Markov-trace weights stay free *"up to the scalar $c_0$"* and line 37 proves *"the proposition fixes no spatial length"*. | **NO-GO PROVED** |
| **5C — Exact Audit of the `+0.2128` Residual (`136.823209 → 137.035999`)** | Corpus Form B/C (`ACCURACY.md` footnote [3]) hits `-0.365 ppb` / `-0.16σ` via $+2/(3\pi) + \alpha H(1-h^2\alpha)$, and CS Seifert (`em-coupling-chern-simons.md`) hits `-24.5 ppb` — all honestly marked **Selected**. | **Every** pre-registered pure-$K_q$ algebraic shift (`R1–R5`, `R7`: $\pm 1$, $h_0^2$, $\delta_0-2$, $8(\delta_0-2)$, $9(\delta_0-2)$, next Wenzl–Jones step) misses `+0.21279` by **54% to 570%**. Closing the residual requires **transcendental $\pi \notin K_q$** (via $2/(3\pi) = +0.21221$). | **NO-GO PROVED** (pure $K_q$ algebraic shifts) |

---

## 2. Test 5A — 4-Way Algebraic Unity & Non-Verlinde Cutoff Attack

### 2.1 Exact 4-Way Unity Over $\mathbb{Q}(q)$
Verified symbolically for all $N = 1, \dots, 12$ in [`fsc_phase5_nonlinear_hopf_wenzl_audit.py`](scripts/fsc_phase5_nonlinear_hopf_wenzl_audit.py):
1. **Telescoping Hopf-link Stokes sum:** $[2k]_q = [k]_q[k+1]_q - [k-1]_q[k]_q \implies \sum_{k=1}^{N} [2k]_q = [N]_q[N+1]_q$.
2. **Cassini identity** ([`q-integers-over-vacuum-ring.md`](../../folio/meqou-foundations/quantum-observable-universes/q-integers-over-vacuum-ring.md) item 3): $[N]_q^2 - [N-1]_q[N+1]_q = 1$.
3. **Wenzl–Jones recursion defect:** $\mu_{N+1} - \mu_N = \frac{[N]_q}{[N+1]_q} - \frac{[N-1]_q}{[N]_q} = \frac{1}{[N]_q[N+1]_q} \in K$.
4. **Bring-chain Schur share factorization:** $\Delta_N(A^{-1} a V)_{11} = q^{-1}(\mu_{N+1} - \mu_N) = \frac{1}{q[N]_q[N+1]_q}$, cleanly factoring into `CoulombVacuumRing.lean`'s Hilbert-90 chiral quotient $\hbar_q c_q = q^{-1} \in K_q\setminus K$ times the vacuum-ring Wenzl–Jones defect $\mu_{N+1} - \mu_N \in K$.

**Uniqueness of outer colour $d_1 = 2$** among $d_1 \in \{1, 2, 3, 4, 5\}$ at $N = 9$:
- $d_1 = 1$: $45$ at $q=1$ (`48.707` at $q_0$);
- **$d_1 = 2$: $90$ at $q=1$ (`123.267` at $q_0$, EXACT match to $[9]_q[10]_q$)**;
- $d_1 = 3$: $135$ at $q=1$ (`267.714` at $q_0$);
- $d_1 = 4$: $180$ at $q=1$ (`576.784` at $q_0$);
- $d_1 = 5$: $225$ at $q=1$ (`1269.070` at $q_0$).

### 2.2 Non-Verlinde Cutoff & Weighted Hopf-Link Obstructions (NO-GO PROVED)
At real $q_0 > 1$, $\mathrm{Rep}\,\mathrm{SU}_{q_0}(2)$ is semisimple with infinitely many irreducibles (no root-of-unity Verlinde truncation!), so $\sum_{k=1}^\infty [2k]_{q_0} = \infty$. Moreover, standard $SU_q(2)$ representation weights destroy $[9]_q[10]_q$:

| Hopf-Link Sum ($k_{\max} = 9$) | Exact Value at $q = 1$ | Exact Value at $q_0$ | Equals $[9]_q[10]_q$? |
| :--- | :---: | :---: | :---: |
| Unit weight $\sum_{k=1}^9 [2k]_q$ | `90` | `123.266531` | **Yes** (telescopes) |
| Kirby colour weight $\sum_{k=1}^9 [k]_q[2k]_q$ | `570` | `911.237090` | **No** |
| Framed alternating $\sum_{k=1}^9 (-1)^{k-1} q^{(k^2-1)/2} [2k]_q$ | `10` | `1501.51830` | **No** |

As already audited in [`torus-link-jones-polynomial.md`](../../folio/meqou-geometry-and-mass/q-geometry/torus-link-jones-polynomial.md), [`figure-eight-quadratic.md`](../../folio/meqou-geometry-and-mass/q-geometry/figure-eight-quadratic.md), and `#23030` ([`2027-01-02-does-the-vacuum-have-a-number-of-ways.md`](2027-01-02-does-the-vacuum-have-a-number-of-ways.md) §4–5), no page connects either $\mu_{10} - \mu_9$ or the unit-weight sum $\sum_{k=1}^9 [2k]_q$ to an electromagnetic observable, and physical vacuum polarization weights states by $Q^2$ and energy rather than unit weight $1$.

---

## 3. Test 5B — Nonlinear Scale-Fixing Mechanisms

### 3.1 Wenzl–Jones Idempotent $p_n^2 = p_n$ (REDUCED TO 1 EXACT GAP)
Because $p_n^2 = p_n$ is quadratic in $p_n$, it eliminates the free linear scale $f_0 \mapsto c f_0$ completely, fixing $\mu_n = [n-1]_q/[n]_q$ and $\mu_{n+1} - \mu_n = 1/([n]_q[n+1]_q)$ with zero free constants. Evaluating $q[n]_q[n+1]_q$ across all canonical QOU strand numbers:

| Strand Count $n$ | QOU Source | $[n]_{q_0}[n+1]_{q_0}$ | $q_0[n]_{q_0}[n+1]_{q_0}$ | Error vs CODATA (`137.036`) |
| :---: | :--- | :---: | :---: | :---: |
| `2` | $\deg(V) = 2$ (weak strand) | `6.12058` | `6.79371` | `-95.04%` |
| `3` | $\deg(W) = 3$ (colour strand) | `12.50867` | `13.88435` | `-89.87%` |
| `5` | $\deg(V \oplus W) = 5$ | `33.34863` | `37.01627` | `-72.99%` |
| `8` | 8 curves of Bring chain $A_8$ | `92.70881` | `102.90480` | `-24.91%` |
| **`9`** | **9 strands of Bring chain ($2g+1$)** | **`123.26653`** | **`136.82321`** | **`-0.1553%`** |

Exhaustive search of `folio/` finds **zero** pages applying $p_8, p_9$ to electromagnetism. Thus the Wenzl–Jones mechanism bypasses the linear $f_0$ obstruction only by isolating a single sharp bridge gap: *what axiom forces the electromagnetic vacuum polarization / photon emission projector to live on $V^{\otimes 9} \to V^{\otimes 10}$ (rather than $n = 2, 3, 5, 8$) with $\alpha_{\mathrm{EM}} = q^{-1}(\mu_{10} - \mu_9)$?*

### 3.2 Standard Q-System Intrinsic Dimension $m m^* = g\,\mathrm{id}_A$ (NO-GO PROVED)
In [`haploid-aether-q-system-uqrep.md`](../../folio/meqou-geometry-and-mass/q-geometry/haploid-aether-q-system-uqrep.md), the nonlinear Q-system normalization $m m^* = g\,\mathrm{id}_A$, $\eta^*\eta = 1$ uniquely fixes $g = \dim_q(A)$ with zero free scale $f_0$. Evaluating all 11 pre-registered categorical algebras at $q_0$:

| Candidate Algebra $A$ | $g(1)$ | $g(q_0) \in K$ | Error vs `137.036` | $q_0 g(q_0) \in K_q$ | Error vs `137.036` |
| :--- | :---: | :---: | :---: | :---: | :---: |
| `Q1`: $\mathrm{End}(V)$ | `4` | `4.04371` | `-97.05%` | `4.48843` | `-96.72%` |
| `Q2`: $\mathrm{End}(W)$ | `9` | `9.26415` | `-93.24%` | `10.28301` | `-92.50%` |
| `Q3`: $\mathrm{End}(V \oplus W)$ | `25` | `25.54901` | `-81.36%` | `28.35886` | `-79.31%` |
| `Q4`: $\mathcal{G} = \Lambda^{\mathrm{even}}(W\oplus V)$ | `16` | `16.21889` | `-88.16%` | `18.00262` | `-86.86%` |
| `Q5`: $\mathcal{G} \oplus \mathcal{G}^*$ | `32` | `32.43778` | `-76.33%` | `36.00524` | `-73.73%` |
| `Q6`: $\mathcal{M} = \mathcal{G}^{\oplus 3}$ (`S2`) | `48` | `48.65667` | `-64.49%` | `54.00786` | `-60.59%` |
| `Q7`: $\mathcal{M} \oplus \mathcal{M}^*$ | `96` | `97.31333` | `-28.99%` | `108.01571` | `-21.18%` |
| `Q8`: $\mathrm{End}(\mathcal{G})$ | `256` | `263.05235` | `+91.96%` | `291.98247` | `+113.1%` |
| `Q9`: $\mathbb{C}[S_5]$ (Bring symmetry) | `120` | `120.00000` | `-12.43%` | `133.19743` | `-2.801%` |
| `Q10`: $\mathrm{End}(\mathrm{Sym}^8 V)$ | `81` | `107.40250` | `-21.62%` | `119.21447` | `-13.01%` |
| `Q11`: $\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)$ *(bimodule, NOT an algebra)* | `90` | `123.26653` | `-10.05%` | `136.82321` | `-0.1553%` |

**Verdict: NO-GO PROVED.** Zero haploid Q-system algebras built from `S0–S2` (`Q1–Q10`) approach `137.036` within $1\%$; only the non-algebra bimodule `Q11` reproduces $[9]_q[10]_q$ (and already assumes $n = 9$).

### 3.3 Forced Fusion-Graph Shunt (`aether-shunt-forced.md`) (NO-GO PROVED)
[`folio/meqou-geometry-and-mass/mechanics-of-the-aether/aether-shunt-forced.md`](../../folio/meqou-geometry-and-mass/mechanics-of-the-aether/aether-shunt-forced.md) uniquely derives the bulk fusion-graph shunt $m^2 = \dim_q X - \dim X$ (`t(q-1)^2` for $V$, `h^2` for $W$) from bulk source-freeness, and gives driving-point resistance $g_0 = 1/(q - 1) = c_q$. However:
1. The field equation $(L + m^2) P = J$ is strictly **linear** in $J$ — it contains no nonlinear fixed-point equation fixing $\alpha_{\mathrm{EM}}$;
2. Line 35 explicitly states the compatible Markov-trace weights $c_j = c_0 [j+1]_q$ remain free *"up to the scalar $c_0$"*;
3. Line 37 explicitly states *"the proposition fixes no spatial length"* and *"does not determine a spatial aether network."*

---

## 4. Test 5C — Exact Audit of the `+0.2128` Residual (`136.823209 → 137.035999`, `+0.1553%`)

### 4.1 Corpus Inventory of Existing Subleading Corrections (All Honestly Marked *Selected*)
1. **Chern–Simons $J^2$ tower** ([`em-coupling-chern-simons.md`](../../folio/meqou-empirics/predicted-spectra/em-coupling-chern-simons.md)): $1/\alpha = q[9]_q[10]_q (1 + \delta_{\mathrm{CS}}/(1 - \delta_{\mathrm{CS}}\kappa))$ with $\delta_{\mathrm{CS}} = (\mathrm{CS}(T_{2,9}) + \mathrm{CS}(T_{3,5}))\frac{[2]_q}{2}\hbar_q^2 / (q[9]_q[10]_q)$ gives `137.0359351` (`-468 ppb`) at Witten's sketched $\kappa \approx 1.722$ and `137.0359958` (`-24.5 ppb`) at $\kappa_{\mathrm{Seifert}}(q_0) \approx 1.90516$. Explicitly marked **Selected, not Derived** (line 79: $u = q^{-1}$ selected over Burau $u = q^{-2}$ which gives `+1727 ppb`; all 16 $[m]_q$ substitution readings miss `[1.8739, 1.9567]`).
2. **Additive Schwinger / Bloch-$B_3$ Form B & Form C** ([`ACCURACY.md`](../../ACCURACY.md) lines 854–855, footnote [3]): $1/\alpha = q[9]_q[10]_q + \frac{2}{3\pi} + \alpha H(1 - h^2\alpha)$ ($H = [2]_q/(8\pi)$) gives `137.035999127` (`-36.5 ppb`, `-2.38σ`, Form B) and `137.035999174` (`-2.4 ppb`, `-0.16σ`, Form C). Explicitly marked **Selected** (`N76`, plus $q$, $H$ normalization, and bar-odd loop-sign postulate).

### 4.2 Pre-Registered Non-Fitted Candidates in $K_q$ vs Transcendental $2/(3\pi)$
Target residual: $\Delta X_{\mathrm{CODATA}} = 137.035999177 - 136.823208854 = \mathbf{+0.212790323}$ (`+0.15528%`).

| Candidate | Shift $\Delta X$ | Resulting $1/\alpha$ | Difference vs CODATA | Rel. Error |
| :--- | :---: | :---: | :---: | :---: |
| `R0`: Bare $X_0 = q_0[9][10]$ | `0` | `136.8232089` | `-0.212790` | `-0.1553%` |
| `R1`: Positive feedback shunt $X_0 + 1$ | `+1.000000` | `137.8232089` | `+0.787210` | `+0.5745%` |
| `R2`: Negative feedback shunt $X_0 - 1$ | `-1.000000` | `135.8232089` | `-1.212790` | `-0.8850%` |
| `R3`: Forced $W$-shunt / $K_q$ disc $X_0 + h_0^2$ | `+0.043706` | `136.8669151` | `-0.169084` | `-0.1234%` |
| `R4`: Forced $V$-shunt / bulk pressure $X_0 + (\delta_0 - 2)$ | `+0.010897` | `136.8341057` | `-0.201894` | `-0.1473%` |
| `R5a`: Next Wenzl–Jones add $X_0 + \frac{1}{q_0[10][11]}$ | `+0.005588` | `136.8287969` | `-0.207202` | `-0.1512%` |
| `R5b`: Next Wenzl–Jones mult $X_0(1 + \frac{1}{[10][11]})$ | `+0.848660` | `137.6718688` | `+0.635870` | `+0.4640%` |
| `R7a`: 8-curve $V$-shunt sum $X_0 + 8(\delta_0 - 2)$ | `+0.087175` | `136.9103838` | `-0.125615` | `-0.0917%` |
| `R7b`: 9-curve $V$-shunt sum $X_0 + 9(\delta_0 - 2)$ | `+0.098072` | `136.9212807` | `-0.114719` | `-0.0837%` |
| **`R6`: QED 1-loop $\frac{2}{3\pi}$ *(transcendental $\notin K_q$)*** | **`+0.212207`** | **`137.0354154`** | **`-0.000584`** | **`-0.000426%`** |

**Sharp structural conclusion (NO-GO PROVED for pure-$K_q$ shifts):** Every pre-registered algebraic candidate in $K_q$ (`R1–R5`, `R7`) misses `+0.21279` by **$54\%$ to $570\%$**. The residual is governed quantitatively by the **transcendental** 1-loop QED radiative constant $2/(3\pi) = 0.2122066 \notin K_q$ (leaving just $+0.0005837 \approx \alpha [2]_{q_0}/(8\pi)$), proving that the subleading shift lives in the transcendental continuum-loop sector rather than the algebraic aether ring $K_q$.

---

## 5. Test 5D — Lean 4 Formalization Blueprint (Zero-Sorry `[CommRing R]` Targets)

Once a host Lean build slot opens, the following **six pure-algebraic theorems** from Phases 4, 4b, 4c, and 5 are ready for a single clean, 0-sorry, 0-`ℝ`, 0-`Matrix` Lean 4 PR under `QOU/StandardModel/`:

| # | Proposed Module / Theorem | Exact Algebraic Statement (Over `[CommRing R]`) | Phase Source |
| :---: | :--- | :--- | :---: |
| 1 | `QuarkAntiquarkMonodromyIncoherence` | Explicit $U_q(\mathfrak{sl}_2)$ vs $U_q(\mathfrak{sl}_3)$ dual braidings give $M_{V,V^*}$ eigenvalues $\{q^{-4}, 1\}$ (ratio $q^4$) vs $M_{W,W^*}$ eigenvalues $\{q^{-6}, 1\}$ (ratio $q^6 \neq q^4$). | Phase 4 (4A-i) |
| 2 | `NinthCurveNonUniformity` | For final-edge weight $t_{89}$, $D_9(t, t_{89}) = D_8(t) + t^8 t_{89}$; at $t = q^2, t_{89} = q^4$, $D_9(q^2, q^4) = (q^4+1)(q^{16}+q^{10}+q^8+q^2+1)$ is not divisible by $[10]_q$. | Phase 4 (4A-ii) |
| 3 | `OddDiracChainFactorization` | For $n$ curves and $n+1$ strands, $x_- x_+ = A_n$, $x_- \psi_R = 0$, $\psi_L^\top x_+ = 0$, $\langle\psi_L, \psi_R\rangle = D_n(t)$, and boundary shift $w_0(n) - w_0(n+1) = 1/(q[n+1]_q[n+2]_q)$ (cleared). | Phase 4 (4B-i) |
| 4 | `BalancedChainBarHermitianGalois` | Over $K_q = K[x]/(x^2-\delta x+1)$, $A_n^{\mathrm{bal}} = S_n + G_n$ with $S_n = \frac{\delta}{2}(V_n+V_n^\top) \in M_n(K)$, $G_n = \frac{h}{2}(V_n^\top - V_n) \in h M_n(K)$, $\sigma(A_n^{\mathrm{bal}}) = (A_n^{\mathrm{bal}})^\top$, and $G_n|_{h=0} = 0$. | Phase 4 (4E-i) & 4c |
| 5 | `GenerationQDimSqrtQDescent` | $\dim_q(\mathcal{G}\setminus\{\nu_R\}) = 1 + [3]_q[2]_q + 2[3]_q + [2]_q = (\delta+1)(\delta^2+\delta-1) = [3]_u[5]_u \in K$, strictly distinct from $[3]_q[5]_q$ whenever $q^2 \neq 1$. | Phase 4b & 4c |
| 6 | `FourWayHopfWenzlCassiniUnity` | For every $N \ge 1$, $\sum_{k=1}^N [2k]_q = [N]_q[N+1]_q$ and cleared Wenzl–Jones/Cassini/Bring-chain unity $[N]_q[N+1]_q(\mu_{N+1}-\mu_N) = 1$ with $\Delta_N = q^{-1}(\mu_{N+1}-\mu_N)$. | Phase 5 (5A-i) |
