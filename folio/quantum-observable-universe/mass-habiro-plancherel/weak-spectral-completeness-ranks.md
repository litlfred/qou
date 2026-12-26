This remark gives the ranks of the eight joint projectors $E_{abc}$ of
[weak spectral completeness](#prop:weak-spectral-completeness) in the generic
Hecke algebra $H_6(q)$, together with the pure-vector trace of the three carriers.
The argument below is a finite count in Young's seminormal basis, recorded here rather than in the statement.

In $H_6(q)$ over $R = \mathbb{Q}(q)$, the $E_{abc}$ have ranks
$11$ (all sym), $9$ (each of the six mixed patterns) and $11$ (all
alt) on $\bigoplus_{\lambda \vdash 6} V_\lambda$, which has rank
$\sum_{\lambda \vdash 6} f_\lambda = 76$. Of these $76$ seminormal basis vectors, $20$ are **pure**, i.e. joint
eigenvectors of all three generators, with per-pattern multiplicities
$(4, 2, 1, 3, 3, 1, 2, 4)$. The trace of
$\sigma_1^4 \sigma_3^6 \sigma_5^8$ over the pure vectors only is the
**bar-self-dual pure cell-content trace**

$$
  \mathrm{tr}_{\rm pure}\bigl(\sigma_1^4 \sigma_3^6 \sigma_5^8\bigr)
  \;=\;
  4\bigl(q^{18} + q^{-18}\bigr) +
  2\bigl(q^{10} + q^{-10}\bigr) +
  \bigl(q^{6} + q^{-6}\bigr) +
  3\bigl(q^{2} + q^{-2}\bigr)
  \;\in\; R,
$$

which is read off from cell-content multiplicities without Plancherel
weights.

**Ranks.** Work over $\mathbb{Q}(q)$ in
[Hoefsmit's seminormal form](#thm:hoefsmit-ew-cell-content) on
$\bigoplus_{\lambda\vdash 6} V_\lambda$. Every matrix entry is a rational function
whose denominator is a product of $q$-integers $[d]_q$. Each such factor equals $d \ne 0$
at $q = 1$, so the matrices of $E_{abc}$ can be specialised at $q = 1$. The trace of an
idempotent matrix over a field of characteristic zero is its rank. So
$\mathrm{tr}\,E_{abc}$ is an integer constant in $\mathbb{Q}(q)$, and it equals its own
value at $q = 1$. At $q = 1$ the generators become the transpositions
$s_1, s_3, s_5$, and $E_{abc}$ becomes the projector onto the $\chi_{abc}$-isotypic part
for the subgroup $S_2^3 = \langle s_1, s_3, s_5\rangle$, where $\chi_{abc}$ is the
character that is trivial in the $+$ slots and the sign character in the $-$ slots.
Hence

$$
  \mathrm{rank}\,E_{abc}
  \;=\; \frac18 \sum_{g\in S_2^3}\chi_{abc}(g)\sum_{\lambda\vdash 6}\chi_\lambda(g)
  \;=\; \frac18 \sum_{g\in S_2^3}\chi_{abc}(g)\,\#\{x\in S_6 : x^2 = g\},
$$

by the Frobenius–Schur count, which applies because every irreducible character of
$S_6$ is real with indicator $+1$. The number of square roots is $76$ for $g = 1$. It is
$0$ for a single transposition and for the product of all three, since the square of a
permutation has an even number of $2$-cycles. It is $4$ for each product of two of the transpositions: two $4$-cycles
square to it, and each can be paired with either choice on the remaining pair. The three
products of two transpositions all get sign $+1$ when $a = b = c$, which gives
$(76 + 12)/8 = 11$. For a mixed pattern their signs are $+1, -1, -1$ in some order,
which gives $(76 - 4)/8 = 9$. The total $76 = \sum_\lambda f_\lambda$ is the number of
involutions in $S_6$, the $g = 1$ case of the same count.

**Pure vectors and the trace.** In the seminormal basis $\{v_T\}$, $\sigma_i$ fixes the
line through $v_T$ exactly when $i$ and $i+1$ lie in the same row of $T$ (eigenvalue
$q$) or in the same column (eigenvalue $-q^{-1}$). So the pure vectors are the standard
tableaux of size $6$ in which each of the pairs $\{1,2\}, \{3,4\}, \{5,6\}$ shares a row
($+$) or a column ($-$). Listing them over the eleven shapes gives $20$ tableaux, with
multiplicities

$$
  {+}{+}{+}: 4,\quad {+}{+}{-}: 3,\quad {+}{-}{+}: 1,\quad {+}{-}{-}: 2,\quad
  {-}{+}{+}: 2,\quad {-}{+}{-}: 1,\quad {-}{-}{+}: 3,\quad {-}{-}{-}: 4,
$$

with the slots in the order $(\sigma_1, \sigma_3, \sigma_5)$. Read with the slot order
reversed, this is the list $(4,2,1,3,3,1,2,4)$ of the statement. On a pure vector of
pattern $(a,b,c)$, $\sigma_1^4\sigma_3^6\sigma_5^8$ acts by
$q^{\pm 4}q^{\pm 6}q^{\pm 8}$, with signs from $a, b, c$. Summing gives
$4q^{\pm18}$ from ${\pm}{\pm}{\pm}$, $2q^{\pm10}$ from ${\mp}{\pm}{\pm}$,
$q^{\pm 6}$ from ${\pm}{\mp}{\pm}$, and $3q^{\pm 2}$ from ${\pm}{\pm}{\mp}$. This is the
displayed trace. It is bar-self-dual for a structural reason. Transposing a tableau is
a bijection between pure vectors that swaps rows with columns, so it sends pattern
$(a,b,c)$ to its complement. Complementary patterns therefore have equal multiplicity,
and $q \mapsto q^{-1}$ exchanges their eigenvalues.

**A second route to the ranks.** Over $\mathbb{Q}(q)$ the trace of an idempotent on a
finite-dimensional representation equals its rank. The trace of
$E_{abc}$ on $V_\lambda$ was computed exactly in Young's seminormal form
of $H_6(q)$, with $q$ a formal variable, after checking the Hecke and
braid relations symbolically; summed over $\lambda \vdash 6$ it is the
constant $11$, $9$ or $11$ in $\mathbb{Q}(q)$. The value is therefore
the same at every $q$ where the seminormal form is defined, and agrees
with the restriction count from $S_6$ to $S_2 \times S_2 \times S_2$ at
$q = 1$.

**Cell-content trace, not Plancherel weight.**

The aether-level structural quantity is the pure cell-content
trace, computed directly from the eight pure-pattern
multiplicities $(4, 2, 1, 3, 3, 1, 2, 4)$. It is a partial trace over
the $20$ pure seminormal vectors; the full trace of
$\sigma_1^4\sigma_3^6\sigma_5^8$ on $\bigoplus_{\lambda \vdash 6} V_\lambda$
weights the same eigenvalues by the joint ranks $(11, 9, \ldots, 9, 11)$
instead. The pure trace is

$$
  \mathrm{tr}_{\rm pure}\bigl(\sigma_1^4 \sigma_3^6 \sigma_5^8\bigr)
  \;=\;
  4\bigl(q^{18} + q^{-18}\bigr) +
  2\bigl(q^{10} + q^{-10}\bigr) +
  \bigl(q^{6} + q^{-6}\bigr) +
  3\bigl(q^{2} + q^{-2}\bigr)
  \;\in\; R.
$$

This expression is **bar-self-dual** under
$\iota \colon q \mapsto q^{-1}$.
The duality is automatic from the disjoint-strand-pair
construction: the two eigenvalues $q^{2k}, q^{-2k}$ of each
$\sigma_i^{2k}$ are exchanged by $\iota$, and the multiplicities of a
sym/alt pattern and its complement agree, so disjoint products preserve
the duality.

The Plancherel-weighted form
$\mathcal{N}_{\rm sym}^{\rm Plancherel} = q^4 (1 + q^2 + q^4)/3$
is **not** bar-self-dual and differs from $\mathrm{tr}_{\rm pure}$
by a factor of $\sim 22$ at $q_0$. It is retained only as a
legacy/degenerate reference; the cell-content trace is operative.

**Open downstream question — the weak-scale crossing count**

This section states an open question that this proposition does not
settle. The weak-scale crossing count $N_v$ is proposed to be a function
of the bar-self-dual cell-content trace over the EW force-carrier
sector, of the form

$$
  N_v \;\stackrel{?}{=}\;
  F\bigl( [2]_q,\, [4]_q,\, [6]_q,\, [8]_q,\,
  \mathrm{tr}_{\rm pure}(\sigma_1^4 \sigma_3^6 \sigma_5^8) \bigr)
$$

for some $R$-rational function $F$. Bar-self-duality of
$\mathrm{tr}_{\rm pure}$ constrains admissible $F$ to be invariant under
$\iota \colon q \mapsto q^{-1}$. No $F$ has been derived. A PSLQ search on
the basis $\{[2]_q, [4]_q, [6]_q, [8]_q, q^k, h^k,
\mathrm{tr}_{\rm pure}\}$ would be an integer-relation fit against the
measured value, not a derivation; the same holds for any expression of
$G_F = 1/(\sqrt{2}\,N_v^2 E_\times^2 \mu_\times^2)$, with $\mu_\times = m_e/(3E_\times)$, built on such a fit.
