The proof compares sizes over $\mathbb{F}_5$ and then transfers the answer to every ring.

*$2I(R)$ has $120$ elements when $R \neq 0$.* Sending $s$ to a $3$-cycle and $t$ to a $5$-cycle extends to a homomorphism from $2I(R)$ onto $A_5$ with kernel $\{1, -1\}$. This is checked on an explicit list of $120$ words in $s$ and $t$, one for each pair (quaternion, permutation). Here $1 \neq -1$, since $1 = -1$ would give $1 = 2h = 0$.

*Part 1.* From $2h = 1$ and $\varphi^2 = \varphi + 1$ one gets $s s^* = t t^* = 1$, and the norm is multiplicative, so $2I(\mathbb{F}_5)$ lies in the norm-one group. A direct count gives exactly $120$ solutions of $a^2 + b^2 + c^2 + d^2 = 1$ in $\mathbb{F}_5$, so the two groups are equal.

*$2I(R)$ does not depend on $R$.* The coordinates of the $120$ words are integer polynomials in $h$ and $\varphi$, so a ring map preserving $h$ and $\varphi$ carries $2I$ onto $2I$, injectively by the same kernel computation. For nonzero $R$ and $S$, the projections from $R \times S$ give $2I(R) \cong 2I(R \times S) \cong 2I(S)$.

*Part 2.* In $\mathbb{F}_5$, $\iota = 2$ has $\iota^2 = -1$, and $2$ is a unit. Then
$$
  a + bi + cj + dk \;\mapsto\; \begin{pmatrix} a + \iota b & c + \iota d \\ -c + \iota d & a - \iota b \end{pmatrix}
$$
is a multiplicative bijection onto $\mathrm{End}(\mathbb{F}_5^2)$ whose determinant is the norm. So the norm-one group is $\mathrm{SL}(2, \mathbb{F}_5)$, and $2I(R) \cong 2I(\mathbb{F}_5) \cong \mathrm{SL}(2, \mathbb{F}_5)$.
