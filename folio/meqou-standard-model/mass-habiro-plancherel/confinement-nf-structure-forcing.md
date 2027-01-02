*Let $\beta \in B_n$ with $n \ge 2$, and let $q_0 > 1$ in an ordered field. Write $t_\lambda = \chi_\lambda(T_\beta)|_{q = q_0}$ for the trace of $\beta$ on the Wedderburn channel $V_\lambda$, $\lambda \vdash n$, in the normalisation $(T_i - q)(T_i + q^{-1}) = 0$. The channel program (minimise $\sum_\lambda (-t_\lambda)\,x_\lambda$ over $x \ge 0$ with $\sum_\lambda \dim V_\lambda\, x_\lambda = N$) has the optimal dual $y_\lambda = (\max_\mu t_\mu - t_\lambda)/\dim V_\lambda$, so its active set is*

$$
  A = \{\lambda \vdash n : t_\lambda < \max_\mu t_\mu\},
$$

*the channels whose trace is below the largest one. In particular $|A| \le p(n) - 1 < n!$, so the confinement hypothesis holds for every braid. If $\beta$ is a positive word of length $\ell \ge 1$, then the sign channel $(1^n)$ has the largest pole order $\mathrm{ord}^{(-)}_{q=0}\chi_\lambda(T_\beta)$, namely $\ell$, and it lies in $A$. So some Wedderburn maximiser of the pole order lies in the active set.*

The statement cannot be strengthened in either direction: a maximiser of the largest trace can tie for the pole order, and for braids with inverse letters the unique maximiser can fail to be in $A$ ([two counterexamples in $B_3$](#rem:confinement-nf-structure-forcing-counterexamples)).
