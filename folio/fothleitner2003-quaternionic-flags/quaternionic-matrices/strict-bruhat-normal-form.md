Now for $G\in\mathrm{GL}_n(\mathbb{H})$ we recall the *strict Bruhat normal form* \cite{draxl1983} of $G$ as

$$
G = U D P_w V .
$$

Here all the matrices are uniquely determined: the matrix $D=\mathrm{diag}(d_1,\dots,d_n)$ belongs to $\mathcal{D}$; $P_w$ is, as usual, the permutation matrix corresponding to $w\in S_n$; both $U$ and $V$ belong to $\mathcal{U}$; and we further require that $P_w V P_w^{-1}$ is lower triangular with $1$'s along the diagonal, i.e. $V\in\mathcal{V}_w$. This decomposition allows us to define the Dieudonné determinant \cite{dieudonne1943} as the residue of $\mathrm{sgn}(w)\cdot\prod d_i$ in $\mathbb{H}/[\mathbb{H},\mathbb{H}]=\mathbb{R}_+$.

> **Erratum E2.1.** The quotient is of the multiplicative group: the residue is taken in $\mathbb{H}^*/[\mathbb{H}^*,\mathbb{H}^*]$, which the reduced norm identifies with $\mathbb{R}_+$. The additive quotient $\mathbb{H}/[\mathbb{H},\mathbb{H}]$ is $\mathbb{R}$.

**Corrected sentence (this edition, erratum E2.1).** This decomposition allows us to define the Dieudonné determinant \cite{dieudonne1943} as the residue of $\mathrm{sgn}(w)\cdot\prod d_i$ in $\mathbb{H}^*/[\mathbb{H}^*,\mathbb{H}^*]\cong\mathbb{R}_+$.

The existence and uniqueness of the normal form are cited, not proved, in the paper. In Lean, existence is proved (`FothLeitner2003.bruhat_normal_form_exists`, by row elimination from the bottom row, using only row operations that add a lower row to a higher one, so that the left factor is unitriangular); uniqueness, `FothLeitner2003.bruhat_normal_form_unique`, is a `sorry` citing \cite{draxl1983}.
