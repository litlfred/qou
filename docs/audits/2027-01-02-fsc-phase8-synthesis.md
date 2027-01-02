# Synthesis: FSC Phase 8 — Single-Row 9-Strand Defect Closure (`Sym^9 V` & Exact Wenzl–Jones Projector `p_n`)

**Date:** 2027-01-02
**Branch:** `claude/fsc-phase8-single-row-defect-closure-2027-01-02`
**Work Item:** `qou-vwl3`
**Pre-Registration Commit:** `1f28ce8d4d56678542e0ff31d38d7991f6c76c2e` (`docs/audits/2027-01-02-fsc-phase8-preregistration.md`)
**Verification Script:** `docs/audits/scripts/fsc_phase8_single_row_defect_audit.py` (pure exact `sympy` / `DomainMatrix` over $\mathbb{Q}(q)$ / `Fraction`, zero `float64`, zero `mpmath`, exits `0` in `3.41s`, all exact $2^n \times 2^n$ matrix assertions verified for $n = 2, 3, 4, 5$).
**Scope:** Research audit only — zero edits to `folio/`, Lean files, `def:standard-model`, or `ACCURACY.md`.

---

## Executive Verdict Table

| Test | Pre-Registered Question | Exact Outcome | Verdict |
|---|---|---|---|
| **8A — Exact $2^n \times 2^n$ Wenzl–Jones $p_n$ & $\mathcal{A}_n(k)$** | Does $(p_n)_{e_k, e_k}$ obey Outcome (I) ($q$-geometric in $k$) or Outcome (II) (uniform $1/[n]_q$)? | **Outcome (I) PROVED** across $n = 2, 3, 4, 5$ and all $n$: under the book's exact cup/cap convention (`suq2-kirchhoff-gyrator-right-hand-rule.md`), $(p_n)_{e_k, e_k} = \frac{q^{(n-1)-2k}}{[n]_q}$ and $\mathcal{A}_n(k) = \frac{q^{2n-3-2k}}{[n]_q[n+1]_q}$. Hits $\frac{1}{q[n]_q[n+1]_q}$ (`1/136.8232` at $n=9, q_0$) **exclusively at the right end $k = n-1$** (`|u...u d>`); left end $k = 0$ gives $q^{2n-3}/([n][n+1])$ (off by $q_0^{16} = 5.31\times$ at $n=9$). Opposite defect sector $\mathcal{B}_n(k)$ never hits $1/(q[n][n+1])$. | **EXACT IDENTITY (with right-end & background choice)** |
| **8B — Multi-Defect Sectors ($r = 0..n$) & Transport ($0 \to n-1$)** | Exact formulas for all $r$-defect subsets $S$ and end-to-end transport $\mathcal{T}_n(0 \to n-1)$. | **PROVED** for all $n = 2..5, r = 0..n$: $(p_n)_{S,S} = \frac{q^{r(n-1)-2\sum S}}{\binom{n}{r}_q}$, $\sum_{|S|=r} \mathcal{A}_n^{(r)}(S) = \frac{q^{n-2r}}{[n+1]_q}$. End-to-end transport gives $\mathcal{T}_n(0 \to n-1) = \frac{q^{n-2}}{[n]_q[n+1]_q}$ (`1/59.3804` at $n=9, q_0$, off by $q_0^8 = 2.30\times$!). | **EXACT FORMULA; TRANSPORT MISSES** |
| **8C — Literal Operator Closure $E_{12} p_n E_{21} p_n$ & $U_q(\mathfrak{sl}_2)$ Partial Trace** | Does *"take $p_n$, insert defect ($E_{21}$), spread through $p_n$, remove ($E_{12}$), close"* give $\frac{1}{q[n]_q[n+1]_q}$? | **NO — TWO SHARP OBSTRUCTIONS.** (i) Summing over all backgrounds in $p_n$ gives $\mathcal{C}_n(n-1, n-1) = \frac{q}{[n]_q^2[n+1]_q}\sum_{r=0}^{n-1}[n-r]_q[r+1]_q = O(1/n)$ (`11/54` at $n=9, q=1$; `1/6.2931` at $q_0$, off by $>21\times$!). (ii) Even projected onto all-$u$ vacuum $P_{\mathrm{vac},u}$, returning to $|u^{\otimes n}\rangle$ picks up pivotal weight $q^n$ (not $q^{n-2}$), giving **$q/([n][n+1])$** (`1/111.0531`, off by $q_0^2 = 1.232\times$); only the all-$d$ hole vacuum $P_{\mathrm{vac},d}$ with $E_{21} p_n E_{12}$ hits $1/(q[n][n+1])$. (iii) Both $U_q(\mathfrak{sl}_2)$-covariant partial traces collapse to $\mathrm{ptr}_R(p_n)\big|_K = \mathrm{ptr}_L(p_n)\big|_{K^{-1}} = \frac{[n+1]_q}{[2]_q} I_2$, proving that isolating $1/(q[n][n+1])$ **must break $U_q(\mathfrak{sl}_2)$ invariance**. | **NO-GO ON FULL CLOSURE & ON COVARIANT CLOSURE** |

