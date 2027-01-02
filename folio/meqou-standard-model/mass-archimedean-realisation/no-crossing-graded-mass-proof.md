**Idea for parts 1 and 2.** The highest power of $\xi$ has the strongest pole at $q = 1$. An element of $R$ has no pole there, so the coefficient of the highest power has to vanish at $q = 1$.

**Part 1.** Multiply the expansion by $\hbar_q^{2c}$. Since $\xi\,\hbar_q^{2} = D$, this gives an equation in $R$:

$$
  M\,\hbar_q^{2c} = \sum_{n=0}^{c} D^{n}\,\hbar_q^{2(c-n)}\,m_n .
$$

At $q = 1$ the element $\hbar_q$ is $0$. The left side vanishes because $c \geq 1$, and so does every term with $n < c$. What remains is $0 = \mathrm{ev}(D)^{c}\,\mathrm{ev}(m_c)$. The target is an integral domain and $\mathrm{ev}(D) \neq 0$, so $\mathrm{ev}(m_c) = 0$.

**Part 2.** Suppose that $M = \mathfrak{m}\,(1+\xi)^{c}$ lies in $R$. By the binomial theorem this is an expansion as in part 1, and its highest coefficient is $m_c = \mathfrak{m}$. So $\mathrm{ev}(\mathfrak{m}) = 0$. But the mass of a braid class is not $0$ at $q = 1$, as shown in the proof of [the result on the slope of the log-mass](#meqou-geometry-and-mass:prop:log-mass-slope-not-volume). This is a contradiction.

**Part 3.** Changing one crossing of $\sigma^{2}$ gives $\sigma^{-1}\sigma = 1$, and changing both gives $\sigma^{-2}$. The assumption therefore reads

$$
  1 = \mathrm{tr}(\sigma^{2})\,\eta_1, \qquad 1 = \mathrm{tr}(\sigma^{2})\,\eta_2, \qquad \mathrm{tr}(\sigma^{-2}) = \mathrm{tr}(\sigma^{2})\,\eta_1\eta_2 .
$$

Multiply the last equation by $\mathrm{tr}(\sigma^{2})$ and use the first two. The result is $\mathrm{tr}(\sigma^{2})\,\mathrm{tr}(\sigma^{-2}) = 1$. The Hecke relation gives both traces:

$$
  \mathrm{tr}(\sigma^{2}) = \frac{q^{4} + 1}{q^{2} + 1}, \qquad \mathrm{tr}(\sigma^{-2}) = \frac{q^{4} + 1}{q^{2}(q^{2} + 1)} .
$$

So $(q^{4}+1)^{2} = q^{2}(q^{2}+1)^{2}$, and the difference of the two sides is $(q^{2}-1)(q^{6}-1)$. The factors of the two crossings would have to know about each other, unless $q$ is a root of unity. $\square$
