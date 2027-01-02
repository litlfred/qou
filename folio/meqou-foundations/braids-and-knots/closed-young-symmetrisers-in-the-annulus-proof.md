Let $L_1 = 1$ and $L_{k+1} = g_k L_k g_k$. As a braid, $L_k$ is the strand $k$ going once around the strands $1, \dots, k - 1$ with positive crossings.

*A circle around parallel strands.* Let $\Gamma_k$ be the element of the skein of $n$ parallel strands in which a circle goes around the strands $1, \dots, k$, with negative crossings only. We claim
$$
  \Gamma_k = \Gamma_{k-1} - (s - s^{-1})\,v\,L_k^{-1} , \qquad \Gamma_0 = \delta . \tag{1}
$$
The circle crosses the strand $k$ twice, once over and once under it. We change one of these two crossings. By the skein relation the negative crossing is the positive one minus $s - s^{-1}$ times the smoothing. With the positive crossing the circle is not linked with the strand $k$ and can be moved to the strands $1, \dots, k - 1$. This is $\Gamma_{k-1}$. In the smoothing the strand $k$ turns into the circle, passes the strands $k - 1, \dots, 1$ on one side and returns on the other side, all with negative crossings. This is $g_{k-1}^{-1} \cdots g_1^{-1} g_1^{-1} \cdots g_{k-1}^{-1} = L_k^{-1}$. The remaining crossing is now one of the strand $k$ with itself. It is still negative, so it is a negative curl. It is removed with the factor $v$.

From (1)
$$
  \Gamma_n = \delta - (s - s^{-1})\,v \sum_{k=1}^{n} L_k^{-1} .
$$

*The eigenvalue.* If $x$ is an element of $H_n$, $\bar\varphi$ of its closure is the closure of $\Gamma_n\,x$. By [part 3 of the page on the Young symmetrisers](#prop:young-symmetrisers-over-any-ring), with $q = s^2$, we have $\sum_k L_k^{-1}\,e_\lambda = \bigl( \sum_c s^{-2c} \bigr)\,e_\lambda$. This proves the first form of the factor.

*The second form.* The contents of the row $k$ are $1 - k, \dots, \lambda_k - k$. The geometric sum gives
$$
  (s - s^{-1}) \sum_{j=1}^{\lambda_k} s^{2(k - j)} = s^{-1} \bigl( s^{2k} - s^{2(k - \lambda_k)} \bigr) ,
$$
and the sum over $k$, multiplied by $-v$, is the second form. $\blacksquare$
