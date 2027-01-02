*Part 1.* By the [standard basis](#prop:hecke-standard-basis) $H$ is free over $\mathbb{Z}[h]$ on the elements $T_w$, and $\varepsilon(T_w) = w$. So $\varepsilon\bigl(\sum_w c_w(h)\,T_w\bigr) = \sum_w c_w(0)\,w$. It is $0$ exactly when every $c_w$ is divisible by $h$. Let $x \ne 0$, and let $h^k$ be the largest power of $h$ that divides all coefficients of $x$. Then $x = h^kE$ with $\varepsilon(E) \ne 0$. If $h^kE = h^lF$ with $k < l$, then $E = h^{l-k}F$, because $h$ is not a zero divisor on a free module, and so $\varepsilon(E) = 0$. So $k$ is unique, and then $E$ is unique too.

*Part 2.* The element $h$ is central, so $xy = h^{k+l}\,EF$, and $\varepsilon(EF) = \varepsilon(E)\,\varepsilon(F)$. If this is not $0$, the order is $k + l$ by part 1. If it is $0$, $EF$ is a multiple of $h$.

*Part 3.* The braid relation gives $\sigma_1\Delta = \Delta\sigma_2$ and $\sigma_2\Delta = \Delta\sigma_1$. We compute
$$
  \sigma_1\Delta = \sigma_1^2\sigma_2\sigma_1 = \sigma_2\sigma_1 + h\Delta , \qquad
  \sigma_2\Delta = \sigma_2^2\sigma_1\sigma_2 = \sigma_1\sigma_2 + h\Delta ,
$$
so $(\sigma_1 - \sigma_2)\,\Delta = \sigma_2\sigma_1 - \sigma_1\sigma_2$. Next
$$
  \sigma_2\sigma_1\Delta = \sigma_2(\sigma_2\sigma_1 + h\Delta) = \sigma_1 + h\,(\sigma_2\sigma_1 + \sigma_1\sigma_2) + h^2\Delta ,
$$
and $\sigma_1\sigma_2\Delta = \sigma_2 + h\,(\sigma_1\sigma_2 + \sigma_2\sigma_1) + h^2\Delta$ in the same way. So $(\sigma_2\sigma_1 - \sigma_1\sigma_2)\,\Delta = \sigma_1 - \sigma_2$, and $(\sigma_1 - \sigma_2)\,\Delta^2 = \sigma_1 - \sigma_2$. The element $\Delta^2$ is central, and the identity follows.

Put $Z = 1 - \Delta^2$. Then $Z\sigma_2 = Z\sigma_1$. Multiplying by $\sigma_1^{-1}$ and $\sigma_2^{-1}$ gives $Z\sigma_2^{-1} = Z\sigma_1^{-1}$. Since $Z$ is central, we can replace the letters of $w$ one after the other, and $Zw = Z\sigma_1^{\,e}$.

*The order of $Z$.* We have
$$
  \Delta^2 = \sigma_1\sigma_2\,\sigma_1^2\,\sigma_2\sigma_1 = 1 + h\,(\sigma_1 + \Delta + \Delta\,\sigma_2\sigma_1) ,
$$
by using $\sigma_i^2 = h\sigma_i + 1$ three times. At $h = 0$ the bracket is $s_1 + s_1s_2s_1 + s_1s_2s_1s_2s_1$, and the last term is $s_2$.
