Let $V$ be a linearly ordered abelian group of instanton actions (for a single
knot, $V = \mathbb{R}$) and let $R$ be a coefficient ring. Order the pairs
$(a, n) \in V \times \mathbb{Z}$ lexicographically: first by $a$, then by $n$.

**Definition.** A **:defterm[depth-one transseries]{#depth-one-transseries}**
over $(V, R)$ is a formal sum

$$
x \;=\; \sum_{(a,n)} c_{a,n}\, e^{-a/\hbar}\, \hbar^{\,n},
\qquad c_{a,n} \in R,
$$

whose support $\{(a,n) : c_{a,n} \neq 0\}$ is well ordered in the lexicographic
order. Equivalently, it is a Hahn series in the ordered group
$V \times_{\mathrm{lex}} \mathbb{Z}$, with $e^{-a/\hbar}\hbar^{n}$ read as the
monomial of exponent $(a,n)$.

The terms with $a = 0$ form the **perturbative sector**: an ordinary formal
series in $\hbar$, of the kind whose
[Borel transform and lateral sums](#def:ecalle-borel-resummation) are defined
in this chapter. Each $a > 0$ in the support labels an **instanton sector**,
weighted by $e^{-a/\hbar}$.

**Why the lexicographic order**

The order puts the instanton weight first. For $a > 0$ and any integers $n, m$,
the exponent $(a, n)$ comes after $(0, m)$: an instanton monomial is smaller
than every power of $\hbar$, however high. This is the formal content of the
phrase *beyond all orders*, and the next two propositions make it precise.

Monomials multiply by adding exponents,

$$
\bigl(c\, e^{-a/\hbar}\hbar^{n}\bigr)\bigl(d\, e^{-b/\hbar}\hbar^{m}\bigr)
= cd\, e^{-(a+b)/\hbar}\hbar^{\,n+m},
$$

so a product of two instanton sectors lands in the sector of the summed action.
That is the bookkeeping that the alien calculus of
[the surrounding resurgence vocabulary](#rem:ecalle-borel-resurgence-vocabulary)
needs.

**Scope**

Everything here is algebra: the definition is a ring, and no sum is evaluated.
Turning a transseries into a function of $\hbar$ is the resummation step, which
is analytic and is not part of this definition.
