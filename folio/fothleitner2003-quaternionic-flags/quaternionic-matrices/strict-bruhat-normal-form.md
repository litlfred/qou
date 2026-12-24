Now for $G\in\mathrm{GL}_n(\mathbb{H})$ we recall the *strict Bruhat normal form* \cite{draxl1983} of $G$ as

$$
G = U D P_w V .
$$

Here all the matrices are uniquely determined: the matrix $D=\mathrm{diag}(d_1,\dots,d_n)$ belongs to $\mathcal{D}$; $P_w$ is, as usual, the permutation matrix corresponding to $w\in S_n$; both $U$ and $V$ belong to $\mathcal{U}$; and we further require that $P_w V P_w^{-1}$ is lower triangular with $1$'s along the diagonal, i.e. $V\in\mathcal{V}_w$. This decomposition allows us to define the Dieudonné determinant \cite{dieudonne1943} as the residue of $\mathrm{sgn}(w)\cdot\prod d_i$ in $\mathbb{H}/[\mathbb{H},\mathbb{H}]=\mathbb{R}_+$.

> **Erratum E2.1.** The quotient is of the multiplicative group: the residue is taken in $\mathbb{H}^*/[\mathbb{H}^*,\mathbb{H}^*]$, which the reduced norm identifies with $\mathbb{R}_+$. The additive quotient $\mathbb{H}/[\mathbb{H},\mathbb{H}]$ is $\mathbb{R}$.

**Corrected sentence (this edition, erratum E2.1).** This decomposition allows us to define the Dieudonné determinant \cite{dieudonne1943} as the residue of $\mathrm{sgn}(w)\cdot\prod d_i$ in $\mathbb{H}^*/[\mathbb{H}^*,\mathbb{H}^*]\cong\mathbb{R}_+$.

The existence and uniqueness of the normal form are cited, not proved, in the paper. In Lean both are proved. Existence (`FothLeitner2003.bruhat_normal_form_exists`) is by row elimination from the bottom row, using only row operations that add a lower row to a higher one, so the left factor is unitriangular. Uniqueness (`FothLeitner2003.bruhat_normal_form_unique`) is by downward induction on the rows: two such forms agree row by row, because a combination of lower rows cannot cancel the entry in the pivot column of the lowest row involved, and the leading column of a row recovers $w$, $D$ and $V$. The uniqueness holds over every non-zero ring. The existence needs a division ring: if the matrix with rows $(1,0)$ and $(a,1)$ has a normal form, then $a$ is $0$ or a unit (`FothLeitner2003.isUnit_of_bruhat_exists`).
