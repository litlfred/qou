## Degeneracy of the program

Two properties of the [operator-selection program](#prop:operator-selection-lp)
show that it is not a *selection principle*, although downstream blocks have read it
as one. Neither is part of the proposition: the first needs a feasible point with
objective $0$, whose existence is not proved here, and the second is a computation.

**The optimal value is zero when the objective can vanish.** The NF basis begins with the empty
word, so $b_1 = \mathbf{1}$ and hence

$$G_{1j} \;=\; \mathrm{tr}_M(\mathbf{1}\cdot b_j) \;=\; t_j .$$

The first row of the Gram matrix is the objective vector, so the Frobenius
positivity constraint at $i = 1$ reads $\sum_j t_j x_j \geq 0$ — the objective
itself, bounded below by zero. The program therefore minimises $t\cdot x$
subject to $t\cdot x \geq 0$, and its optimal value is $0$ as soon as some
feasible point has $t \cdot x = 0$ (item 4 of the proposition). That such a
point exists for every $n$ and $q$ is not proved here. Given such a point, the
optimal value is $0$, and strong duality (below) gives a dual optimum
$(y_0^*, y^*, w^*)$ with $n_{\mathrm{target}}\, y_0^* - M \sum_j w_j^* = 0$. At a dual
optimum with no active box constraint, $w^* = 0$, this reads
$n_{\mathrm{target}}\, y_0^* = 0$, so $y_0^* = 0$ because $n_{\mathrm{target}} > 0$
(item 4 gives the inequality $n_{\mathrm{target}}\, y_0 \le 0$ for every such dual
point without strong duality). Then the net constraint carries no shadow price, and
$n_{\mathrm{target}}$ cannot influence the objective. If the box is active,
$y_0^* = M \sum_j w_j^* / n_{\mathrm{target}}$ is a price of the box, not of the net
constraint.

**The set of minimisers is not a point.** It is
$\{x : \sum_i x_i = n_{\mathrm{target}},\; (Gx)_1 = 0,\; (Gx)_i \geq 0\ (i \geq 2)\}$,
a positive-dimensional face. At $n = 3$ it carries at least six vertices, all at
objective $0$, occurring in mirror pairs under $\sigma_0 \leftrightarrow \sigma_1$.
Since $t$ and $G$ are mirror-invariant the optimal set is mirror-closed, so a
unique minimiser would have to be mirror-symmetric; none of these vertices is.
The program therefore does not determine a distinguished $\Phi^*$, and which
vertex a solver returns is a property of its pivoting rule.

## Strong duality

By the strong duality theorem of linear programming \cite{schrijver1986theory}, applied to the polyhedron of the next section whenever it is non-empty (it is then compact), the primal and dual programs have equal optimal values, both attained:

$$
  \sum_{i=1}^{d} t_i \, x_i^*
  \;=\;
  n_{\mathrm{target}} \cdot y_0^* - M \sum_{i=1}^{d} w_i^*,
$$

which equals $n_{\mathrm{target}} \cdot y_0^*$ when no box constraint is active.

## Complementary slackness

Let $x^*$ and $(y_0^*, y^*, w^*)$ be optimal, with equal values. The weak-duality
identity of the proposition (proof of item 2) writes the gap as a sum of
non-negative terms:

$$
  \sum_j t_j x_j^* - \Bigl(n_{\mathrm{target}}\, y_0^* - M \sum_j w_j^*\Bigr)
  \;=\; \sum_i y_i^*\, (Gx^*)_i \;+\; \sum_j w_j^* \,(x_j^* + M),
$$

using $\sum_j x_j^* = n_{\mathrm{target}}$. The gap is $0$, and each summand is a
product of two non-negative numbers, so every summand vanishes:
$y_i^* > 0$ forces $(Gx^*)_i = 0$, and $w_j^* > 0$ forces $x_j^* = -M$.

## Feasibility and boundedness

The feasible set is non-empty whenever $t_j \geq 0$ for every $j$.
Indeed, $G_{i1} = \mathrm{tr}_M(b_i) = t_i$, so the point
$x = n_{\mathrm{target}}\, e_1$ (the operator
$\Phi = n_{\mathrm{target}} \cdot \mathbf{1}$) satisfies the net constraint,
the box $x_i \geq -M$, and $(Gx)_i = n_{\mathrm{target}}\, t_i \geq 0$.
The sign condition holds when the basis consists of positive words and
$q \geq 1$, $z \geq 0$: the Markov property and the relation
$\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ express each $\mathrm{tr}_M(b_j)$
as a polynomial in $z$ and $q - q^{-1}$ with non-negative integer
coefficients. For a basis containing words with $\mathrm{tr}_M(b_j) < 0$,
non-emptiness of the feasible set is an additional hypothesis.

The feasible set is also bounded. Every coordinate is at least $-M$, and
the net constraint then caps it from above: $x_i = n_{\mathrm{target}} - \sum_{k \neq i} x_k \leq n_{\mathrm{target}} + (d-1)M$.
So, whenever it is non-empty (for instance when every $t_j \geq 0$), the feasible
polyhedron is a non-empty compact set, and a minimiser exists.

Weak duality gives only an inequality; equality comes from linear
programming duality. A linear program whose feasible set is non-empty and
compact has a finite optimum, and the strong duality theorem for linear
programs then says the dual is feasible and attains the same value. Compactness
holds always, and non-emptiness under the sign condition above, so under that
condition the primal minimum equals the dual maximum.

## Higher-strand generalisations

For $n > 3$ the program has $d = n!$ variables, and the Frobenius Gram matrix
$G$, though symmetric, is singular on $H_n$: at $z = q^3/(q^2+1)$ the weights
$y_\lambda$ vanish for every $\lambda$ with $\ell(\lambda) \geq 3$, so the rank
of $G$ is $\sum_{\ell(\lambda) \leq 2} d_\lambda^2 = C_n$, the Catalan number.
The form $G$ is non-degenerate (for $q \neq 0, 1$) on the quotient
$H_n/\mathrm{rad}\,\mathrm{tr}_M \cong \mathrm{TL}_n$:

| $n$ | $d = n!$ | $\mathrm{rank}\, G = C_n$ | corank |
|:---:|:---:|:---:|:---:|
| $2$ | $2$   | $2$  | $0$ |
| $3$ | $6$   | $5$  | $1$ |
| $4$ | $24$  | $14$ | $10 = 3^2 + 1^2$ |
| $5$ | $120$ | $42$ | $78 = 6^2+5^2+4^2+1^2$ |

Passing to the quotient removes the radical directions, which the trace cannot
see, but not the degeneracy: the identity still lies in the basis, so the
argument above applies unchanged: whenever a feasible point has objective
$0$, the minimisers form a face at objective $0$. Boundedness holds for every $n$; whenever the feasible set is non-empty (for
instance when every $t_j \geq 0$), strong duality and complementary slackness hold
as well. A distinguished minimiser does not follow in either case.

## Relation to the spectral decomposition

The spectral decomposition writes $\Phi = \sum_\lambda d_\lambda(q)
\cdot \Phi_\lambda$ in the irrep basis; the program writes
$\Phi = \sum_i x_i b_i$ in the NF basis. The two are related by the
change-of-basis matrix $P$ between the NF basis and the Wedderburn
idempotent basis,

$$
  x_i = \sum_\lambda P_{i\lambda} \, d_\lambda(q) \,
  \mathrm{tr}_\lambda(\Phi_\lambda) .
$$

The program is posed in the NF basis because $G_{ij}$ and $t_i$ are
computable from the Hecke relations alone, without the irrep decomposition.
