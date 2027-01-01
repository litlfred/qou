**Domain of $G^{-1}$: the Temperley–Lieb quotient $H_n/\mathrm{rad}\,\mathrm{tr}_M \cong \mathrm{TL}_n$.**
At the Markov parameter $z = q^3/(q^2+1)$, the relation $z(q^2+1) = q^3$ forces $y_\lambda = 0$ identically for every partition $\lambda$ with $\ell(\lambda) \geq 3$ (starting with $(1^3)$ at $n = 3$). Consequently, on the full Hecke algebra $H_n(R, q)$ ($n \geq 3$), every block with $\ell(\lambda) \geq 3$ lies in the radical $\mathrm{rad}\,\mathrm{tr}_M$ of the trace pairing, so $\det G = 0$ identically and $G^{-1}$ does not exist on $H_n$. Because the radical is a two-sided ideal, $\mathrm{tr}_M$ descends to a non-degenerate pairing on the Temperley–Lieb quotient $H_n/\mathrm{rad}\,\mathrm{tr}_M \cong \mathrm{TL}_n$, where $G^{-1}$ is well defined. The corank of $G$ is $1$ at $n = 3$, $10 = 3^2 + 1^2$ at $n = 4$, and $78 = 6^2 + 5^2 + 4^2 + 1^2$ at $n = 5$; the surviving quotient dimension is $\sum_{\ell(\lambda) \le 2} \dim(\lambda)^2 = C_n$ (the Catalan numbers $5, 14, 42$).

**Role of the Gram matrix.**
The Gram matrix $G$ of the Markov pairing enters four parts of the construction:

