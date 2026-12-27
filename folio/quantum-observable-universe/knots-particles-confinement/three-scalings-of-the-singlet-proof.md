All the elements in question are multiples of one another, so it is enough to find the factors. The factor between $S$ and $\bar S$ can be read off the longest braid.

*Item 1.* Multiplication by $\sigma_0$ on the left pairs the six permutations into $w$ and $s_0 w$ with $\ell(s_0 w) = \ell(w) + 1$. For such a pair, $\sigma_0\sigma_w = \sigma_{s_0 w}$ and $\sigma_0\sigma_{s_0 w} = (q - q^{-1})\,\sigma_{s_0 w} + \sigma_w$. Write $m = (-q)^{-\ell(w)}$, so the pair enters $S$ as $m\,(\sigma_w - q^{-1}\sigma_{s_0 w})$. Multiplying by $\sigma_0$ gives
$$
  m\,\bigl(\sigma_{s_0 w} - q^{-1}(q - q^{-1})\,\sigma_{s_0 w} - q^{-1}\sigma_w\bigr)
  = -q^{-1}\,m\,\bigl(\sigma_w - q^{-1}\sigma_{s_0 w}\bigr).
$$
Hence $\sigma_0 S = -q^{-1}S$. The braid relation makes $S$ symmetric in $\sigma_0$ and $\sigma_1$, so the same holds for $\sigma_1$. Each $\sigma_w$ then acts on $S$ by $(-q^{-1})^{\ell(w)}$, and
$$
  S^2 = \sum_w (-q)^{-\ell(w)}\,(-q^{-1})^{\ell(w)}\,S = \sum_w q^{-2\ell(w)}\,S .
$$
The lengths in $S_3$ are $0, 1, 1, 2, 2, 3$, so the sum is $1 + 2q^{-2} + 2q^{-4} + q^{-6} = c$.

*Item 2.* Put $r = q - q^{-1}$, so $\sigma_i^{-1} = \sigma_i - r$. Expand $\bar S$ in the positive lifts, using $\sigma_0^2 = r\sigma_0 + 1$ and $q\,r = q^2 - 1$. The longest braid occurs only in the last term, with coefficient $-q^3 = q^6 \cdot (-q)^{-3}$. Each product of two crossings has coefficient $q^2 + q^3 r = q^4 = q^6 \cdot (-q)^{-2}$. Each single crossing has coefficient $-q - 2q^2 r - q^3 r^2 = -q\,(1 + q r)^2 = -q^5 = q^6 \cdot (-q)^{-1}$. The constant term is
$$
  1 + 2qr + 2q^2r^2 + q^3 r^3 + q^3 r .
$$
With $u = q^2$ it equals $1 + 2(u-1) + 2(u-1)^2 + (u-1)^3 + u(u-1) = u^3 = q^6$. So $\bar S = q^6 S$, and multiplying by $q^{-3}$ gives the second claim.

*Item 3.* Since $t$ is linear, $t(q^3 S) = q^3 c = [3]_q!$ and $t(\bar S) = q^6 c = q^3\,[3]_q!$. If $c$ is invertible, $(c^{-1}S)^2 = c^{-2}\,c\,S = c^{-1}S$ and $t(c^{-1}S) = c^{-1}c = 1$. $\square$