*(Exact anchor from `docs/audits/scripts/fsc_phase6_torsion_monopole_cs_audit.py`: $q_0 = 1.1099785827513808\ldots$, $q_0[9]_{q_0}[10]_{q_0} = 136.8232089$, CODATA $1/\alpha_{\mathrm{EM}}(0) = 137.0359992$.)*

---

## 1. Test 8A — Exact $2^n \times 2^n$ Wenzl–Jones Projector $p_n$ & 1-Defect Closed-Row Trace

Using the book's exact cup/cap conventions (`folio/meqou-foundations/quantum-networks-and-entanglement/suq2-kirchhoff-gyrator-right-hand-rule.md` items 2–4: basis $e_0 = u, e_1 = d$, pivotal matrix $K = \mathrm{diag}(q, q^{-1})$, cap $E_{\mathrm{std}}(q^{-1}) = \bigl(\begin{smallmatrix} 0 & 1 \\ -q^{-1} & 0 \end{smallmatrix}\bigr)$, cup $\bigl(\begin{smallmatrix} 0 & -q \\ 1 & 0 \end{smallmatrix}\bigr)$, Temperley–Lieb $e = -\mathrm{coev}\circ\mathrm{ev}$, and $\check{R}_{\mathrm{book}} = q I - e$), we constructed the exact $2^n \times 2^n$ Wenzl–Jones projectors $p_n$ for $n = 2, 3, 4, 5$ over $\mathbb{Q}(q)$ and verified $p_n^2 = p_n$, $p_n^\top = p_n$, $e_i p_n = p_n e_i = 0$ ($0 \le i \le n-2$), and $\mathrm{Tr}_q(p_n) = [n+1]_q$.

### 1.1 Exact Outcome (I) Formula (Verified for All $n = 2..5$ and All $k = 0..n-1$)
Let $|e_k\rangle := |u^{\otimes k} d u^{\otimes (n-1-k)}\rangle$ (1 down-defect at site $k$, pivotal weight $q^{n-2}$) and $|f_k\rangle := |d^{\otimes k} u d^{\otimes (n-1-k)}\rangle$ (1 up-defect at site $k$, pivotal weight $q^{2-n}$). In the book convention:
$$
(p_n)_{e_k, e_k} \;=\; \frac{q^{(n-1) - 2k}}{[n]_q}, \qquad
\mathcal{A}_n(k) \;:=\; \frac{\mathrm{Tr}_q(E_k^{(1)} p_n)}{\mathrm{Tr}_q(p_n)} \;=\; \frac{q^{2n - 3 - 2k}}{[n]_q [n+1]_q},
$$
$$
(p_n)_{f_k, f_k} \;=\; \frac{q^{2k - (n-1)}}{[n]_q}, \qquad
\mathcal{B}_n(k) \;:=\; \frac{\mathrm{Tr}_q(|f_k\rangle\langle f_k|\, p_n)}{\mathrm{Tr}_q(p_n)} \;=\; \frac{q^{2k + 3 - 2n}}{[n]_q [n+1]_q}.
$$
In particular:
- **Right boundary ($k = n - 1$, state $|u^{\otimes (n-1)} d\rangle$):**
  $$
  \mathcal{A}_n(n - 1) \;=\; \frac{q^{n-2} \cdot q^{-(n-1)}}{[n]_q [n+1]_q} \;=\; \frac{1}{q\,[n]_q [n+1]_q} \qquad (\forall n \ge 2).
  $$
