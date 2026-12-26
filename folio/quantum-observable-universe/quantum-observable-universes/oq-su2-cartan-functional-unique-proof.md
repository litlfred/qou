Two steps: the relations pin down $\varphi$ on the generators, and a twisted derivation is determined by its values on the generators.

*Values on generators.* By [the twisted-derivation relations](#lem:oq-su2-twisted-derivation-relations), $(1 - qu)\varphi(\beta) = 0$. Since $u \neq q^{-1}$, the factor $1 - qu$ is non-zero in the field $K$, so $\varphi(\beta) = 0$, and likewise $\varphi(\gamma) = 0$. Also $\varphi(\delta) = -u^{-1}\varphi(\alpha)$. Now put $c = \varphi(\alpha)/(1 - u)$, which makes sense because $u \neq 1$, and $\psi = c(\varepsilon - \chi_u)$. Then
- $\psi(\alpha) = c(1 - u) = \varphi(\alpha)$;
- $\psi(\beta) = \psi(\gamma) = 0$;
- $\psi(\delta) = c(1 - u^{-1}) = -u^{-1}c(1 - u) = -u^{-1}\varphi(\alpha) = \varphi(\delta)$.

So $\varphi$ and $\psi$ agree on all four generators.

*Agreement everywhere.* The functional $\psi$ is a twisted derivation for $\chi_u$, by the identity displayed after the statement. The difference $D = \varphi - \psi$ satisfies the same rule, so $D(1) = 0$, and the set $\{x : D(x) = 0\}$ is closed under sums, scalars and products: if $D(x) = D(y) = 0$ then $D(xy) = D(x)\chi_u(y) + \varepsilon(x)D(y) = 0$. It is therefore a subalgebra. It contains the generators, so it is all of $A$, and $\varphi = \psi$.
