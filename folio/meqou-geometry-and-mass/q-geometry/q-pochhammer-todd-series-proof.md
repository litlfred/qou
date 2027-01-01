Factor $1 - e^{-m\hbar} = m\hbar\,u$, where $u = \sum_{k \ge 0} \frac{(-m\hbar)^k}{(k + 1)!} \in A[[\hbar]]$ has constant term $1$ and is therefore a unit. Because $m$ is a unit in the $\mathbb{Q}$-algebra $A$ and multiplication by $\hbar$ is injective on $A[[\hbar]]$, the defining equation $F_m (1 - e^{-m\hbar}) = \hbar / m$ has the unique solution $F_m = m^{-2} u^{-1}$.

Using the generating identity $\bigl(\sum_{n \ge 0} \frac{B'_n}{n!} t^n\bigr)(1 - e^{-t}) = t$, substituting $t = m\hbar$, and multiplying by $m^{-2}$ gives
$$
  \Bigl(\sum_{n \ge 0} \frac{B'_n}{n!}\,m^{n-2}\hbar^n\Bigr)\bigl(1 - e^{-m\hbar}\bigr) \;=\; \frac{\hbar}{m}.
$$
By uniqueness, the $\hbar^n$-coefficient of $F_m$ equals $\frac{B'_n}{n!}\,m^{n-2}$, which matches the coefficient of $x^m \hbar^n$ in $\sum_{n \ge 0} \frac{B'_n}{n!}\,\hbar^n\,\mathrm{Li}_{2-n}(x)$. $\square$
