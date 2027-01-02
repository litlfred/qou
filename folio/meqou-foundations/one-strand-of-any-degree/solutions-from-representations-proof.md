*Proof.* **Elimination.** Let $g$ be a matrix whose leading minors $\Delta_a$ are units. For a row $\xi$ and a column $p$ let $\langle \xi, p\rangle_a = \bar\xi\, \bar g^{-1} \bar p$, where $\bar g$ is the leading block of size $a$ and $\bar\xi$, $\bar p$ are the first $a$ coordinates, and let $\hat\xi_a$, $\hat p_a$ be $\Delta_a$ times the coordinates $a + 1$ of $\xi$ and $p$ after elimination of the first $a$. Put $H_a(\xi, p) = \Delta_a \langle \xi, p \rangle_a$. Then
$$
  \Delta_a\, H_{a+1}(\xi,p) = \Delta_{a+1}\, H_a(\xi,p) + \hat\xi_a\, \hat p_a , \qquad
  \Delta_a(g + p\,\xi) = \Delta_a + H_a(\xi,p) ,
$$
and there are similar formulas for the coordinates of rows and columns with respect to $g + p\,\xi$.

**The chain of a crossing.** Write $l_a, b_a, r_a, t_a$ for the minors $\Delta_a$ of the four regions. Put $p = g_l x$, $p' = g_l y$, and let $d = \eta x$, $c = 0$ at the sign $+1$ and $c = \xi y$, $d = 0$ at the sign $-1$. With
$$
  \mu_a = H_a(\xi, p') - c\, l_a , \qquad \kappa_a = d\, l_a - H_a(\eta, p)
$$
the formulas above give, for all $a$,
$$
  l_a r_a = b_a t_a + \mu_a \kappa_a , \qquad
  l_a r_{a+1} + l_{a+1} r_a = b_a t_{a+1} + b_{a+1} t_a + \mu_a \kappa_{a+1} + \mu_{a+1}\kappa_a .
$$
At the sign $+1$ we have $\mu_0 = 0$ and $\kappa_k = 0$. At the sign $-1$ we have $\kappa_0 = 0$ and $\mu_k = 0$. So after counting from the other end, and with the signs of $\mu$ and $\kappa$ changed, the chain has the same form.

**The quanta.** Put $Y_{ij} = b_i t_j + \mu_i \kappa_j$. Then $Y_{aa} = l_a r_a$, $Y_{0a} = b_0 t_a$ and $Y_{ak} = b_a t_k$. So the edges of the triangle $0 \le i \le j \le k$ are the minors of the regions, up to the two constants $b_0$ and $t_k$. In this proof the passes are numbered from $0$, so $(i,j)$ here is the pass $(i+1,j+1)$ of [the equations](#thm:link-diagram-of-degree-k). For $0 \le i < j < k$ let
$$
  \nu = \frac{Y_{ij}\,Y_{i+1,j+1}}{Y_{i+1,j}\,Y_{i,j+1}}, \qquad
  \alpha = \frac{r_j\,Y_{i,j+1}}{r_{j+1}\,Y_{ij}}, \qquad
  \beta = \frac{r_i\,Y_{i+1,j}}{r_{i+1}\,Y_{ij}} .
$$
The products of the $\nu$ telescope, and the values at the edges show that these units are a point of the diagram with the charges $w_{u,c}$. They also give
$$
  1 - \alpha = \frac{W_{ij}}{r_{j+1} Y_{ij}}, \quad 1 - \alpha\nu = \frac{W_{i+1,j}}{r_{j+1} Y_{i+1,j}}, \quad
  1 - \beta = \frac{Z_{ij}}{r_{i+1} Y_{ij}}, \quad 1 - \beta\nu = \frac{Z_{i,j+1}}{r_{i+1} Y_{i,j+1}}, \quad
  1 - \nu = \frac{U_i V_j}{Y_{i+1,j} Y_{i,j+1}} ,
$$
where $W_{ij} = r_{j+1}Y_{ij} - r_jY_{i,j+1}$, $Z_{ij} = r_{i+1}Y_{ij} - r_iY_{i+1,j}$, $U_i = b_i\mu_{i+1} - b_{i+1}\mu_i$ and $V_j = t_{j+1}\kappa_j - t_j\kappa_{j+1}$. So all five tiles of a pass are good.

**The product over the passes of a crossing.** Let a shift change $\alpha$, $\beta$, $\nu$ by $a_{ij}$, $b_{ij}$, $n_{ij}$. By the rules for the charges $a_{i+1,j} = a_{ij} + n_{ij}$ and $b_{i,j+1} = b_{ij} + n_{ij}$. The quotient of the two sides of the equation at the pass is
$$
  \Bigl(\frac{W_{ij}\,r_{i+1}}{W_{i+1,j}\,r_i}\Bigr)^{a_{ij}} \Bigl(\frac{Z_{ij}\,r_{j+1}}{Z_{i,j+1}\,r_j}\Bigr)^{b_{ij}}
  \Bigl(\frac{U_i V_j\, r_{i+1} r_{j+1}}{W_{i+1,j}\,Z_{i,j+1}}\Bigr)^{n_{ij}} ,
$$
and by the two rules the product over all passes telescopes in $i$ and in $j$. What is left are values at the edges of the triangle, and there the factors split. Let $\Xi_a$ be $\hat\xi_a$ for the matrix of the region on the left of an arc. For the sign $+1$
$$
  U_a = P_a\,\Xi_a(l|b), \quad V_a = Q_a\,\Xi_a(l|t), \quad W_{0a} = b_0\, Q_a\,\Xi_a(t|r), \quad Z_{ak} = t_k\, P_a\,\Xi_a(b|r), \quad
  W_{aa} = r_a Q_a\,\Xi_a(l|b), \quad Z_{a,a+1} = r_{a+1} P_a\,\Xi_a(l|t) ,
$$
where $P_a$ and $Q_a$ are the numbers $\hat p_a$ of the columns at $b|r$ and $t|r$. All $P_a$, $Q_a$ and $r_a$ cancel, and the constants $b_0$, $t_k$, $r_0$, $r_k$ have the exponent $0$, because the shift keeps the colours. The two differences $W_{00}$ and $Z_{k-1,k}$ need not be units, since they belong to no tile. They do not occur in the product, and there $b_0\,\Xi_0(t|r) = r_0\,\Xi_0(l|b)$ and $t_k\,\Xi_{k-1}(b|r) = r_k\,\Xi_{k-1}(l|t)$ take the place of the two factorisations. So the crossing contributes
$$
  \prod_{\text{outgoing arcs}} \prod_a \Xi_a^{\,m_a} \Big/ \prod_{\text{incoming arcs}} \prod_a \Xi_a^{\,m_a} ,
$$
where $m_a$ is the change of the state $a + 1$ of the arc. At the sign $-1$ the same holds with the indices counted from the other end and $P$, $Q$ replaced by their negatives, except that $U_a$ and $V_a$ get one more minus sign each. It cancels in $U_i V_j$.

**The diagram.** In a closed diagram every arc leaves one crossing and enters one. The number $\Xi_a$ depends on the arc only, up to the unit by which its row may change, and this unit does not depend on $a$. Its exponent is $\sum_a m_a$, which is $0$ for a shift that keeps the colours. So the product over all crossings is $1$. $\square$
