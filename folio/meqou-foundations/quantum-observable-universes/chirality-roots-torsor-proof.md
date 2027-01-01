A quadratic equation has two roots, $x$ and its partner. In a ring that is a product, one may take $x$ in some factors and the partner in the others, and the idempotent $e$ records where. The point is that nothing else can happen when the two roots are far enough apart.

**Item 1.** The partner of $x$ is $-x - \delta_a$, and $x(-x - \delta_a) = 1$ by the equation, so it is $x^{-1}$. Put $d = x - x^{-1} = 2x + \delta_a$. Then $d^2 = 4(x^2 + \delta_a x) + \delta_a^2 = \delta_a^2 - 4$, so $d$ is a unit.

Let $e$ be an idempotent and $y = e x + (1-e) x^{-1}$. Since $x$ and $x^{-1}$ have sum $-\delta_a$ and product $1$,
$$
  y^2 + \delta_a y + 1 = (y - x)(y - x^{-1}) = (e - 1)\,e\,d^2 = 0 ,
$$
so $y$ is a root. Conversely let $y$ be a root. The equation $y = e x + (1-e) x^{-1}$ says $y - x^{-1} = e d$, so $e = (y - x^{-1})/d$ is its only solution, and by the same computation $(e-1)\,e\,d^2 = 0$, so $e$ is idempotent. Hence the map is a bijection.

It sends $1$ to $x$ and $0$ to $x^{-1}$. So every root is $x$ or $x^{-1}$ exactly if every idempotent is $0$ or $1$.

**Item 2.** The first sentence is the definition of a sheaf for a cover by two prefixes. If the roots are a sheaf for all finite covers, this holds, and the cover of the empty prefix by no prefix shows that it has exactly one root.

Conversely, suppose both hold, and let roots on $a_1, \dots, a_n$ agree on all overlaps. Argue by induction on $n$. The case $n = 0$ is the empty prefix. For $n > 0$ glue the first $n - 1$ roots to a root $u$ on $b = a_1 \vee \dots \vee a_{n-1}$. Since the prefixes form a distributive lattice, $b \wedge a_n$ is the join of the $a_i \wedge a_n$ with $i < n$. There $u$ and the last root agree piece by piece, so they agree on $b \wedge a_n$ by the uniqueness for $n - 1$ pieces, and the two glue to a unique root on $b \vee a_n$. $\square$
