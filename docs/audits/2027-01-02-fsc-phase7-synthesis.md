# Synthesis: FSC Phase 7 — Single-Row Colour Sorting (`V ⊗ Sym^8 W`), Handle Coend `A^{⊗4}`, and `A_8` vs `E_8` Topology

**Date:** 2027-01-02
**Branch:** `claude/fsc-phase7-aether-handle-row-sorting-2027-01-02`
**Work Item:** `qou-vwl3`
**Pre-Registration Commit:** `f70bba4a772b02f5901c6c5318217d2a35985a8c` (`docs/audits/2027-01-02-fsc-phase7-preregistration.md`)
**Verification Script:** `docs/audits/scripts/fsc_phase7_aether_row_sorting_audit.py` (pure exact `sympy` / `DomainMatrix` / `Fraction`, zero `float64`, zero `mpmath`, exits `0` in `8.46s`, all symbolic assertions verified).
**Scope:** Research audit only — zero edits to `folio/`, Lean files, `def:standard-model`, or `ACCURACY.md`.

---

## Executive Verdict Table

| Test | Pre-Registered Question | Exact Outcome | Verdict |
|---|---|---|---|
| **7A-i & 7A-ii** | Does $\dim_q(V \otimes \mathrm{Sym}^N W) = [N+1]_q[N+2]_q$ uniquely single out $(d_V, d_W) = (2, 3)$ across $2 \le d_V, d_W \le 6$? | **YES.** Exact cancellation $[2]_q \cdot \frac{[N+1]_q[N+2]_q}{[2]_q} = [N+1]_q[N+2]_q$ holds for all $N = 1..12$ and uniquely selects $(d_V, d_W) = (2, 3)$ across all 25 pairs (both for all $N$ and at $N = 8$ alone; for $d_W \ge 4$, classical dim at $N=8$ is $\ge 330 > 90$). | **EXACT ALGEBRAIC LOCK (for `(2,3)` only)** |
| **7A-iii** | Does the neutral-Higgs letter share inside $V \otimes \mathrm{Sym}^8 W$ derive $1/(q[9]_q[10]_q)$? | **NO.** $\mathrm{Sym}^8 W$ has $SU(3)_W$ triality $8 \equiv 2 \pmod 3 \neq 0$ (**zero** colour-singlet states) and **5** pivotal-weight-$1$ monomials (`(0,8,0), (1,6,1), (2,4,2), (3,2,3), (4,0,4)`). Whole $v_-$ subspace gives $q^{-1}/[2]_q = 1/2.2321$; all 5 weight-$q^{-1}$ states give $5/(q[9][10]) = 1/27.3646$; hitting $1/(q[9][10])$ requires picking 1 of 5 states and $v_-$ over $v_+$, while Schur's lemma forbids a morphism $\emptystrand \to V$ (`higgs-bidoublet-vacuum.md`). | **NO-GO / UNFORCED SELECTION** |
| **7B-i** | Does `sorting-color-energy` act on $W$ with zero-energy kernel $\mathrm{Sym}^N W$, and does it select $W$ over $V$? | Explicit Jimbo $R$-matrix check ($4\times 4$ on $V^{\otimes 2}$, $9\times 9$ on $W^{\otimes 2}$, $27\times 27$ on $W^{\otimes 3}$) confirms $\ker H_{\mathrm{sort}}^{(3)} = \mathrm{Sym}^3(W)$ (rank $10$, $\mathrm{Tr}_q = [4]_q[5]_q/[2]_q$), with $\Lambda^2 W \cong W^* \not\cong \emptystrand$ (Hecke, not Temperley–Lieb). However, `sorting-color-energy*.md` applies identically to **any** fundamental Hecke strand ($V$ or $W$) and does not select $W$. | **EXACT KERNEL CONFIRMED; NO $W$-SELECTION** |
| **7B-ii** | Does the genus-4 Lyubashenko handle coend $A^{\otimes 4}$ produce $\mathrm{Sym}^8 W$? | **NO — SELF-DUALITY OBSTRUCTION.** $A_W^{\otimes 4} = (W^* \otimes W)^{\otimes 4} \cong (W^*)^{\otimes 4} \otimes W^{\otimes 4}$ carries $4$ copies of $W^*$ and $4$ copies of $W$. Because $W^* \not\cong W$ in $SU_q(3)$ (unlike self-dual $V^* \cong V$), its sorted symmetric subspace is $\mathrm{Sym}^4(W^*) \otimes \mathrm{Sym}^4(W)$ with $\dim_q = ([5]_q[6]_q/[2]_q)^2 = \mathbf{275.0277}$ (classical $\mathbf{225} \neq 45$), and $V \otimes \mathrm{Sym}^4(W^*) \otimes \mathrm{Sym}^4(W)$ gives $\mathbf{553.0523}$ (classical $\mathbf{450} \neq 90$). Moreover, no axiom restricts $\mathfrak{F}_{\mathcal{A}}$ to $W^* \otimes W$. | **NO-GO PROVED** |
| **7C-i & 7C-ii** | Confirm exact $A_8$ vs $E_8$ vs $D_8$ Seifert determinants, $D_8$ exclusion, and maximal-chain Euler theorem on $\Sigma_g$. | **PROVED.** Orientation independence $\det(q^{-1}V_T + q V_T^\top) = \det([2]_q I - A_T)$ holds for all trees: $A_8 \mapsto [9]_q$ (`10.3635`, $b=1, g=4$); $E_8 \mapsto q^8+q^6-q^2-1-q^{-2}+q^{-6}+q^{-8}$ (`2.0994`, $b=1, g=4$); $D_8 \mapsto q^8+q^6+q^{-6}+q^{-8}$ (`5.1431`, $b=3, g=3 \neq 4$, excluded). Maximal-chain theorem verified for $k = 1..12$: $A_{2g}$ has $b=1, g$; $A_{2g+1}$ has $b=2, g$; $A_{2g+2}$ forces genus $g+1$. | **EXACT TOPOLOGICAL THEOREM** |
| **7C-iii** | Are the electrical divider and the Higgs $V$-doublet the same object in `folio/`? | **NO.** Three distinct objects produce $1/(q[9]_q[10]_q)$ — passive cable forward-ratio $\sqrt{a/b} = q^{-1}$, $V$ basis-letter pivotal weight $K_{V,22} = q^{-1}$, and aether-ring $\hbar_q c_q = q^{-1}$ — with zero bridge theorem equating them. | **SEPARATE OBJECTS (NO BRIDGE)** |

