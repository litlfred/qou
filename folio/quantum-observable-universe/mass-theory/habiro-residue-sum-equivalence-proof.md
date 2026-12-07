The two constructions agree because they are two ways of writing out one rational
function. The Markov trace of a fixed braid word is an element of $\mathbb{Q}(u)$,
$u = q^{1/2}$. The Habiro side expands its numerator in the cyclotomic basis
$(u;u)_m$. The residue side splits the same function into its polynomial part and its
principal parts at its poles. Both are exact identities in $\mathbb{Q}(u)$, so they
remain equal after evaluation at any $u_0$ that is not a pole. This proof covers the
residue spectral sum in this Mittag-Leffler form, which is how it is evaluated in the
numerical comparison. It does not cover the formal reading of
[the Gröbner–Shirshov residue spectral sum](#prop:gb-residue-spectral-sum), where the
stratum residues carry the quantum dilogarithm $\Phi_q$ and a formal Cauchy kernel.
Identifying those residues with the principal parts below is not proved here, and
neither is the [proton instance](#conj:gs-archimedean-agreement-residue).

**Step 1: the trace is a rational function with known poles.** Fix $T_w \in H_n(q)$.
By [the pole structure of the mass trace](#prop:full-pole-structure-mass-trace), which
rests on Jones's description of the Markov trace \cite{jones1987},
$\mathrm{tr}_M(T_w)$ is a polynomial of degree at most $n-1$ in
$z = q^3/(q^2+1)$ with coefficients in $\mathbb{Z}[h]$, $h = q - q^{-1}$. Substituting
$q = u^2$ and clearing denominators gives

$$
  f_w(u) \;:=\; \mathrm{tr}_M(T_w)\big|_{q = u^2} \;=\; \frac{\widetilde N(u)}{D(u)},
  \qquad
  D(u) \;=\; c\, u^{e}\,(u^4 + 1)^{n-1},
$$

with $\widetilde N \in \mathbb{Z}[u]$, a nonzero integer $c$ and some $e \ge 0$.
After cancelling common factors, the only poles of $f_w$ are $u = 0$ and the four
primitive eighth roots of unity, the roots of $u^4 + 1$. Neither is a positive real
number, so $f_w(u_0)$ is defined for every $u_0 = q_0^{1/2}$ with $q_0 > 0$. (At
$q_0 = 0$ both sides are undefined.)

**Step 2: the Habiro side is a finite rewriting of the numerator.** The cyclotomic
coefficients come from repeated division. Put $N_0 = \widetilde N$. For
$m = 0, 1, 2, \dots$, divide $N_m$ by $1 - u^{m+1}$:

$$
  N_m \;=\; a_m + (1 - u^{m+1})\, N_{m+1}, \qquad \deg a_m \le m .
$$

The divisor has leading coefficient $-1$, which is a unit, so $a_m$ and $N_{m+1}$ keep
integer coefficients. Substituting each line into the one before telescopes to

$$
  \widetilde N \;=\; \sum_{m=0}^{M} a_m\,(u;u)_m \;+\; (u;u)_{M+1}\, N_{M+1}.
$$

Each division lowers the degree by $m+1$, so after finitely many steps
$\deg N_M \le M$. Then $a_M = N_M$, $N_{M+1} = 0$, and the expansion stops. So the
cyclotomic expansion $\widetilde N = \sum_m a_m(u)\,(u;u)_m$ is an identity of
polynomials, and the Habiro value
$\sum_m a_m(u_0)(u_0;u_0)_m / D(u_0)$ is $f_w(u_0)$. Reading the expansion in the Habiro
ring adds nothing at this stage: $\mathbb{Z}[u]$ embeds in its Habiro completion
\cite{habiro2004}, and on the image of a polynomial the archimedean realization is
evaluation.

**Step 3: the residue side is the partial-fraction decomposition of the same
function.** The factors $u^{e}$ and $(u^4+1)^{n-1}$ are coprime in $\mathbb{Q}[u]$.
Division with remainder followed by Bézout's identity therefore gives a unique
decomposition

$$
  f_w(u) \;=\; P(u) \;+\; \sum_{j=1}^{e} \frac{\alpha_j}{u^{j}}
  \;+\; \frac{B(u)}{(u^4+1)^{n-1}},
  \qquad \deg B < 4(n-1).
$$

The three terms are the entire part, the origin-polar part and the cyclotomic part.
Over $\mathbb{Q}(\zeta_8)$ the last term splits further into principal parts
$\sum_j \beta_{\zeta,j}(u - \zeta)^{-j}$ at each root $\zeta$ of $u^4 + 1$. The
coefficient $\beta_{\zeta,j}$ is the residue of $(u-\zeta)^{j-1} f_w$ at $\zeta$, so
this is the residue sum at roots of unity. Galois conjugation permutes the four roots
together with their coefficients, so the sum of the four principal parts has rational
coefficients and equals $B/(u^4+1)^{n-1}$. Again this is an identity in
$\mathbb{Q}(u)$: no limit and no analytic continuation is involved.

**Step 4: evaluation.** Steps 2 and 3 express the same element $f_w \in \mathbb{Q}(u)$
in two ways. Evaluation at $u_0 > 0$ is a ring map on the rational functions regular at
$u_0$, so

$$
  \frac{\sum_m a_m(u_0)\,(u_0;u_0)_m}{D(u_0)}
  \;=\; f_w(u_0) \;=\;
  P(u_0) + \sum_{j} \alpha_j u_0^{-j} + \sum_{\zeta, j} \beta_{\zeta,j}\,(u_0 - \zeta)^{-j}.
$$

This is the claimed agreement. The neutron case shows how the pieces behave: its
denominator has no factor $u^4 + 1$, so $B = 0$ and the cyclotomic part vanishes
identically. The direct seminormal trace computes the same $f_w$ a third way, because
the Markov trace is a weighted sum of matrix traces whose entries all lie in
$\mathbb{Q}(u)$. ∎
