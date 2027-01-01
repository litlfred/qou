*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the figure-eight $(2, 2)$ trace evaluation proposition](#meqou-geometry-and-mass:prop:b1-figure-eight-row); this annex entry preserves the original cross-reference target and annex context.

Let $V$ be the two-dimensional representation, so that a closed loop has value $[2]_q = q + q^{-1}$, and let $\operatorname{tr}_q$ be the quantum trace on $V^{\otimes 4}$, which counts loops. Let $e_{(2,2)}$ be the central idempotent of the cell $\lambda = (2,2)$ on four strands: the unit of the ideal spanned by the Temperley--Lieb diagrams with no through strand. Let $\zeta_6 = e^{i\pi/3}$ and $\mathrm{Li}_2^q(z) = \sum_{n \ge 1} z^n / (n\,[n]_q)$. Then, for every real $q > 0$,

$$
  \operatorname{tr}_q\bigl(e_{(2,2)}\bigr) = 2 ,
  \qquad\text{so}\qquad
  \operatorname{tr}_q\bigl(e_{(2,2)} \cdot \mathrm{Li}_2^q(\zeta_6)\bigr) = 2\,\mathrm{Li}_2^q(\zeta_6) ,
$$

and in the classical limit

$$
  \lim_{q \to 1} \operatorname{Im}\, \operatorname{tr}_q\bigl(e_{(2,2)} \cdot \mathrm{Li}_2^q(\zeta_6)\bigr) = 2\,\mathrm{Cl}_2(\pi/3) .
$$

The right-hand side is the hyperbolic volume $\mathrm{Vol}(4_1)$ of the figure-eight knot complement: it consists of [two regular ideal tetrahedra](#meqou-geometry-and-mass:thm:figure-eight-complement), [each of volume $\mathrm{Cl}_2(\pi/3)$](#meqou-geometry-and-mass:thm:ideal-tetrahedron-volume). Since $\mathrm{Li}_2^q(\zeta_6)$ is a scalar, the second identity follows from the first at once, and the limit reduces to $\lim_{q \to 1} \operatorname{Im} \mathrm{Li}_2^q(\zeta_6) = \operatorname{Im} \mathrm{Li}_2(\zeta_6) = \mathrm{Cl}_2(\pi/3)$, because $[n]_q \to n$. The Temperley--Lieb content of the proposition is the value $2$ of the trace.
