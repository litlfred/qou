The four items are proved in order. Items 1 and 2 are explicit identities, item 3 is a two-line consequence of them, and item 4, the analytic continuation of the cocycle, carries the analysis.

*Item 1 (connection formula).* Garoufalidis and Wheeler cite the formula from Gasper and Rahman \cite{gasper-rahman-2004}. Here it is proved directly, for every $n$, in five steps.

1. *Partial fractions.* For $|q| < 1$ the function $\prod_i (b_i x; q)_\infty / (a_i x; q)_\infty$ is the sum of its principal parts at its simple poles $x = (a_j q^m)^{-1}$. This is the limit of the corresponding finite identity for $(b_i x; q)_N / (a_i x; q)_N$, whose poles are finitely many.
2. *The Kronecker series.* For $|q| < |t| < 1$,
$$
  \sum_{s \in \mathbb{Z}} \frac{t^s}{1 - A q^s} = -\frac{(q;q)_\infty^3\, \theta(At; q)}{\theta(A; q)\, \theta(t; q)} .
$$
This is where the theta quotients of $M$ come from.
3. *The series on an annulus.* Put $x = q^k$ in step 1, multiply by $t^k$ and sum over $k \in \mathbb{Z}$. On the left the terms with $k < 0$ vanish, because one of the $b_i$ is $q$ and $(q^{1+k}; q)_\infty = 0$ for $k < 0$. What remains is the series of $f_0$ at $t = 0$. On the right each pole contributes a series at $t = \infty$, of the shape of $g_j$, times a Kronecker series in $t$. This gives the first row of $U = VM$ on an annulus in $t$.
4. *Continuation.* Both sides are holomorphic in $z = \log t / 2\pi i$ on the strip where all the series converge, so the identity holds on the whole strip.
5. *Assembly.* The normalising constants $A_j$ and $B_j$ are exactly the factors that turn the identity of step 3 into the first row of $U = VM$. The other rows are the first row at $z + i\tau$. They are related to it by the same $M$ because $M$ is elliptic: it is unchanged under $z \mapsto z + \tau$.

No genericity is used: invertibility of $U$ and $V$ already excludes the degenerate configurations where step 1 fails. It gives $a_i q^r \ne a_k q^m$ for $(i, r) \ne (k, m)$ with $r, m \ge 0$, so the poles in step 1 are simple; $a_i q^s \ne b_j$ for $s \in \mathbb{Z}$ and $q^{m+1} b_i \ne b_j$ for $m \ge 0$; $\theta(a_i; q) \ne 0$, $(b_i; q)_\infty \ne 0$ and, for $j \ge 1$, $\theta(b_j; q) \ne 0$.

*Item 2 (modular law of $M$).* The first column of $M$ is constant and has weight $0$. Each other entry has the form
$$
  E(z, \alpha, \beta, \tau) = \frac{(q;q)_\infty^3\, \vartheta(\beta + z)\, \vartheta(\alpha - \beta + z)\, \vartheta(\alpha)}{\vartheta(z)\, \vartheta(\alpha + z)\, \vartheta(\beta)\, \vartheta(\alpha - \beta)}, \qquad \vartheta(x) = \theta(e(x); e(\tau)),
$$
and the claim is that $E$ has weight one: $E(\gamma \cdot) = (c\tau + d)\, E$. Dividing column $j \ge 1$ by $c\tau + d$, as $|_{\kappa_U}$ does, then gives $M|_{\kappa_U}\gamma = M$. The weight law holds for $T$ because $e(\tau + 1) = e(\tau)$ and $T$ leaves $z, \alpha, \beta$ unchanged. For $S$ it follows from the inversion formula of the theta function,
$$
  \theta\bigl(e(x/\tau); e(-1/\tau)\bigr) = (-i\tau)^{1/2}\, e\Bigl(\frac{(x + h)^2}{2\tau}\Bigr)\, \theta\bigl(e(x); e(\tau)\bigr), \qquad h = \frac{\tau - 1}{2},
$$
and from the matching law for $(q;q)_\infty^3$, which is the same with an extra factor $\tau$ and $x = 0$. In $E$ there are three theta functions upstairs and four downstairs. The factors $(-i\tau)^{1/2}$ therefore leave $(-i\tau)^{-1/2}$, and this cancels the $(-i\tau)^{1/2}$ from $(q;q)_\infty^3$. In the exponentials, the quadratic terms cancel because
$$
  (\beta + z)^2 + (\alpha - \beta + z)^2 + \alpha^2 - z^2 - (\alpha + z)^2 - \beta^2 - (\alpha - \beta)^2 = 0 ,
