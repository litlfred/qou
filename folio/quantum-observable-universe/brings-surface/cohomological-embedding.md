Which torus knots embed on the moduli surface $\Sigma_g$ is decided by their Seifert genus. Under the admissibility hypotheses in (iv) this forces $g = 4$, with six embeddable knots whose evaluations span at most $4$ of the $5$ irreducible characters of $H_2(q) \oplus H_3(q)$.

**(i)** *Embeddability criterion.* A torus knot $T_{r,s}$ with $\gcd(r, s) = 1$ is called embeddable on $\Sigma_g$, and admits a representation in $\mathbf{C}$, when the genus of its minimal Seifert surface does not exceed the genus of $\Sigma_g$:
$$
  g\bigl(\mathrm{Seifert}(T_{r,s})\bigr)
  =  \frac{(r-1)(s-1)}{2}  \leq  g .
$$
The first homology of that one-boundary Seifert surface has rank $(r-1)(s-1)$, twice its genus.

**(ii)** *Fiber degree.* The maximum fiber degree for $T_{r, p^k}$ on $\Sigma_g$ is:
$$
  k_{\max}(r, p, g)
  = \max\!\left\{k : \frac{(r-1)(p^k - 1)}{2} \leq g\right\}
$$

**(iii)** *Rank bound.* The Jones evaluations of the embeddable torus knots on the irreducible characters of $H_2(q)$ and $H_3(q)$ form a block matrix of rank at most $4$ for every $q$, so they do not span the $5$-dimensional space of irrep characters. (Corrected 2026-12-04: this item previously claimed completeness, which is false; Lean `QOU.BringsSurface.TorusEvaluationBlockRank`.)

**(iv)** *Genus 4 is forced.* Assume that $T_{2,3}$ and $T_{2,9}$ are embeddable on $\Sigma_g$ and $T_{2,11}$ is not. Then $g = 4$ and $\chi(\Sigma_g) = -6$, and the embeddable torus knots are exactly $T_{2,3}, T_{2,5}, T_{2,7}, T_{2,9}, T_{3,4}, T_{3,5}$.

See [Table 1](#tbl:cohomological-embedding-table1-data).

The cohomology of $\Sigma_4$ admits a knot basis:
$$
  H^*(\Sigma_4)
  = \underbrace{H^0 \oplus H^2}_{\dim 2} \oplus \underbrace{H^{1,0}}_{\dim 4} \oplus \underbrace{H^{0,1}}_{\dim 4}
$$

See [Table 2](#tbl:cohomological-embedding-table2-data).

The $6$ embeddable knots do not form a basis of the $5$-dimensional space of irrep characters: by (iii) their evaluations span at most $4$ dimensions.
