Let $q > 0$ be real, and let $V = \mathbb{C}^2$ be the two-dimensional representation, so that a closed loop has the value $\delta = [2]_q = q + q^{-1}$. The Temperley--Lieb algebra $\mathrm{TL}_4(\delta)$ with the generators $u_1, u_2, u_3$ acts on $V^{\otimes 4}$. Let $\operatorname{tr}_q(x) = \operatorname{tr}(K^{\otimes 4} x)$ with $K = \operatorname{diag}(q^{-1}, q)$ be the quantum trace. The four diagrams with no through strand are $c_{11} = u_1u_3$, $c_{12} = u_1u_3u_2$, $c_{21} = u_2u_1u_3$ and $c_{22} = u_2u_1u_3u_2$. Let $\zeta_6 = e^{i\pi/3}$ and $\mathrm{Li}_2^q(z) = \sum_{n \ge 1} z^n / (n\,[n]_q)$.

1. The four diagrams are linearly independent, and their span is a two-sided ideal of $\mathrm{TL}_4(\delta)$. The ideal has a unit $e_{(2,2)}$, which is the central idempotent of the cell $\lambda = (2,2)$.
2. The trace is cyclic and counts loops: $\operatorname{tr}_q(1) = \delta^4$, $\operatorname{tr}_q(c_{ii}) = \delta^2$, and $\operatorname{tr}_q(c_{ij}) = \delta$ for $i \neq j$.
3. For every $q > 0$,
$$
  \operatorname{tr}_q\bigl(e_{(2,2)}\bigr) = 2 ,
  \qquad\text{so}\qquad
  \operatorname{tr}_q\bigl(e_{(2,2)} \cdot \mathrm{Li}_2^q(\zeta_6)\bigr) = 2\,\mathrm{Li}_2^q(\zeta_6) .
$$
4. In the classical limit
$$
  \lim_{q \to 1} \operatorname{Im}\, \operatorname{tr}_q\bigl(e_{(2,2)} \cdot \mathrm{Li}_2^q(\zeta_6)\bigr) = 2\,\mathrm{Cl}_2(\pi/3) .
$$
5. The right-hand side is the hyperbolic volume $\mathrm{Vol}(4_1)$ of the figure-eight knot complement, that is, of $\mathbb{H}^3$ modulo [Riley's group](#meqou-geometry-and-mass:thm:figure-eight-complement). It consists of two regular ideal tetrahedra, [each of volume $\mathrm{Cl}_2(\pi/3)$](#meqou-geometry-and-mass:thm:ideal-tetrahedron-volume).

Items 1, 2 and the value $\operatorname{tr}_q(e_{(2,2)}) = 2$ hold over every commutative ring in which $q$ and $\delta(\delta^2 - 1)$ are units.
