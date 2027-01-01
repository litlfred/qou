The product with $\delta$ shifts a sequence by one place, so every sequence is a multiple of the unit plus a multiple of $\delta$. A multiplicative map that knows the image of $\delta$ is therefore known to first order on every sequence, and applying this again to the remaining factor gives one more order each time.

The transform $\mathcal{L}$ has the two properties: it is [multiplicative](#prop:categorical-laplace-dual), and $\mathcal{L}[\delta] = -s/[1]_q! = -s$. Let $\Lambda$ be another map that has them.

**The shift.** In $(\delta \ast_q m)_n = \sum_{i+j=n}\binom{n}{i}_q \delta_i m_j$ only $i = 1$ contributes. So $(\delta \ast_q m)_0 = 0$ and $(\delta \ast_q m)_{n+1} = [n+1]_q\, m_n$. Let $\mathbf{1}$ be the sequence $(1, 0, 0, \dots)$. Since $[n+1]_q$ is a unit, every sequence is
$$
  m = m_0\,\mathbf{1} + \delta \ast_q m^+, \qquad m^+_n = \frac{m_{n+1}}{[n+1]_q} .
$$

**The unit goes to $1$.** From $\delta \ast_q \mathbf{1} = \delta$ follows $-s\,\Lambda[\mathbf{1}] = -s$. Multiplication by $s$ is injective on power series, so $\Lambda[\mathbf{1}] = 1$. The same holds for $\mathcal{L}$.

**One order at a time.** Apply both maps to the decomposition of $m$. By linearity and multiplicativity
$$
  \Lambda[m] = m_0 - s\,\Lambda[m^+], \qquad \mathcal{L}[m] = m_0 - s\,\mathcal{L}[m^+],
  \qquad\text{so}\qquad
  \Lambda[m] - \mathcal{L}[m] = -s\,\bigl(\Lambda[m^+] - \mathcal{L}[m^+]\bigr).
$$
If $\Lambda$ and $\mathcal{L}$ agree below order $N$ on every sequence, they agree there on $m^+$, and the factor $s$ makes them agree below order $N + 1$ on $m$. By induction, starting from the empty condition $N = 0$, all coefficients agree. $\square$
