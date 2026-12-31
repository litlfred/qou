Consider a split strand bundle of two strand kinds (type $1$ and type $2$) over a commutative ring $R$, with a mixed crossing acting on a strand $v$ of type $1$ and a strand $w$ of type $2$ by
$$
  v \otimes w \mapsto \beta\, w \otimes v + \kappa\, v \otimes w,
  \qquad
  w \otimes v \mapsto \gamma\, v \otimes w + \kappa'\, w \otimes v,
$$
where $\beta, \gamma \in R^{\times}$ are units and $\kappa, \kappa' \in R$ are the *label-trading* coefficients. Take two strands of type $1$ in an eigenstate of their own crossing with eigenvalue $p \in R$, together with one strand of type $2$. On the three position coefficients $(x, y, z)$ of the words $\bullet\bullet\circ$, $\bullet\circ\bullet$, $\circ\bullet\bullet$, adjacent crossings act by
$$
  \sigma_1(x, y, z) = (p x,\; \kappa y + \gamma z,\; \beta y + \kappa' z),
  \qquad
  \sigma_2(x, y, z) = (\kappa x + \gamma y,\; \beta x + \kappa' y,\; p z),
$$
with $(\beta, \kappa)$ and $(\gamma, \kappa')$ exchanged for two strands of type $2$ and one of type $1$. Say that $p$ *braids* with the odd strand when $\sigma_1 \sigma_2 \sigma_1 = \sigma_2 \sigma_1 \sigma_2$.

1. *(Braid criterion.)* $p$ braids with the odd strand if and only if $\kappa \kappa' = 0$, $\kappa(p^2 - \kappa p - \beta\gamma) = 0$, and $\kappa'(p^2 - \kappa' p - \beta\gamma) = 0$.
2. *(Common eigenvalues under non-zero trading.)* Let $R$ be a strictly linearly ordered commutative ring. Let $a > 0 > b$ be the symmetric-channel and exclusion-channel eigenvalues for type-$1$ pairs, and $a' > 0 > b'$ those for type-$2$ pairs. If all four braid with the odd strand and $\kappa \neq 0$, then $a = a'$, $b = b'$, $\kappa = a + b$, and $\beta\gamma = -a b$ (and symmetrically if $\kappa' \neq 0$).
3. *(Zero trading imposes no constraint.)* When $\kappa = \kappa' = 0$, every $p \in R$ braids with the odd strand for all units $\beta, \gamma$.
4. *(Unlike-pair eigenvalues.)* If the mixed crossing acts on $y\,v \otimes w + z\,w \otimes v$ by a scalar $x \in R$ and $y$ is not a zero divisor, then $(x - \kappa)(x - \kappa') = \beta\gamma$.
5. *(Linear exponent matching.)* Over any commutative ring $R$ in which $36$ is not a zero divisor, the simultaneous equations $9(1 + r) = 12 s + 4 r$ and $9(r - 3) = 4 r - 24 s$ hold if and only if $s = 1$ and $5 r = 3$.

When only one of $\kappa, \kappa'$ is non-zero, item 1 is the scalar-trading specialization of the glueing conditions of Majid and Markl \cite[Theorem 2.7]{majid-markl1996-glueing}, and item 3 at $\beta = \gamma = 1$ is their direct-sum braiding \cite[Example 2.8]{majid-markl1996-glueing}.