$$
the linear terms in $h$ cancel because the arguments upstairs and downstairs have the same sum, and the constant terms leave $e(-h^2/2\tau)$, which cancels the matching factor from $(q;q)_\infty^3$. What is left is exactly $\tau = c\tau + d$ for $S$. The weight law passes to products and inverses through the cocycle law $j(\gamma\gamma', \tau) = j(\gamma, \gamma'\tau)\, j(\gamma', \tau)$ of $j(\gamma, \tau) = c\tau + d$, and $S$ and $T$ generate $\mathrm{SL}(2, \mathbb{Z})$. This uses only $\operatorname{Im}\tau > 0$, where all the factors $c\tau + d$ are nonzero. It holds for every parameter. Because the inversion factors never vanish, the zeros of the denominators correspond under $\gamma$, and with the convention that a quotient by $0$ is $0$ the law holds at every point with $\operatorname{Im}\tau > 0$, which is more than item 2 asks.

*Item 3 (equal cocycles).* Suppose $U$ and $V$ are given by their series at $P = (z, p, \tau)$ and at $\gamma P$. Item 1 at both points gives $U = VM$ there. Write $D_\kappa = \mathrm{diag}((c\tau + d)^{-\kappa_i})$. Here $M$ is invertible, because $U = VM$ and $\det U \ne 0$. Then
$$
  \Omega_{U,\gamma}(P) = U(\gamma P)\, D_{\kappa_U}\, U(P)^{-1} = V(\gamma P)\, M(\gamma P)\, D_{\kappa_U}\, M(P)^{-1}\, V(P)^{-1} = V(\gamma P)\, V(P)^{-1} = \Omega_{V,\gamma}(P),
$$
because $M(\gamma P)\, D_{\kappa_U} = (M|_{\kappa_U}\gamma)(P) = M(P)$ by item 2, and $D_{\kappa_V} = 1$. This is the comparison of cocycles in part 1 of Proposition \ref{prop:garoufalidis-wheeler-modularity-on-generators}, applied at a point.

*Item 4 (modularity off the resonances).* If the lower row of $\gamma$ is $(0, -1)$, then $\gamma(z, p, \tau) = (-z, -p, \tau - b)$. The series conditions would require both $|e(z)| < 1$ and $|e(-z)| < 1$, which is impossible, so $F = 0$ and $\Sigma = \emptyset$ work. For every other $\gamma$, one continues the cocycle of an analytically continued Wronskian. Its $z$-poles lie on the lattice translates of $\Sigma = \{0, -s(p)\}$, with the shift $s(p) = \sum_i \alpha_i - \sum_i \beta_i$. On the locus of item 4 this cocycle agrees with $\Omega_{U,\gamma}$, because there $U$ is given by its series and agrees with the continued Wronskian.

The continuation to $\tau \in C_\gamma$ is built along Euclid's algorithm on the lower-left entry $c$. For $c \ge 0$ the induction runs on $c$: the property holds for the translations $T^k$ (the matrices with $c = 0$ other than those excluded above), whose cocycle is regular off the real axis, and it passes from $\gamma$ to $\gamma S T^k$ through the cocycle relation $\Omega_{\gamma\gamma'} = (\Omega_\gamma \circ \gamma')\, \Omega_{\gamma'}$, with $\gamma' = S T^k$; the conditions of the step keep the arguments in the cut planes. So everything rests on the cocycle of $S T^k$. That cocycle is expressed through a state integral, and it is continued across the cut by moving the contour of integration past the poles of the integrand. The contour may be turned through any connected family of admissible lines without changing the value, and extension across the real axis propagates over every connected set of regular points. For $c < 0$ one applies the case $c > 0$ to $\gamma^{-1}$ and uses $\Omega_\gamma = (\Omega_{\gamma^{-1}} \circ \gamma)^{-1}$. The algebraic inputs of these steps are free of analysis and hold over any commutative ring: the behaviour of the period lattice and of the resonances under $(z, p, \tau) \mapsto (z/\tau, p/\tau, -1/\tau)$ when $\tau$ is a unit; Euclid's algorithm on the lower half plane; the identity between the coefficients of the series at the nodes and those of the dual series that inverts the Wronskian, which is the vanishing of the sum of all residues of one rational function; and the fact that a square array with a unit in one corner, zeros on one side of the antidiagonal and units on the next antidiagonal has trivial kernel. The construction gives analyticity separately in $z$ and in $\tau$, and Osgood's lemma turns this into joint analyticity in $(z, \tau)$. Meromorphy in $z$ follows from the poles of the continued Wronskian, which lie on the translates $\Lambda_\tau$ for non-resonant $\tau$.

Since none of the four steps excludes a parameter a priori, the exceptional set of the source can be taken empty: the degenerate parameters are handled by the hypotheses, invertibility of $U$ and $V$ in items 1 and 3 and non-resonance of $\tau$ in item 4.
