The $q$-momentum weights each crossing of the canonical representative by the $q$-integer of its sign, and the result is the braid writhe:

$$
  p_q(\beta) = \sum_{j=1}^{k} [\epsilon_j]_q = \sum_{j=1}^{k} \epsilon_j = w(\beta).
$$

For $q \neq \pm 1$, the domain of [the definition](#def:q-momentum), $[+1]_q = 1$ and $[-1]_q = -1$ *exactly*. Each crossing contributes precisely its sign, and the $q$-momentum coincides with the classical writhe $w(\beta)$ for all such $q$ — not only in the limit $q \to 1$ (where the removable $0/0$ singularity of $[\pm 1]_q$ takes the same values $\pm 1$). The $q$-deformation operates trivially at single crossings; it would distinguish multi-strand contributions $|\epsilon| \geq 2$, but these do not occur in a braid word.

**Equivalently**, $\sigma_i \mapsto q$ is a one-dimensional representation of $H_n(R, q)$ (it satisfies $q^2 = (q - q^{-1})\,q + 1$), and composed with the Hecke representation $\rho \colon B_n \to H_n(R, q)$ it sends $\beta$ to

$$
  q^{\,w(\beta)} = q^{\,p_q(\beta)},
$$

so the $q$-momentum is the exponent of this character. (It is not the trace of $\rho(\beta)$ in a representation of positive dimension: the identity braid has writhe $0$ but trace equal to the dimension.)

**Canonicity of the representative.**
The writhe is not a link invariant. Conjugation $\beta \mapsto \gamma\beta\gamma^{-1}$ — the horizontal direction of [the brane tower](#meqou-foundations:rem:markov-moves-brane-tower) — preserves it, but stabilisation $\beta \in B_n \mapsto \beta\sigma_n^{\pm 1} \in B_{n+1}$ presents the *same* link and shifts it by $\pm 1$. Both facts are proved. So $p_q$ is a function of the braid word, and becomes a function of the particle only after the level is pinned; the framework pins it at the minimal level, where the surviving moves are horizontal. The single datum of the pair $(w, n)$ that survives the vertical move unaided is the parity $(w - n) \bmod 2$, which is the component parity of the closure and carries one bit — far too little to serve as $p_q$.
