Put $c = b - 1$, so $n = 2c + t + 2$, and the shape of isospin $T + 1$ is $(c + t + 2, c)$. By definition
$$
  f_n(T+1) = \binom{n}{c}\,\frac{t+3}{c+t+3}, \qquad f_n(T) = \binom{n}{c+1}\,\frac{t+1}{c+t+2} .
$$
The two binomial coefficients satisfy $(c+1)\binom{n}{c+1} = (n - c)\binom{n}{c} = (c+t+2)\binom{n}{c}$. Hence
$$
  f_n(T)\,(c+1)(t+3) = \binom{n}{c}\,(t+1)(t+3) = f_n(T+1)\,(t+1)(c+t+3),
$$
which is the first formula. All factors are positive, so $f_n(T+1) > f_n(T)$ if and only if $(c+1)(t+3) > (t+1)(c+t+3)$. The difference of the two sides is $2c - t(t+3)$. Since $2c = n - t - 2$, the condition is $t^2 + 4t + 2 < n$, that is $(t+2)^2 < n + 2$. That $f_n(T)$ is the number of standard tableaux is the hook formula. $\square$
