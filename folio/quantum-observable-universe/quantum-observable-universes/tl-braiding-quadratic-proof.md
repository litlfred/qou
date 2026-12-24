Expand both triple products using $e_i^2 = \delta e_i$ and $e_i e_j e_i = e_i$. Terms with at most one $e$, and the terms $e_1e_2$, $e_2e_1$, appear symmetrically and cancel. What remains on the left is $(\alpha^2\beta + \delta\alpha\beta^2 + \beta^3)e_1$ and on the right the same coefficient times $e_2$, which is item 1. In Lean this is a `simp` normalisation followed by `module`.

For item 2, the braid relation says the scalar $\beta(\alpha^2 + \delta\alpha\beta + \beta^2)$ kills $e_1 - e_2$. Under the no-torsion hypothesis that scalar is $0$, and since $\beta$ is a unit, $\alpha^2 + \delta\alpha\beta + \beta^2 = 0$; dividing by $\beta^2$ gives the quadratic in $u$. Conversely, a root $u = \alpha/\beta$ gives $\alpha^2 + \delta\alpha\beta + \beta^2 = \beta^2(u^2 + \delta u + 1) = 0$ (`quadratic_of_root`), and substituting this into item 1 gives the braid relation. In the standard representation $e_1 - e_2$ has an entry equal to $1$, so a scalar killing it is zero. In Lean the $2 \times 2$ matrices are written ring-first as the algebra with basis $1, i, j, k$ and $i^2 = i$, $j^2 = 1$, $ij = k$, $ji = j - k$, through $E_{11} = i$, $E_{12} = k$, $E_{21} = j - k$, $E_{22} = 1 - i$, and there $e_1 - e_2$ has $j$-coordinate $-1$, which plays the same role.

For item 3, $(u + e)(u^{-1} + e) = 1 + (u + u^{-1} + \delta)e$, and $u + u^{-1} = -\delta$ because $u$ is a root. Then $\sigma - \sigma^{-1} = u - u^{-1}$, and $(u - u^{-1})^2 = (u + u^{-1})^2 - 4 = \delta^2 - 4$.

Item 4: $\sigma = \sigma^{-1}$ means $(u - u^{-1}) \cdot 1 = 0$ in the algebra; since the map from $R$ is injective, $u - u^{-1} = 0$ in $R$, so $\delta^2 - 4 = (u - u^{-1})^2 = 0$. Conversely, if $\delta^2 = 4$ then $(u - u^{-1})^2 = 0$, and in a reduced ring a square-zero element is zero. Over a domain, $\delta^2 - 4 = (\delta - 2)(\delta + 2) = 0$ gives $\delta = \pm 2$ (`branch_points`).

Item 5 is $(q + q^{-1})^2 - 4 = (q - q^{-1})^2$, positive because $q \neq q^{-1}$ for $q > 1$.

The Lean theorem `tl_braiding_quadratic` states the five items together. There the inverse $u^{-1}$ of item 3 is any $v$ with $uv = 1$; it equals $-u - \delta$, since an inverse in a commutative ring is unique.
