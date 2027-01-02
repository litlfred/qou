The response is defined by potentials on the whole of $V$. Eliminating a vertex only adds the demand that no current is lost there, and a set of such demands has no order. The matrix then solves an equation whose voltage drop is already known not to depend on the solution.

*Item 1.* Let $\varphi$ be a potential on $V$ that loses no current outside $S'$. It loses none outside the larger set $S$, so it gives a pair of $\Lambda_S$, and the current of that pair vanishes on $S \setminus S'$. Restricting to $S'$ gives the pair of $\Lambda_{S'}$ that $\varphi$ defines. Conversely, a pair of $\Lambda_S$ comes from some potential $\varphi$ on $V$ that loses no current outside $S$. If the current also vanishes on $S \setminus S'$, then $\varphi$ loses none outside $S'$, so the restricted pair is in $\Lambda_{S'}$. The right side therefore describes $\Lambda_{S'}$ for every $S \supseteq S'$, whichever $S$ is used, and the two routes agree.

*Item 2.* Put $\varphi(x) = T_r^{-1}(A_{xa} - A_{xb})$. Away from $r$, the identity $L^{(r)} A = T_r$ for the adjugate gives $\Delta\varphi = \mathbf 1_a - \mathbf 1_b$. At $r$ it follows from the current law: the net currents of $\varphi$ sum to zero over $V$, and so do the values of $\mathbf 1_a - \mathbf 1_b$. So $\varphi$ is a potential for the unit current from $a$ to $b$, and its drop $\varphi(a) - \varphi(b)$, which is the expression displayed, is $R(a,b)$ by definition.

*Item 3.* By item 2 both matrices compute $R(a,b)$. The [definition](#def:electrical-network) of $R(a,b)$ names no ground vertex, because two potentials for the same unit current have the same drop.

<!-- chart-declaration: proof that the grounded-matrix chart computes the coordinate-free response -->
