**Proof.** The three items are of different kinds: item 1 is a genus count, item 2 an orbit count, and item 3 the evaluation of a Gauss sum. The physical readings attached to them are recorded in the [remark](#rem:bring-trefoil-cinquefoil-channel-interpretation) that follows; their proof is pending.

*Item 1: the two knots and the genus chain.* A torus knot $T_{2,s}$ with $s$ odd has Seifert genus $(2-1)(s-1)/2=(s-1)/2$, so $g(T_{2,3})=1$ and $g(T_{2,5})=2$. Both are at most $g(\Sigma_4)=4$, and both pairs $(2,3)$ and $(2,5)$ appear in [the complete list of embeddable torus knots](#prop:torus-embeddable-complete), so both knots embed in $\Sigma_4$; their genera differ, so they are distinct knots. This gives the chain $1<2<4$.

*Item 2: the $\zeta_5$ symmetry.* Let a group $G$ of order $5$ act on a set $X$ of three points. The orbit of a point $x$ has size $|G|/|G_x|$, which divides $5$, so it is $1$ or $5$; it is at most $|X| = 3$, so it is $1$, and every element of $G$ fixes $x$. Applied to the colour fibre of the cubic, this says $\zeta_5$ cannot arise as a covering symmetry of that fibre. Where $\zeta_5$ does enter instead is recorded in the [remark](#rem:bring-trefoil-cinquefoil-channel-interpretation).

*Item 3: the Gauss sum.* The squares modulo $5$ are $0,1,4,4,1$ for $k=0,\dots,4$, and $\zeta_5^4 = \zeta_5^{-1} = \overline{\zeta_5}$, so
$$
  g=\sum_{k=0}^4\zeta_5^{\,k^2}=1+2(\zeta_5+\overline{\zeta_5})=1+4\cos(2\pi/5).
$$
The double-angle formula and $\cos(\pi/5) = (1+\sqrt5)/4$ give $\cos(2\pi/5) = 2\cos^2(\pi/5) - 1 = (\sqrt5-1)/4$, so $g = \sqrt5$, with the positive sign, and $g^2=5$. The square is also visible without the cosine: with $\zeta_5^5 = 1$ and $1+\zeta_5+\dots+\zeta_5^4 = 0$, $g^2 - 5 = (4\zeta_5^3+8)(\zeta_5^5-1) + 4(1+\zeta_5+\zeta_5^2+\zeta_5^3+\zeta_5^4)$; this is the classical quadratic Gauss sum for the prime $5$ \cite{washington1997}.

The formal check covers the genus values, the two inequalities and the distinctness (a finite computation), the orbit argument of item 2, and both $g = \sqrt5$ and $g^2 = 5$. $\square$
