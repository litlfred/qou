**Proof.** The pressure is a ratio, $-(\Delta_U a)_A / a_A$, so anything that multiplies the numerator and the denominator at $A$ by the same unit leaves it alone. Every item comes from that observation together with one computation at a single edge.

**(a)** With $U_{AB} = 1$ the edge term $U_{AB} a_B - a_A$ is the untwisted difference $a_B - a_A$, so the two Laplacians agree term by term, and so do the pressures.

**(b)** Look at the edge from $A$ to $B$ after the transformation. The new twist $g_A U_{AB} g_B^{-1}$ meets the new amplitude $g_B a_B$, and the $g_B^{-1}$ cancels the $g_B$, leaving $g_A U_{AB} a_B$. The diagonal term $g_A a_A$ carries the same factor $g_A$. So every edge term at $A$ is multiplied by $g_A$, and so is the sum $(\Delta_U a)_A$. The amplitude at $A$ is multiplied by the same $g_A$, so the ratio $Q^U_A$ does not change. This is the discrete form of the minimal coupling: the phase of the matter field and the gauge field change together, so that the covariant difference $U_{AB} a_B - a_A$ transforms like $a_A$.

**(c)** Apply (b) with the units $g$ to the twist $U_{AB} = g_A^{-1} g_B$. The transformed twist is $g_A\, g_A^{-1} g_B\, g_B^{-1} = 1$, and the transformed amplitude is $g a$. By (b) the pressure of $a$ under the twist $U$ equals the pressure of $g a$ under the trivial twist, which is the untwisted pressure of $g a$ by (a).

**(d)** Around the triangle $A \to B \to C \to A$ the transformed holonomy is $g_A U_{AB} g_B^{-1} \cdot g_B U_{BC} g_C^{-1} \cdot g_C U_{CA} g_A^{-1}$. Each $g_X^{-1}$ meets the $g_X$ of the next edge, and the last $g_A^{-1}$ meets the first $g_A$, because $K$ is commutative. So the holonomy is unchanged. This is why (c) cannot remove a twist with a nontrivial holonomy: any gauge transformation of the trivial twist has every holonomy equal to $1$.

**(e)** The hypothesis says $-(\Delta_U a)_A = (E - W_A)\, a_A$. Dividing by the unit $a_A$ gives $Q^U_A(a) = E - W_A$, as in the untwisted case. $\square$
