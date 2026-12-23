The [count of fixed flags](#prop:nilpotent-fixed-flag-count) is classical: the counts are the Green polynomials $Q^\lambda_{(1^n)}(q)$.

For $H_x=H^{2d_x}(\mathcal{B}_x,\overline{\mathbb{Q}}_\ell)$, the top étale cohomology of the Springer fibre, the hypotheses (1) and (2) of the [theorem](#thm:springer-from-point-counts) are known theorems: (1) is the Lefschetz trace formula with purity, and (2) is Borho and MacPherson's description of the sign part \cite{borho-macpherson1983}. These two facts are cited here and not proved. The theorem shows that they are all that Springer's theorem for $GL_n$ needs from geometry.

The theorem is not empty for any of its coefficient rings: for every field $k$ and every non-zero commutative ring $C$ in which $n!$ is invertible, the modules $H_x=S^\mu$ with $d_x=n(\mu)$, for $x$ of type $\mu$, satisfy (1) and (2) (in Lean, `exists_topCounts`).
