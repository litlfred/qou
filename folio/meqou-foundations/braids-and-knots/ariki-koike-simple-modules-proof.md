*The relations.* Let $x$ and $y$ be two boxes that follow each other in a standard tableau. Then $c_y - c_x$ is a unit: in different diagrams by the second assumption. In the same diagram the contents differ by a factor $q^{2d}$ with $\lvert d\rvert \le n - 1$, and $d \ne 0$, because of two boxes on one diagonal the lower one can be added only after two boxes between them. So $\alpha$ is defined. If $y$ is the right neighbour of $x$, then $c_y = q^2 c_x$ and $\alpha = q$. If $y$ is below $x$, then $c_y = q^{-2} c_x$ and $\alpha = -q^{-1}$. In both cases $L'$ is not standard, and $g_i$ acts by a root of $X^2 = 1 + (q - q^{-1}) X$. Otherwise $L'$ is standard. On the span of $v_L$ and $v_{L'}$ the trace of $g_i$ is
$$
  \alpha + \alpha' = (q - q^{-1})\,\frac{c_{i+1} - c_i}{c_{i+1} - c_i} = q - q^{-1} ,
$$
and the determinant is $\alpha \alpha' - (q^{-1} + \alpha)(q^{-1} + \alpha') = -q^{-2} - q^{-1}(q - q^{-1}) = -1$. This gives the quadratic relation.

The relation $f(\tau) = 0$ holds because $L(1)$ is the first box of one of the diagrams, so $c_1$ is one of the $u_p$. The $g_i$ and $g_j$ with $\lvert i - j\rvert \ge 2$ act on different places of $L$ and commute, and $\tau$ commutes with $g_i$ for $i \ge 2$. Next, $g_i x_i g_i$ acts on $v_L$ by $c_{i+1}$ if $x_i$ acts by $c_i$. To see this, multiply $x_{i+1}\,g_i = g_i\,x_i + (q - q^{-1})\,x_{i+1}$, where $x_i, x_{i+1}$ stand for the diagonal operators with the entries $c_i$, $c_{i+1}$. On $v_L$ the coefficient of $v_L$ is $c_{i+1}\,\alpha = \alpha\,c_i + (q - q^{-1})\,c_{i+1}$, and the coefficient of $v_{L'}$ is $c_i\,(q^{-1} + \alpha)$ on both sides, because $L'$ has the content $c_i$ at the place $i + 1$. Since $g_i - (q - q^{-1}) = g_i^{-1}$, this says $x_{i+1} = g_i x_i g_i$. For $i = 1$ the operators $\tau$ and $g_1 \tau g_1$ are both diagonal, so they commute, which is the relation between $\tau$ and $g_1$. 

For the braid relation consider the places $i$, $i+1$, $i+2$ of $L$. For boxes $x, y$ with contents $c_x$, $c_y$ let
$$
  \alpha(x, y) = \frac{(q - q^{-1})\,c_y}{c_y - c_x} , \qquad \beta(x, y) = q^{-1} + \alpha(x, y) ,
$$
but $\beta(x, y) = 0$ if $y$ is the right neighbour of $x$. The differences of the contents of the three boxes are units: two boxes on one diagonal are at least three places apart. In all cases
$$
  \alpha(x, y) + \alpha(y, x) = q - q^{-1} , \qquad \beta(x, y)\,\beta(y, x) = 1 + (q - q^{-1})\,\alpha(x, y) - \alpha(x, y)^2 . \tag{1}
$$
Let $g_i$ act by $\alpha\,v_L + \beta\,v_{L'}$ on the free module on all six orders of the three boxes, standard or not. The standard orders span a submodule, because $\beta = 0$ if $L$ is standard and $L'$ is not, and there the action is the given one. So it is enough to prove the braid relation on the six orders. Let $x, y, z$ be one of them, and $a = \alpha(x, y)$, $b = \alpha(y, z)$, $e = \alpha(x, z)$. In $g_i g_{i+1} g_i$ and in $g_{i+1} g_i g_{i+1}$ the coefficients of the orders $zyx$, $yzx$ and $zxy$ agree at once. For $xyz$, $yxz$ and $xzy$ one uses (1), and what remains is
$$
  a\,b + (q - q^{-1})\,e = e\,(a + b) ,
$$
which one checks by multiplying out. So $V_\lambda$ is a module, and $x_k$ acts by $c_k$.

*The map is surjective.* Let $L \ne M$ be standard tableaux, possibly of different shapes, and let $k$ be the first place where they differ. Then $L(k)$ and $M(k)$ are two boxes that can be added to one and the same $r$-partition with $k - 1$ boxes. If they are in different diagrams, their contents are $u_p\,q^{2a}$ and $u_{p'}\,q^{2b}$, where $\lvert a\rvert$ and $\lvert b\rvert$ are at most the numbers of boxes of these diagrams. So $\lvert a - b\rvert \le k - 1 < n$. If they are in the same diagram, they lie on different diagonals. Their distance is at most the sum of the lengths of the first row and the first column, which is at most $k \le n$. In both cases the difference of the contents is a unit. So the product over all $M \ne L$ of
$$
  \frac{x_k - c_k(M)}{c_k(L) - c_k(M)} , \qquad k = k(L, M) ,
$$
acts as the projection to $v_L$ on the sum of all $V_\lambda$. Call it $E_{LL}$.

If $L$ and $L'$ are standard, then $E_{L'L'}\,g_i\,E_{LL}$ is the matrix unit from $v_L$ to $v_{L'}$ times
$$
  q^{-1} + \alpha = \frac{q\,c_{i+1} - q^{-1} c_i}{c_{i+1} - c_i} .
$$
This is a unit. In different diagrams $c_{i+1}/c_i$ is $(u_{p'}/u_p)\,q^{2d}$ with $\lvert d\rvert \le n - 2$. In the same diagram it is $q^{2d}$ with $2 \le \lvert d\rvert \le n - 1$. So in both cases the assumption applies to $d + 1$. Any two standard tableaux $L \ne M$ of the same shape are connected by such exchanges: some box $L(i+1)$ comes before $L(i)$ in $M$, and to exchange the two keeps $L$ standard and brings it closer to $M$. So all matrix units are in the image.

*The dimensions.* Let $N_\lambda$ be the number of standard tableaux of shape $\lambda$. Then $\sum_\lambda N_\lambda^2 = r^n\,n!$. Indeed, an $r$-partition has $r$ more boxes that can be added than boxes that can be removed. By induction this gives $\sum_{\lambda' = \lambda + \text{box}} N_{\lambda'} = r\,(n + 1)\,N_\lambda$, and hence $\sum_{\lambda'} N_{\lambda'}^2 = \sum_\lambda N_\lambda \sum_{\lambda'} N_{\lambda'} = r\,(n+1) \sum_\lambda N_\lambda^2$.

*The map is injective.* By the paragraph *The products span* in the proof on [the page on the basis](#prop:ariki-koike-algebra-basis), $H$ is spanned by $m = r^n\,n!$ elements. So there is a surjective map $R^m \to H \to \prod_\lambda \mathrm{End}(V_\lambda) \cong R^m$. A surjective endomorphism of a finitely generated module over a commutative ring is injective. So $H \to \prod_\lambda \mathrm{End}(V_\lambda)$ is injective, and part 1 is proved.

*Simple modules.* Over a field the simple modules of a product of matrix algebras are the standard modules of the factors, and two different ones are not isomorphic. $\blacksquare$
