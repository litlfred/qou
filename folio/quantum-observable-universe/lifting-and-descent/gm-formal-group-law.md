Let $R$ be a commutative ring. A *formal group law* over $R$ in coordinates indexed by a finite set $\iota$ is a family $F = (F_j)_{j \in \iota}$ of power series in $R[[X_i, Y_i : i \in \iota]]$ with $F(X, 0) = X$, $F(0, Y) = Y$ and $F(F(X, Y), Z) = F(X, F(Y, Z))$. For a set $\tau$ of variables, a *point of $F$ in $R[[\tau]]$* is a family $a = (a_j)_{j \in \iota}$ of power series in $R[[\tau]]$ with zero constant term.

1. The points of $F$ in $R[[\tau]]$ form a monoid under $(a \cdot b)_j = F_j(a, b)$, with identity $0$. If $F(X, Y) = F(Y, X)$, the monoid is commutative.
2. The series $F(X, Y) = X + Y + XY$ is a commutative formal group law in one coordinate, the *multiplicative formal group law* $\widehat{\mathbb{G}}_m$. It satisfies $(1 + X)(1 + Y) = 1 + F(X, Y)$.
3. The map $a \mapsto 1 + a$ is an isomorphism of monoids from the points of $\widehat{\mathbb{G}}_m$ in $R[[\tau]]$ to the multiplicative monoid of power series in $R[[\tau]]$ with constant term $1$.

In the coordinate $t = q - 1$, part 2 says that $\widehat{\mathbb{G}}_m$ is the multiplication of $q$ near the classical point $q = 1$. In the coordinate $\hbar_q = 1 - q^{-1}$ of the [aether deformation parameter](#prop:aether-parameter-formal-group), the same group law reads $s + t - st$.
