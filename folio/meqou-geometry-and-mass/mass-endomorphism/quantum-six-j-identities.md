*Let $R$ be a commutative ring and $\delta \in R$. Define $[0] = 0$, $[1] = 1$, $[n+2] = \delta\,[n+1] - [n]$ and $[n]! = [1][2]\cdots[n]$; for $\delta = q + q^{-1}$ these are the balanced quantum integers. A* face *is a triple of colours $a, b, c \in \mathbb{N}$ with $a+b+c$ even that satisfies the triangle inequalities. Its weight is*

$$
\theta(a,b,c)^{-1} = (-1)^{s}\,\frac{[s-a]!\,[s-b]!\,[s-c]!}{[s+1]!}, \qquad s = \tfrac12(a+b+c).
$$

*For a tetrahedron with vertices $0,1,2,3$ and a colour $c_{ij}$ on each edge, let $a_1,\dots,a_4$ be the half perimeters of its faces and $b_1, b_2, b_3$ the half perimeters of its three quadrilaterals, and let*

$$
S(0123) = \sum_{s} (-1)^s \frac{[s+1]!}{\prod_{i}[s-a_i]!\;\prod_{j}[b_j-s]!}\,, \qquad \max a_i \le s \le \min b_j .
$$

*Each summand is $[s+1]$ times a quantum multinomial, so $S$ is defined in $R$ without division. Put $S = 0$ if one of the four triples is not a face. Let $M$ be a natural number such that any two of the given colours below that lie on a common face have sum at most $M$, and assume that $[1], \dots, [M+1]$ are units of $R$.*

1. *Pentagon (Biedenharn–Elliott). For five points $0,\dots,4$ and colours on all their edges except $13$,*

$$
\sum_{x} (-1)^x [x+1]\;\frac{S(0123)\,S(0134)\,S(1234)}{\theta(013)\,\theta(123)\,\theta(134)} \;=\; \frac{S(0124)\,S(0234)}{\theta(024)},
$$

*where $x$ is the colour of the edge $13$ and $\theta(ijk)$ is taken at the colours of the triangle $ijk$.*

2. *Orthogonality. Let $S_j(x)$ be the value of the tetrahedron with $c_{01} = a$, $c_{02} = j$, $c_{03} = d$, $c_{12} = b$, $c_{13} = x$, $c_{23} = c$, where $(a,j,b)$ and $(j,d,c)$ are faces. Then*

$$
\frac{(-1)^j[j+1]}{\theta(a,j,b)\,\theta(j,d,c)} \sum_{x} (-1)^x[x+1]\,\frac{S_j(x)\,S_{j'}(x)}{\theta(a,d,x)\,\theta(b,x,c)} = \delta_{j j'} .
$$

3. *Multiplied by a power of $[M+1]!$, both identities hold in every commutative ring and for every $\delta$, with no assumption on the quantum integers.*

The $6j$ symbol of Kirillov and Reshetikhin \cite{kirillov-reshetikhin1989} is, up to sign, $S$ times a square root of the product of the four face weights, and the tetrahedral net of Kauffman and Lins \cite{kauffman-lins1994} is $S$ times a quotient of quantum factorials of the colours and strand counts. In the form above no square root appears, and the only divisions are by the theta nets. Item 1 is the $2 \leftrightarrow 3$ move of [the pentagon remark](#rem:pentagon-pachner-moebius): the three tetrahedra around the edge $13$ are exchanged for the two that share the triangle $024$. At a root of unity some $[n]$ with $n \le M+1$ can vanish. Item 3 still holds there, and items 1 and 2 hold with [truncated sums](#prop:quantum-six-j-root-of-unity).
