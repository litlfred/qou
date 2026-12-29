One would like to read [the trace identity of the descended term](#lem:topological-mass-cat-descended) as "the descended term is the base-level mass". That needs two steps.

**The first step is a condition on the forms.** Hypothesis (D), $\mathfrak{d}_{n+1}(\alpha) = \alpha_0$, holds for every cycle exactly when [the densities of the two Frobenius forms correspond](#prop:descended-integrand-density).

**The second step is false in general.** The [mass identity](#def:mass-identity) defines the mass of $\varrho_0$ as a value of the Frobenius form $J$. With $y = u_0 \varrho_0$ it is $J(y)$. On a commutative level the trace of left multiplication by $y$ is $J(y\,c)$, with the Casimir element $c = \sum_i e_i f_i$ of a dual basis. The two agree for every cycle exactly when $c = 1$. For functions on a finite group with the counting form this holds. For the dual numbers $R[\varepsilon]$, $\varepsilon^2 = 0$, with $J(a + b\varepsilon) = b$, it does not: the mass of $a + b\varepsilon$ is $b$, its trace is $2a$, and $c = 2\varepsilon$. There neither number determines the other, and no norm can repair that, because the two elements of $R$ are independent before a norm is applied. The dual numbers are the first-order jets of a line, so this case occurs in the tower.

Formal statements: [the trace, the mass and the dual numbers](../lean/QOU/MassTheory/DescendedIntegrand.lean).
