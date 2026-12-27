*(a)* On $v_i$ the operator $FE$ acts by $[i]_q[m+1-i]_q$. Multiplied by $(q - q^{-1})^2$ this is
$$
  (q^i - q^{-i})(q^{m+1-i} - q^{-(m+1-i)}) = C_m - q^{m+1-2i} - q^{-(m+1-2i)} .
$$
The last two terms are cancelled by $qK + q^{-1}K^{-1}$.

*(b)* The first row has contents $0, \dots, a-1$ and the second $-1, \dots, b-2$. The geometric sum gives
$$
  (q^2-1)J(\lambda) = (q^{2a} - 1) + q^{-2}(q^{2b} - 1).
$$
So the left side of (b) is $q^{2a} + q^{2b-2}$, and this is $q^{a+b-1}(q^{a-b+1} + q^{-(a-b+1)})$.

*(c)* Let $\lambda$ and $\mu$ have $n$ boxes and row differences $m$ and $m'$. If $J(\lambda) = J(\mu)$, then $C_m = C_{m'}$ by (b). Now
$$
  C_m - C_{m'} = (q^{m+1} - q^{m'+1})(1 - q^{-(m+m'+2)}).
$$
The second factor is not $0$, because $m + m' + 2 > 0$ and $q$ is not a root of unity. So $q^{m+1} = q^{m'+1}$ and $m = m'$. With the same $n$ the shapes agree. $\square$
