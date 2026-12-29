*Let $R$ be a commutative ring in which $q$ and all $1 - q^m$, $m \neq 0$, are units. Let $v$ be a valuation of $R$ with $v(q) < 1$; it measures the order at $q = 0$. For $\lambda \vdash n$ let $V_\lambda$ be the seminormal representation of the Iwahori–Hecke algebra $\mathbf{H}_n(q)$ over $R$, with basis $v_T$, $T \in \mathrm{SYT}(\lambda)$, and let $a_T(i)$ be the coefficient of $v_T$ in $\sigma_i v_T$, $1 \le i < n$. Let $\rho_T(i) = c(i+1) - c(i)$ be the axial distance, with $c = \mathrm{col} - \mathrm{row}$ the content of the cell holding the entry.*

*Then $\rho = \rho_T(i) \neq 0$, and*

$$
  v\bigl(a_T(i)\bigr) \;=\;
  \begin{cases}
    v(q)^{-1}, & \rho \le -1,\\
    v(q)^{2\rho - 1}, & \rho \ge 1.
  \end{cases}
$$

*So $a_T(i)$ has pole order at $q = 0$*

$$
  \boxed{\;\;
    \mathrm{pole}\bigl(a_T(i)\bigr)
    \;=\;
    \mathbf{1}\bigl[\rho_T(i) \le -1\bigr].
  \;\;}
$$

The main example is the field $R = k(q)$ of rational functions over a field $k$, with the order of vanishing at $q = 0$. The units are the denominators of the seminormal form, so they are needed for $V_\lambda$ to be defined; $R$ may have zero divisors.

For a compound braid on $n = n_1 + n_2$ strands this applies in particular to the boundary generator $\sigma_{n_1}$, which joins the two parts. The entry $a_T(n_1)$ is attached to the tableau $T$. It is not attached to a block $V_\mu \otimes V_\nu$ of the restriction to $\mathbf{H}_{n_1}(q) \otimes \mathbf{H}_{n_2}(q)$, because such a block is in general not spanned by vectors $v_T$. For $\lambda = (2,1)$, $n_1 = 1$ and $n_2 = 2$, the two blocks are the eigenlines of $\sigma_2$, and neither contains a basis vector.

In [Hoefsmit's seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form) \cite{hoefsmit1974} the generator $\sigma_i$ acts on the basis vector $v_T$ with diagonal entry

$$
  a_T(i) \;=\; \frac{q - q^{-1}}{1 - q^{-2\rho}}, \qquad \rho = \rho_T(i),
$$

which is $-q^{-1}$ on a column tableau ($\rho = -1$) and $q$ on a row tableau ($\rho = 1$). For $\rho = -(m+1)$,

$$
  a_T(i) \;=\; q^{-1}\,\frac{q^2 - 1}{1 - q^{2(m+1)}},
$$

and numerator and denominator of the second factor have valuation $1$, so the pole is simple. For $\rho = m+1$,

$$
  a_T(i) \;=\; q^{2m+1}\,\frac{q^2 - 1}{q^{2(m+1)} - 1},
$$

and again the second factor has valuation $1$, so there is no pole. Both identities hold in $R$, where the two denominators are units.

The statement concerns the diagonal entry only; the off-diagonal entries of the seminormal form are not covered. The column-tableau count it gives, $k(p-1)$ poles for $(\sigma_1 \cdots \sigma_{p-1})^k$ on $V_{(1^p)}$, is checked for seven torus-knot interfaces and six non-column shapes.
