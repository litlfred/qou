# Pre-Registration: FSC Phase 8 — Single-Row 9-Strand Defect Closure (`Sym^9 V` & Wenzl–Jones Projector `p_n`)

**Date:** 2027-01-02
**Branch:** `claude/fsc-phase8-single-row-defect-closure-2027-01-02`
**Work Item:** `qou-vwl3`
**Parent Audits:** Phases 1–7 (`#22924`, `#22988`, `#22999`, `#23022`, `#23027`, `#23034`, `#23050`, `#23054`); sibling audits `2027-01-02-tetrahedral-flip-and-light.md` (`#23039`), `2027-01-02-the-letter-and-the-share.md` (`#23043`), `2027-01-02-what-the-circuit-says.md`.
**Status:** PRE-REGISTERED BEFORE RUNNING ANY PHASE-8 MATRIX COMPUTATION OR EVALUATING ANY NEW FORMULA AT $q_0$.

---

## 0. Strict Anti-Fit & Computation Discipline

1. **Zero fitting (CAL-1/2/3 only).** Every matrix construction, closure diagram, and pass/fail criterion is locked in this commit BEFORE running `docs/audits/scripts/fsc_phase8_single_row_defect_audit.py`.
2. **Pure exact arithmetic.** Explicit $2^n \times 2^n$ matrices ($n = 2, 3, 4, 5$) and general-$n$ symbolic formulas over $\mathbb{Q}(q)$ using `sympy` (`Poly`, `Matrix`, `expand`, `cancel`) and exact `Fraction` evaluations at $q_0$ (zero `float64`, zero `mpmath`, zero `mp.dps`).
3. **No edits to paper pages, Lean, or `ACCURACY.md` in Phase 8.** Research audit PR only.
4. **Book conventions locked beforehand from `folio/`:**
   - `folio/meqou-foundations/quantum-networks-and-entanglement/suq2-kirchhoff-gyrator-right-hand-rule.md` (items 2–4):
     - Fundamental basis $V = \mathrm{span}\{u, d\}$ ($e_0 = u$, $e_1 = d$), pivotal element $K = \mathrm{diag}(q, q^{-1})$ (`K^{\otimes 2}` has diagonal $(q^2, 1, 1, q^{-2})$).
     - Cap $E_{\mathrm{std}}(q^{-1}) = \bigl(\begin{smallmatrix} 0 & 1 \\ -q^{-1} & 0 \end{smallmatrix}\bigr)$, cup $\bigl(\begin{smallmatrix} 0 & -q \\ 1 & 0 \end{smallmatrix}\bigr)$, loop value $-[2]_q$.
     - Temperley–Lieb antisymmetrizer $e_- = -\frac{1}{[2]_q} \mathrm{coev}\circ \mathrm{ev}$ and Jimbo braiding $\check{R}_{\mathrm{book}} = q I - [2]_q e_-$ obeying $(\check{R} - q)(\check{R} + q^{-1}) = 0$, with $2 \times 2$ block on $\{u\otimes d, d\otimes u\}$ given by
       $$
       \check{R}_{\mathrm{book}}\Big|_{\{ud, du\}} = \begin{pmatrix} 0 & 1 \\ 1 & q - q^{-1} \end{pmatrix}, \qquad
       e_+ = P_{\mathrm{Sym}^2 V}\Big|_{\{ud, du\}} = \frac{1}{[2]_q} \begin{pmatrix} q^{-1} & 1 \\ 1 & q \end{pmatrix}.
       $$
   - To eliminate convention bias, we also test the reversed convention $\check{R}_{\mathrm{rev}}$ (`h = q - q^{-1}` in the `(ud, ud)` slot, swapping $k \leftrightarrow n-1-k$), the opposite pivotal sign $K_{\mathrm{opp}} = \mathrm{diag}(q^{-1}, q)$, and a generic non-symmetric similarity-conjugated $\check{R}_S = S \check{R}_{\mathrm{book}} S^{-1}$ (checking invariance of $\mathrm{Tr}_q$ vs basis-dependence of diagonal entries!).

---

## 1. Test 8A — Exact Matrix Computation of $p_n$ on $V^{\otimes n}$ ($n = 2, 3, 4, 5$) & Closed-Row Pivotal Trace $\mathcal{A}_n(k)$

