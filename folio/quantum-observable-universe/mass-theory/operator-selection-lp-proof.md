The feasible set is non-empty whenever $t_j \geq 0$ for every $j$.
Indeed, since $b_1 = \mathbf{1}$ one has $G_{i1} = \mathrm{tr}_M(b_i) = t_i$,
so the point $x = n_{\mathrm{target}}\, e_1$ (the operator
$\Phi = n_{\mathrm{target}} \cdot \mathbf{1}$) satisfies the net constraint,
the box $x_i \geq -M$, and $(Gx)_i = n_{\mathrm{target}}\, t_i \geq 0$.
The sign condition holds when the basis consists of positive words and
$q \geq 1$, $z \geq 0$: the Markov property and the relation
$\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ express each $\mathrm{tr}_M(b_j)$
as a polynomial in $z$ and $q - q^{-1}$ with non-negative integer
coefficients. For a basis containing words with $\mathrm{tr}_M(b_j) < 0$,
non-emptiness of the feasible set is an additional hypothesis.  The boundedness constraint $x_i \geq -M$, together with the net
constraint, gives $-M \leq x_i \leq n_{\mathrm{target}} + (d-1)M$, so the
feasible polyhedron is bounded.  By the LP strong duality theorem
(no duality gap for feasible, bounded linear programs), the primal
minimum equals the dual maximum.

## Complementary slackness

At optimality, the complementary slackness conditions hold:

$$
  y_i^* \cdot \left(\sum_{j=1}^{d} G_{ij}\, x_j^* \right) = 0
  \quad \forall\, i
$$

Each dual variable $y_i^*$ is positive only when the corresponding
Frobenius constraint is tight.  The set of tight constraints
$\mathcal{A} = \{i : y_i^* > 0\}$ identifies the **active demand
channels** -- the channels that the optimal operator $\Phi^*$ exactly
saturates.

## Higher-strand generalizations

For $n > 3$ the program has $d = n!$ variables, but the Frobenius Gram matrix
$G$, though symmetric, is singular on $H_n$: at $z = q^3/(q^2+1)$ the weights
$y_\lambda$ vanish for every $\lambda$ with $\ell(\lambda) \geq 3$, so the rank
of $G$ is the surviving $\sum_{\ell(\lambda) \leq 2} d_\lambda^2 = C_n$, the
Catalan number. $G$ is non-degenerate — for $q \neq 0, 1$ — on the quotient
$H_n/\mathrm{rad}\,\mathrm{tr}_M \cong \mathrm{TL}_n$, and that is where the
program is well-posed:

| $n$ | $d = n!$ | $\mathrm{rank}\, G = C_n$ | corank | Physical regime |
|:---:|:---:|:---:|:---:|:---|
| $2$ | $2$   | $2$  | $0$ | Single-particle states (photon, electron) |
| $3$ | $6$   | $5$  | $1$ | Baryonic confinement (proton, neutron) |
| $4$ | $24$  | $14$ | $10 = 3^2 + 1^2$ | Tetraquark / exotic meson candidates |
| $5$ | $120$ | $42$ | $78 = 6^2+5^2+4^2+1^2$ | Pentaquark states |

On the quotient the optimal vertex $x^*$ and the active set $\mathcal{A}$ are
well defined; on $H_n$ the optima form a family of dimension
$\mathrm{corank}\, G$, differing by radical directions the trace cannot see.
The optimal vertex $x^*$ identifies the minimum-action operator, and the active
set $\mathcal{A}$ identifies the saturated demand channels.

## Relation to the spectral decomposition

The spectral decomposition writes $\Phi = \sum_\lambda d_\lambda(q)
\cdot \Phi_\lambda$ in the irrep basis; the LP writes
$\Phi = \sum_i x_i b_i$ in the NF basis.  The two are related by
the change-of-basis matrix $P$ between the NF basis and the
Wedderburn idempotent basis:

$$
  x_i = \sum_\lambda P_{i\lambda} \, d_\lambda(q) \,
  \mathrm{tr}_\lambda(\Phi_\lambda)
$$

The LP operates in the NF basis because the Gram matrix $G_{ij}$
and the Markov traces $t_i$ are directly computable from the Hecke
algebra relations, without requiring explicit knowledge of the
irrep decomposition.  The spectral decomposition provides the
physical interpretation (which knot operators mediate the
interaction); the LP provides the constructive selection
(which NF coefficients minimize the action).
