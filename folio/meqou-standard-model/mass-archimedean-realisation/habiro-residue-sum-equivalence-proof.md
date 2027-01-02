The two constructions agree because they are two ways of writing out one rational
function. The Markov trace of a fixed braid word is an element of $\mathbb{Q}(u)$,
with $u^2 = q$, and a known integer denominator. The Habiro side expands its numerator in
the cyclotomic basis $(u;u)_m$; the residue side splits the same function into its
polynomial part and its principal parts. Both are exact identities of integer polynomials
after clearing the denominator, so they remain equal after evaluation at any $u_0$ at
which $u_0$ and $u_0^4 + 1$ are invertible.

**Step 1: the cleared numerator.** By [the residue spectral sum](#meqou-geometry-and-mass:prop:gb-residue-spectral-sum),
Step 2, which rests on [the pole structure of the mass trace](#prop:full-pole-structure-mass-trace),
there are $e \ge 0$ and $\widetilde N \in \mathbb{Z}[u]$ with
$$
  u^{e}\,(u^4 + 1)^{n-1}\, f_w(u) \;=\; \widetilde N(u).
$$
That proposition also gives the partial-fraction decomposition of item 2, by division with
remainder of integer polynomials by the coprime monic polynomials $u^{e}$ and
$(u^4+1)^{n-1}$.

**Step 2: the Habiro side is a finite rewriting of the numerator.** The cyclotomic
coefficients come from repeated division. Put $N_0 = \widetilde N$. For
$m = 0, 1, 2, \dots$, divide $N_m$ by $1 - u^{m+1}$:
$$
  N_m \;=\; a_m + (1 - u^{m+1})\, N_{m+1}, \qquad \deg a_m \le m .
$$
The divisor has leading coefficient $-1$, which is a unit, so $a_m$ and $N_{m+1}$ keep
integer coefficients. Substituting each line into the one before telescopes to
$$
  \widetilde N \;=\; \sum_{m=0}^{M-1} a_m\,(u;u)_m \;+\; (u;u)_{M}\, N_{M}.
$$
While $N_{m+1} \ne 0$ its degree is $\deg N_m - (m+1)$, so the degrees strictly decrease and
some $N_M$ is $0$; the expansion then stops, and
$\widetilde N = \sum_{m<M} a_m(u)\,(u;u)_m$ is an identity of polynomials. Since
$\mathbb{Z}[u]$ embeds in its Habiro completion
([the pole structure of the mass trace](#prop:full-pole-structure-mass-trace), Part 2),
this finite sum is also the cyclotomic expansion of the image of $\widetilde N$ there.

**Step 3: evaluation.** Write $C = (u^4+1)^{n-1}$. From Step 1,
$f_w = u^{-e} C^{-1} \widetilde N$ wherever $u$ and $u^4+1$ are invertible, and
substituting Step 2 gives the Habiro value. Substituting the decomposition
$\widetilde N = P\,u^{e} C + A\,C + B\,u^{e}$ instead gives
$f_w = P + A\,u^{-e} + B\,C^{-1}$, the residue value. Both are identities in any commutative
ring where $u$ and $u^4+1$ are units, hence at the real number $u_0 > 0$ with $u_0^2 = q_0$, where
$u_0^4 + 1 > 0$:
$$
  \frac{\sum_m a_m(u_0)\,(u_0;u_0)_m}{D(u_0)}
  \;=\; f_w(u_0) \;=\;
  P(u_0) + \frac{A(u_0)}{u_0^{e}} + \frac{B(u_0)}{(u_0^4+1)^{n-1}} .
$$
This is the claimed agreement. The neutron case shows how the pieces behave: its
denominator has no factor $u^4 + 1$, so $B = 0$ and the cyclotomic part vanishes
identically. The direct seminormal trace computes the same $f_w$ a third way, because
the Markov trace is a weighted sum of matrix traces whose entries all lie in
$\mathbb{Q}(u)$. ∎
