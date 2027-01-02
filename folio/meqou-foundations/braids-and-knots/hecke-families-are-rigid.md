Let $(W, S)$ be a finite Coxeter group, for example the symmetric group with its neighbour transpositions. Let $A$ be an algebra over a commutative ring $K$, and let $z_s \in K$ for $s \in S$. Let $a = (a_s)$ and $b = (b_s)$ be two families in $A$ that satisfy the braid relations of $W$ and
$$
  a_s^2 = z_s\,a_s + 1 , \qquad b_s^2 = z_s\,b_s + 1 .
$$
For $w \in W$ let $a_w$ be the product of the $a_s$ along a reduced word of $w$; it does not depend on the word. Put
$$
  F = \sum_{w \in W} a_w\, b_{w^{-1}} .
$$

1. *$a_s F = F\,b_s$ for every $s \in S$.*
2. *Let $I$ be a two-sided ideal of $A$ such that $1 + x$ is a unit for every $x \in I$. Suppose that $a_s \equiv b_s$ and $a_s^2 \equiv 1$ modulo $I$ for all $s$, and that the number $|W|$ is a unit in $K$. Then $U = F/|W|$ is a unit, $U \equiv 1$ modulo $I$, and*
$$
  a_s = U\,b_s\,U^{-1} \quad\text{for all } s .
$$

*What it says.* Let $K = k[[h]]$ with $k$ a field of characteristic $0$, and $z_s \in hK$. Two actions of the Hecke algebra on a free $K$-module of finite rank that agree at $h = 0$ are isomorphic, and the isomorphism is given by a formula. So two constructions of a braid action, one from a quantum group and one from a differential equation, give the same representation as soon as both satisfy the same quadratic relation and have the same classical limit.

*Example.* For $W = \{1, s\}$ we have $U = \tfrac12(1 + ab)$, and indeed $a\,(1 + ab) = a + b + z\,ab = (1 + ab)\,b$.

The element $F$ is the Casimir element of the Hecke algebra, evaluated on the two families. This element, and the theorem of Tits that compares the Hecke algebra of a finite Coxeter group with its group algebra, are in \cite[\S 7.1, \S 8.1]{geckpfeiffer2000}.
