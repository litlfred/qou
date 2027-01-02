The reason is a familiar one. An operator whose square is a negative number $-m$ acts like $\sqrt m$ times the imaginary unit, and $1 + sK + tK^2$ is then a complex number of absolute value $1$ written out in $K$. The commutator of the two crossings is such an operator.

*Item 1.* Write $a = \sigma_0$, $b = \sigma_1$. Expanding the square gives
$$
  K^2 = (ab)^2 + (ba)^2 - ab^2a - ba^2b .
$$
The braid relation $aba = bab$ and the quadratic relations reduce each term: $(ab)^2 = h\,aba + ba$, $(ba)^2 = h\,aba + ab$, $ab^2a = h\,aba + ha + 1$ and $ba^2b = h\,aba + hb + 1$. The words of length three cancel, and the stated form of $K^2$ remains. Multiply it by $K$ and reduce in the same way. The words of length three cancel again, and what is left is $-(h^2 + 3)(ab - ba)$. On $V_{(2,1)}$ the element $K^2 + m = ab + ba - h(a+b) + h^2 + 1$ acts as zero; this is checked on the two-by-two matrices of $\sigma_0$ and $\sigma_1$.

*Item 2.* From $K^3 = -mK$ also $K^4 = -mK^2$, so the product of $1 + sK + tK^2$ and $1 + s'K + t'K^2$ is again of this form. Its coefficients are $s'' = s(1 - mt') + (1 - mt)s'$ and $t'' = t + t' + ss' - mtt'$, which is the addition law for $c = 1 - mt$. The condition $s^2 = 2t - mt^2$ is the same as $c^2 + ms^2 = 1$ when $m$ is not a zero divisor, because $1 - c^2 = m(2t - mt^2)$. For $s' = -s$ and $t' = t$ the addition law gives $s'' = 0$ and $t'' = 2t - s^2 - mt^2 = 0$, so the product is $1$. For the quadratic equation, $T^2$ has coefficients $2sc$ and $2t + s^2 - mt^2$. Since $s^2 - mt^2 = 2t - 2mt^2 = 2tc$, collecting terms gives $T^2 - 2cT + 1 = 2t\,(K^2 + m)$. By item 1, $(K^2 + m)K = 0$, and $K^2 + m$ is already zero on $V_{(2,1)}$. The trace on $V_{(2,1)}$ is $2$ on $1$, $h$ on each crossing and $-1$ on $ab$ and $ba$. So $K$ has trace $0$, $K^2$ has trace $-2m$, and $T$ has trace $2 - 2mt = 2c$.

*Item 3.* Put $s = 2u/(1 + mu^2)$ and $t = 2u^2/(1 + mu^2)$. Then $2t - mt^2 = 4u^2/(1 + mu^2)^2 = s^2$.

*Item 4.* For real $q \ne 0$ the number $m = h^2 + 3$ is positive, so $\sqrt m$ exists. With $s = \sin\theta/\sqrt m$ and $t = (1 - \cos\theta)/m$ one finds $2t - mt^2 = (1 - \cos^2\theta)/m = s^2$ and $1 - mt = \cos\theta$. By item 2 the trace on $V_{(2,1)}$ is $2\cos\theta$, and the eigenvalues are the roots $e^{\pm i\theta}$ of $x^2 - 2x\cos\theta + 1$: every eigenvalue is a root by the quadratic equation, and the trace $2\cos\theta$ makes both roots occur, or the double root when $\cos\theta = \pm 1$.
