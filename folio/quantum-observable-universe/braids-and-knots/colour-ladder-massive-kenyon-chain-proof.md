*Item 1.* The splitting $[2] = 2 + ([2]-2)$ is immediate, and $q + q^{-1} - 2 = (q-1)^{2}/q = (e^{\lambda/2} - e^{-\lambda/2})^{2} = 4\sinh^{2}(\lambda/2)$; likewise $[n] = (e^{n\lambda} - e^{-n\lambda})/(e^{\lambda} - e^{-\lambda}) = \sinh(n\lambda)/\sinh\lambda$. For the Green function, off the diagonal the rows of $T G_N$ vanish because $i \mapsto [i]$ and $i \mapsto [N+1-i]$ satisfy $[2][k+1] - [k] - [k+2] = 0$, and both vanish at the Dirichlet ends. On the diagonal, with $i = a+1$ and $N + 1 - i = b + 1$, the row is
$$
\frac{[2][a+1][b+1] - [a][b+1] - [a+1][b]}{[a+b+2]} = 1 .
$$
The numerator equals $[a+1][b+2] - [a][b+1]$ by the recurrence, and $[a+1][b+2] - [a][b+1] = [a+b+2]$ follows by induction on $a$ for all $b$: at $a = 0$ both sides are $[b+2]$, and the step from $a$ to $a+1$ is the case $(a, b+1)$ after rewriting $[a+2] = [2][a+1] - [a]$ and $[b+3] = [2][b+2] - [b+1]$. On $\mathbb Z$, $[2]\,g(0) - 2g(1) = (q + q^{-1} - 2q^{-1})/h = 1$ and $[2]q^{-x-1} - q^{-x} - q^{-x-2} = 0$ for $x \ge 0$. Every other solution of the homogeneous equation is a combination of $q^{x}$ and $q^{-x}$, so $g$ is the only decaying one.

*Item 2.* Put $Q = q^{2}$ and $D_k = (Q+1)(Q^{k+1}-1)$. The cosine is $N_k/D_k$ with $N_k = (Q-1)(Q^{k+1}+1)$, and it equals $\tanh\lambda/\tanh((k+1)\lambda)$ because $\tanh(n\lambda) = (Q^{n}-1)/(Q^{n}+1)$. The polynomial identities
$$
D_k - N_k = 2Q(Q^{k}-1), \qquad D_k + N_k = 2(Q^{k+2}-1)
$$
hold in every commutative ring. The first is $1 - 2\cos^{2}\alpha_k = \cos\beta_k$ with $\cos^{2}\alpha_k = Q(Q^{k}-1)/D_k = [k]/([2][k+1])$. From $[n]\,(Q-1)\,q^{n} = q\,(Q^{n}-1)$,
$$
\frac{1}{r_k r_{k+1}} = \frac{[k]}{[k+2]} = \frac{Q(Q^{k}-1)}{Q^{k+2}-1} = \frac{1 - \cos\beta_k}{1 + \cos\beta_k} = \tan^{2}\frac{\beta_k}{2},
$$
$$
\frac{[2]}{r_k} = \frac{[2][k]}{[k+1]} = \frac{(Q+1)(Q^{k}-1)}{Q^{k+1}-1} = [2]^{2}\,\frac{1 - \cos\beta_k}{2} = [2]^{2}\sin^{2}\frac{\beta_k}{2},
$$
using $[2]^{2} = (Q+1)^{2}/Q$. Both sides of the first are positive, so the coupling is $\tan(\beta_k/2)$.

*Item 3.* The two differences are rational identities in $Q$. For $Q > 1$, $Q \le Q^{n}$ gives $(Q^{2}-1)\,Q^{n} \le (Q+1)\,Q\,(Q^{n}-1)$, since the difference of the two sides is $(Q+1)(Q^{n} - Q) \ge 0$, and this is the stated bound with $n = k+2$ and $n = k+1$. The limiting shunt is $1 + q^{-2} - 2q^{-1} = (1 - q^{-1})^{2}$, and $\cos\beta_k \to (Q-1)/(Q+1) = \tanh\lambda$, with $\cos\beta_k - \tanh\lambda = 2(Q-1)/((Q+1)(Q^{k+1}-1))$.

