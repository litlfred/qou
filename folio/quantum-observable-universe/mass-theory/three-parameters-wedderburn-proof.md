**Scope.** What is proved here is the algebraic half of the statement: at generic $q$ the algebra $H_3(R, q)$ splits as $M_1 \oplus M_2 \oplus M_1$, one block for each partition of $3$, with the generator eigenvalues listed in the table. The count of calibration inputs is fixed independently of this ([calibration inputs](#rem:calibration-inputs)), and the identification of each input with one block, including the reduction table under the on-shell, observability and gauge conditions, is a physical reading that is not derived here. The proof shows that both counts equal $3$; it does not show that one count forces the other.

**Idea.** A six-dimensional algebra that has two non-isomorphic one-dimensional representations and one irreducible two-dimensional representation must be the product of the corresponding matrix algebras, because $1^2 + 2^2 + 1^2 = 6$ leaves no room for anything else. So it suffices to write down the three representations and check that they are irreducible and distinct at generic $q$.

**Normalisation.** Write $Q = q^2$ and $T_i = q\,\sigma_i$. The Hecke relation $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ becomes $(T_i - Q)(T_i + 1) = 0$, that is $T_i^2 = (Q-1)T_i + Q$, and the braid relation $T_1T_2T_1 = T_2T_1T_2$ is unchanged. An eigenvalue $q$ of $\sigma_i$ is an eigenvalue $Q$ of $T_i$, and $-q^{-1}$ corresponds to $-1$. The algebra $H_3(R, q)$ is free over $R$ on the six words $T_w$, $w \in S_3$, so it has rank $6$.

**Step 1: the three representations.** The quadratic relation has the two roots $Q$ and $-1$, and the braid relation forces all $T_i$ to take the same value in a one-dimensional representation, because $T_1T_2T_1 = T_2T_1T_2$ reads $t_1^2t_2 = t_1t_2^2$. This gives exactly two characters: the trivial one, $T_i \mapsto Q$ (every $\sigma_i$ acts by $q$), and the sign one, $T_i \mapsto -1$ (every $\sigma_i$ acts by $-q^{-1}$). For the two-dimensional block take
$$
T_1 \mapsto \begin{pmatrix} Q & 1 \\ 0 & -1 \end{pmatrix},
\qquad
T_2 \mapsto \begin{pmatrix} -1 & 0 \\ Q & Q \end{pmatrix}.
$$
Multiplying out shows that both matrices satisfy $X^2 = (Q-1)X + Q$ and that $T_1T_2T_1 = T_2T_1T_2$. Each matrix has eigenvalues $Q$ and $-1$, so in this block each $\sigma_i$ has the mixed eigenvalues $q$ and $-q^{-1}$, as the table says.

**Step 2: irreducibility and distinctness.** A two-dimensional representation is reducible only if $T_1$ and $T_2$ share an eigenvector. The eigenvectors of $T_1$ are $e_1$ (for $Q$) and $(1, -(Q+1))$ (for $-1$); those of $T_2$ are $e_2$ (for $Q$) and $(Q+1, -Q)$ (for $-1$). The only possible coincidence is between $(1, -(Q+1))$ and $(Q+1, -Q)$, which are proportional exactly when $Q = (Q+1)^2$, that is $Q^2 + Q + 1 = 0$. The two characters are distinct when $Q \neq -1$. So at generic $q$, where $(Q+1)(Q^2+Q+1)$ is invertible, the three representations are absolutely irreducible and pairwise non-isomorphic.

**Step 3: assembly.** Put the three representations together into one algebra map
$$
\rho : H_3 \otimes k \longrightarrow M_1(k) \oplus M_2(k) \oplus M_1(k),
$$
where $k$ is an algebraically closed field containing the fraction field of $R$. Because the three summands are absolutely irreducible and pairwise non-isomorphic, the density theorem makes $\rho$ surjective. Both sides have dimension $6$, so $\rho$ is an isomorphism. This is the Wedderburn–Artin decomposition of the statement. In particular $H_3$ is semisimple at generic $q$, and its three simple components carry the labels $(3)$, $(2,1)$, $(1,1,1)$ of the three partitions of $3$, in the order trivial, reflection, sign. The central idempotents $e_\lambda$ used in the on-shell projection are the units of the three summands, pulled back along $\rho$. ∎
