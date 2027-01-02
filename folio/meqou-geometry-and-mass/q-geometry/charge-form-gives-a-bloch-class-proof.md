Each equation belongs to a line, and each term of $\sum_as_a\,z_a\wedge(1 - z_a)$ belongs to a tile. The proof collects the terms by lines. Then the equations turn the sum into the value of $B$ on pairs of lines, and a symmetric form has no value in an exterior square.

*(a)* Write $F^\times$ additively, and let $v_a$ be the element $1 - z_a$ in it. The element $z_a$ is $\sum_k\ell_{ak}u_k$. Let
$$
  t_k = \sum_as_a\ell_{ak}\,v_a - \sum_jB_{kj}u_j
$$
be the error in the equation of the line $k$. The assumption is $m\,t_k = 0$ for all $k$. With $\delta[z] = z\wedge(1 - z)$ we get
$$
  \delta\Bigl(\sum_as_a[z_a]\Bigr) = \sum_as_a\sum_k\ell_{ak}\,u_k\wedge v_a = \sum_ku_k\wedge\Bigl(\sum_as_a\ell_{ak}v_a\Bigr) = \sum_{k,j}B_{kj}\,u_k\wedge u_j + \sum_ku_k\wedge t_k .
$$
The first sum is $0$: the terms with $k = j$ are zero, and the terms $(k,j)$ and $(j,k)$ cancel, because $B_{kj} = B_{jk}$ and $u_j\wedge u_k = -u_k\wedge u_j$. So only the errors are left, and $m\sum_ku_k\wedge t_k = \sum_ku_k\wedge m\,t_k = 0$. Hence $m\sum_as_a[z_a]$ is in the kernel of $\delta$, which is $\mathcal B(F)$.

*(b)* Let $M_{kj} = \sum_as_a\ell_{ak}q_{aj}$, and let $e_1, \dots, e_n$ be the standard basis of $\mathbb Z^n$. Then
$$
  \sum_as_a\,\ell_a\wedge q_a = \sum_{k,j}M_{kj}\,e_k\wedge e_j = \sum_{k<j}(M_{kj} - M_{jk})\,e_k\wedge e_j .
$$
The elements $e_k\wedge e_j$ with $k < j$ are a basis of $\bigwedge^2\mathbb Z^n$. So the sum is zero exactly when $M$ is symmetric.

*(c)* For $4_1$ the equation of $\zeta$ says $1 - \zeta = \zeta^{-1}$. This is the equation in (a) for one line with charge $1$ and form $-1$.

For $5_2$ the equation of $\varepsilon$ says $1 - \varepsilon^3 = \varepsilon^2$. The tile has charge $3$, so the left side of the equation in (a) is $(\varepsilon^2)^3 = \varepsilon^6$, and the form is $6$.

For the pretzel knot we have $1 + \varepsilon = \varepsilon^{-2}$ and $1 - \varepsilon^2 = \varepsilon^3$, both from $\varepsilon^2(1 + \varepsilon) = 1$. The line of $-1$ meets only the tile $-\varepsilon$, with charge $1$ and multiplicity $2$. Its equation is
$$
  (\varepsilon^{-2})^2 = (-1)^0\,\varepsilon^{-4} .
$$
The line of $\varepsilon$ meets both tiles, with charges $1$ and $2$. Its equation is
$$
  (\varepsilon^{-2})^2\,(\varepsilon^3)^2 = \varepsilon^2 = (-1)^{-4}\,\varepsilon^2 .
$$
The exponents on the right are the rows of the form in the table. The entry $-4$ in the second row can be chosen because $(-1)^{-4} = 1$, and with it the form is symmetric. $\square$