*(Exact anchor used throughout from `docs/audits/scripts/fsc_phase6_torsion_monopole_cs_audit.py`: $q_0 = 1.1099785827513808\ldots$, giving $[9]_{q_0} = 10.36351759$, $[9]_{q_0}[10]_{q_0} = 123.2665305$, $q_0[9]_{q_0}[10]_{q_0} = 136.8232089$, CODATA $1/\alpha_{\mathrm{EM}}(0) = 137.0359992$.)*

---

## 1. Test 7A — `V ⊗ Sym^8 W` Single-Row Colour Sorting vs `Hom(Sym^8 V, Sym^9 V)`

### 1.1 Exact Standard-Model `(2, 3)` Cancellation Lock (7A-i & 7A-ii)
For a fundamental $U_q(\mathfrak{sl}_d)$ strand $X$ of degree $d$, $\dim_q(\mathrm{Sym}^N X) = \begin{bmatrix} N+d-1 \\ d-1 \end{bmatrix}_q$. Verified identically in $\mathbb{Z}[q, q^{-1}]$ for all $N = 1, \dots, 12$:
$$
\dim_q(V \otimes \mathrm{Sym}^N W) \;=\; [2]_q \cdot \begin{bmatrix} N + 2 \\ 2 \end{bmatrix}_q \;=\; [2]_q \cdot \frac{[N+1]_q [N+2]_q}{[2]_q} \;=\; [N+1]_q [N+2]_q \qquad (d_V = 2,\; d_W = 3).
$$
At $N = 8$:
- $\dim_q(\mathrm{Sym}^8 W) = \frac{[9]_q [10]_q}{[2]_q} = 61.29928022$ (classical $\binom{10}{2} = 45$);
- $\dim_q(V \otimes \mathrm{Sym}^8 W) = [9]_q [10]_q = 123.2665305$ (classical $90$);
- $q_0 \dim_q(V \otimes \mathrm{Sym}^8 W) = q_0 [9]_{q_0} [10]_{q_0} = 136.8232089$.

