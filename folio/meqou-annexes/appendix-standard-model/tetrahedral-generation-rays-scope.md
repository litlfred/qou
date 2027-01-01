[The seesaw and PMNS theorem](#thm:bring-a4-seesaw-pmns-weinberg-lock) takes three generation coordinates as given. The permutation module of Bring's five coordinates offers a concrete triple. This remark records it and what it does not settle.

*The triple.* Fix the fifth coordinate. In $\{x \in R^5 : \sum x_i = 0,\ x_5 = 0\}$ the four vectors $v_a$ with entry $3$ in place $a$, entry $-1$ in the other three of the first four places and $0$ in the fifth are permuted by $S_4$. They sum to zero, with $v_a \cdot v_a = 12$ and $v_a \cdot v_b = -4$ for $a \neq b$. The first three have Gram matrix $16 \cdot 1 - 4J$, with $J$ the all-ones matrix. It has the form that [the $S_3$ proposition](#meqou-foundations:prop:s3-commutant-trace-free-degeneracy) forces, with eigenvalue $16$ on the plane $u_1+u_2+u_3 = 0$ and $4$ on $(1,1,1)$. Both are squares, so symmetric orthogonalisation needs no square root. Up to a common factor it gives $(5,-1,-1,-3,0)$, $(-1,5,-1,-3,0)$ and $(-1,-1,5,-3,0)$, which are pairwise orthogonal of squared length $36$.

*Changing the fixed sheet.* Exchanging the fourth and fifth coordinates gives a second triple. The matrix of inner products between the two is $36 \cdot 1 - 9J$. It is again $S_3$-symmetric, so it keeps the plane intact and scales $(1,1,1)$ by $\frac{9}{36} = \frac14$ relative to the plane. A change of sheet alone therefore produces no mixing within the doublet.

*Counting by odd torus knots.* If the generations are labelled by the balanced quantum integers $[3], [5], [7]$, then with $h = q - q^{-1}$

$$
  [3](h^2 + 2) - [5] = 1, \qquad [7] - [3](h^4 + 4h^2 + 2) = 1, \qquad [9] = [3]\,(h^6 + 6h^4 + 9h^2 + 3)
$$

in every commutative ring. So $[3]$ generates the unit ideal together with $[5]$, and together with $[7]$, while $[9]$ is a multiple of $[3]$. This separates $9$ from $5$ and $7$. It does not show that there are three generations.

*What stays open.* The specification of the PMNS flavour and tau closure collects a point $(t_1, t_2)$, a framing element of the ring, and the mixing laws of [the $\mathrm{TM}_1$ proposition](#meqou-geometry-and-mass:prop:tm1-cleared-rank-one-projectors) at that point. Those laws are identities, so every $(t_1, t_2)$ satisfies the structure and it constrains nothing. Its two integer samples, $(0,2)$ and $(1,2)$, show only that the CP invariant can be nonzero. They are not candidates for the physical angles. The values of $t_1$ and $t_2$, the neutrino mass scale and the link carried by the tau lepton are not determined there.
