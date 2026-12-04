The torus knots embeddable on the moduli surface $\Sigma_g$ form a complete set of representations, exhausting the available cohomology and spanning the space of knot observables.

**(i)** *Embeddability = representation.* A torus knot $T_{r,s}$ with $\gcd(r, s) = 1$ admits a representation in $\mathbf{C}$ if and only if its Seifert rank embeds in the first cohomology of $\Sigma_g$:
$$
  \mathrm{rank} H_1(\mathrm{Seifert}(T_{r,s}))
  =  \frac{(r-1)(s-1)}{2}  \leq  g
$$

**(ii)** *Fiber degree.* The maximum fiber degree for $T_{r, p^k}$ on $\Sigma_g$ is:
$$
  k_{\max}(r, p, g)
  = \max\!\left\{k : \frac{(r-1)(p^k - 1)}{2} \leq g\right\}
$$

**(iii)** *Rank bound.* The Jones evaluations of the embeddable torus knots on the irreducible characters of $H_2(q)$ and $H_3(q)$ form a block matrix of rank at most $4$ for every $q$, so they do not span the $5$-dimensional space of irrep characters. (Corrected 2026-12-04: this item previously claimed completeness, which is false; Lean `QOU.BringsSurface.TorusEvaluationBlockRank`.)

**(iv)** *Genus 4 is forced.* The QOU axioms require $T_{2,3}$ and $T_{2,9}$ to embed, but $T_{2,11}$ must not. This uniquely forces $g = 4$ and $\chi = -6$.

See [Table 1](#tbl:cohomological-embedding-table1-data).

The cohomology of $\Sigma_4$ admits a knot basis:
$$
  H^*(\Sigma_4)
  = \underbrace{H^0 \oplus H^2}_{\dim 2} \oplus \underbrace{H^{1,0}}_{\dim 4} \oplus \underbrace{H^{0,1}}_{\dim 4}
$$

See [Table 2](#tbl:cohomological-embedding-table2-data).

The $6$ embeddable knots do not form a basis of the $5$-dimensional space of irrep characters: by (iii) their evaluations span at most $4$ dimensions. Every observable :refterm[hadron]{#hadron} is a composite of these 6 blocks, and every interaction is mediated by the 7 associated transfer matrices (including free propagation). Genus $4$ is the unique minimal environment that supports $\mathrm{SU}_2$ reconstruction and strong binding without introducing unobserved spurious matter.
