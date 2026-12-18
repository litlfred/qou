Written in the basis, the snake identity says that the matrix of the cap times the matrix of the cup is $\nu$ times the identity. Because the cup is off the diagonal, each of the four entries of this product involves a single term: $c_{01} b = \nu$, $c_{00} a = 0$, $c_{11} b = 0$, $c_{10} a = \nu$. Multiplying by the inverses of $a$ and $b$ (units, so nothing is divided) solves for the cap, and the loop is the full contraction $c_{01} a + c_{10} b = \nu (a b^{-1} + b a^{-1})$.

Rescaling the cup by a unit $u$ replaces $a, b$ by $ua, ub$; the same computation gives the cap entries $u^{-1} c_{ij}$, and in the loop the factors $u$ and $u^{-1}$ cancel. So the loop is a property of the line spanned by the cup, which is the rank-one statement: a duality is determined up to this rescaling, and the loop does not see the rescaling.

For $a = A$ and $b = -A^{-1}$ the inverses are $A^{-1}$ and $-A$, and $\nu (A \cdot (-A) + (-A^{-1}) \cdot A^{-1}) = -\nu (A^2 + A^{-2})$.

For item 4, the cup $a\, e_0 \otimes e_1 + b\, e_1 \otimes e_0$ maps to $a\,xy + b\,yx$ in the tensor algebra, and this element is zero in the quotient. Multiplying $a\,xy = -b\,yx$ by $a^{-1}$ gives $xy = -a^{-1}b\,yx$; at $a = A$, $b = -A^{-1}$ the coefficient is $-A^{-1} \cdot (-A^{-1}) = A^{-2}$.
