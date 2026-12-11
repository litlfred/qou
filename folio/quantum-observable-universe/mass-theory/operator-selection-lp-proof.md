The whole argument rests on one observation: the NF basis contains the identity $b_1 = \mathbf{1}$, so the first row of the Gram matrix is the objective vector, $G_{1j} = \mathrm{tr}_M(\mathbf{1} \cdot b_j) = t_j$. This supplies an explicit dual certificate of value $0$ and so a lower bound for the common optimal value of the two programs. The price, recorded in the statement's degeneracy section, is that the bound the certificate gives is the constraint $t \cdot x \geq 0$ itself.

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
So the feasible polyhedron is a non-empty compact set, and a minimiser exists.

## Weak duality

Let $x$ be primal-feasible and $(y_0, y, w)$ dual-feasible. Substitute the dual
equality $t_j = y_0 + \sum_i G_{ij} y_i + w_j$ into the objective and regroup:

$$
  \sum_j t_j x_j
  \;=\; y_0 \sum_j x_j \;+\; \sum_i y_i \,(Gx)_i \;+\; \sum_j w_j x_j
  \;\geq\; n_{\mathrm{target}}\, y_0 \;-\; M \sum_j w_j .
$$

Each term is controlled by one primal constraint: the first by the net
constraint, the second by Frobenius positivity together with $y_i \geq 0$,
the third by the box together with $w_j \geq 0$. Every primal value
therefore bounds every dual value from above.

## Strong duality

Weak duality gives only an inequality; equality comes from linear
programming duality. A linear program whose feasible set is non-empty and
compact has a finite optimum, and the strong duality theorem for linear
programs then says the dual is feasible and attains the same value. Both
hypotheses were checked above, so the primal minimum equals the dual
maximum.

The identity row shows where the common value sits. The point
$y_0 = 0$, $y = e_1$, $w = 0$ satisfies the dual equality, since that equality
reads $t_j = G_{1j}$, so the dual maximum is at least $0$. On the primal side
the constraint at $i = 1$ says $t \cdot x = (Gx)_1 \geq 0$, so the primal
minimum is also at least $0$. So both optima are $\geq 0$. They equal $0$ exactly when some feasible point
has $t \cdot x = 0$: such a point attains the lower bound, and conversely a
primal minimiser of value $0$ is such a point. In that case this certificate
is itself optimal, and an optimal dual point with $w^* = 0$ has
$n_{\mathrm{target}}\, y_0^* = 0$, hence $y_0^* = 0$. When no feasible point
has $t \cdot x = 0$ the optimum is strictly positive and the certificate
$y = e_1$ is not optimal.

## Complementary slackness

Equality in the weak-duality chain at an optimal pair forces each of the
two inequalities used there to be tight term by term:

$$
  y_i^* \cdot (Gx^*)_i = 0,
  \qquad
  w_j^* \cdot (x_j^* + M) = 0
  \quad \forall\, i, j .
$$

A dual variable $y_i^*$ is positive only when the corresponding Frobenius
constraint is tight. The set $\mathcal{A} = \{i : y_i^* > 0\}$ names the
**active demand channels**, the channels that the optimal operator
$\Phi^* = \sum_i x_i^* b_i$ exactly saturates. For the certificate above,
$\mathcal{A} = \{1\}$: the only priced channel is the objective itself.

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
lower bound $t \cdot x \geq 0$ and its equality criterion apply unchanged. Feasibility, boundedness, strong duality and complementary
slackness hold for every $n$.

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
$\square$