### 1.1 Pre-Registered Computation
For $n = 2, 3, 4, 5$, build the **exact** $2^n \times 2^n$ Wenzl–Jones symmetrizer $p_n \in \mathrm{End}(V^{\otimes n})$ directly from the book's Jimbo braid matrices $\check{R}_i$ via the exact Hecke symmetrizer (and cross-checked against the Wenzl–Jones recursion $p_{k+1} = p_k \otimes 1 - \frac{[k]_q}{[k+1]_q} (p_k \otimes 1)\, e_k\, (p_k \otimes 1)$ where $e_k = [2]_q e_-^{(k)}$):
$$
p_n^2 = p_n, \qquad e_-^{(i)} p_n = p_n e_-^{(i)} = 0 \;\; (1 \le i \le n-1), \qquad \mathrm{Tr}_q(p_n) = \mathrm{Tr}(K^{\otimes n} p_n) = [n+1]_q.
$$
In the 1-defect sector ($n-1$ up, $1$ down), let $|e_k\rangle := |u^{\otimes k} d u^{\otimes(n-1-k)}\rangle$ ($k = 0, \dots, n-1$), and let $E_k^{(1)} := |e_k\rangle\langle e_k|$ be the rank-1 basis-state projector onto $|e_k\rangle$. Compute:
1. Exact diagonal entry $(p_n)_{e_k, e_k} = \langle e_k | p_n | e_k \rangle$ for every $k = 0, \dots, n-1$.
2. Exact normalized closed-row pivotal trace:
   $$
   \mathcal{A}_n(k) \;:=\; \frac{\mathrm{Tr}_q\!\bigl(E_k^{(1)}\, p_n\bigr)}{\mathrm{Tr}_q(p_n)} \;=\; \frac{q^{n-2}\, (p_n)_{e_k, e_k}}{[n+1]_q}.
   $$
3. Same computation in the **opposite** 1-defect sector ($1$ up, $n-1$ down: $|f_k\rangle := |d^{\otimes k} u d^{\otimes(n-1-k)}\rangle$, pivotal weight $q^{2-n}$):
   $$
   \mathcal{B}_n(k) \;:=\; \frac{\mathrm{Tr}_q\!\bigl(|f_k\rangle\langle f_k|\, p_n\bigr)}{\mathrm{Tr}_q(p_n)} \;=\; \frac{q^{2-n}\, (p_n)_{f_k, f_k}}{[n+1]_q}.
   $$
4. Repeat under $\check{R}_{\mathrm{rev}}$ and $K_{\mathrm{opp}} = \mathrm{diag}(q^{-1}, q)$, and prove the closed-form general-$n$ formula over $\mathbb{Q}(q)$!

### 1.2 Decisive Falsifiable Hypothesis
Test explicitly between two mutually exclusive algebraic outcomes for $(p_n)_{e_k, e_k}$:
- **Outcome (I) — Position-dependent $q$-geometric diagonal:** $(p_n)_{e_k, e_k} = \frac{q^{2k - (n-1)}}{[n]_q}$ (or reversed $\frac{q^{(n-1) - 2k}}{[n]_q}$), in which case
  $$
  \mathcal{A}_n(k) = \frac{q^{2k - 1}}{[n]_q [n+1]_q} \quad\text{gives}\quad \mathcal{A}_n(0) = \frac{1}{q [n]_q [n+1]_q} \;\;\text{at } k=0 \quad\text{vs}\quad \mathcal{A}_n(n-1) = \frac{q^{2n-3}}{[n]_q [n+1]_q} \;\;\text{at } k=n-1.
  $$
- **Outcome (II) — Uniform diagonal:** $(p_n)_{e_k, e_k} = \frac{1}{[n]_q}$ independent of $k$, in which case $\mathcal{A}_n(k) = \frac{q^{n-2}}{[n]_q [n+1]_q}$ (which does **not** equal $\frac{1}{q[n]_q[n+1]_q}$ for any $n \ge 2$!).
- Also check the **opposite 1-defect sector** $\mathcal{B}_n(k)$: test whether $\mathcal{B}_n(0)$ or $\mathcal{B}_n(n-1)$ hits $\frac{1}{q[n]_q[n+1]_q}$ or $\frac{q^{3-2n}}{[n]_q[n+1]_q}$!

---

## 2. Test 8B — Multi-Defect Sectors ($r = 0, 1, 2, \dots, n$) & Off-Diagonal Transport $\langle e_{k'} | p_n | e_k \rangle$

### 2.1 Pre-Registered Computations
1. **All $r$-defect sectors ($0 \le r \le n$):** For every subset $S \subset \{0, \dots, n-1\}$ of size $|S| = r$ (defects at positions $S$), compute the exact diagonal entry $(p_n)_{S, S}$ and closed-row pivotal trace $\mathcal{A}_n^{(r)}(S) := \frac{q^{n - 2r} (p_n)_{S, S}}{[n+1]_q}$ for $n = 2, 3, 4, 5$.
2. **Sector sum rule:** Verify for every $n$ and $r$:
   $$
   \sum_{|S| = r} (p_n)_{S, S} = 1, \qquad \sum_{|S| = r} \mathcal{A}_n^{(r)}(S) = \frac{q^{n - 2r}}{[n+1]_q}, \qquad \sum_{r=0}^n \sum_{|S|=r} \mathcal{A}_n^{(r)}(S) = 1.
   $$
