*Proof.* **If general position is reached, nothing is zero.** The rows at the two arcs on the left of a crossing have unit coordinates, so $\xi$ and $\eta$ are not zero. If $y = 0$, then the column of the arc between $b$ and $r$ is zero at both signs, and since $k \ge 2$ one of its coordinates is asked to be a unit. In the same way $x = 0$ contradicts the condition for the arc between $t$ and $r$.

**One number at a time.** Now let $\xi$, $\eta$, $x$, $y$ be nonzero at every crossing. Take the entries of $h$ and $h'$ as $2k^2$ variables. We show that each number in the definition of general position is, where the minors of the region on the left of its crossing are not zero, a product of numbers from a finite list, divided by such minors, and that each number of the list is a polynomial in the variables that does not vanish everywhere. A product of nonzero polynomials is not zero, and over an infinite field it has a point where it does not vanish. At this point all numbers are units at once. So we may choose for each number its own $h$ and $h'$.

For a minor $\Delta_a$ of a region $u$ take $h = g_u^{-1}$ and $h' = 1$. At the common point $h$ and $h'$ are invertible, since $\det(h\,g_u\,h') \ne 0$.

**The list at a crossing.** We use the notation of [the proof of the first theorem](#prf:solutions-from-representations), with indices from $0$: the minors $l_a, b_a, r_a, t_a$, the sequences $\mu_a$, $\kappa_a$, and the numbers $\hat\xi_a$, $\hat\eta_a$, $\hat x_a$, $\hat y_a$ for the two rows $\xi h'$, $\eta h'$ and the two columns $h g_l x$, $h g_l y$ with respect to the matrix on the left. The list is: $l_a$, $b_a$, $t_a$, $\hat\xi_a$, $\hat\eta_a$ and
$$
  C_a = b_a\,\hat\eta_a + \kappa_a\,\hat\xi_a , \quad D_a = t_a\,\hat\xi_a - \mu_a\,\hat\eta_a , \quad
  P_a = b_a\,\hat y_a - \mu_a\,\hat x_a , \quad Q_a = t_a\,\hat x_a + \kappa_a\,\hat y_a ,
$$
$$
  Y_{ij} = b_i t_j + \mu_i \kappa_j , \qquad E_{ia} = b_i\,D_a + \mu_i\,C_a , \qquad F_{ja} = t_j\,C_a - \kappa_j\,D_a .
$$
The coordinates of the rows at $b|r$ and $t|r$ are $C_a$ and $D_a$, divided by $l_a$, and up to the unit by which a row may change. Those of the columns are $P_a$ and $Q_a$, divided by $l_a$. Further $l_a r_a = Y_{aa}$, and the differences at the crossing are
$$
  l_a\,(r_{a+1} Y_{ia} - r_a Y_{i,a+1}) = \frac{Q_a}{l_a}\,E_{ia} , \qquad
  l_a\,(r_{a+1} Y_{aj} - r_a Y_{a+1,j}) = \frac{P_a}{l_a}\,F_{ja} .
$$
The ranges of the indices contain those of general position. At the sign $+1$ they are $i \le j$ for $Y_{ij}$, $i \le a$ for $E_{ia}$, $a < j$ for $F_{ja}$, $a < k - 1$ for $P_a$ and $a > 0$ for $Q_a$. At the sign $-1$ they are $i \ge j$, $i > a$, $j \le a$, $a > 0$ and $a < k - 1$.

**A basis.** Take $h = (g_l\,h')^{-1}$. Then the matrix on the left becomes $1$, so $l_a = 1$. Let $f_0, \dots, f_{k-1}$ be the columns of $h'$. Then $\hat\xi_i = \xi f_i$ and $\hat\eta_i = \eta f_i$, and $\hat x_i$, $\hat y_i$ are the coordinates of $x$, $y$ in this basis. Everything is a partial sum:
$$
  b_a = 1 + \sum_{i<a} \hat\xi_i \hat x_i , \quad t_a = 1 + \sum_{i<a} \hat\eta_i \hat y_i , \quad
  \mu_a = \sum_{i<a} \hat\xi_i \hat y_i - c , \quad \kappa_a = d - \sum_{i<a} \hat\eta_i \hat x_i ,
$$
with $c = 0$, $d = \eta x$ at the sign $+1$ and $c = \xi y$, $d = 0$ at the sign $-1$. The full sums are $\xi x$, $\eta y$, $\xi y$ and $\eta x$, and $1 + \xi x$ and $1 + \eta y$ are not zero, because $g_b$ and $g_t$ are invertible.

We use a fact of linear algebra. Two pairs of a nonzero column and a nonzero row with the same value $\xi y$ are related by an invertible matrix. So for each place $a$ there is a basis that contains $y$ as a member, at some place $m$, and in which $\xi$ vanishes on all members but $f_a$: if $\xi y \ne 0$ take $m = a$, and if $\xi y = 0$ take any $m \ne a$. And for two different places $a$ and $n$ there is a basis with $f_a = y$ in which $\xi$ vanishes on all members but $f_a$ and $f_n$.

**First basis: $\xi$ vanishes on all members but $f_a$, and $f_m = y$.** Then $b_j$ is $1$ or $1 + \xi x$ and $t_j$ is $1$ or $1 + \eta y$, so none of them is zero, and $\hat\xi_a \ne 0$. At the sign $+1$ we have $\mu_j = 0$ for $j \le a$, and at the sign $-1$ for $j > a$. For these $j$ the numbers $Y_{ji} = b_j t_i$ and $E_{ja} = b_j D_a$ are not zero if $D_a$ is not. At the sign $+1$ it is $D_a = t_a \hat\xi_a$. At the sign $-1$ we have $\mu_a = -\hat\xi_a \hat y_a$, so $D_a = \hat\xi_a\,(t_a + \hat\eta_a \hat y_a) = \hat\xi_a\, t_{a+1}$. Neither is zero.

This covers $b$, $t$, $\hat\xi$, $D$, $E$, and $Y_{ij}$ with $i < k$ at the sign $+1$ and $i > 0$ at the sign $-1$. What is missing is $Y_{kk}$ and $Y_{00}$, where $\kappa_k = 0$ and $\kappa_0 = 0$.

**Second basis.** Exchange the two strands: $\eta$ vanishes on all members but $f_a$, and $f_m = x$. Now $\kappa_j = 0$ for $j > a$ at the sign $+1$ and for $j \le a$ at the sign $-1$. In the same way $\hat\eta_a$, $C_a$ and $F_{ja} = t_j C_a$ are not zero.

**Third basis: $f_a = y$, and $\xi$ vanishes on all members but $f_a$ and $f_n$.** At the sign $+1$ we have $a < k - 1$ and take $n = k - 1$. Then $b_a = 1$ and $\mu_a = 0$, so $P_a = 1$. At the sign $-1$ we have $a > 0$ and take $n = 0$. Then $\mu_a = -\xi y = -\hat\xi_a$, so $P_a = b_a + \hat\xi_a \hat x_a = b_{a+1} = 1 + \xi x$, as $\xi$ vanishes on all later members. For $Q_a$ exchange the two strands and take $n = 0$ at the sign $+1$ and $n = k - 1$ at the sign $-1$.

So every number of the list is different from zero somewhere, and general position can be reached. The rest is [the first theorem](#thm:solutions-from-representations). $\square$
