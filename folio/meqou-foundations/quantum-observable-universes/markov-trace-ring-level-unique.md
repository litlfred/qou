Let $R$ be a commutative ring, $q \in R$ a unit and $z \in R$ any element, and let $H_n(R, q)$ and $\iota \colon H_n(R, q) \to H_{n+1}(R, q)$ be as in [the ring-level Markov trace](#thm:markov-trace-ring-level).

1. **Decomposition.** For every $n \ge 1$,
$$
  H_{n+1}(R, q) = \iota(H_n) + \iota(H_n)\,\sigma_n\,\iota(H_n)
$$
as $R$-modules: every element is a sum of an element of $\iota(H_n)$ and of products $\iota(b)\,\sigma_n\,\iota(c)$ with $b, c \in H_n$.
2. **Uniqueness.** Let $\tau$ and $\tau'$ be two families of $R$-linear functionals on the tower, one on each $H_n(R, q)$, with $\tau(1) = \tau'(1)$ on $H_1 = R$, the trace property $\tau(xy) = \tau(yx)$, compatibility $\tau(\iota(x)) = \tau(x)$, and the positive Markov move $\tau(\iota(x)\,\sigma_n) = z\,\tau(x)$, and the same for $\tau'$ with the same $z$. Then $\tau = \tau'$ on every $H_n(R, q)$.
3. **The Markov trace is unique.** If $1 + q^2$ is a unit, the trace $\mathrm{tr}_M$ of [the ring-level Markov trace](#thm:markov-trace-ring-level) is the only family with $\mathrm{tr}_M(1) = 1$, the trace property, compatibility with the tower and the Markov move with $z = q^3/(1 + q^2)$.

The negative Markov move is not needed: it follows from the positive one through $\sigma_n^{-1} = \sigma_n - (q - q^{-1})$. Item 1 is the first step of the classical argument of Ocneanu and Jones \cite{jones1987}; see also Kassel and Turaev \cite[Ch. 4]{kassel2008}. Here it is carried out over any commutative ring, with no field and no basis of the Hecke algebra. Over $\mathbb{C}$, item 3 is the uniqueness half of [the Jones–Markov theorem](#thm:jones-markov-trace).
