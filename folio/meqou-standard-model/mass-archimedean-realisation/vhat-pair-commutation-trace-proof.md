The lemma is a statement about scalars, not operators: each
traced volume is already the output of a trace, so it lives in a
commutative ring, and commutation is automatic. The second display
follows because a trace normalised by $\mathrm{tr}_M(\mathbf{1}) = 1$
acts on scalars as the identity.

By construction
([algebraic quantum volume $\mathrm{Vol}_q(K)$](#meqou-geometry-and-mass:def:algebraic-quantum-volume),
partial-product expansion), $\hat V_i(q) = z(q)\,a_i(q) + b_i(q)$ with
$a_i, b_i$ Laurent polynomials in $q^{1/2}$ and $z$ the Markov parameter
of the [Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace), treated as an
independent variable. So $\hat V_i$ and $\hat V_j$ are elements of the
commutative ring $\mathbb{Z}[q^{\pm 1/2}, z]$, and

$$
  \hat V_i \cdot \hat V_j \;=\; \hat V_j \cdot \hat V_i.
$$

For the trace, regard the product $\hat V_i \hat V_j$ as the scalar
multiple $(\hat V_i \hat V_j)\cdot\mathbf{1}$ of the identity. Linearity over
$\mathbb{Z}[q^{\pm 1/2}, z]$ and $\mathrm{tr}_M(\mathbf{1}) = 1$ give
$\mathrm{tr}_M(\hat V_i \hat V_j) = \hat V_i \hat V_j$, and the same for
$\hat V_j \hat V_i$; the two agree by the first display.

The value is $\hat V_i \hat V_j$ itself, not $z^2$ in general. The identity
$\mathrm{tr}_M(\sigma_i\sigma_j) = z^2$ for $i \neq j$
([Markov-trace pair identity](#prop:markov-pair-z2)) concerns the
generators, not their traced volumes: for a single
$\mathfrak{p}$-$\mathfrak{p}$ crossing, $\hat V_0 = (q^4+1)/(q^2+1)$ and
$\hat V_0^2 \neq z^2$.

This is also why the pentagon identity
$\Phi_q(v)\,\Phi_q(u) = \Phi_q(u)\,\Phi_q(-vu)\,\Phi_q(v)$, which needs
$uv = q\,vu$, says nothing about the traced volumes. For commuting $u, v$
the factors $\Phi_q(u)$ and $\Phi_q(v)$ cancel and the identity reduces to
$\Phi_q(-uv) = 1$, which fails for generic $uv$. Any use of the pentagon
must therefore take place on non-commuting operator lifts of the
$\hat V_i$, not on the $\hat V_i$ themselves. $\square$
