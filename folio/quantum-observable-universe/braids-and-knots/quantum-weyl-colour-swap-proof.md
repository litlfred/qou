*Proof.* The map $T$ is given by an explicit table with entries in $\mathbb{Z}[q]$ and $36$ nonzero coefficients, and the two braidings and $\varepsilon_q$ are explicit too, so each claim is a finite identity between Laurent polynomials in $q$. The content of the proof is which identities to check.

For (1), $\check R_{12} T$ and $T \check R_{12}$ are linear, so they agree once they agree on every coordinate of every tensor: for each of the $27$ output positions $(a,b,c)$ both sides are linear combinations of the coordinates $w_{a'b'c'}$, and the coefficients match as Laurent polynomials in $q$. The same check works for $\check R_{23}$. These are the identities that make $T$ an intertwiner of the braid action on $V^{\otimes 3}$.

For (2), only the six nonzero coordinates of $\varepsilon_q$ enter. Applying the table to them returns the same six coordinates: each nonzero coordinate of $T\varepsilon_q$ is a combination of coordinates of $\varepsilon_q$ whose powers of $q$ cancel, and every other coordinate is zero. This uses $q \neq 0$ because $\varepsilon_q$ contains negative powers of $q$.

For (3), suppose $T = c\,s$ for a scalar $c$. Apply both sides to the basis tensor $e_1 \otimes e_1 \otimes e_0$ and read the coordinate at $(0,1,0)$. The table gives $(1 - q^2)$. The relabelling $s$ sends $e_1 \otimes e_1 \otimes e_0$ to $e_0 \otimes e_0 \otimes e_1$, whose coordinate at $(0,1,0)$ is $0$. So $1 - q^2 = 0$. $\blacksquare$

The bare relabelling $s$ keeps $\varepsilon_q$ only at $q^2 = 1$, so (2) and (3) together say that $T$ is a $q$-deformation of the colour swap that keeps the singlet for every $q$.