Exhaustive exact check across all $25$ pairs $(d_V, d_W) \in \{2, 3, 4, 5, 6\}^2$:
1. **Matching $[N+1]_q[N+2]_q$ for all $N = 1..8$:** unique solution **`(d_V, d_W) = (2, 3)`**.
2. **Matching $[9]_q[10]_q$ at $N = 8$ alone:** unique solution **`(d_V, d_W) = (2, 3)`**.
3. **Simplifying to *any* two-factor product $[a]_q[b]_q$ across $N = 2, 3, 4$:** only the degenerate linear family $d_W = 2$ (giving $[d_V]_q[N+1]_q$) and the unique quadratic case **`(d_V, d_W) = (2, 3)`** (giving $[N+1]_q[N+2]_q$). For every $d_W \ge 4$, the classical dimension at $N = 8$ is at least $2\binom{11}{3} = 330 > 90$ and the polynomial degree in $N$ is $d_W - 1 \ge 3$, so $[d_V]_q$ can never cancel $[d_W-1]_q!$.

### 1.2 Exact Weights, Colour Non-Neutrality, and Neutral-Higgs Share Obstructions (7A-iii)
Enumerating all $45$ monomials $x_1^{a_1} x_2^{a_2} x_3^{a_3} \in \mathrm{Sym}^8 W$ ($a_1 + a_2 + a_3 = 8$) with pivotal weights $K_W = \mathrm{diag}(q^2, 1, q^{-2})$ confirms $\sum_{a_1+a_2+a_3=8} q^{2(a_1 - a_3)} = \begin{bmatrix} 10 \\ 2 \end{bmatrix}_q$ identically, and exposes **four concrete obstructions** to reading $1/(q[9]_q[10]_q)$ as a canonical neutral-Higgs letter share in $V \otimes \mathrm{Sym}^8 W$:

1. **Zero colour-singlet states:** $\mathrm{Sym}^8 W$ is the irreducible $45$-dimensional $SU_q(3)$ representation $(8, 0)$, with triality $8 \equiv 2 \pmod 3 \neq 0$. It contains **no** $SU(3)_W$-invariant (colour-neutral) state.
2. **5-fold degeneracy of pivotal-weight-$1$ states:** Exactly **5** monomials of $\mathrm{Sym}^8 W$ have pivotal weight $q^{2(a_1 - a_3)} = 1$ ($a_1 = a_3$):
   $$
   (a_1, a_2, a_3) \in \bigl\{(0,8,0),\; (1,6,1),\; (2,4,2),\; (3,2,3),\; (4,0,4)\bigr\}.
   $$
3. **Exact share comparison:**

| Share Definition in $V \otimes \mathrm{Sym}^8 W$ | Exact Formula | $1 / \text{Share}$ at $q_0$ | Verdict |
|---|---|---|---|
| **Share 1:** whole $v_-$ subspace $v_- \otimes \mathrm{Sym}^8 W$ | $\frac{q^{-1}}{[2]_q}$ | `2.232052454` | Independent of $W$ and $N$ |
| **Share 2:** 1 chosen state $v_- \otimes w_0$ | $\frac{1}{q[9]_q[10]_q}$ | `136.8232089` | Hits bare formula only via **1-of-5** colour choice + **$v_-$ over $v_+$** choice |
| **Share 3:** all 5 weight-$q^{-1}$ states in $v_- \otimes \mathrm{Sym}^8 W$ | $\frac{5}{q[9]_q[10]_q}$ | `27.36464177` | Off by exact factor $5$ |
| **Share 4:** normalized Higgs letter $\frac{q^{-1}}{[2]_q}$ divided by $\dim_q(\mathrm{Sym}^8 W)$ | $\frac{q^{-1}/[2]_q}{[9]_q[10]_q/[2]_q} = \frac{1}{q[9]_q[10]_q}$ | `136.8232089` | Algebraically identical to Share 2 |