- **Left boundary ($k = 0$, state $|d u^{\otimes (n-1)}\rangle$):**
  $$
  \mathcal{A}_n(0) \;=\; \frac{q^{2n-3}}{[n]_q [n+1]_q} \;\implies\; \frac{1}{\mathcal{A}_9(0)}\Big|_{q_0} = \frac{[9]_{q_0}[10]_{q_0}}{q_0^{15}} = \mathbf{25.770698} \quad (\text{off by } q_0^{16} = 5.309\times!).
  $$
- **Opposite 1-defect sector ($1$ up, $n-1$ down):** $\mathcal{B}_n(k)$ ranges from $q^{3-2n}/([n][n+1])$ at $k = 0$ to $q/([n][n+1])$ at $k = n-1$ and **never** equals $1/(q[n]_q[n+1]_q)$ under $K = \mathrm{diag}(q, q^{-1})$.
- **Convention checks:** Reversing $\check{R}_{\mathrm{book}} \mapsto \check{R}_{\mathrm{rev}}$ (`h` in `(ud, ud)`) swaps $k \leftrightarrow n-1-k$ (moving the hit to $k = 0$); flipping $K \mapsto K_{\mathrm{opp}} = \mathrm{diag}(q^{-1}, q)$ moves the hit out of $\mathcal{A}$ completely into $\mathcal{B}_{\mathrm{opp}}(0)$; and applying a non-symmetric Drinfeld/Reshetikhin off-diagonal twist ($b = s, c = 1/s$) leaves the diagonal entries of $p_2$ strictly unchanged.

---

## 2. Test 8B — Multi-Defect Sectors ($r = 0..n$) & Off-Diagonal Transport ($0 \to n-1$)

1. **Exact general $r$-defect formula (verified for all $n = 2..5$ and all $\binom{n}{r}$ subsets $S \subset \{0, \dots, n-1\}$):**
   $$
   (p_n)_{S, S} \;=\; \frac{q^{r(n-1) - 2\sum_{j \in S} j}}{\begin{bmatrix} n \\ r \end{bmatrix}_q}, \qquad
   \mathcal{A}_n^{(r)}(S) \;=\; \frac{q^{n + r(n-3) - 2\sum_{j \in S} j}}{\begin{bmatrix} n \\ r \end{bmatrix}_q [n+1]_q},
   $$
   satisfying the exact sector and total sum rules:
   $$
   \sum_{|S|=r} (p_n)_{S,S} = 1, \qquad
   \sum_{|S|=r} \mathcal{A}_n^{(r)}(S) = \frac{q^{n-2r}}{[n+1]_q}, \qquad
   \sum_{r=0}^n \sum_{|S|=r} \mathcal{A}_n^{(r)}(S) = 1.
   $$
   In particular, $r = 0$ (all-$u$) gives $\mathcal{A}_n^{(0)} = q^n/[n+1]_q$, and $r = 2$ at $S = \{n-2, n-1\}$ gives $q^{2-n}/(\binom{n}{2}_q [n+1]_q)$.

