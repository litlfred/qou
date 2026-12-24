The :refterm[bar involution]{#bar-involution} $q \mapsto q^{-1}$ acts on the three embeddings of the $5_2$
trace field by exchanging the complex-conjugate pair $\xi_1 \leftrightarrow
\bar{\xi_1}$ and fixing the real embedding $\xi_3$. That single observation
fixes where a bar-odd datum can live, and it is stated separately from the
identity it follows from.

**The even and odd channels are geometrically distinguishable**

Write $P$ for any quantity attached to an embedding — a shape, a series
coefficient, a period. The two combinations

$$
P^{\mathrm{even}} = P(\xi_1) + P(\bar{\xi_1}), \qquad
P^{\mathrm{odd}} = P(\xi_1) - P(\bar{\xi_1})
$$

behave differently under the bar. The even combination is real and is what a
Galois trace over the conjugate pair sees. The odd combination is purely
imaginary. When $P$ is a polynomial with rational coefficients evaluated at the
embedding, [the arithmetic of the cubic field](#prop:fivetwo-cubic-field)
says more. By its item 5,

$$
P^{\mathrm{odd}} \;\in\; \mathbb{Q}(\xi_3)\cdot\sqrt{-23},
$$

a space of dimension $3$ over $\mathbb{Q}$. By its item 6, $P^{\mathrm{odd}}$ is
never a non-zero rational multiple of $\sqrt{-23}$ itself. For example
$\xi_1 - \bar{\xi_1} = z\sqrt{-23}$ with $z \in \mathbb{Q}(\xi_3)$ irrational.

**The bar-even channel is the one a symmetric pairing can reach. The bar-odd
channel is confined to $\mathbb{Q}(\xi_3)\cdot\sqrt{-23}$, and both factors are
read off from the trace field: its real embedding and its discriminant.**

**Why $5_2$ rather than $4_1$**

For an amphichiral knot the mirror is the knot itself, so the Jones polynomial
satisfies $J_{K^{*}}(q) = J_K(q^{-1}) = J_K(q)$ and the bar-odd part vanishes
identically. The figure-eight $4_1$ is amphichiral; its bar-odd channel is
empty for a structural reason.

$5_2$ is chiral. Its bar-odd channel is not forced to vanish, which is why it is
the knot the odd-channel question has to be asked on.

**What is and is not settled**

Settled: the *location*. A bar-odd datum with rational coefficients assembled
from the conjugate pair lies in $\mathbb{Q}(\xi_3)\cdot\sqrt{-23}$. This is a
consequence of the field structure alone and needs no analytic input.

Not settled: the *value*. Locating the space does not evaluate anything in it,
and no bar-odd action value is asserted here or in the propositions this remark
interprets. The sum rule
([The $5_2$ saddle sum rule](#prop:fivetwo-saddle-sum-rule)) is symmetric in
the conjugate pair and therefore bar-even; it constrains the even channel and
leaves the odd one open.

**Alexander layer versus geometric layer**

The bar-odd channel's arithmetic home is not $\mathbb{Q}(\sqrt{-7})$, the
field one would infer from $\det(5_2) = 7$. That is the Alexander layer, not
the geometric one, and it is not a subfield of the trace field or of its splitting field. The
quadratic field of the geometric layer is $\mathbb{Q}(\sqrt{-23})$.

The lesson generalises to a question to ask of any such claim: *which layer of
the knot is this field attached to?* Abelian invariants — the
determinant, the Alexander polynomial, the branched cover — carry one field;
the geometric $\mathrm{SL}_2(\mathbb{C})$ representation carries another. They
coincide for no general reason.
