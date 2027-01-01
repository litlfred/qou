Let $\beta$ be a braid word on $n$ strands with $n_+(\beta) \in \mathbb{N}$ positive crossings and $n_-(\beta) \in \mathbb{N}$ negative crossings. The **:defterm[writhe character]{#writhe-character}** of $\beta$ is the integer crossing-sign difference

$$
  w(\beta) \;=\; n_+(\beta) - n_-(\beta) \;\in\; \mathbb{Z},
$$

extending to the unique group homomorphism $w \colon B_n \to \mathbb{Z}$ sending each Artin generator $\sigma_i \mapsto +1$ and $\sigma_i^{-1} \mapsto -1$, paired with the total **crossing count** $c(\beta) = n_+(\beta) + n_-(\beta) \in \mathbb{N}$. When $2$ is invertible in a coefficient ring $R$ (for instance $R = \mathbb{Q}$), the **halved writhe character** is $Q_w(\beta) = \tfrac{1}{2}\,w(\beta) = \tfrac{1}{2}(n_+(\beta) - n_-(\beta))$.

1. **Mirror parity and neutrality.** Under the mirror involution $\beta \mapsto \bar\beta$ exchanging positive and negative crossings $(n_+, n_-) \mapsto (n_-, n_+)$, the writhe character is odd and the crossing count is even:
   $$
     w(\bar\beta) \;=\; -w(\beta),
     \qquad
     c(\bar\beta) \;=\; c(\beta) \;\ge\; 0,
   $$
   with $w(\beta) = 0 \iff n_+(\beta) = n_-(\beta)$, whereas $c(\beta) = 0 \iff n_+(\beta) = n_-(\beta) = 0$.
2. **Symmetric–antisymmetric $q$-crossing identity.** Over any commutative ring $R$ with unit $q$ ($q\,q^{-1} = 1$), the doubled $q$-weighted crossing sum $2(n_+ q - n_- q^{-1}) \in R$ decomposes identically as
   $$
     2\bigl(n_+(\beta)\,q - n_-(\beta)\,q^{-1}\bigr)
     \;=\;
     w(\beta)\,(q + q^{-1}) \;+\; c(\beta)\,(q - q^{-1}),
   $$
   placing the signed writhe character $w(\beta)$ on the $q \leftrightarrow q^{-1}$ **symmetric** factor $q + q^{-1}$ and the non-negative crossing count $c(\beta)$ on the $q \leftrightarrow q^{-1}$ **antisymmetric** factor $q - q^{-1}$ (which vanishes at $q = 1$ and negates under $q \mapsto q^{-1}$).
3. **Mirror-ratio constraint and single-coordinate limitation.** Any mirror-odd assignment $Q(\bar\beta) = -Q(\beta)$ gives mirror pairs equal magnitudes ($|Q(\bar\beta)| = |Q(\beta)|$), so a composite $2\,q_+ + q_-$ paired with $q_+ + 2\,q_-$ under $q_- = -q_+$ satisfies $(q_+ + 2\,q_-) = -(2\,q_+ + q_-)$, and demanding $q_+ + 2\,q_- = 0$ forces $q_+ = q_- = 0$. Likewise, any two state invariants on a [gauge action groupoid](#def:gauge-action-groupoid) that both factor through $w$ have every linear combination factoring through $w$, so separating states within a single writhe fibre requires an independent second coordinate.

*Scope.* Because the crossing count $c(\beta) = n_+(\beta) + n_-(\beta) \ge 0$ is non-negative for every braid word, the antisymmetric $q - q^{-1}$ coefficient never takes negative values, whereas the signed halved writhe $Q_w(\beta) = \tfrac{1}{2}(n_+(\beta) - n_-(\beta))$ governs the symmetric $q + q^{-1}$ channel.
