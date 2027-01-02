# Fine-Structure Constant ($\alpha_{\mathrm{EM}}$) Derivation — Phase 6 Pre-Registration: Monopole Quantization / $S$-Duality, Reidemeister–Alexander Torsion, the $+\frac{2}{3\pi}$ Residual, and the $\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)$ Clebsch–Gordan Bridge

Date: 2027-01-02. Branch: `claude/fsc-phase6-torsion-monopole-cs-2027-01-02`. Work item: `qou-vwl3`.
Status: **Pre-registration committed BEFORE any Phase-6 symbolic or numerical evaluation.** Zero edits to `folio/`, `ACCURACY.md`, or Lean files; zero Lean builds.

---

## 0. Context & Strict Anti-Fit Protocol

Phases 1–5 (`#22924`, `#22988`, `#22999`, `#23022`, `#23027`, `#23034`) exhausted linear action routes and algebraic nonlinear normalizations ($p_n^2 = p_n$, Q-system $m m^* = g\,\mathrm{id}_A$, forced fusion-graph shunt), isolating two remaining non-action topological/representation-theoretic mechanisms that fix dimensionless numbers without a free linear constant $f_0$, plus two sharp threads surfaced in Phase 5:
1. **Test 6A:** Dirac–Schwinger–Zwanziger monopole quantization ($\alpha_e \alpha_g = n^2/4$) & $S$-duality on Bring's surface $\Sigma_4$;
2. **Test 6B:** Reidemeister / Alexander / Milnor torsion on $T(2,9)$, $T(3,5)$, $4_1$, and the Bring chain $A_n$;
3. **Test 6C:** Deep audit of $+\frac{2}{3\pi}$ (`em-coupling-bring-zero-mode.md`, `em-coupling-chern-simons.md`, `alpha-em-two-loop-bloch-schwinger.md`) vs $\frac{1}{2\pi}\sum_{V\oplus W^*} Q^2$ and the remaining `-4.26 ppm` (`+0.0005837`) residual;
4. **Test 6D:** Exact $\mathrm{SU}_q(2)$ Clebsch–Gordan & Pimsner–Popa / subfactor decomposition of the bimodule $\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)$ (which Phase 5B-ii isolated as the sole natural object of quantum dimension $[9]_q[10]_q$).

**Strict Rules (P6-G1 to P6-G3):**
- **P6-G1 (Pre-registration & zero fitting).** Every candidate formula in Tests 6A–6D is fixed in this commit before computing any numerical value at $q_0$.
- **P6-G2 (Pure exact arithmetic).** All computations use pure exact `sympy` / `fractions.Fraction` over $\mathbb{Q}(q)$ (zero `float64`, zero `mpmath`, zero `mp.dps`).
- **P6-G3 (Three-tier verdict).** Each test is classified strictly as **DERIVED**, **REDUCED TO 1 EXACT GAP**, or **NO-GO PROVED**.

---

## Test 6A — Dirac–Schwinger–Zwanziger Monopole Quantization & $S$-Duality ($\alpha_e \alpha_g = n^2 / 4$)

Dirac–Schwinger–Zwanziger quantization fixes the dimensionless product $\alpha_e \alpha_g = n^2 / 4$ (with zero free $f_0$), so $\alpha_e = \frac{n}{2}\sqrt{\alpha_e/\alpha_g}$ is completely fixed whenever the electric–magnetic asymmetry ratio $R_{ge} := \alpha_g / \alpha_e$ is determined.

**Pre-registered exact tests:**
1. **6A-i (Action-modulus obstruction):** Verify algebraically under Maxwell kinetic rescaling $\mathcal{L} = -\frac{K}{4} F_{\mu\nu} F^{\mu\nu}$ how $e^2$, $g^2$, $\alpha_e \alpha_g$, and $R_{ge} = \alpha_g/\alpha_e$ transform with $K$ (testing whether fixing $R_{ge}$ is algebraically equivalent to fixing $K^2 \propto f_0^2$).
2. **6A-ii (Canonical QOU asymmetry ratios $R_{ge}$, $n = 1$):** Evaluate $1/\alpha_e = 2\sqrt{R_{ge}}$ at $q_0$ for all natural QOU primal/dual asymmetries (ZERO tuning):
   - `S1`: Symmetric $S$-duality ($R_{ge} = 1$, $\tau = \mathrm{i}$);
   - `S2`: Aether bar-conjugate asymmetry $R_{ge} = q_0^{2k}$ for $k \in \{1, 2, 4, 8, 9\}$ (plus compute the exact exponent $2k^*$ needed to reach $137.036$);
   - `S3`: Bring-surface $A_4 / A_4^*$ lattice covolume asymmetry ($\det G(A_4) = 5 \implies R_{ge} = 5$ or $25$);
   - `S4`: Genus-4 torus-knot pair $T(2,9)$ vs $T(3,5)$ crossing/linking ratios ($R_{ge} = 18/15$, $17$, $17^2$, $[9]/[10]$);
   - `S5`: $V$ vs $W$ quantum-dimension asymmetry ($R_{ge} = [3]_{q_0}/[2]_{q_0}$, $[3]_{q_0}^2/[2]_{q_0}^2$).

---

## Test 6B — Reidemeister / Alexander / Milnor Torsion on $T(2,9)$, $T(3,5)$, $4_1$, and Bring Chain $A_n$

Reidemeister torsion $\tau(K; t)$ (Milnor / Turaev) is a canonical topological invariant with zero free multiplicative constant $f_0$.

