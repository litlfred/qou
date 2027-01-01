All three parts are finite identities, so nothing analytic is needed. The reason is that one Euler factor is a $q$-Pochhammer symbol, and the Pochhammer symbol carries its difference equation and its logarithm in its finite truncations.

For (i), split off the factor $k = 0$ of $E_{K+1}(x) = \prod_{k \le K}(1 - xq^k)$. It is $1 - x$. The remaining factors are $1 - xq^{k+1} = 1 - (qx)q^k$ for $k < K$, and their product is $E_K(qx)$.

For (ii), first $m\,\ell_m(y) = m\,(m-1)!\,y^{[m]} = m!\,y^{[m]} = y^m$, which is the defining property of divided powers on $I$. Next, divided powers are homogeneous: $(cy)^{[m]} = c^m y^{[m]}$ for $c \in R$ and $y \in I$, so $\ell_m(q^k x) = q^{km}\,\ell_m(x)$. Summing over $k < K$ gives $\bigl(\sum_{k<K} (q^m)^k\bigr)\,\ell_m(x) = [K]_{q^m}\,\ell_m(x)$. This is the $m$-th coefficient of $-\log E_K(x) = \sum_{k<K} -\log(1 - q^k x)$, computed term by term.

For (iii), multiply $\varepsilon^2 = t\varepsilon - 1$, $t = 2 + 5\varphi$, by $\varepsilon^{-1}$ to get $\varepsilon + \varepsilon^{-1} = t$. Squaring gives $\varepsilon^2 + \varepsilon^{-2} = t^2 - 2$. With $\varphi^2 = \varphi + 1$, $t^2 = 4 + 20\varphi + 25\varphi^2 = 29 + 45\varphi$, so $\varepsilon^2 + \varepsilon^{-2} = 27 + 45\varphi$. $\square$
