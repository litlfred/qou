# Audit: Koide Untwisted-Idempotent Rank Protection (`4 = 4` for All $q$), Whitehead $5^2_1 \to 4_1$ Surgery Bridge & `+211.206 ppb` Kashaev/QED Budget (`qou-kptp`)

- **Date:** `2026-11-28`
- **Bean:** `qou-kptp` (Parent `qou-s028` / `qou-myts`)
- **Lean 4 Companion (`0 sorry`, `[CommRing R]` / `[IsStrictOrderedRing R]`, `0` `[Field]`, `0` `Real.*`):**
  [`KoideIdempotentRankProtectionAndWhiteheadBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/KoideIdempotentRankProtectionAndWhiteheadBridge.lean)
- **85-dps Proton-Pinned Witness (`q0Anchor = "proton"`, `0` `float64`):**
  [`koide-topological-protection-whitehead-probe.witness.json`](../../computations/probes/koide-topological-protection-whitehead-probe.witness.json)

---

## 1. Executive Summary: What Is Discharged vs What Single Physical Axiom Remains

1. **Discharged Algebraically at Finite $q_0^{(p)}$ (`0 sorry`, `[CommRing R]` — No `"q -> 1 RG Flow"` Required):**
   - Previous prose around `KoideTopologicalProtectionHypothesis` framed $Q = 2/3$ as requiring an unformalized `"q -> 1 RG protection"` to escape the `-1,402.6σ` finite-$q_0$ `TL_3(q_0)` / Schur–Weyl quantum-dimension drift (`Q(q_0) = 0.65953808`, `KoideFiniteQSectorDriftExclusion.lean`).
   - In `KoideIdempotentRankProtectionAndWhiteheadBridge.lean` (§§1–2), we construct the **explicit $8\times 8$ $q$-deformed Temperley–Lieb generators $\tilde{U}_1^{(8)}(q), \tilde{U}_2^{(8)}(q)$ and central Schur–Weyl orthogonal projectors $\Pi_{\mathrm{sym}}^{(8)}(q), \Pi_{\mathrm{mixed}}^{(8)}(q)$** directly on $V_1^{\otimes 3} = R^8 = M_{+3}(1) \oplus M_{+1}(3) \oplus M_{-1}(3) \oplus M_{-3}(1)$ over `[CommRing R]` (cleared by $D_3(q) = q^4 + q^2 + 1$, with $4 D_3(q) = (2q^2 + 1)^2 + 3 > 0$ for **all** $q \in R$):
     $$\mathrm{Tr}\bigl(\Pi_{\mathrm{sym}}^{(8)}(q)\bigr) = 4 D_3(q) = \mathrm{Tr}\bigl(\Pi_{\mathrm{mixed}}^{(8)}(q)\bigr) \qquad \forall q \in R.$$
   - By contrast, inserting the **ribbon pivotal group-like element** $K_8(q) = q^3 K^{\otimes 3} = \mathrm{diag}(q^6, q^4 I_3, q^2 I_3, 1)$ (needed **only** when closing an open 3-braid into a framed link Markov trace) deforms the traces to $(q^6 + q^4 + q^2 + 1) D_3(q)$ vs $2 q^2 (q^2 + 1) D_3(q)$ (`untwisted_vs_ribbon_trace_on_V3_eight_dim`).
   - Consequently (`untwisted_projector_rank_forces_koide_all_q`), weighting the 3-generation Yukawa / root-mass operator $M^{1/2}$ (`S3CirculantKoideTraceIdentity.lean`, which already uses the untwisted operator `Matrix.trace`) by the untwisted open-strand projector traces forces **exact $1 : 1$ singlet–doublet norm equipartition ($Q = 2/3$, $m_\tau / m_e = 3477.442306$, `+0.92σ` CODATA-22 / `+0.44σ` PDG-24) at finite $q_0^{(p)}$ without taking $q \to 1$**.
2. **Sole Remaining Physical Selection Axiom (`UntwistedYukawaProjectorBridge`, keeping `ACCURACY.md` Honest as `Conditional`):**
   - Because `LeptonFramedGNSAndStrainOrder.lean` uses Convention-D $K$-trace weights $(y_{(3)}^D, y_{(2,1)}^D)$ for **closed-link** observable expectation values while `S3CirculantKoideTraceIdentity.lean` uses untwisted `Matrix.trace` on $\mathcal{H}_{\mathrm{gen}}$, the single remaining physical axiom isolated in the zero-instance Rule-13a class `UntwistedYukawaProjectorBridge` is **why the generation Yukawa norm variance couples to the open-strand untwisted Hilbert projector trace $\mathrm{Tr}(\Pi_\lambda)$ rather than the closed-braid $K^{\otimes 3}$-twisted Markov trace $\mathrm{Tr}(K^{\otimes 3}\Pi_\lambda)$**.

---

## 2. Whitehead $\tau = 5^2_1 \to 4_1$ Thurston Hyperbolic Dehn Surgery & Habiro–Kirby Cyclotomic Bridge

### 2.1 Exact 85-dps 4-Tetrahedron Hyperbolic Dehn Surgery on $S^3 \setminus 5^2_1$

Solving the exact rectangular gluing + Dehn-filling system on the 4-tetrahedron regular ideal octahedral decomposition of $5^2_1$ ($z_0 = z_1 = z_2 = z_3 = i$, $\mathrm{Vol}(5^2_1) = 4 G_{\mathrm{Catalan}} = 3.6638623767088760602184\dots$) in pure 85-dps `mpmath` Newton continuation:

| Manifold / Filling on $5^2_1$ | Twist Parameter $m$ | 85-dps Solved Volume | Exact Closed-Form Target | Residual |
|---|---:|---:|---:|---:|
| Unfilled parent $5^2_1$ ($\tau$ link) | $\infty$ | `3.66386237670887606022` | $4 G_{\mathrm{Catalan}}$ | `< 10^{-84}` |
| $5^2_1(\infty, (1, 1)) \cong 4_1$ (figure-eight / Higgs) | `-1` | `2.02988321281930725004` | $2\,\mathrm{Cl}_2(\pi/3)$ | `< 10^{-82}` |
| $5^2_1(\infty, (-1, 1)) \cong 3_1$ (trefoil, non-hyp.) | `+1` | `0` (Seifert-fibered) | `0` | Exact |
| $5^2_1(\infty, (-1, 2)) \cong 5_2$ (three-twist) | `+2` | `2.82812208833078316276` | $3 D(z_{\mathrm{plastic}})$ | `< 10^{-82}` |
| $5^2_1(\infty, (1, 2)) \cong 6_1$ (stevedore) | `-2` | `3.16396322888314398399` | $\mathrm{Vol}(6_1)$ | `< 10^{-82}` |
| Closed $5^2_1((6, 1), (1, 1)) = 4_1(6, 1)$ | $m_2 = 6$ | `1.28448530046835444246` | `< \mathrm{Vol}(4_1)` | `< 10^{-82}` |
| Closed $5^2_1((50, 1), (1, 1)) = 4_1(50, 1)$ | $m_2 = 50$ | `2.01630699349977391559` | $\to \mathrm{Vol}(4_1)$ | `< 10^{-82}` |

### 2.2 Habiro–Masbaum Kirby $(-1)$-Surgery Theorem & Mass-Ratio Consequence

- **Proved in `KoideIdempotentRankProtectionAndWhiteheadBridge.lean` (§3):**
  - `whitehead_kirby_minus_one_surgery_gives_fig8`: Every Habiro cyclotomic rung $T_k(b; q) = W_k(q) P_k(b; q)^2$ of $J_{5^2_1}^{(0)}(V_b, V_b; q)$ clears to a pure polynomial over `[CommRing R]`, and applying Masbaum's Kirby $(-1)$-surgery multiplier $W_k(q)^{-1} = (-1)^k q^{-k(k+3)/2} \{2k+1\}!/(\{k\}!\{1\})$ converts $T_k$ into $P_k(b; q)^2$, specializing slot-1 $(-1)$-surgery on $J_{5^2_1}(V_a, V_b; q)$ **term-by-term to $J_{4_1}(V_b; q) = \sum_{k=0}^b P_k(b; q)$** (verified symbolically for $b = 1, 2$ in Lean and numerically to `< 10^{-80}` for $b = 0..3$ in the probe).
  - `twist_knot_surgery_rung1_and_all_spin_lepton_trinity`: Proves $(1 - q^4) c_{K_m, 1}(q) = 1 - q^{-4m}$ across $m \in \{-2, -1, 0, +1, +2\}$ and locks the all-spin ($X = q^b$) $k = 1$ Habiro excesses of $(4_1,\; \mu = 4^2_1,\; \tau = 5^2_1)$ together.
- **Direct Volume Ratio vs Koide Resolvent:** Naive substitution $\mathrm{Vol}(5^2_1)/\hbar_{q_0}^2 = 373.208988\dots$ falls **$9.317\times$ short** of $m_\tau / m_e = 3477.23$. Thus $5^2_1 \xrightarrow{(-1)\text{-surgery}} 4_1$ provides the topological bridge from the $\tau = 5^2_1$ Whitehead parent link to the $4_1$ Higgs mass-coupling knot, while the quantitative value $m_\tau / m_e = 3477.442306$ (`+0.44σ` PDG-24) is determined by the untwisted-idempotent Koide resolvent welded to $(1,\; \sqrt{\mathrm{Vol}(4_1)}/\hbar_{q_0})$.

---

## 3. Proton-vs-Muon `+211.206 ppb` ($\Delta q_0 / q_0 = -11.61\;\mathrm{ppb}$) Kashaev & QED Budget

At $q_0^{(p)} = 1.109978582751380808\dots$ ($N_q = 2\pi / \ln q_0^{(p)} = 60.217960\dots$, $\hbar_{q_0} = 1 - 1/q_0^{(p)} = 0.099081716\dots$), $\mathrm{Vol}(4_1)/\hbar_{q_0}^2 = 206.768326371\dots$ sits `+211.205864 ppb` (`+9.49σ`) above CODATA-2022 `206.7682827(46)` (requiring fractional shift `-211.205820 ppb`):

| Zero-Parameter Candidate Scale | Exact Formula | 85-dps Value at $q_0^{(p)}$ | Comparison vs `-211.206 ppb` |
|---|---|---:|---|
| `#10045` 1-loop Kashaev $\omega_1(4_1) / N_q$ | $\frac{11\sqrt{3}\pi}{108 N_q}$ | `+9,203.51 ppm` | Wrong sign, `43,576x` larger |
| `#10045` 2-loop Kashaev $\omega_2(4_1) / N_q^2$ | $\frac{2\pi^2}{27 N_q^2}$ | `+201.61 ppm` | Wrong sign, `955x` larger |
| `#10045` 2-term bar-even $-\omega_2 t_q^2 + \omega_4 t_q^4$ | $t_q = \ln q_0^{(p)}$ | `-6,407.20 ppm` | Same sign, `30,336x` larger |
| Bare 1-loop QED Schwinger | $+\frac{\alpha_{\mathrm{EM}}}{2\pi}$ | `+1,161.41 ppm` | Wrong sign, `5,499x` larger |
| Bare 2-loop QED scale | $+\left(\frac{\alpha_{\mathrm{EM}}}{\pi}\right)^2$ | `+5.3955 ppm` | Wrong sign, `25.5x` larger |
| Bare 3-loop QED scale | $+\left(\frac{\alpha_{\mathrm{EM}}}{\pi}\right)^3$ | `+12.533 ppb` | `16.9x` smaller |
| Unadopted $\hbar_q^4$-dressed 1-loop EM scale | $-\left(\frac{\alpha_{\mathrm{EM}}}{\pi}\right)\hbar_{q_0}^4$ | **`-223.867 ppb`** | Leaves `-12.66 ppb` (`-0.57σ`); **unadopted** pending derivation |