1. **Frobenius algebra structure on the quotient** $H_n(R, q)/\mathrm{rad}\,\mathrm{tr}_M \cong \mathrm{TL}_n$: the pairing $\langle x, y \rangle_\tau := \tau(x \cdot y)$ is non-degenerate if and only if $\det G \neq 0$ ([Frobenius Gram matrix](#meqou-geometry-and-mass:prop:frobenius-gram-matrix)). At $z = q^3/(q^2+1)$, non-degeneracy holds on the quotient $\mathrm{TL}_n$ and fails on $H_n$ itself, where $\det G = 0$.
2. **Frobenius co-Casimir** ([Frobenius universal](#thm:frobenius-codim-universal)): the inverse $G^{-1}$ on the quotient $\mathrm{TL}_n$ yields the surviving co-dimension element $C^{\circ}_{\dim_q} = \sum_{\ell(\lambda) \le 2} (G^{-1})_{\lambda\lambda}\,\dim_q(\lambda)^{-1}\,e_\lambda = \sum_{\ell(\lambda) \le 2} (\dim_q(\lambda)\,y_\lambda\,d_\lambda)^{-1}\,e_\lambda$ supported on the :refterm[two-row stratum]{#two-row-stratum} only.
3. **Spectral-sequence pairing**: each $E_\infty^{p, *}$ is paired with $\mathrm{tr}_M$ via the Gram matrix restricted to the corresponding stratum, so the evaluation $E_\infty^{p, *}(T_w) \to R$ is given by projecting $T_w \mapsto G_{T_w, *}$ onto that stratum.
4. **Knot-factor :refterm[Frobenius pairing]{#meqou-foundations:frobenius-pairing}** ([knot factor Frobenius pairing](#conj:knot-factor-frobenius-pairing)): the pairing evaluates $G_{\beta, \beta^*}$ for braid-mirror pairs; with the antipode reading the normalised entry $G_{\beta, \beta^*}/G_{\mathbf{1}, \mathbf{1}}$ is $1$ for every braid ([the antipode self-pairing](#meqou-geometry-and-mass:rem:antipode-self-pairing-is-one)). The :refterm[chirality factor]{#meqou-geometry-and-mass:frobenius-self-pairing-chirality} $a_K$ of Term 5 is the ribbon-framed writhe factor, a ratio of two first-column entries, $a_K = G_{\beta\Delta_n^{2w}, \mathbf{1}}/G_{\beta, \mathbf{1}}$ with $w$ the writhe of $\beta$.

**Gram matrix in the six terms.**

| Term | Gram matrix role |
|---|---|
| Term 1 (descended) | $G_{T_w, \mathbf{1}} = \tau(T_w)$ (single matrix entry) |
| Term 2, 3 (:refterm[brane]{#meqou-annexes:brane} tower) | $G_{\sigma_i, \sigma_i} = \tau(\sigma_i^2) = hz + 1$; pair $G_{\sigma_i \sigma_j, \sigma_j \sigma_i}$ |
| Term 4 (Frobenius co-Casimir) | $\tau(C^{\circ}_{\dim_q}) = \sum_{\ell(\lambda) \le 2} (G^{-1})_{\lambda\lambda}\,\tau(e_\lambda)/\dim_q(\lambda) = \sum_{\ell(\lambda) \le 2} 1/\dim_q(\lambda)$ on the non-degenerate quotient $H_n/\mathrm{rad}\,\mathrm{tr}_M \cong \mathrm{TL}_n$ |
| Term 5 (chirality) | $a_K = G_{\beta\Delta_n^{2w}, \mathbf{1}} / G_{\beta, \mathbf{1}}$, $w = w(\beta)$ (ribbon-framed writhe factor) |
| Term 6 (jet-prefix) | $G$ restricted to higher filtration strata |

**Gram matrix for $H_3(R, q)$ over $R$.**

Take the :refterm[standard basis]{#meqou-foundations:su2-basis} $\{1, \sigma_0, \sigma_1, \sigma_0 \sigma_1, \sigma_1 \sigma_0, \sigma_0 \sigma_1 \sigma_0\}$ of $H_3(R, q)$. By [Markov trace factorization](#meqou-foundations:thm:markov-trace-generator-ordered-factorisation), $\tau(T_w) = z^{\ell(w)}$ whenever the reduced word of $w$ uses each generator at most once, giving $\tau(1) = 1$, $\tau(\sigma_i) = z$, and $\tau(\sigma_i \sigma_j) = z^2$ for $i \neq j$. For the repeated-generator triple $\sigma_0\sigma_1\sigma_0$, the Ocneanu--Wenzl recursion gives $\tau(\sigma_0\sigma_1\sigma_0) = hz^2 + z$ (since $\sigma_1\sigma_0 \notin H_2$).

With pairing $G_{ij} = \tau(b_i b_j)$, the first row, first column, and leading diagonal entries are:

$$
  G \;=\;
  \begin{pmatrix}
    1 & z & z & z^2 & z^2 & hz^2 + z \\
    z & 1 + hz & * & * & * & * \\
    z & * & 1 + hz & * & * & * \\
    z^2 & * & * & * & * & * \\
    z^2 & * & * & * & * & * \\
    hz^2 + z & * & * & * & * & *
  \end{pmatrix},
$$

with the remaining off-diagonal entries determined by the Hecke relations. At $z = q^3/(q^2+1)$, $\det G = 0$ identically in $q$ because the relation $z(q^2+1) = q^3$ places the $(1^3)$ block in the trace radical. Thus $H_3$ is not a Frobenius algebra under $\mathrm{tr}_M$, whereas its $5$-dimensional quotient $H_3/\mathrm{rad}\,\mathrm{tr}_M \cong \mathrm{TL}_3$ is.

**Gram and Wedderburn conjugation.**
In the central-idempotent basis $\{e_\lambda\}$ of $H_n(R, q)$, the Gram matrix is block-diagonal for any Markov trace:

$$
  G_{\lambda, \mu} = \delta_{\lambda\mu}\,\tau(e_\lambda^2) = \delta_{\lambda\mu}\,\tau(e_\lambda).
$$

Hence $\det G$ is a product of powers of the Wedderburn weights $\tau(e_\lambda)$, so $G$ is invertible on $H_n$ if and only if every weight is nonzero. At $z = q^3/(q^2+1)$, Schur--Weyl duality on the two-dimensional fundamental of $\mathrm{SU}_q(2)$ forces $y_\lambda = 0$ for every partition with $\ell(\lambda) \geq 3$, so inversion is valid only block-by-block on the surviving two-row stratum $\ell(\lambda) \leq 2$. Restricted to the quotient $\mathrm{TL}_n$, each surviving central-idempotent diagonal entry is $G_{\lambda, \mu} = \delta_{\lambda\mu}\,\tau(e_\lambda) = \delta_{\lambda\mu}\,y_\lambda\,d_\lambda$ (where $y_\lambda$ is the Ocneanu Markov weight and $d_\lambda = \dim(\lambda)$ is the Specht-module dimension, matching [Frobenius universal](#thm:frobenius-codim-universal)), with inverse $G^{-1}_{\lambda, \mu} = \delta_{\lambda\mu}/(y_\lambda\,d_\lambda)$. Weighting each surviving central idempotent $e_\lambda$ by $(G^{-1})_{\lambda\lambda}/\dim_q(\lambda)$ forms $C^{\circ}_{\dim_q} = \sum_{\ell(\lambda) \le 2} (\dim_q(\lambda)\,y_\lambda\,d_\lambda)^{-1}\,e_\lambda$, whose Markov trace $\tau(C^{\circ}_{\dim_q}) = \sum_{\ell(\lambda) \le 2} 1/\dim_q(\lambda)$ recovers the surviving two-row co-dimension trace of [Frobenius universal](#thm:frobenius-codim-universal).

The quantum dimensions $\dim_q(\lambda)$ entering this Wedderburn block structure are the Wedderburn-block face of the $q$-Laplacian spectral tower ([the $q$-Laplacian spectral tower](#meqou-foundations:prop:q-laplacian-spectral-tower)): at a root of unity $q = e^{i\pi/\kappa}$ they truncate to the finite Verlinde/ADE set, so the Gram matrix becomes finite block-diagonal modular-tensor data there.

**Gram-matrix rank and the spectral sequence.**

The filtration $J^\bullet(q)$ induces a block structure on $G$: entries $G_{ij}$ with $b_i \in J^p$ and $b_j \in J^q$ sit in the $(p, q)$-block. The filtered Gram matrix has block-triangular shape in the standard basis (since $\tau(J^p \cdot J^q) \subset J^{p+q}$ generically), and its diagonal blocks $G^{(p)} := G|_{J^p/J^{p+1}}$ give the pairings on $E_0^{p, *}$. The off-diagonal blocks of $G$ under filtered inversion encode the coupling data associated with higher spectral-sequence differentials $d_r$, as computed explicitly for $H_3(R, q)$ in [spectral-sequence H3 explicit](#meqou-foundations:prop:hecke-h3-cocenter-length-filtration).
