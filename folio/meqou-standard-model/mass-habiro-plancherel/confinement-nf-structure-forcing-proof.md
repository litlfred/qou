Write $T_i = q^{-1} T_i'$. Then $(T_i' - q^2)(T_i' + 1) = 0$, which is the Iwahori–Hecke algebra with parameter $q^2$, and its Specht modules are defined over $\mathbb{Z}[q^2]$ \cite{dipper-james1986}: in a suitable basis every $T_i'$ acts by a matrix with entries in $\mathbb{Z}[q^2]$. For a positive word of length $\ell$ we get $\chi_\lambda(T_\beta) = q^{-\ell}\chi_\lambda(T_\beta')$ with $\chi_\lambda(T_\beta') \in \mathbb{Z}[q^2]$, so no channel has a pole of order more than $\ell$ at $q = 0$.

On the sign channel every $T_i$ acts by $-q^{-1}$, so $\chi_{(1^n)}(T_\beta) = (-q^{-1})^{\ell}$, whose pole has order exactly $\ell$. The sign channel is therefore a maximiser of the pole order.

It remains to see that it is not a channel of largest trace. On the trivial channel every $T_i$ acts by $q$, so $t_{(n)} = q_0^{\ell}$, which is greater than $1$ because $q_0 > 1$ and $\ell \ge 1$. The sign trace has absolute value $q_0^{-\ell} < 1$. So $t_{(1^n)} < t_{(n)} \le \max_\mu t_\mu$, and $(1^n) \in A$.

The closed form of the active set comes from the program itself: all the mass sits on a channel of largest trace, the dual value is $y_0 = -\max_\mu t_\mu$, and complementary slackness gives $y_\lambda = (\max_\mu t_\mu - t_\lambda)/\dim V_\lambda$, which is positive exactly when $t_\lambda$ is below the maximum. $\square$