2. **Off-diagonal 1-defect transport (`k → k'`):** Because $p_n$ is rank-1 and symmetric on the 1-defect sector,
   $$
   \langle e_{k'} | p_n | e_k \rangle \;=\; \frac{q^{(n-1) - k - k'}}{[n]_q}, \qquad
   \mathcal{T}_n(k \to k') \;=\; \frac{q^{2n - 3 - k - k'}}{[n]_q [n+1]_q}.
   $$
   Inserting a defect at one end and removing it at the opposite end ($0 \to n-1$ or $n-1 \to 0$) yields
   $$
   \mathcal{T}_n(0 \to n-1) \;=\; \frac{q^{n-2}}{[n]_q [n+1]_q} \;\implies\; \frac{1}{\mathcal{T}_9(0 \to 8)}\Big|_{q_0} = \frac{[9]_{q_0}[10]_{q_0}}{q_0^7} = \mathbf{59.380381} \quad (\text{off by } q_0^8 = 2.304\times!).
   $$

---

## 3. Test 8C — Charge-Flip Operator Closure & $U_q(\mathfrak{sl}_2)$-Covariant Partial Trace

### 3.1 Literal Operator Closure Over All Backgrounds (`NO-GO PROVED`)
Evaluating `qou-sw31`'s literal prose diagram — start with $p_n$, insert a defect via $E_{21}^{(k)} = |d\rangle\langle u|$, propagate through $p_n$, remove via $E_{12}^{(k')} = |u\rangle\langle d|$, and close with $\mathrm{Tr}_q$ — sums over **all** $r = 0, \dots, n-1$ backgrounds in $p_n$. Verified identically against the $2^n \times 2^n$ matrices for $n = 2, 3, 4, 5$:
$$
\mathcal{C}_n(n-1, n-1) \;:=\; \frac{\mathrm{Tr}_q\!\bigl(E_{12}^{(n-1)}\, p_n\, E_{21}^{(n-1)}\, p_n\bigr)}{\mathrm{Tr}_q(p_n)}
\;=\; \frac{q}{[n]_q^2 [n+1]_q} \sum_{r=0}^{n-1} [n-r]_q [r+1]_q,
$$
$$
\mathcal{C}_n(0, 0) \;=\; \frac{1}{[n]_q^2 [n+1]_q} \sum_{r=0}^{n-1} q^{2n - 1 - 4r} [n-r]_q [r+1]_q.
$$
As $q \to 1$, BOTH collapse to $\frac{n+2}{6n} = O(1/n)$ — NOT $O(1/n^2)$! At $n = 9$:
- Classical ($q = 1$): $\mathcal{C}_9(8, 8) = \mathcal{C}_9(0, 0) = \frac{11}{54}$ ($1/\mathcal{C} = \mathbf{4.909091}$, vs $90$).
- At $q_0$: $1/\mathcal{C}_9(8, 8) = \mathbf{6.293118}$ and $1/\mathcal{C}_9(0, 0) = \mathbf{4.215965}$ (misses `137.036` by **$> 21\times$**).

### 3.2 Vacuum-Projected Operator Closure — Exact Sign Trap (`q^{+1}` vs `q^{-1}`)
Even if one manually restricts the outer background to the all-$u$ vacuum $P_{\mathrm{vac}, u} = |u^{\otimes n}\rangle\langle u^{\otimes n}|$, the removal $E_{12}^{(n-1)}$ returns the state to $|u^{\otimes n}\rangle$, whose pivotal weight is **$q^n$** (not $q^{n-2}$!):
$$
\mathcal{C}_n^{\mathrm{vac}, u}(n-1, n-1) \;=\; \frac{\mathrm{Tr}_q\!\bigl(E_{12}^{(n-1)} p_n E_{21}^{(n-1)} P_{\mathrm{vac}, u}\bigr)}{\mathrm{Tr}_q(p_n)} \;=\; \frac{q^n \cdot q^{-(n-1)}}{[n]_q [n+1]_q} \;=\; \mathbf{\frac{q}{[n]_q [n+1]_q}} \quad\left(\frac{1}{\mathcal{C}} = \mathbf{111.0531} \text{ at } q_0\right)!
$$
To obtain $\frac{1}{q[n]_q[n+1]_q}$ from a flip-propagate-unflip diagram, one must instead start from the **all-$d$ (hole) vacuum** $P_{\mathrm{vac}, d} = |d^{\otimes n}\rangle\langle d^{\otimes n}|$ (pivotal weight $q^{-n}$) and insert an **$u$ (particle) defect** via $E_{12}^{(n-1)}$ at the right end:
$$
\mathcal{C}_n^{\mathrm{vac}, d}(n-1, n-1) \;=\; \frac{\mathrm{Tr}_q\!\bigl(E_{21}^{(n-1)} p_n E_{12}^{(n-1)} P_{\mathrm{vac}, d}\bigr)}{\mathrm{Tr}_q(p_n)} \;=\; \frac{q^{-n} \cdot q^{n-1}}{[n]_q [n+1]_q} \;=\; \mathbf{\frac{1}{q\,[n]_q [n+1]_q}}.
$$
(Equivalently, $\mathcal{A}_n(n-1) = \frac{\mathrm{Tr}_q(E_{n-1}^{(1)} p_n)}{\mathrm{Tr}_q(p_n)}$ skips the flip operators and closes directly on the 1-defect state $|u^{\otimes(n-1)} d\rangle$ of pivotal weight $q^{n-2}$.)

