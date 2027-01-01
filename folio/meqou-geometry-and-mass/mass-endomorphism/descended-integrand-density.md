Let $A$ and $B$ be two levels, $\ell \colon A \to B$ a ring homomorphism, and $r \colon B \to A$ a ring homomorphism with $r \circ \ell = \mathrm{id}_A$. Let the :refterm[mass integrand]{#mass-identity} of a cycle $\varrho \in B$ be left multiplication by $u\varrho$, with a fixed density $u \in B$, and that of a cycle $\varrho_0 \in A$ be left multiplication by $u_0\varrho_0$, with $u_0 \in A$. Then
$$
  r\bigl(u\,\varrho\,\ell(x)\bigr) = u_0\, r(\varrho)\, x \qquad \text{for all } \varrho \in B,\ x \in A
$$
if and only if $r(u) = u_0$.

So hypothesis (D) of [the trace of the descended term](#lem:topological-mass-cat-descended) holds, with the base-level cycle $\varrho_0 = r(\varrho)$, exactly when the densities of the two Frobenius forms correspond. If both forms are counits, then $u = 1$ and $u_0 = 1$, and it holds.

The integrand exists only on a level that carries a Frobenius form, so the levels have to be cut at first order. A polynomial ring over a nonzero ring admits no Frobenius form with a finite coevaluation tensor, and the uncut symmetric algebra on a free module of rank one is a polynomial ring.
