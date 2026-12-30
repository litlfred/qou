The [motivic perpetual obstruction conjecture, Euler form](#meqou-foundations:conj:motivic-perpetual-obstruction-euler)
asserts that the :refterm[aether]{#aether}'s :refterm[motivic Galois character]{#meqou-foundations:motivic-galois-character} is non-trivial at
every finite place $p \nmid \chi(A)$, so the obstruction $\kappa_n$ is
non-trivial at every Kummer level $n \nmid \chi(A)$, an infinite
(cofinite-density) set of levels; it vanishes at the finitely many $n \mid \chi(A)$. One can ask whether the surreal lift
collects this infinite family of statements in a single graded coefficient. It does not.

Recall the aether identification $\varepsilon = q - 1
\leftrightarrow 1/\omega$ ([surreal blow-up
calculus](#def:surreal-blowup-calculus)), under which the level-$n$
contribution sits at $\varepsilon$-order $n$. The element

$$
  \varepsilon^{\omega} \;=\; \omega^{-\omega},
  \qquad
  0 \;<\; \varepsilon^{\omega} \;<\; \varepsilon^{n}
  \quad\text{for every finite } n,
$$

lies beneath the entire finite tower. It exists in $\mathbf{No}$ because $\mathbf{No}$ admits Hahn expansions with
*surreal* exponents ([Conway normal form](#rem:conway-normal-form)). It has no counterpart in the archimedean Hahn line
$\mathbb{R}((\varepsilon^{\mathbb{Q}}))$, where no exponent lies above every natural number. It is not the only such
element: $\varepsilon^{\omega + c}$ for $c \ge 0$ and $\varepsilon^{\omega - n}$ also lie below every finite power, and
$\varepsilon^{\omega} < \varepsilon^{\omega - 1} < \varepsilon^{\omega - 2} < \cdots$. So there is neither a unique nor a
largest grade beneath the tower.

**The coefficient at depth $\omega$ does not detect perpetuity.** The coefficients of a Hahn series at different exponents are
independent. For every sequence $(\kappa_n)$ of real numbers, for instance representatives of the classes in $\mathbb{Z}/n$, and every real $c$ there is a surreal lift $\widehat{\kappa}$ with

$$
  [\varepsilon^{n}]\,\widehat{\kappa} = \kappa_n \ \ (\forall\, n \in \mathbb{N})
  \qquad\text{and}\qquad
  [\varepsilon^{\omega}]\,\widehat{\kappa} = c .
$$

So all $\kappa_n$ with $n \nmid \chi(A)$ can be non-zero while the coefficient at depth $\omega$ is zero, and the coefficient at
depth $\omega$ can be non-zero while every $\kappa_n$ vanishes. Perpetuity is a statement about the infinitely many finite
grades. The depth-$\omega$ slot can hold a further datum, invisible to each $\varepsilon^{n}$ truncation, like a
beyond-all-orders term of a transseries, but the finite grades do not determine it.

**Scope.** This says nothing about hyperbolic volumes: a volume has
[no contributions above level 0](#meqou-geometry-and-mass:rem:tangent-tower-evaluation) of the brane tower.