### 3.3 $U_q(\mathfrak{sl}_2)$-Covariant Partial Trace Obstruction (`NO-GO PROVED`)
Verified exactly for all $n = 2, 3, 4, 5$: closing $n-1$ strands of $p_n$ with the matching categorical pivotal trace ($K = \mathrm{diag}(q, q^{-1})$ on the right strands $1..n-1$, or $K^{-1} = \mathrm{diag}(q^{-1}, q)$ on the left strands $0..n-2$) yields the exact $U_q(\mathfrak{sl}_2)$-invariant scalar multiple of the identity on the open strand:
$$
\mathrm{ptr}_R^{(1..n-1)}(p_n)\Big|_{K} \;=\; \mathrm{ptr}_L^{(0..n-2)}(p_n)\Big|_{K^{-1}} \;=\; \frac{[n+1]_q}{[2]_q}\, I_2.
$$
Consequently, **no $U_q(\mathfrak{sl}_2)$-covariant closure** of $p_n$ can distinguish site $k = 0$ from $k = n-1$ or extract $\frac{1}{q[n]_q[n+1]_q}$. Every single-row construction that lands on $\frac{1}{q[n]_q[n+1]_q}$ MUST explicitly break $U_q(\mathfrak{sl}_2)$ symmetry by inserting a non-invariant rank-1 fibre projector ($E_{n-1}^{(1)}$ or $P_{\mathrm{vac}, d}$).

---

## 4. Test 8D — Honest Scorecard: Single-Row Defect vs Two-Row `Hom(Sym^8 V, Sym^9 V)`

| Quantity at $n = 9, q_0 = 1.109978583$ | Exact Formula | Inverse ($1/\text{val}$) | Ratio vs $q_0[9][10]$ |
|---|---|---|---|
| **$\mathcal{A}_9(8)$** (right-end 1-defect projector on $p_9$) | $\frac{1}{q[9]_q[10]_q}$ | **`136.8232089`** | **`1.0000×`** (bare hit) |
| **$\mathcal{C}_9^{\mathrm{vac}, d}(8, 8)$** ($u$-defect on all-$d$ hole vacuum) | $\frac{1}{q[9]_q[10]_q}$ | **`136.8232089`** | **`1.0000×`** (bare hit) |
| **$\mathcal{C}_9^{\mathrm{vac}, u}(8, 8)$** ($d$-defect on all-$u$ vacuum) | $\frac{q}{[9]_q[10]_q}$ | `111.0530712` | $1/q_0^2$ (`1.232×` off) |
| **$\mathcal{T}_9(0 \to 8)$** (end-to-end 1-defect transport) | $\frac{q^7}{[9]_q[10]_q}$ | `59.38038088` | $1/q_0^8$ (`2.304×` off) |
| **$\mathcal{A}_9(0)$** (left-end 1-defect projector on $p_9$) | $\frac{q^{15}}{[9]_q[10]_q}$ | `25.77069828` | $1/q_0^{16}$ (`5.309×` off) |
| **$\mathcal{C}_9(8, 8)$** (full $E_{12} p_9 E_{21} p_9$ closure) | $\frac{q}{[9]^2[10]}\sum_{r=0}^8[9-r][r+1]$ | `6.293118405` | `21.74×` off |
| **$\mathcal{C}_9(0, 0)$** (full left-end closure) | $\frac{1}{[9]^2[10]}\sum_{r=0}^8 q^{17-4r}[9-r][r+1]$ | `4.215965295` | `32.45×` off |