4. **Schur's lemma / Higgs bidoublet mismatch:** By `folio/meqou-standard-model/knots-particles-confinement/higgs-bidoublet-vacuum.md` (item 1), Schur's lemma forbids any nonzero morphism $\emptystrand \to V$ in $\mathbf{C}$; the physical Higgs vacuum lives in the bidoublet $X_H = V \otimes V^*$, where (`higgs-frobenius-nakayama.md` item 5) the neutral direction $\mathrm{diag}(q^{-1}, -q)$ has quantum trace $\tau = 0$ and the identity $1$ has $\tau = [2]_q$, not $q^{-1}$.

### 1.3 Side-by-Side Comparison: `V ⊗ Sym^8 W` vs `Hom(Sym^8 V, Sym^9 V)` (7A-iv)
- **`Hom(Sym^8 V, Sym^9 V)` (Phase 6 Test 6D, two-loop $V$):** Lives entirely in $\langle V \rangle$, splits via $SU_q(2)$ Clebsch–Gordan into $\bigoplus_{k=1}^9 \mathrm{Sym}^{2k-1} V$ (explaining `qou-sw31`'s Hopf-link sum $\sum_{k=1}^9 [2k]_q = [9]_q[10]_q$ and degenerate $6j$ dual), uses self-dual $V^* \cong V$, but requires **two** separate loops of $8$ and $9$ $V$-strands and does not use $W$ at all.
- **`V ⊗ Sym^8 W` (Phase 7 Test 7A, single-row $W$):** Uses only **one** row of $8$ $W$-strands plus **one** $V$-strand ($9$ strands total) and uniquely locks $(d_V, d_W) = (2, 3)$ via $[2]_q$ cancellation, **but** is colour-charged (triality $2 \bmod 3$), has a 5-fold weight-$1$ degeneracy, and fails to arise from the genus-4 handle coend $A_W^{\otimes 4}$ (Test 7B-ii below).

---

## 2. Test 7B — `sorting-color-energy` and the Handle Coend `A^{⊗4}` (`V` vs `W`)

### 2.1 Explicit Jimbo $R$-Matrix Sorting Energy on $V$ vs $W$ (7B-i)
Using the explicit $d^2 \times d^2$ Jimbo Hecke $R$-matrix $\check{R}^{(d)}$ on $X \otimes X$ (verified exact over $\mathbb{Z}[q, q^{-1}]$):
- Both $V$ ($d=2$, $4\times 4$) and $W$ ($d=3$, $9\times 9$) satisfy $(\check{R} - q)(\check{R} + q^{-1}) = 0$ and the spectral split $X \otimes X = \mathrm{Sym}^2 X \oplus \Lambda^2 X$ with gap $\Delta E_{\mathrm{colour}} = q + q^{-1} = [2]_q$:
  - On $V^{\otimes 2}$: $\mathrm{rank}(\mathrm{Sym}^2 V) = 3$ ($\dim_q = [3]_q$), $\mathrm{rank}(\Lambda^2 V) = 1$ ($\dim_q = 1$, so $\Lambda^2 V \cong \emptystrand$ and $e_i = [2]_q e_-$ is the Temperley–Lieb cup-cap).
  - On $W^{\otimes 2}$: $\mathrm{rank}(\mathrm{Sym}^2 W) = 6$ ($\dim_q = q^4+q^2+2+q^{-2}+q^{-4} = \frac{[3]_q[4]_q}{[2]_q}$), $\mathrm{rank}(\Lambda^2 W) = 3$ ($\dim_q = [3]_q$, so $\Lambda^2 W \cong W^* \not\cong \emptystrand$: Hecke antisymmetrizer, **not** Temperley–Lieb).
- Explicitly on $W^{\otimes 3}$ ($27 \times 27$): $\check{R}_1 \check{R}_2 \check{R}_1 = \check{R}_2 \check{R}_1 \check{R}_2$ holds identically; the zero-energy kernel of $H_{\mathrm{sort}}^{(3)} = [2]_q(e_-^{(1)} + e_-^{(2)}) = 2q I - \check{R}_1 - \check{R}_2$ is **precisely** $\mathrm{Sym}^3(W)$ ($\mathrm{rank}\, H_{\mathrm{sort}}^{(3)} = 17$, $\mathrm{rank}\, P_{\mathrm{Sym}^3 W} = 10$, $P^2 = P$, and exact pivotal trace $\mathrm{Tr}(K_W^{\otimes 3} P_{\mathrm{Sym}^3 W}) = \frac{[4]_q[5]_q}{[2]_q}$).
- **Corpus audit of `sorting-color-energy*.md`:** `folio/meqou-foundations/measurement-observation/sorting-color-energy.md` (line 1) states *"Observation sorts colour"* in foundations prose, where "colour" denotes the generic strand label of a fundamental Hecke representation $V$ (`sorting-color-energy-gap.md` line 1). Its proof (`sorting-color-energy-proof.md`) uses only $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$, which holds equally for $V$ and $W$ and selects neither.

### 2.2 Fatal Self-Duality Obstruction on the Genus-4 Handle Coend $A^{\otimes 4}$ (7B-ii)
1. **The coend includes all sectors:** `folio/meqou-foundations/quantum-observable-universes/internal-coend-reflection-equation-algebra.md` defines the Lyubashenko–Majid braided Hopf coend $\mathfrak{F}_{\mathcal{A}} = \int^{X \in \mathcal{A}} X^\vee \otimes X$ over **all** dualisable objects in $\langle V, W, L \rangle$ (whose fundamental truncation has $\dim_q(V^*\otimes V) = [2]_q^2 = 1 + [3]_q = 4.0437$, $\dim_q(W^*\otimes W) = [3]_q^2 = 1 + [2]_q[4]_q = 9.2641$, and $\dim_q(L^*\otimes L) = 1$, sum $= 14.3079$). No axiom in `def:frobenius-hopf-aether` or `S0–S2` restricts $\mathfrak{F}_{\mathcal{A}}$ to $W^*\otimes W$; in fact `aether-coend-growth-and-tl-trace.md` (item 1) derives the two-row Markov trace from $d_L = 1$ ($\Lambda^2 X \cong \emptystrand$), which holds for $V$ and **fails** for $W$ ($\dim_q(\Lambda^2 W) = [3]_q \neq 1$).
2. **Non-self-duality of $W$ destroys $\mathrm{Sym}^8 W$ inside $A_W^{\otimes 4}$:** For a genus-$4$ surface, the 4-handle coend $A^{\otimes 4}$ carries $4$ dual pairs $(X^* \otimes X)^{\otimes 4} \cong (X^*)^{\otimes 4} \otimes X^{\otimes 4}$:
   - For **$V$** ($d_V = 2$): $V^* \cong V$ is self-dual, so $A_V^{\otimes 4} \cong V^{\otimes 8}$, whose totally sorted kernel **is** $\mathrm{Sym}^8(V)$ ($\dim_q = [9]_q = 10.3635$, classical $9$).
   - For **$W$** ($d_W = 3$): **$W^* \not\cong W$** in $SU_q(3)$! Therefore $A_W^{\otimes 4} \cong (W^*)^{\otimes 4} \otimes W^{\otimes 4}$ has total triality $0 \pmod 3$, and sorting its $4$ $W^*$-legs and $4$ $W$-legs produces $\mathrm{Sym}^4(W^*) \otimes \mathrm{Sym}^4(W)$, NOT $\mathrm{Sym}^8(W)$:

| Object | Exact $\dim_q$ | Classical ($q=1$) | Value at $q_0$ | Triality ($\bmod 3$) |
|---|---|---|---|---|
| $\mathrm{Sym}^8(V) \subset A_V^{\otimes 4}$ ($V^* \cong V$) | $[9]_q$ | $9$ | `10.36351759` | — |
| $\mathrm{Sym}^4(W^*) \otimes \mathrm{Sym}^4(W) \subset A_W^{\otimes 4}$ | $\left(\frac{[5]_q[6]_q}{[2]_q}\right)^2$ | **$225$** | **`275.0276916`** | $0$ (neutral possible) |
| $V \otimes \mathrm{Sym}^4(W^*) \otimes \mathrm{Sym}^4(W)$ | $[2]_q \left(\frac{[5]_q[6]_q}{[2]_q}\right)^2$ | **$450$** | **`553.0523233`** | $0$ |
| $\mathrm{Sym}^8(W)$ (**NOT** in $A_W^{\otimes 4}$!) | $\frac{[9]_q[10]_q}{[2]_q}$ | $45$ | `61.29928022` | $2$ (charged!) |
| $V \otimes \mathrm{Sym}^8(W)$ | $[9]_q[10]_q$ | $90$ | `123.2665305` | $2$ |

   Obtaining $\mathrm{Sym}^8(W)$ from $4$ handles of $\Sigma_4$ therefore requires explicitly **breaking $W^* \neq W$ duality** (turning $4$ anti-colour legs into $4$ colour legs, changing triality from $0$ to $2 \pmod 3$).

---

## 3. Test 7C — Exact $A_8$ vs $E_8$ vs $D_8$ Seifert Forms, Maximal-Chain Topology, and the Electrical-Divider vs Higgs-Doublet Loose End

### 3.1 Orientation Independence & Dynkin Tree Seifert Determinants on Genus 4 (7C-i)
For **every** tree $T$ on $n$ vertices with adjacency matrix $A_T$ and **any** edge-oriented Seifert matrix $V_T$ ($1$ on the diagonal, $-1$ on oriented edges, so $V_T + V_T^\top = 2I - A_T$), every cycle in the determinant expansion of $M_T(q) = q^{-1} V_T + q V_T^\top$ is a disjoint union of $1$-cycles (diagonal entries $[2]_q$) and $2$-cycles (edge pairs contributing $-(-q^{-1})(-q) = -1$, independent of edge direction). Hence identically in $\mathbb{Z}[q, q^{-1}]$:
$$
\det\bigl(q^{-1} V_T + q V_T^\top\bigr) \;=\; \det\bigl([2]_q I - A_T\bigr).
$$
Verified symbolically (for two distinct orientations each) across $A_8$, $E_8$, and $D_8$, together with the skew intersection matrix $\Omega_T = V_T - V_T^\top$ giving boundary count $b = \mathrm{nullity}(\Omega_T) + 1$, genus $g = \mathrm{rank}(\Omega_T)/2$, and Euler characteristic $\chi = 2 - 2g - b = 1 - n$:

| Tree $T$ | $\det(\Omega_T)$ | $\mathrm{rank}(\Omega_T)$ | $\mathrm{nullity}(\Omega_T)$ | $(b, g, \chi)$ | $\det(q^{-1}V_T + q V_T^\top)$ | $q=1$ | Value at $q_0$ |
|---|---|---|---|---|---|---|---|
| **$A_8$ (`T(2,9)`)** | $1$ | $8$ | $0$ | $(1, \mathbf{4}, -7)$ | $[9]_q = q^8+q^6+q^4+q^2+1+q^{-2}+q^{-4}+q^{-6}+q^{-8}$ | $9$ | `10.36351759` |
| **$E_8$ (`T(3,5)`)** | $1$ | $8$ | $0$ | $(1, \mathbf{4}, -7)$ | $q^8+q^6-q^2-1-q^{-2}+q^{-6}+q^{-8}$ | $1$ | `2.099370104` |
| **$D_8$ (excluded)** | $0$ | $6$ | $2$ | $(3, \mathbf{3}, -7)$ | $q^8+q^6+q^{-6}+q^{-8} = [9]_q - [5]_q$ | $4$ | `5.143076313` |

*(Exact algebraic observation: $\det(M_{A_8}) - \det(M_{E_8}) = [5]_q + [3]_q = [2]_q[4]_q = [3]_q^2 - 1 = \dim_q(\mathrm{adj}\,SU_q(3)) = 8.264147484$ at $q_0$.)*
$D_8$ is cleanly excluded from genus $4$ because its two leaves attached to vertex $5$ force $\mathrm{nullity}(\Omega_{D_8}) = 2$, so $b = 3$ and $g = 3$ (not $g = 4$).

### 3.2 Maximal-Chain Euler Theorem on $\Sigma_g$ (7C-ii)
Verified symbolically for all $k = 1, \dots, 12$ on the path plumbing $A_k$ ($\chi = 1 - k$, $\det(q^{-1}V_{A_k} + q V_{A_k}^\top) = [k+1]_q$):
- **$k = 2g$ (even):** $\det(\Omega_{A_{2g}}) = 1$, $\mathrm{nullity} = 0 \implies b = 1$ (one boundary cap disc), genus $g$, $\chi = 1 - 2g$. At $g = 4$: **$k = 8$** ($\det = [9]_q$).
- **$k = 2g + 1$ (odd):** $\det(\Omega_{A_{2g+1}}) = 0$, $\mathrm{nullity} = 1 \implies b = 2$ (two boundary discs: cap + cup), genus $g$, $\chi = -2g$. At $g = 4$: **$k = 9$** ($\det = [10]_q$).
- **$k = 2g + 2$ (even):** $\det(\Omega_{A_{2g+2}}) = 1$, $\mathrm{nullity} = 0 \implies b = 1$, genus **$g + 1$** (cannot embed on $\Sigma_g$). At $g = 4$: $k = 10$ requires genus $5$.

Thus the pair $(8, 9)$ (determinants $[9]_q, [10]_q$) is genuinely the maximal even/odd chain pair embeddable on a genus-$4$ surface $\Sigma_4$ — though Bring's surface itself is still an external choice (`2027-01-02-surface-of-the-strands.md`, `N76`), and plumbing $A_8$ into $A_9$ does not explain why the electromagnetic coupling equals the corner Schur difference $1/(q[9]_q[10]_q)$.

### 3.3 Electrical-Divider vs Higgs-Doublet Loose End (7C-iii)
Three **completely distinct** objects in the repository share the numerical expression $1/(q[9]_q[10]_q)$:

| Object | Corpus Reference | Origin of $q^{-1}$ | Structure / Symmetries | Bridge to Others? |
|---|---|---|---|---|
| **1. Electrical cable / parallel-wire divider** | `CircuitShares.lean`, `2027-01-02-what-the-circuit-says.md` §§4, 11 | Forward/backward link asymmetry $\sqrt{a/b} = q^{-1}$ | 1D passive reciprocal cable $q K$ (`prop:colour-ladder-massive-kenyon-chain`), no $SU(2)_L$, no $W$-colour | **None** |
| **2. Higgs / $V$-doublet basis-letter share** | `2027-01-02-tetrahedral-flip-and-light.md` §10, `higgs-frobenius-nakayama.md`, `V ⊗ Sym^8 W` | Pivotal weight $K_{V,22} = q^{-1}$ of basis vector $v_- \in V$ | Fundamental weak doublet $V$ (not a morphism $\emptystrand \to V$ by Schur's lemma in `higgs-bidoublet-vacuum.md`) | **None** |
| **3. Aether-ring Coulomb factor** | `QOU/Observations/CoulombVacuumRing.lean` | Chiral aether-ring product $\hbar_q c_q = q^{-1} \in K_q \setminus K$ | Coupled to open vacuum-ring premise `[9]_q[10]_q e_0^2 = \hbar c` | **None** |

No page or Lean theorem identifies the cable's directed ratio $\sqrt{a/b}$ with the Higgs doublet's basis-letter pivotal weight $K_{V,22}$ or with $\hbar_q c_q$. Sharing one Laurent monomial $q^{-1}/([9]_q[10]_q)$ across three different formalisms is not a structural identification.

---

## 4. Test 7D — Brutally Honest Synthesis Verdict

### What Phase 7 Genuinely Unifies
1. **Unique `(2, 3)` cancellation:** $\dim_q(V \otimes \mathrm{Sym}^N W) = [N+1]_q[N+2]_q$ holds across $2 \le d_V, d_W \le 6$ **if and only if** $(d_V, d_W) = (2, 3)$ (exact match to `S0`).
2. **Explicit $W$-sorting kernel:** The Hecke sorting Hamiltonian $H_{\mathrm{sort}}$ of `sorting-color-energy` has exact zero-energy kernel $\mathrm{Sym}^N W$ ($\dim_q = \frac{[N+1]_q[N+2]_q}{[2]_q}$), verified explicitly at $N=3$ ($27 \times 27$).
3. **Maximal-chain $(8, 9)$ boundary on $\Sigma_4$ & $D_8$ exclusion:** Orientation-independent tree Seifert determinants confirm $A_8 \mapsto [9]_q$, $E_8 \mapsto q^8+q^6-q^2-1-q^{-2}+q^{-6}+q^{-8}$, $D_8$ excluded ($g=3$), and $(k=8, k=9)$ as the unique maximal even/odd chains on genus $4$.

### Six Exact Walls Still Blocking Any Derivation of $\alpha_{\mathrm{EM}}$
1. **Handle-coend self-duality wall (`7B-ii`):** Because $W^* \not\cong W$, the genus-4 colour handle coend $A_W^{\otimes 4} \cong (W^*)^{\otimes 4} \otimes W^{\otimes 4}$ produces $\mathrm{Sym}^4(W^*) \otimes \mathrm{Sym}^4(W)$ ($\dim_q = 275.03$, classical $225$), **not** $\mathrm{Sym}^8 W$ ($\dim_q = 61.30$, classical $45$).
2. **Colour non-neutrality & 5-fold degeneracy (`7A-iii`):** $\mathrm{Sym}^8 W$ has $SU(3)_W$ triality $2 \bmod 3 \neq 0$ (zero colour singlets) and $5$ pivotal-weight-$1$ states; hitting $1/(q[9][10])$ requires picking $1$ of $5$ states and $v_-$ over $v_+$.
3. **No $W$-only restriction in the axioms (`7B-i, 7B-ii`):** Neither `sorting-color-energy` nor `def:frobenius-hopf-aether` selects $W$ over $V$ (and `aether-coend-growth-and-tl-trace.md` selects $d = 2$ via $d_L = 1$).
4. **No bridge between the three $q^{-1}/([9][10])$ objects (`7C-iii`):** The electrical cable's $\sqrt{a/b}$, the $V$-doublet's basis vector $v_-$ (forbidden as a morphism $\emptystrand \to V$ by Schur's lemma), and `CoulombVacuumRing.lean`'s $\hbar_q c_q$ remain formally disjoint.
5. **Action-layer / impedance bridge wall (Phases 1–7):** No axiom equates a representation/wire share to $\alpha_{\mathrm{EM}} = (Z_0/2)/R_K$ (consistent with the locked `2027-01-02` Option-1 owner ruling in `#23022`).
6. **Transcendental $+\frac{2}{3\pi}$ residual wall (Phases 5–6):** Bridging $q_0[9]_{q_0}[10]_{q_0} = 136.823209$ to CODATA $137.035999$ requires transcendental $\pi \notin K_q$ (`+2/(3\pi)` $= b_1/\mathrm{Area}(\Sigma_4)$, already proved to be 1 of 6 free zero-mode readings in `ZeroModeReadingFree.lean`).

---

## 5. Lean 4 Formalization Blueprint Update (Now 10 Pure-Algebraic Theorems Ready)

Adding three zero-sorry, pure-commutative-ring Phase-7 theorems to the Phase 4–6 blueprint (ready whenever a host Lean slot opens):
8. **`dim_V_tensor_SymN_W_eq_prod`:** Over any commutative ring with invertible $q, [2]_q$, $[2]_q \cdot \begin{bmatrix} N+2 \\ 2 \end{bmatrix}_q = [N+1]_q [N+2]_q$ for all $N$, and uniqueness of $(d_V, d_W) = (2, 3)$ across $2 \le d_V, d_W \le 6$.
9. **`tree_seifert_orientation_independent`:** For $A_8$, $E_8$, $D_8$ (and all $A_k$), $\det(q^{-1} V_T + q V_T^\top) = \det([2]_q I - A_T)$ identically, with $A_8 \mapsto [9]_q$, $E_8 \mapsto q^8+q^6-q^2-1-q^{-2}+q^{-6}+q^{-8}$, $D_8 \mapsto [9]_q - [5]_q$, and $\det(M_{A_8}) - \det(M_{E_8}) = [3]_q^2 - 1$.
10. **`handle_coend_W_self_duality_gap`:** $\dim_q(\mathrm{Sym}^4 W^* \otimes \mathrm{Sym}^4 W) = \left(\frac{[5]_q[6]_q}{[2]_q}\right)^2 \neq \frac{[9]_q[10]_q}{[2]_q} = \dim_q(\mathrm{Sym}^8 W)$ (already separated at $q = 1$: $225 \neq 45$).
