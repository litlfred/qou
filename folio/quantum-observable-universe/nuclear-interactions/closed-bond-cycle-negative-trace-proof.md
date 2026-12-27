*(a)* As in the proof for trees, $E_i\sigma_i = \sigma_iE_i = -q^{-1}E_i$ and $E_i^2 = (q + q^{-1})E_i$. Put $p = q - z$. The hypothesis gives $(q^2+1)\,p = q$. By the Markov property $\mathrm{tr}(E_0\sigma_1) = z\,\mathrm{tr}(E_0) = zp$ and $\mathrm{tr}(E_0E_1) = qp - zp = p^2$. By cyclicity
$$
\begin{aligned}
  \mathrm{tr}(E_0E_1E_0) &= \mathrm{tr}(E_0^2E_1) = (q + q^{-1})\,p^2, \\
  \mathrm{tr}(\sigma_0\sigma_1E_0) &= \mathrm{tr}(E_0\sigma_0\sigma_1) = -q^{-1}\,z\,p, \\
  \mathrm{tr}(E_0E_1\sigma_0) &= \mathrm{tr}(\sigma_0E_0E_1) = -q^{-1}\,p^2 .
\end{aligned}
$$
Multiply by $q^2+1$ or by its square and use $(q^2+1)p = q$ and $(q^2+1)z = q^3$. In an ordered ring $(q^2+1)^2 > 0$, so the last two traces have the signs of $-q^3$ and $-q$. The last identity holds because $(q^2+1)^2\,q\,\mathrm{tr}(E_0E_1E_0) = (q^2+1)\,q^2 = (q^2+1)^2\,(q^2+1)\,\mathrm{tr}(E_0E_1)$, and $(q^2+1)^2$ can be cancelled in an ordered ring.

*(b)* We have $e_1\sigma = q e_1 - (q + q^{-1})e_1 = -q^{-1}e_1$ and in the same way $e_1\sigma^{-1} = -q\,e_1$. So
$$
  e_0e_1\,\sigma e_0\sigma^{-1} = -q^{-1}\,e_0e_1e_0\,\sigma^{-1} = -q^{-1}\,e_0\,(q^{-1} - e_1) = q^{-1}\,e_0e_1 - q^{-2}\,e_0 .
$$
Apply $\tau$. The factor is $q^{-1} - q^{-2}(q + q^{-1}) = -q^{-3}$. The other word is $-q\,e_0(q - e_1) = q\,e_0e_1 - q^2e_0$, with the factor $q - q^2(q + q^{-1}) = -q^3$. $\square$
