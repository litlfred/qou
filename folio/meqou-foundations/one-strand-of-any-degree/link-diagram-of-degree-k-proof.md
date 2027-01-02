*Proof.* By [the theorem on one crossing](#thm:degree-k-crossing-is-a-product-of-passes) the term of the sum is a product over all passes of a phase $p^{\,ab}$ and five tiles with the charges $a$, $b$, $n$, $a + n$, $b + n$, and the other phases cancel in a closed diagram, up to a constant that depends on the colours. The closure adds a power of $q$ that is linear in the charges; it does not matter at $q = 1$. The charges are additive functions on the group of all states of the diagram. So a shift by $m$ changes each pass by its own $a$, $b$, $n$, and [the difference equation of a crossing of degree two](#thm:crossing-is-a-phase-times-five-tiles) holds for each pass. The product of these equations is the exact equation of the sum.

At $q = 1$ a tile of charge $a$ has the value of $p^{a}$, or of $p^{-a}$ for the sign $-1$. The factor of a tile with the value $z$ and the shift $d$ becomes $(1-z)^{d}$, upright tiles on the left and the others on the right, and the phase becomes $\beta^{a}\alpha^{b}$. Powers with negative exponents stand on the other side of the exact equation. All factors are units, so they can be moved.

*Degree three.* The shift with $n_{13} = 1$, $n_{12} = n_{23} = -1$ and no change of the regions changes $(a,b,n)$ by $(1,1,-1)$ at the pass $(2,3)$, by $(0,-1,1)$ at $(1,3)$ and by $(0,0,-1)$ at $(1,2)$. The equation is
$$
  \frac{(1-\alpha_{23})(1-\beta_{23})}{1-\nu_{23}} \cdot \frac{1-\nu_{13}}{1-\beta_{13}} \cdot \frac{1}{1-\nu_{12}}
  = \beta_{23}\,\alpha_{23} \cdot \frac{1-\alpha_{13}\nu_{13}}{\alpha_{13}} \cdot \frac{1}{(1-\alpha_{12}\nu_{12})(1-\beta_{12}\nu_{12})} .
$$
The pass $(1,3)$ directly follows $(2,3)$ on $x_3$, so $\alpha_{23} = \alpha_{13}\nu_{13}$. In the same way $\beta_{13} = \beta_{12}\nu_{12}$ on $y_1$. Two factors cancel on each side, and the stated equation is left. $\square$