3. **Off-diagonal transport amplitude (`0 → n-1`):** Compute the exact matrix element $\langle e_{k'} | p_n | e_k \rangle$ (inserting a defect at position $k$ and removing it at $k'$) and the normalized pivotal trace $\mathcal{T}_n(k \to k') := \frac{\mathrm{Tr}_q(|e_k\rangle\langle e_{k'}| p_n)}{\mathrm{Tr}_q(p_n)} = \frac{q^{n-2}\langle e_{k'}|p_n|e_k\rangle}{[n+1]_q}$, checking specifically end-to-end transport $k = 0 \to k' = n-1$ (and $n-1 \to 0$)!

---

## 3. Test 8C — Exact Operator Closure: Charge-Flip Insertion $E_{21}^{(k)}$ and Removal $E_{12}^{(k')}$

### 3.1 Pre-Registered Diagram Computation
Test `qou-sw31`'s exact prose diagram — *"Take $n$ strands at least cost ($p_n$), put one different letter in ($E_{21}$ on strand $k$), let it propagate through $p_n$, take it out ($E_{12}$ on strand $k'$), and close the row with $\mathrm{Tr}_q$"*:
$$
\mathcal{C}_n(k, k') \;:=\; \frac{\mathrm{Tr}_q\!\bigl(E_{12}^{(k')}\, p_n\, E_{21}^{(k)}\, p_n\bigr)}{\mathrm{Tr}_q(p_n)}, \qquad
\widetilde{\mathcal{C}}_n(k, k') \;:=\; \frac{\mathrm{Tr}_q\!\bigl(E_{21}^{(k')}\, p_n\, E_{12}^{(k)}\, p_n\bigr)}{\mathrm{Tr}_q(p_n)},
$$
where $E_{21} = |d\rangle\langle u|$ lowers $u \to d$ and $E_{12} = |u\rangle\langle d|$ raises $d \to u$ on a single strand!
1. Compute $\mathcal{C}_n(k, k')$ and $\widetilde{\mathcal{C}}_n(k, k')$ **exactly** for all $k, k' \in \{0, \dots, n-1\}$ at $n = 2, 3, 4, 5$.
2. Compare against $\frac{1}{q[n]_q[n+1]_q}$! Notice this operator closure sums over **ALL** $r$-defect backgrounds in $p_n$ (NOT projecting onto all-$u$ alone!), so test explicitly whether summing over all backgrounds yields a **completely different** function of $q$ (e.g. order $O(1/n)$ instead of $O(1/n^2)$!) — AND also test inserting the all-$u$ background projector $P_{\mathrm{vac}} = |u^{\otimes n}\rangle\langle u^{\otimes n}|$:
   $$
   \mathcal{C}_n^{\mathrm{vac}}(k, k') \;:=\; \frac{\mathrm{Tr}_q\!\bigl(E_{12}^{(k')}\, p_n\, E_{21}^{(k)}\, P_{\mathrm{vac}}\bigr)}{\mathrm{Tr}_q(p_n)}
   $$
   and compare against $\mathcal{A}_n(k)$ and $\mathcal{T}_n(k \to k')$!
3. Also test the **basis-free / $U_q(\mathfrak{sl}_2)$-covariant** defect closure: partial trace of $p_n$ over $n-1$ strands (Markov trace $\mathrm{ptr}_{2..n}(p_n) = \frac{[n+1]_q}{[2]_q} \mathrm{id}_V$? Check exact scalar!) and check whether ANY $U_q(\mathfrak{sl}_2)$-invariant (basis-independent) operator built solely from $p_n$ and the braiding can distinguish $k = 0$ from $k = n-1$ or yield $\frac{1}{q[n]_q[n+1]_q}$!

---

## 4. Test 8D — Honest Scorecard & Pass/Fail Criteria

Compare the single-row defect closure against the two-row (`Hom(Sym^8 V, Sym^9 V)`) picture and the electrical-divider picture:
- State exact algebraic verdict for **8A, 8B, 8C** (DERIVED / EXACT IDENTITY WITH NAMED CHOICES / NO-GO PROVED).
- Count explicitly which choices fall away (if any!) and which remain (genus $4 \to n = 9$, choice of all-$u$ background vs full $p_n$, choice of boundary position $k = 0$ vs interior/other end, choice of $u$ vs $d$ defect chirality, basis-dependence breaking $U_q(\mathfrak{sl}_2)$ covariance, impedance bridge to $\alpha_{\mathrm{EM}}$, and transcendental $+\frac{2}{3\pi} \notin K_q$).
