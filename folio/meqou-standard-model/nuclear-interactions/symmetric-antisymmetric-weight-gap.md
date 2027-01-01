*Let $R$ be a commutative ring with units $q$ and $a$ such that $2$, $q^2 - 1$, $a^2 - 1$, $q^2 + 1$ and $q^4 + q^2 + 1$ are units. For a unit $x$ put $\langle x\rangle = (x - x^{-1})/(q - q^{-1})$, and let*
$$
  y_{(3)} = \frac{\langle aq\rangle\langle aq^2\rangle}{\langle q^2\rangle\langle q^3\rangle\langle a\rangle^2}, \qquad
  y_{(1^3)} = \frac{\langle aq^{-1}\rangle\langle aq^{-2}\rangle}{\langle q^2\rangle\langle q^3\rangle\langle a\rangle^2} .
$$
*Then*
$$
  y_{(3)} - y_{(1^3)} \;=\; \frac{q^2 - 1}{q^2 + 1}\cdot\frac{a^2 + 1}{a^2 - 1} .
$$

Let $N \ge 1$ be an integer. For $a = q^N$ we have $\langle q^k\rangle = [k]$, and $\langle aq^k\rangle = [N+k]$. Then $y_{(3)}$ and $y_{(1^3)}$ are the quantum dimensions of the symmetric and of the antisymmetric cube of the fundamental representation of $U_q(\mathfrak{sl}_N)$, divided by $[N]^3$. By [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality) they are the weights of the two one-dimensional blocks $(3)$ and $(1^3)$ of the Hecke algebra $H_3(q)$ in the normalised quantum trace. If an element of $H_3(q)$ has the trace $0$ in the block $(2,1)$ and the values $x$ and $-x$ in these two blocks, its quantum trace is $x$ times this difference.

- For $N = 1$ the difference is $1$: only the block $(3)$ has a weight.
- For $N = 2$ it is $(q^4+1)/(q^2+1)^2$, the weight $y_{(3)}$ of [the two-row trace](#meqou-foundations:prop:two-row-markov-bar-covariant-cumulant-mixing), because $y_{(1^3)} = 0$.
- For $q \to 1$ it is $1/N$. Indeed $\binom{N+2}{3} - \binom N3 = N^2$.

For real $q > 1$ the difference becomes smaller with every step in the rank, but it stays larger than $(q^2-1)/(q^2+1)$. At $q = 1$ the two blocks become equal in weight for large rank; for $q > 1$ they do not.
