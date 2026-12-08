The recursion counts paths by their last step, and the hook-length expression satisfies the same recursion, so the two agree by induction on the length $a + b$. The induction runs over the slightly wider range $b \leq a + 1$, where the right-hand side may be read in the integers: at $b = a + 1$ both sides vanish, because no path can end below height $0$ and the factor $a - b + 1$ is zero. This extra boundary case is what lets the inductive step reach the diagonal $b = a$.

*Boundary.* With no down-steps there is exactly one path, and $\mathrm{ballot}(a, 0)\,(a+1)!\,0! = (a+1)! = (a + 1)\,a!$, which is the right-hand side at $b = 0$. With no up-steps and at least one down-step there is no path; the only such case in range is $(a, b) = (0, 1)$, where both sides are $0$.

*Inductive step.* A path with $a + 1$ up-steps and $b + 1$ down-steps, $b \leq a$, ends either with a down-step, after a path counted by $\mathrm{ballot}(a + 1, b)$, or with an up-step, after a path counted by $\mathrm{ballot}(a, b + 1)$. By the induction hypothesis these satisfy
$$
\mathrm{ballot}(a, b+1)\,(a+1)!\,(b+1)! = (a - b)\,(a + b + 1)!,
\qquad
\mathrm{ballot}(a+1, b)\,(a+2)!\,b! = (a - b + 2)\,(a + b + 1)! .
$$
Multiply the first by $a + 2$ and the second by $b + 1$, so that both carry the factor $(a+2)!\,(b+1)!$, and add. The left side becomes $\mathrm{ballot}(a+1, b+1)\,(a+2)!\,(b+1)!$, and the right side becomes $(a + b + 1)!$ times
$$
(a + 2)(a - b) + (b + 1)(a - b + 2) = a^2 - b^2 + 3a - b + 2 = (a - b + 1)(a + b + 2),
$$
which is $(a - b + 1)\,(a + b + 2)!$, the claimed value at $(a + 1, b + 1)$. When $b + 1 = a + 2$ instead, the recursion gives $0$ and so does the factor $a - b + 1$.

*Back to the natural numbers.* For $b \leq a$ the factor $a - b + 1$ is a positive natural number, so the identity proved in the integers is the stated identity of natural numbers. Substituting $a = \tfrac n2 + j$ and $b = \tfrac n2 - j$ gives the displayed formula for $\mathrm{ballot}\bigl(\tfrac n2 + j, \tfrac n2 - j\bigr)$.

The Lean theorem `ballot_hook` is this induction over the integers, its inductive step closed by the linear combination above, and `pawLei_dim` is the restriction to $b \leq a$. $\square$
