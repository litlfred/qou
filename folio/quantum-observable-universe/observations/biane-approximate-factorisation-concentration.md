Let $N \ge 1$. For $\rho \in S_N$ let $|\rho| = N - (\text{number of cycles of } \rho)$, which is classically the least number of transpositions whose product is $\rho$. For a Young diagram $\mu$ with $N$ boxes let $\chi^\mu(\rho) = \operatorname{tr} S^\mu(\rho) / \dim S^\mu$ be the normalised irreducible character of the Specht module $S^\mu$ over $\mathbb{C}$. Let $r > 0$ be the real number with $r^2 N = 1$, so that $r^{|\rho|}$ is the scale of a character value on $\rho$.

A function $\psi \colon S_N \to \mathbb{C}$ is *normalised, central and positive definite* if $\psi(1) = 1$, $\psi(\tau\sigma\tau^{-1}) = \psi(\sigma)$ for all $\sigma, \tau$, and $\sum_{a, b \in F} c_a \overline{c_b}\, \psi(b^{-1}a)$ is real and non-negative for every finite $F \subset S_N$ and every $c \colon S_N \to \mathbb{C}$. Following Biane \cite[Def. 1.3]{biane2000}, with $\psi$ also required to be central, with $\delta \ge 0$ and $n \ge 0$ allowed, and with $c$ indexed from $l = 0$: for $n \ge 0$, a sequence $c = (c_l)_{l \ge 0}$ and $\delta \ge 0$, say that $\psi \in F^n_{c, \delta}$ if $\psi$ is normalised, central and positive definite and

- $|\psi(\rho)| \le c_{|\rho|}\, r^{|\rho|}$ for every $\rho$ with $|\rho| \le n$, and
- $|\psi(\rho\sigma) - \psi(\rho)\psi(\sigma)| \le \delta\, r^{|\rho\sigma|}$ for all $\rho, \sigma$ with disjoint supports and $|\rho\sigma| \le n$.

A *character expansion* of $\psi$ is a finitely supported family of weights $p_\mu \ge 0$ on Young diagrams with $N$ boxes, with $\sum_\mu p_\mu = 1$ and $\psi = \sum_\mu p_\mu \chi^\mu$.

**Theorem.** For every sequence $c$ with all $c_l > 0$ and every $n \ge 0$ there is a real $K$ such that the following holds for every $\delta \ge 0$, every $N \ge 1$, every $\psi \in F^n_{c, \delta}$ on $S_N$ and every character expansion $p$ of $\psi$. Let $e > 0$ be the real number with $e^4 = \delta + N^{-1}$. Then
$$
  \sum_{\mu \in G} p_\mu > 1 - e^2 , \qquad G = \bigl\{ \mu : |\chi^\mu(\rho) - \psi(\rho)| \le K\, e\, r^{|\rho|} \ \text{for every } \rho \in S_N \text{ with } 2|\rho| \le n \bigr\} .
$$

So when $\delta$ is small and $N$ is large, almost all of the weight of $p$ sits on diagrams $\mu$ whose characters agree with $\psi$, on permutations of bounded length, up to a small multiple of the natural scale $r^{|\rho|}$. The constant $K$ depends only on $c$ and $n$.

This is Theorem 2 of Biane \cite{biane2000}, with $N$ for the degree of the symmetric group (written $q$ in the source, and unrelated to the aether parameter $q$), $r^{|\rho|}$ for Biane's power of the degree whose square is $N^{-|\rho|}$, $K e$ for $K$ times the fourth root of $\delta + N^{-1}$, and $e^2$ for its square root. The statement quantifies over every character expansion $p$ of $\psi$. Since the irreducible characters are linearly independent, $p$ is unique and the statement is Biane's. Biane's Theorem 1, the same concentration for the moments of the transition measures of the diagrams, is formalised as a consequence of this one, and the description of the transition measure of a diagram as the unique solution of Biane's equation (1.1) is formalised separately. Neither is stated here.
