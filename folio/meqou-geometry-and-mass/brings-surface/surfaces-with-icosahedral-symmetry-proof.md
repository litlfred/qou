**Item 1.** The quotient of the map by $A_5$ is again a connected map, because no edge is mapped to itself. Let $h$ be its genus. The faces and edges lie in orbits of length $60$. The orbit of a vertex whose stabiliser has order $m$ has length $60/m$. The stabiliser is cyclic, so $m$ is the order of an element of $A_5$, and $m \in \{1, 2, 3, 5\}$. We count the cells of the map and of the quotient and get the formula of item 2, where the $m_i$ are the orders $m > 1$ for the vertices of the quotient. So the claim follows from item 2: the values $g = 2, 3$ do not occur.

**Item 2, the arithmetic.** Let $a$, $b$, $c$ be the numbers of the $m_i$ that are $2$, $3$ and $5$. We divide by $2$:
$$
  g - 1 = 60\,(h - 1) + 15 a + 20 b + 24 c .
$$
The left side is at most $7$. If $h \ge 2$, the right side is at least $60$. If $h = 1$, then it is $0$ or at least $15$, and $g - 1$ is from $1$ to $7$. So $h = 0$, and we look for the numbers $15a + 20b + 24c$ from $61$ to $67$. For $c = 0$ the number is divisible by $5$, and it is $65 = 15 \cdot 3 + 20$. For $c = 1$ the remaining $15a + 20b$ is from $37$ to $43$, and it is $40 = 20 \cdot 2$. For $c = 2$ it is from $13$ to $19$, and it is $15$. For $c \ge 3$ the number is at least $72$. So $g - 1$ is $5$, $4$ or $3$, with the branching orders in the statement.

**Item 2, existence.** By Riemann's existence theorem it is enough to find elements of $A_5$ with these orders that generate $A_5$ and have the product $1$. With $(x y)(j) = x(y(j))$ we can take
$$
\begin{aligned}
(2, 5, 5):&\quad (2\,3)(4\,5) ,\; (1\,2\,4\,3\,5) ,\; (1\,5\,2\,4\,3) \\
(3, 3, 5):&\quad (3\,4\,5) ,\; (1\,2\,3) ,\; (1\,3\,5\,4\,2) \\
(2, 2, 2, 3):&\quad (2\,3)(4\,5) ,\; (2\,4)(3\,5) ,\; (1\,2)(3\,4) ,\; (1\,2\,5) .
\end{aligned}
$$
Let $x, y, z, \dots$ be the elements of a row. In each case they generate a group with elements of order $2$, $3$ and $5$. The order that is not in the row comes from $x y^2 = (1\,5\,3)$ in the first case, from $x z y^{-1} = (1\,3)(2\,4)$ in the second, and from $x z = (1\,3\,5\,4\,2)$ in the third. So the order of the group is divisible by $30$. As $A_5$ is simple, it has no subgroup of order $30$, so the group is $A_5$.

**Item 3.** The irreducible representations of $A_5$ have the dimensions $1, 3, 3, 4, 5$. By item 2, $g \ne 3$. So $g$ is $4$ or $5$. Let $S_5$ act on a surface of genus $5$. Every cyclic subgroup of $S_5$ has an order $m \le 6$, and the formula for a group of order $120$ is
$$
  4 = 120\,(h - 1) + 30 a + 40 b + 45 c + 48 d + 50 e ,
$$
where $a, \dots, e$ are now the numbers of the branching orders $2, \dots, 6$. So $h = 0$, and $30a + 40b + 45c + 48d + 50e = 124$. Modulo $5$ this gives $3d \equiv 4$, so $d \equiv 3$, and $48 \cdot 3 = 144 > 124$. This is a contradiction, so $g = 4$.

**Item 4.** By the Lefschetz formula the trace of an element $x \ne 1$ on $H^1(X, \mathbb{C})$ is $2$ minus the number of its fixed points. We count the fixed points from the orbits of the branch points. An orbit with stabiliser of order $m$ gives $2$ fixed points for an element of order $m$, if $m$ is $2$, $3$ or $5$: the cyclic subgroups of the same order are conjugate, and the normaliser of each has the order $4$, $6$ and $10$, so there are $4/2$, $6/3$ and $10/5$ fixed points. The traces on elements of order $1$, $2$, $3$ and $5$ are therefore
$$
  8, 0, 2, -2 \quad (g = 4) , \qquad 10, 2, -2, 0 \quad (g = 5) .
$$
These are twice the characters $4, 0, 1, -1$ and $5, 1, -1, 0$ of the irreducible representations of dimension $4$ and $5$. $\square$