### What Falls Away vs What Remains Open
- **Genuine simplification over two-row `Hom(Sym^8 V, Sym^9 V)`:** Only **one single row** of $n = 9$ $V$-strands (`Sym^9 V`, projector $p_9$) is needed — $[10]_q = \mathrm{Tr}_q(p_9)$ comes from the closed row and $[9]_q$ comes from the normalization of the 1-defect sector inside $p_9$ — eliminating the unlinked two-loop pair (`8` and `9` strands) and the vacuum-triangle choice of `2027-01-02-tetrahedral-flip-and-light.md`.
- **Six remaining walls (unclosed by single-row defect closure):**
  1. **Row length $n = 9$** (exact formula holds for every $n \ge 2$; $n = 9$ remains external / `N76`);
  2. **Vacuum background restriction** (full $p_9$ closure gives $1/6.293$, and flip-unflip on all-$u$ gives $q/([9][10])$; must project onto $E_8^{(1)}$ directly or onto all-$d$ hole vacuum $P_{\mathrm{vac}, d}$);
  3. **Exact boundary end $k = n - 1$** (left end $k = 0$ misses by $q_0^{16} = 5.31\times$; end-to-end $0 \to 8$ misses by $q_0^8 = 2.30\times$);
  4. **Explicit $U_q(\mathfrak{sl}_2)$ symmetry breaking** (proved by $\mathrm{ptr}_R(p_n) = \mathrm{ptr}_L(p_n) = \frac{[n+1]_q}{[2]_q} I_2$: no covariant morphism in $\mathbf{C}$ produces $\mathcal{A}_n(n-1)$);
  5. **Action-layer / impedance bridge** (no axiom equates this single-row closed trace to $\alpha_{\mathrm{EM}} = (Z_0/2)/R_K$, consistent with `#23022`);
  6. **Transcendental $+\frac{2}{3\pi} \notin K_q$ residual** separating $q_0[9]_{q_0}[10]_{q_0} = 136.823209$ from CODATA $137.035999$.

---

## 5. Lean 4 Formalization Blueprint Update (Now 12 Pure-Algebraic Theorems Ready)

Adding two zero-sorry, pure-commutative-ring Phase-8 theorems to the Phases 4–7 blueprint (ready whenever a host Lean slot frees):
11. **`wenzl_jones_1defect_closed_row`:** For all $n \ge 2$ and $k \in \{0, \dots, n-1\}$, $(p_n)_{e_k, e_k} = \frac{q^{n-1-2k}}{[n]_q}$ and $\mathcal{A}_n(k) = \frac{q^{2n-3-2k}}{[n]_q[n+1]_q}$, specializing to $\mathcal{A}_n(n-1) = \frac{1}{q[n]_q[n+1]_q}$ while $\mathcal{A}_n(0) = \frac{q^{2n-3}}{[n]_q[n+1]_q}$.
12. **`full_flip_closure_linear_scaling`:** $\mathcal{C}_n(n-1, n-1) = \frac{q}{[n]_q^2[n+1]_q}\sum_{r=0}^{n-1}[n-r]_q[r+1]_q$ (specializing to $\frac{n+2}{6n}$ at $q = 1$, strictly distinct from $\frac{1}{n(n+1)}$ for all $n \ge 2$).
