The generic proof of [the pentagon](#prop:quantum-six-j-identities) raises the colour of the last edge one step at a time. The same induction works here, because a face that is not good contributes nothing. That is the one new point, and it has two halves.

*The weight of a bad face is zero.* If the half perimeter $s$ is at least $r-1$, then $[s+1]!$ contains the factor $[r] = 0$, and $\theta^{-1}$ is $0$ by convention.

*A tetrahedron with a bad face is zero.* This is a fact, not a convention. Let all six colours be at most $r-1$, and let one face have half perimeter at least $r-1$. Every index $s$ in the sum $S$ is then at least $r-1$. The summand at $s$ is $[s+1]$ times a quantum multinomial. Multiplied by the seven factorials $[s-a_i]!$ and $[b_j-s]!$ it becomes $[s+1]!$, which is $0$. The number $b_j - a_i$ is a strand count at a vertex, so it is at most a colour. Hence the seven arguments are at most $r-1$, the seven factorials are units, and the summand is $0$.

*What carries over.* The contiguous relations between neighbouring sums $S$ are identities between polynomials in $\delta$ with integer coefficients, so they hold in $R$. A tetrahedron with an edge of colour $0$ or $1$ has one term. Its value times the weight of a face is $1$ or a single quantum integer; this is also a polynomial identity once it is multiplied by $[s+1]!$, and for a good face $[s+1]!$ is a unit.

*Colour one.* Let the edge $34$ have colour $1$. As before, only $x = c_{14} \pm 1$ contribute, and the pentagon becomes a contiguous relation multiplied by $[c_{14}+1]$, which is a unit because $c_{14}+1 \le r-1$. The one case to look at is $c_{14} = r-2$, where $x = c_{14}+1 = r-1$ is outside the range of summation. Then the face $(c_{01}, c_{03}, r-1)$ is bad: if the triangle inequality holds, its perimeter is at least $2(r-1)$. So $S(0123) = 0$ at this $x$, and the term that the sum leaves out is $0$.

*Colour zero.* The only term is $x = c_{14}$, and the generic argument applies.

*The induction step.* A sixth point is added, and five pentagons give the sixth, with all intermediate colours at most $r-2$. The colour $c_{04}$ of the new edge must be at most $r-2$, and the tetrahedron $0345$ must be invertible. Let $c_{35} = n+1$. If $c_{03} = c_{05}+n+1$, take $c_{04} = c_{05}+1$; this is at most $c_{03}$. In all other cases take $c_{04} = c_{05}-1$. The weight of the face $035$ times $S(0345)$ is then $[n+1]$ in the first case and $[\tfrac12(c_{05}+n+1-c_{03})]$ in the second, and both are units. If the face $035$ is not good, both sides of the pentagon are $0$.

*Orthogonality* follows from the pentagon as in the generic case, by letting the points $2$ and $4$ coincide. $\square$
