Which torus knots embed on the moduli surface $\Sigma_g$ is decided by their Seifert genus. Under the admissibility hypotheses in (iv) this forces $g = 4$, with six embeddable knots whose evaluations span at most $4$ of the $5$ irreducible characters of $H_2(q) \oplus H_3(q)$.

**(i)** *Embeddability criterion.* A torus knot $T_{r,s}$ with $\gcd(r, s) = 1$ is called embeddable on $\Sigma_g$, and admits a representation in $\mathbf{C}$, when a Seifert surface of smallest genus embeds in $\Sigma_g$. [This holds exactly when](#prop:torus-knot-generators)
$$
  g\bigl(\mathrm{Seifert}(T_{r,s})\bigr)
  =  \frac{(r-1)(s-1)}{2}  \leq  g .
$$
The first homology of that one-boundary Seifert surface has rank $(r-1)(s-1)$, twice its genus.

**(ii)** *Fiber degree.* Let $p$ be a prime that does not divide $r$, so that $T_{r, p^k}$ is a knot. The maximum fiber degree for $T_{r, p^k}$ on $\Sigma_g$ is:
$$
  k_{\max}(r, p, g)
  = \max\!\left\{k : \frac{(r-1)(p^k - 1)}{2} \leq g\right\}
$$

**(iii)** *Rank bound.* Let $g \leq 5$. The Jones evaluations of the torus knots on at most three strands that embed on $\Sigma_g$, on the irreducible characters of $H_2(q)$ and $H_3(q)$, form a block matrix of rank at most $4$ for every $q$, so they do not span the $5$-dimensional space of irrep characters. The two-strand block has $2$ columns, and at most two three-strand knots embed ($T_{3,4}$ and $T_{3,5}$). From $g = 6$ the knot $T_{3,7}$ embeds as well and the three-strand block can reach rank $3$.

**(iv)** *Genus 4 is forced.* Assume that $T_{2,3}$ and $T_{2,9}$ are embeddable on $\Sigma_g$ and $T_{2,11}$ is not. Then $g = 4$ and $\chi(\Sigma_g) = -6$, and the embeddable torus knots $T_{r,s}$ with $2 \le r < s$ are exactly $T_{2,3}, T_{2,5}, T_{2,7}, T_{2,9}, T_{3,4}, T_{3,5}$.

See [Table 1](#tbl:cohomological-embedding-table1-data).

The $6$ embeddable knots do not form a basis of the $5$-dimensional space of irrep characters: by (iii) their evaluations span at most $4$ dimensions.
