*Proof.* We call a row or a column *unimodular* if one of its entries is a unit. In a local ring the elements that are not units form an ideal. So a linear combination of them is not a unit, and a unit plus one of them is a unit. Over a field unimodular means not zero.

**If general position is reached, everything is unimodular.** The coordinates of a row after elimination are linear combinations of its entries, and those of a column too. The rows at the two arcs on the left of a crossing have unit coordinates, so $\xi$ and $\eta$ are unimodular. The coordinates of the column of the arc between $b$ and $r$ are linear combinations of the entries of $y$ at both signs, and since $k \ge 2$ one of them is asked to be a unit. In the same way $x$ is unimodular by the condition for the arc between $t$ and $r$.

**One number at a time.** Now let $\xi$, $\eta$, $x$, $y$ be unimodular at every crossing. Take the entries of $h$ and $h'$ as $2k^2$ variables. We show that each number in the definition of general position is, where the minors of the region on the left of its crossing are units, a product of numbers from a finite list, divided by such minors, and that each number of the list is a polynomial in the variables that is a unit at some point. This polynomial is not zero over the residue field. A product of such polynomials is not zero there either, and since the residue field is infinite, there is a point over it where the product does not vanish. Any lift of this point to $R$ makes all numbers units at once. So we may choose for each number its own $h$ and $h'$.

For a minor $\Delta_a$ of a region $u$ take $h = g_u^{-1}$ and $h' = 1$. At the common point $h$ and $h'$ are invertible, since $\det(h\,g_u\,h')$ is a unit.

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
with $c = 0$, $d = \eta x$ at the sign $+1$ and $c = \xi y$, $d = 0$ at the sign $-1$. The full sums are $\xi x$, $\eta y$, $\xi y$ and $\eta x$, and $1 + \xi x$ and $1 + \eta y$ are units, because $g_b$ and $g_t$ are invertible.

We use a fact of linear algebra over a local ring. Two pairs of a unimodular column and a unimodular row with the same value $\xi y$ are related by an invertible matrix. So for each place $a$ there is a basis in which $\xi$ vanishes on all members but $f_a$. If $\xi y$ is a unit, then $y = f_a$. If not, then $\xi f_a = 1$ and $y = f_m + e f_a$ with $m \ne a$ and $e = \xi y$. Over a field $e = 0$ in the second case. And for two different places $a$ and $n$ there is a basis with $f_a = y$ in which $\xi$ vanishes on all members but $f_a$ and $f_n$.

**First basis: $\xi$ vanishes on all members but $f_a$.** Then $b_j$ is $1$ or $1 + \xi x$. And $t_j$ is $1$ or $1 + \eta y$, up to a multiple of $e$ in the second case. So all of them are units, and $\hat\xi_a$ is one. At the sign $+1$ we have $\mu_j = 0$ for $j \le a$, and at the sign $-1$ for $j > a$. For these $j$ the numbers $Y_{ji} = b_j t_i$ and $E_{ja} = b_j D_a$ are units if $D_a$ is. At the sign $+1$ it is $D_a = t_a \hat\xi_a$. At the sign $-1$ we have $\mu_a = -\hat\xi_a \hat y_a$, so $D_a = \hat\xi_a\,(t_a + \hat\eta_a \hat y_a) = \hat\xi_a\, t_{a+1}$. Both are units.

This covers $b$, $t$, $\hat\xi$, $D$, $E$, and $Y_{ij}$ with $i < k$ at the sign $+1$ and $i > 0$ at the sign $-1$. What is missing is $Y_{kk}$ and $Y_{00}$, where $\kappa_k = 0$ and $\kappa_0 = 0$.

**Second basis.** Exchange the two strands: $\eta$ vanishes on all members but $f_a$, and $x$ has the special form. Now $\kappa_j = 0$ for $j > a$ at the sign $+1$ and for $j \le a$ at the sign $-1$. In the same way $\hat\eta_a$, $C_a$ and $F_{ja} = t_j C_a$ are units.

**Third basis: $f_a = y$, and $\xi$ vanishes on all members but $f_a$ and $f_n$.** At the sign $+1$ we have $a < k - 1$ and take $n = k - 1$. Then $b_a = 1$ and $\mu_a = 0$, so $P_a = 1$. At the sign $-1$ we have $a > 0$ and take $n = 0$. Then $\mu_a = -\xi y = -\hat\xi_a$, so $P_a = b_a + \hat\xi_a \hat x_a = b_{a+1} = 1 + \xi x$, as $\xi$ vanishes on all later members. For $Q_a$ exchange the two strands and take $n = 0$ at the sign $+1$ and $n = k - 1$ at the sign $-1$.

So every number of the list is a unit somewhere, and general position can be reached. The rest is [the first theorem](#thm:solutions-from-representations). $\square$
