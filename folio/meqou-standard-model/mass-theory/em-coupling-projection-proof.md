The proposition takes $\alpha_{\mathrm{EM}}$ to be a quotient whose numerator $q^{-1}$ is an assumption, so nothing is proved about the numerator. Two things need proof. First, the integers $9$ and $10$ are the crossing numbers of the two torus knots of genus $4$. Second, the cleared relation determines $\alpha_{\mathrm{EM}}$ without any division inside $R$. These two claims are established in turn.

*The denominator counts the crossings of the two torus knots of genus $4$.* These are [$T_{2,9}$ and $T_{3,5}$](#meqou-geometry-and-mass:prop:torus-knot-generators). That they set the coupling is the assumption made in the statement; it is not proved here. For coprime $m, p \ge 2$ the crossing number of a torus knot is $c(T_{m,p}) = \min\bigl(m(p-1),\, p(m-1)\bigr)$ \cite{murasugi1996}, attained by the braid $(\sigma_1 \cdots \sigma_{m-1})^{p}$ on the smaller number of strands. Hence $c(T_{2,9}) = \min(16, 9) = 9$ and $c(T_{3,5}) = \min(12, 10) = 10$. Each count enters through its $q$-integer, which expands as

$$
  [n]_q \;=\; \frac{q^{n} - q^{-n}}{q - q^{-1}} \;=\; q^{n-1} + q^{n-3} + \cdots + q^{-(n-1)} .
$$

The right-hand side shows that $[n]_q$ is a Laurent polynomial with non-negative integer coefficients, so $[9]_q[10]_q$ lies in $\mathbb{Z}[q, q^{-1}] \subset R$, and that setting $q = 1$ returns $n$. The denominator is thus a deformation of the classical crossing count $9 \cdot 10 = 90$.

*The cleared relation determines the coupling.* The product $[9]_q[10]_q$ is a nonzero Laurent polynomial, with top term $q^{17}$. The ring $R$ is a subring of the field $\mathbb{Q}(s)$ (with $s^2 = q$), so it is an integral domain and multiplication by a nonzero element is injective on its field of fractions. The equation

$$
  [9]_q\,[10]_q\,\alpha \;=\; q^{-1}
$$

therefore has exactly one solution in the field of fractions of $R$, namely $\alpha_{\mathrm{EM}} = q^{-1}/([9]_q[10]_q)$. The coupling itself lies in that field of fractions, and the product $[9]_q[10]_q$ is not a unit of $R$: the ring map $R \to \mathbb{Z}/37$ with $s \mapsto 2$ sends $q$ to $4$, which has order $18$, and $q - q^{-1}$ to the unit $13$, and it sends $[9]_q$ to $0$. The relation that characterises it has coefficients in $\mathbb{Z}[q, q^{-1}]$ and involves no division. A ring map $\iota \colon R \to k$ sends $[n]_q$ to $[n]_{\iota(q)}$, because the expansion above is a polynomial in $q^{\pm 1}$, so the relation is carried to the same relation at the specialised parameter. Whenever $[9]_{\iota(q)}[10]_{\iota(q)}$ is invertible in $k$, the specialised relation again fixes the coupling uniquely. $\square$
