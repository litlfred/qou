We follow step 5 of [the proof of the theorem](#prf:complex-volume-rogers) and keep the constants. There the complex volume is a sum of values of $R$ over the flags of the triangulation. The five-term relation changes this sum to a sum over the tetrahedra. Two things can go wrong: the terms at a face have an order of the vertices, and the determinants of the labels have signs.

**The part modulo three.** The term $\Phi(u, v, w)$ of a face changes its sign if $u$ and $v$ change places, and it goes to $\tfrac{\pi^2}{3} - \Phi$ if $v$ and $w$ change places. The four terms of a tetrahedron come with the signs of $\Phi(0,1,2) - \Phi(0,1,3) + \Phi(0,2,3) - \Phi(1,2,3)$. At a face where two tetrahedra meet, the two terms cancel after the vertices are put in the same order. So the sum of all terms is $C \tfrac{\pi^2}{3}$, plus multiples of $\tfrac{\pi^2}{2}$ from the signs, where the integer $C$ counts the changes of the order and depends on the gluing only.

The same count applies to each other function with these two rules, in every abelian group. The number $d(u,v,w)$ modulo $3$ is such a function, with $1$ in place of $\tfrac{\pi^2}{3}$. If $u$ and $v$ change places, then $d$ goes from $0, 1, 2$ to $0, 2, 1$. If $v$ and $w$ change places, then $d$ goes from $0, 1, 2$ to $1, 0, 2$, which is $1 - d$ modulo $3$. The order agrees across the faces, so $d$ has the same value from both sides of a face. The count for $d$ gives $c = C$ modulo $3$. This is the reason to work modulo $3$: over the integers no function has the two rules, because the two ways to reverse three vertices by neighbouring exchanges give $-1 - x$ and $2 - x$.

**The part modulo two.** The logarithms $c_{st}$ of $\pm\det(s,t)$ at the ideal vertices give a system of signs $S$: the number $s_i(a,b)$ is the sign of the determinant for the vertices $a$ and $b$, and $\chi_{i,k}(a)$ is the sign of the factor of the vertex $a$ at the face. The numbers $K$ exist because these factors belong to elements of the group of $M$, and the elements around an edge multiply to $1$. The logarithms $e_{i,0}$, $e_{i,1}$ of the theorem differ from the principal logarithms by $\pi i N_{i,0}$ and $\pi i N_{i,1}$. The parities of these integers are the numbers of $S$ in the definition of the parity: $N_{i,0} = p_i(S)$ and $N_{i,1} = q_i(S)$ modulo $2$.

After the symplectic relation has replaced $N$ by the solution $(p,q)$, the terms with $\tfrac{\pi^2}{2}$ have the coefficient
$$
  \sum_i \bigl(N_{i,1}\, p_i + N_{i,0}\, q_i\bigr) + e(S) \pmod 2 .
$$
Let $T$ be the system of signs whose parity $p, q$ have. Then the coefficient is
$$
  \sum_i \bigl(q_i(S)\, p_i(T) + p_i(S)\, q_i(T)\bigr) + e(S),
$$
and it is equal to $e(T)$. To see this, choose a direction on every edge of $N$. This is possible because the two ends of an edge are different points in the universal cover. The sum of $s^S(a,b) + s^T(a,b)$ over the six edges of a tetrahedron, and the numbers $\chi^S + \chi^T$ on its faces, can be written as sums over the $24$ flags. A flag and its neighbour across the face have opposite orientations, and the numbers $K$ cancel around every edge. So the sum over all flags is $0$ modulo $2$, and expanding it gives the claim.

**The value.** The dilogarithm $R$ includes the term $-\tfrac{\pi^2}{6}$ for each symbol, and these $n$ terms cancel the constant $n\tfrac{\pi^2}{6}$ of Neumann's formula. What remains is $C\tfrac{\pi^2}{3} + e\tfrac{\pi^2}{2}$ modulo $\pi^2$, with the sign in the statement. $\qquad \blacksquare$