**Pre-registered exact symbolic & $q_0$ evaluations:**
1. **6B-i (Exact Alexander polynomials & Milnor torsions over $\mathbb{Q}(q)$):**
   Compute exact balanced Alexander polynomials $\Delta_K(t)$ and Milnor torsions $\tau_{\mathrm{Milnor}}(K; t) = \frac{\Delta_K(t)}{t^{1/2} - t^{-1/2}}$ for:
   - $T(2, 9)$: $\Delta_{T(2,9)}(t) = t^{-4}\frac{(t^{18}-1)(t-1)}{(t^2-1)(t^9-1)} = t^{-4}\frac{t^9 + 1}{t + 1}$;
   - $T(3, 5)$: $\Delta_{T(3,5)}(t) = t^{-4}\frac{(t^{15}-1)(t-1)}{(t^3-1)(t^5-1)}$;
   - Figure-eight knot $4_1$: $\Delta_{4_1}(t) = -t + 3 - t^{-1}$;
   - Twisted Bring-chain complex $A_n$: $\tau(A_n; t) = \det(A_n) = D_n(t) = q^n[n+1]_q$ (testing both ratio $\tau(A_9)/\tau(A_8)$ and product $\tau(A_8)\tau(A_9)$).
2. **6B-ii (Exact substitution test at $t \in \{+q^2, -q^2, +q, -q\}$):**
   Test symbolically whether $\Delta_{T(2,9)}(-q^2) = [9]_q$ (with the alternating sign $t = -q^2$!), compute exact $\Delta_{T(3,5)}(-q^2)$ (testing whether it equals $[10]_q$ or something completely different!), and evaluate all canonical combinations ($\Delta_{T(2,9)}\Delta_{T(3,5)}$, $\tau_{\mathrm{Milnor}}(T(2,9))$, $\tau_{\mathrm{Milnor}}(T(3,5))$, $\tau_{\mathrm{Milnor}}(4_1)$, and $\kappa_{\mathrm{Seifert}}(q) = q^8 / (\Delta_{T(2,9)}(q)\Delta_{T(3,5)}(q))$) at $q_0$.

---

## Test 6C — Deep Audit of $+\frac{2}{3\pi} = \frac{1}{2\pi}\sum_{V\oplus W^*} Q^2$ and the `-4.26 ppm` Residual

1. **6C-i (Exact charge-sum comparison across QOU matter representations):**
   Compute $\sum Q^2$ and $\frac{1}{2\pi}\sum Q^2$ (plus standard 1-loop QED $\frac{2}{3\pi}\sum_{\text{Dirac}} Q^2$) on:
   - the generating 5-plet $V \oplus W^*$ (`SU(5)` fundamental, $Q = (1, 0, -\frac{1}{3}, -\frac{1}{3}, -\frac{1}{3})$);
   - one physical Weyl generation $\mathcal{G} = \Lambda^{\mathrm{even}}(W_x \oplus V_y)$ (16 states);
   - three generations $\mathcal{M} = \mathcal{G}^{\oplus 3}$ (48 states).
   Compare against the corpus's actual derivation of $\frac{2}{3\pi}$ in `em-coupling-bring-zero-mode.md` ($b_1/\mathrm{Area} = 2g/(4\pi(g-1)) = 8/(12\pi)$ at $g = 4$, proved free among 6 canonical zero-mode readings by `ZeroModeReadingFree.lean`).
2. **6C-ii (Exact comparison of the `-4.26 ppm` residual $+0.00058373$ against canonical 1-loop / 2-loop QED scales):**
   Evaluate exact values at $q_0$ of $\frac{\alpha}{4\pi}$, $\frac{\alpha[2]_{q_0}}{8\pi}$ (Form B's $\alpha H$), $\frac{\alpha}{2\pi}$, $\frac{\alpha^2}{\pi^2}$, and $\frac{1}{2\pi^2}$ against $\Delta_2^{\mathrm{target}} = 137.035999177 - (q_0[9]_{q_0}[10]_{q_0} + \frac{2}{3\pi}) = +0.0005837326$.

---

## Test 6D — Exact $\mathrm{SU}_q(2)$ Clebsch–Gordan & Pimsner–Popa / Subfactor Audit of $\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)$

1. **6D-i (Exact categorical Clebsch–Gordan theorem for all $N \ge 1$ over $\mathbb{Q}(q)$):**
   Prove symbolically via $U_q(\mathfrak{sl}_2)$ characters $\chi_m(x) = \sum_{j=0}^m x^{m-2j}$ that for every $N \ge 1$:
   $$(\mathrm{Sym}^{N-1} V)^* \otimes \mathrm{Sym}^N V \;\cong\; \bigoplus_{k=1}^{N} \mathrm{Sym}^{2k-1} V \quad\Longrightarrow\quad \dim_q\!\bigl(\mathrm{Hom}(\mathrm{Sym}^{N-1} V, \mathrm{Sym}^N V)\bigr) = [N]_q[N+1]_q = \sum_{k=1}^{N} [2k]_q.$$
   Verify whether this exact identity unifies `qou-sw31`'s Hopf-link sum $\sum_{k=1}^9 [2k]_q = [9]_q[10]_q$ with Phase 5B-ii's unique bimodule $\mathrm{Hom}(\mathrm{Sym}^8 V, \mathrm{Sym}^9 V)$ as the 9 half-integer-spin irreps $j = \frac{1}{2}, \frac{3}{2}, \dots, \frac{17}{2}$ of $\mathrm{SU}_q(2)$!
2. **6D-ii (Pimsner–Popa / Jones subfactor indices & gap check):**
   Compute the exact Jones–Wenzl subfactor index $[M_1 : M_0] = [2]_q^2$, the bimodule statistical dimension $d(X) = [9]_q[10]_q$, and the Jones index of the bimodule $d(X)^2 = [9]_q^2[10]_q^2$ at $q_0$, and verify whether this categorical identity fixes $N = 9$ or bridges a weak-strand bimodule dimension to $1/\alpha_{\mathrm{EM}}$.
