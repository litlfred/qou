The signs $F$ of the multiplication table depend on the labelling, but three combinations of them do not: they see only which points are linearly independent. A symmetry therefore changes $F$ by a function that looks like the multiplication of an elementary abelian group, and such a group always has a basis. The choice of the basis gives the signs of the lift.

*What a symmetry preserves.* Reading the table gives, for all $a, b, c \in V$,

- $F(a,a) = 1$ if $a \neq 0$, and $F(0,0) = 0$, because imaginary units have square $-1$;
- $F(a,b) + F(b,a) = 1$ if $a$, $b$ are nonzero and different, and $0$ otherwise, because different imaginary units anticommute;
- $F(b,c) + F(a+b,c) + F(a,b+c) + F(a,b) = \det(a,b,c)$, because three units associate exactly when they are linearly dependent.

Each right side is unchanged when $a, b, c$ are replaced by $g(a), g(b), g(c)$. For the determinant this holds because over $\mathbb{F}_2$ it is $1$ exactly on the independent triples.

*Item 1, existence.* The map in the statement respects products if and only if
$$
  F(a,b) + s(a+b) = s(a) + s(b) + F(g(a), g(b)) \quad\text{for all } a, b. \tag{1}
$$
Put $c(a,b) = F(a,b) + F(g(a),g(b))$. We need $s$ with $s(a+b) = s(a) + s(b) + c(a,b)$. By the three facts, $c$ is symmetric, $c(a,a) = 0$, and
$$c(y,z) + c(x,y+z) = c(x+y,z) + c(x,y).$$
So the set $E = \mathbb{Z}/2 \times V$ with the addition $(m,a) + (n,b) = (m + n + c(a,b),\, a+b)$ is an abelian group in which every element has order at most two. Take the elements $(0,(1,0,0))$, $(0,(0,1,0))$, $(0,(0,0,1))$ of $E$. Since twice each of them is zero, there is an additive map $V \to E$ that sends the standard basis to them. It has the form $a \mapsto (s(a), a)$, and that it is additive is the required equation.

The map of the statement is bijective, because it permutes a basis up to signs. Equation (1) with $a = b = 0$ gives $s(0) = 0$, so it fixes $1$. It is therefore an automorphism, over every commutative ring.

*Item 1, the number of lifts.* If $s$ satisfies (1), then the sum of (1) for $s$ and for $t$ says that $t$ satisfies (1) if and only if $s + t$ is additive. An additive function $V \to \mathbb{Z}/2$ is determined by its values on the basis, and these are arbitrary, so there are $8$. In the same way a symmetry is determined by the images of the basis, which can be any independent triple. There are $7 \cdot 6 \cdot 4 = 168$ of them, and $168 \cdot 8 = 1344$.

*Item 1, the converse.* Let $e_a \mapsto (-1)^{s(a)} e_{\pi(a)}$ respect products, for a bijection $\pi$ of $V$. The image of $e_a e_b$ is $\pm e_{\pi(a+b)}$ and also $\pm e_{\pi(a) + \pi(b)}$. If $2 \neq 0$ in $R$, then $1 \ne 0$, so these are the same basis element and $\pi$ is additive. Also $1 \neq -1$, so the signs agree, and this is (1).

*Item 2.* Put $b = g(a)$, $c = g^2(a)$, so $g(c) = a + b + c$. The sum of (1) for the pairs $(a, b)$ and $(a+b, c)$ is
$$
  s(a) + s(b) + s(c) + s(a+b+c) = F(a,b) + F(b,c) + F(a+b,c) + F(b+c, a+b+c).
$$
The right side does not contain $s$: another lift adds $\chi(a) + \chi(b) + \chi(c) + \chi(a+b+c) = 0$. By the multiplication table its value is $1$ for each of the $168$ independent triples. The left side is the sum of the signs that $e_a$ collects on the way $a \to g(a) \to g^2(a) \to g^3(a) \to a$. So the fourth power of the lift sends $e_a$ to $-e_a$.

*Item 3.* Let $g$ send the three basis points to $(0,1,0)$, $(0,0,1)$, $(1,1,1)$. Then $g^4 = 1$, and $a = (1,0,0)$ satisfies the hypothesis of item 2. Suppose that a choice of lifts respects products. The lift of the identity is its own square, so it is the identity. Hence the fourth power of the lift of $g$ is the identity. But by item 2 it sends $e_a$ to $-e_a$, and $2 \neq 0$.

*Item 3, the group of symmetries.* An additive bijection of $V$ is an element of $\mathrm{GL}(3, \mathbb{F}_2)$. The group $\mathrm{PSL}(2,7)$ is the quotient of $\mathrm{SL}(2, \mathbb{F}_7)$ by $\pm 1$. We map $\mathrm{SL}(2, \mathbb{F}_7)$ to the symmetries. Let $X$ and $Y$ be the symmetries of order seven
$$
  X(x,y,z) = (z,\ y+z,\ x+y), \qquad Y(x,y,z) = (y,\ z,\ x+y) .
$$
Send $\bigl(\begin{smallmatrix} 1 & 1 \\ 0 & 1 \end{smallmatrix}\bigr)$ to $X$ and $\bigl(\begin{smallmatrix} 1 & 0 \\ 1 & 1 \end{smallmatrix}\bigr)$ to $Y$. This fixes the map $\theta$ on every matrix with $c \neq 0$, because
$$
  \begin{pmatrix} a & b \\ c & d \end{pmatrix} = \begin{pmatrix} 1 & (a-1)/c \\ 0 & 1 \end{pmatrix}\begin{pmatrix} 1 & 0 \\ c & 1 \end{pmatrix}\begin{pmatrix} 1 & (d-1)/c \\ 0 & 1 \end{pmatrix} ,
$$
and a matrix with $c = 0$ becomes one with $c \neq 0$ after multiplication by $w = \bigl(\begin{smallmatrix} 0 & -1 \\ 1 & 0 \end{smallmatrix}\bigr)$. That $\theta(MN) = \theta(M)\theta(N)$ is a finite check when $M$ is one of the two generators $\bigl(\begin{smallmatrix} 1 & 1 \\ 0 & 1 \end{smallmatrix}\bigr)$ and $w$, for the $336$ matrices $N$. The matrices $M$ for which it holds for all $N$ are closed under products, so it holds for all $M$. A finite check shows that $\theta(M) = 1$ only for $M = \pm 1$. So $\theta$ takes $336/2 = 168$ values, which is the number of symmetries, and $\mathrm{PSL}(2,7) \cong \mathrm{GL}(3, \mathbb{F}_2)$.

*Item 4.* For any two independent triples there is exactly one symmetry that sends the first to the second. The symmetries that fix $p$ correspond to the pairs $(b, c)$ with $p, b, c$ independent, and there are $6 \cdot 4 = 24$. Given two points different from $p$, complete each of them with $p$ to an independent triple; this gives a symmetry that fixes $p$ and sends the first point to the second. A line through $p$ consists of $p$ and two further points, which gives the three pairs.

A line that does not contain $p$ is the set of nonzero zeros of an additive function $\lambda : V \to \mathbb{Z}/2$ with $\lambda(p) = 1$, and there are four such functions. Suppose that $g$ fixes $p$ and each of these lines. Then $\lambda \circ g = \lambda$ for all four $\lambda$. Every additive function that vanishes at $p$ is a sum of two of them, so $\lambda \circ g = \lambda$ for every additive $\lambda$, and $g = 1$. The stabiliser thus acts faithfully on four lines, and it has $24 = 4!$ elements. $\square$
