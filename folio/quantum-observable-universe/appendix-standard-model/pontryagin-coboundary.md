*Let $A$ be a potential on ordered pairs of vertices (edges), with values in a commutative ring, $F$ its curvature on triangles, and on a $4$-simplex $(v_0, \dots, v_4)$ let the discrete Pontryagin density be the cup product $F(v_0v_1v_2)\,F(v_2v_3v_4)$. With the Chern–Simons $3$-cochain $CS(x_0, x_1, x_2, x_3) = A(x_0x_1)\,F(x_1x_2x_3)$, the density equals the coboundary*
$$CS(1234) - CS(0234) + CS(0134) - CS(0124) + CS(0123),$$
*and it is unchanged by a gauge transformation $A \mapsto A + d\varphi$.*

*Proof.* Expand both sides in the values of $A$ and compare (`pontryagin_eq_dCS`); the curvature is unchanged by $d\varphi$ since $dd\varphi = 0$ (`pontryagin_gauge`). $\square$

So the $\theta$-term of row 4 in the 36-row operator table is a total derivative on each simplex. Summed over a closed chain of $4$-simplices the coboundary terms cancel, so it carries no dynamics; that summation step is not formalised here.

> **Scope.** Abelian field strength only; the non-abelian density needs an invariant form on the Lie algebra.
