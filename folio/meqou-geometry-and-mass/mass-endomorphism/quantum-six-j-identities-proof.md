The pentagon says that two ways of re-bracketing four factors agree. The idea of the proof is that it is enough to know this when the last factor is the smallest non-trivial one: larger colours are built from colour $1$ one step at a time, and a sixth point carries the identity along.

*Reduction to a universal ring.* Item 3 is an identity between polynomials in $\delta$ with integer coefficients, because each $S$ is such a polynomial and $[M+1]!/[s+1]!$ is a product of quantum integers. It is therefore enough to prove it for the variable $\delta = X$ in the field of fractions of $\mathbb{Z}[X]$. There every $[n]$ with $n \ge 1$ is invertible, since it takes the value $n$ at $X = 2$. If $[1],\dots,[M+1]$ are units of $R$, dividing item 3 by the power of $[M+1]!$ gives items 1 and 2. From now on all $[n]$, $n \ge 1$, are invertible. Put $1/[n]! = 0$ for $n < 0$. Then the sum for $S$ may run over all $s \ge 0$, and it vanishes by itself when a triangle inequality fails.

*Colour one.* Let the edge $34$ have colour $1$. The two tetrahedra $0134$ and $1234$ are zero unless $x = c_{14} \pm 1$, and $c_{03} = c_{04} \pm 1$, $c_{23} = c_{24} \pm 1$. Every tetrahedron with an edge of colour $1$ has a single term in its sum, and the weight of a face times such a tetrahedron is one quantum integer. The pentagon becomes a relation between three neighbouring sums $S$ with quantum integers as coefficients, one relation for each choice of the two signs. When both signs are $+$, and $\alpha, A, B, C$ are the half perimeters of the faces $012, 014, 124, 024$ and $P, Q, T$ those of the quadrilaterals that omit $\{01,24\}$, $\{12,04\}$, $\{02,14\}$, it reads

$$
[C+2][A+B-T+1]\,S(\alpha,A,B,C;P,Q,T) = [T-A+1][T-B+1]\,S(\alpha,A,B,C+1;P,Q,T+1)
$$
$$
{} - [P-\alpha+1][Q-\alpha+1]\,S(\alpha,A+1,B+1,C+1;P+1,Q+1,T+1).
$$

The difference of the two sides telescopes. If $t(s)$ is the summand of the first sum and

$$
G(s) = t(s)\,\frac{[s-A][s-B][s-C]}{[T+1-s]},
$$

then the difference of the summands is $G(s+1) - G(s)$. This follows by using the identity $[m+k][n+k] - [m][n] = [k][m+n+k]$ three times. $G$ vanishes at both ends. The other sign choices give two further relations, proved in the same way.

*Colour zero.* If the edge $34$ has colour $0$, then $c_{03} = c_{04}$, $c_{23} = c_{24}$ and $x = c_{14}$. A tetrahedron with an edge of colour $0$ is the inverse of the weight of a face, so both sides equal $S(0123)$.

*Induction on the colour of the last edge.* Suppose the pentagon holds whenever the last edge has colour $n$. Take points $0,1,2,3,5$ with $c_{35} = n+1$, and add a point $4$ with $c_{45} = 1$ and $c_{34} = n$. The colour of $04$ can be chosen as $c_{05} \pm 1$ so that $S(0345)/\theta(035)$ is a unit. Multiply the left side of the pentagon for $0,1,2,3,5$ by this unit, and use the identity on five-point sets in this order:

- the set $01345$ writes $S(0135)\,S(0345)$ as a sum over the colour of $14$;
- the set $12345$ writes $S(1235)\,S(1345)$ as a sum over the colour of $24$;
- the set $01234$ carries out the sum over $13$; this is the induction hypothesis;
- the set $01245$ carries out the sum over $14$;
- the set $02345$ carries out the sum over $24$.

What remains is the right side for $0,1,2,3,5$, multiplied by the same unit. All sets used except $01234$ contain the edge $45$ of colour $1$, so they are covered by the first case. This is the coherence of the associator on five factors, in which five of the six pentagons imply the sixth.

*Orthogonality.* In item 1 let the edge $24$ have colour $0$, and take $c_{01} = a$, $c_{03} = d$, $c_{12} = c_{14} = b$, $c_{23} = c_{34} = c$. The points $2$ and $4$ then coincide, except that $c_{02} = j$ and $c_{04} = j'$ are still free. Then $S(1234)$ is the inverse of one of the three weights on the left, and the left side is the sum in item 2. On the right, $(j, j', 0)$ is a face only if $j = j'$; then $S(0124)$ and $S(0234)$ are $\theta(a,j,b)$ and $\theta(j,d,c)$, and the weight of $(j,j,0)$ is $1/\bigl((-1)^j[j+1]\bigr)$. This is item 2. $\square$