*Item 4.* Star–mesh elimination of the hub $u$ replaces $c_{ab}$ by $c_{ab} + c_{au}c_{ub}/d_u$. For non-adjacent rim vertices $c_{ab} = 0$, and the added term is a product of nonzero factors.

*Item 5.* A kept vertex has two horizontal neighbours, joined by conductance $\cot\theta$, and two vertical neighbours, joined by $\tan\theta$. Its vertical neighbours, and its horizontal neighbour in an end column, are grounded. So $L$ has diagonal $2\cot\theta + 2\tan\theta$ and entry $-\cot\theta$ between horizontal neighbours. Hence $\tan\theta\,L$ has diagonal $2 + 2\tan^{2}\theta = [2]$ and off-diagonal $-1$, which is $T$. Next, $\cos^{2}\theta = 1/(1 + \tan^{2}\theta) = 2/[2]$, and $[2]/2 = \cosh\lambda$. Also $\sin\Pi(\lambda) = \sqrt{1 - \tanh^{2}\lambda} = \operatorname{sech}\lambda$. In the isoradial embedding an edge of conductance $\tan\phi$ is a diagonal of a unit rhombus with angle $2\phi$ at its endpoints. Here $\phi = \pi/2 - \theta$ on the horizontal edges and $\phi = \theta$ on the vertical ones, and the four angles sum to $2\pi$.

*Item 6.* For any graph with conductances, $\sum_{y} L(x, y) = \sum_{z} c(x, z) - \sum_{y} c(x, y) = 0$. The Kron reduction is again such a graph, so its Laplacian has zero row sums, while the first row of $T$ sums to $[2] - 1$, which exceeds $1$ for $q > 0$. For a kept set $S$ and $a \in S$, $\sum_{y \in S} L(a, y) = \sum_{z \notin S} c(a, z)$. Applied to the reduction onto $S \cup B$, this is the conductance from $a$ to $B$.

*Item 7.* From $\cos^{2}\alpha_k = [k]/([2][k+1])$ and the recurrence, $\tan^{2}\alpha_k = ([2][k+1] - [k])/[k] = [k+2]/[k]$. The three identities follow by expanding $[n](q - q^{-1}) = q^{n} - q^{-n}$. For $q > 1$ and $n \ge 1$, $[n] \ge 1$, so $\tan^{2}\alpha_k \tan^{2}\alpha_{k+1} = [k+2][k+3]/([k][k+1]) > 1$. For $a, b > 0$, $\arctan a + \arctan b > \pi/2$ exactly when $ab > 1$, since $\arctan(1/a) = \pi/2 - \arctan a$. Likewise $[k+3][k] < [k+2][k+1]$ gives $\tan\alpha_{k+1} < \tan\alpha_k$. Finally $[k+2]/[k] = q^{2} + [2]\,q^{-k}/[k] \to q^{2}$, and $4\arctan q - \pi = 2(2\arctan e^{\lambda} - \pi/2) = 2\operatorname{gd}\lambda$, which is positive because $\arctan q > \pi/4$.

*Item 8.* Take the triangular grid with conductance $a$ on the row edges, $b$ on the vertical edges and $d$ on the diagonals, and ground the two outer rows. A kept vertex then has two row neighbours, and each grounded row contains one vertical and one diagonal neighbour of it. The Dirichlet Laplacian on the middle row therefore has diagonal $2(a + b + d)$ and off-diagonal $-a$, and $a^{-1}L = T$ exactly when $2(b + d) = m^{2}a$. Kenyon's critical weights are $b = x$, $d = y$ and $a = \tan\theta_1$. The triangle faces close when $\theta_1 + \theta_2 + \theta_3 = \pi/2$, that is, when $\tan\theta_1 = \cot(\theta_2 + \theta_3) = (1 - xy)/(x + y)$. Substituting turns the matching condition into $2(x + y)^{2} = m^{2}(1 - xy)$. In $x$ this is $2x^{2} + (4 + m^{2})y\,x + (2y^{2} - m^{2}) = 0$. When $2y^{2} < m^{2}$ the constant term is negative and the linear coefficient is nonnegative, so there is exactly one positive root. At $y = 0$ the condition is $2x^{2} = m^{2}$, which is item 5. Setting $x = y$ gives $8x^{2} = m^{2}(1 - x^{2})$, that is, $x^{2}(8 + m^{2}) = m^{2}$.

