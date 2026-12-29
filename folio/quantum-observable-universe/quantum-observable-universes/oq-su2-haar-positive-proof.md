The idea is to write $x$ in ordered monomials. Monomials of different weight are orthogonal for $h$. On each weight block the Gram matrix is an explicit kernel, and that kernel is a weighted sum of squares. The case $0 < q < 1$ is done directly, and $q > 1$ is moved to $q^{-1} < 1$.

*Step 1: monomials span.* Write $m(a,b,c) = A_a\beta^b\gamma^c$ with $A_a = \alpha^a$ for $a \ge 0$ and $A_a = \delta^{-a}$ for $a < 0$. Reading the model vector $\pi(x)e(0,0,0)$ of [the Haar functional result](#prop:oq-su2-haar-functional) back into the algebra returns $x$. So every $x$ is a finite combination $\sum_I c_I\,m(I)$ of ordered monomials, and $h(x^*x) = \sum_{I,J} c_I c_J\,h(m(I)^*m(J))$. Note that $c_I$ is not conjugated, since the star is $K$-linear.

*Step 2: weight orthogonality.* The torus automorphism $\theta_{u,v}$ scales $m(a,b,c)$ by $u^a v^{b-c}$, and it scales the star of a monomial by the inverse factors. So $\theta_{u,v}$ multiplies $m(a,b,c)^*\,m(a',b',c')$ by $u^{a'-a} v^{(b'-c')-(b-c)}$. Since $h$ is torus invariant, $h(m^*m') = 0$ unless the two weights $(a, b - c)$ and $(a', b' - c')$ agree: take $u$ or $v$ equal to $2$, and note that $2^z \ne 1$ for $z \ne 0$ in an ordered field.

*Step 3: one weight block.* When the weights agree, the relations give

$$
  m(a,b,c)^*\,m(a,b',c') = (-q^{-1})^c(-q)^b\,N_a\,\zeta^{b+c'},
$$

with $\zeta = \beta\gamma$ and $N_a = A_a^*A_a$. Here $N_a = \delta^a\alpha^a$ or $\alpha^{|a|}\delta^{|a|}$, which is a product of factors $1 + q^{\pm(2s+1)}\zeta$. The twisted moments $h(N_a\zeta^k)$ satisfy one-step recursions in $a$. Their closed form is a non-negative constant $C_a$ times $(-q\,\rho_a)^k$, with $\rho_a$ equal to $q^{2a}$ or $1$, divided by $\prod_{m < |a|+1} (1 - q^{2(k+1+m)})$. After the sign prefactor is absorbed, the Gram kernel of the block becomes $(i, j) \mapsto c\,\tau^{\,i+j} / \prod_m (1 - q^{2(i+j+n+1+m)})$, up to a factor $r_ir_j$ that does not affect positivity.

*Step 4: sums of squares.* Call a kernel $P$ on a finite index set a weighted sum of squares if $P(i,j) = \sum_t w_t\,g_t(i)\,g_t(j)$ with finitely many $w_t \ge 0$. Such a kernel has a non-negative quadratic form, and the class is closed under sums, Hadamard products and rescaling by $r_ir_j$. Each factor $1/(1 - q^{2(i+j+n+1+m)})$ is a Pick kernel $1/(1 - x_ix_j)$ at the points $x_i = q^{2i+n+1+m}$, which lie in $(0,1)$ when $0 < q < 1$. A Pick kernel on finitely many points with $|x_i| < 1$ is a weighted sum of squares. This follows from the identity

$$
  \frac{1}{1-xy} = (1-a^2)\,\frac{1}{1-xa}\,\frac{1}{1-ya} + \frac{\varphi(x)\varphi(y)}{1-xy}, \qquad \varphi(x) = \frac{x-a}{1-xa},
$$

taken at $a = x_k$ for one of the points. The first term is a square times $1 - a^2 \ge 0$. The remainder is the same Pick kernel rescaled by $\varphi(x_i)\varphi(x_j)$, and it vanishes in the row and column of $x_k$ because $\varphi(x_k) = 0$, so by induction on the number of points it is a weighted sum of squares. No series and no limits are needed. So each block kernel, a rescaled Hadamard product of Pick kernels with $c \ge 0$, is a weighted sum of squares. By step 2 the whole Gram form is the sum of the block forms, so $h(x^*x) \ge 0$ for $0 < q < 1$.

*Step 5: $q > 1$.* The assignment $\alpha \mapsto \delta'$, $\beta \mapsto q\beta'$, $\gamma \mapsto q^{-1}\gamma'$, $\delta \mapsto \alpha'$ respects the relations of $\mathcal{O}_q$ written in the generators $\alpha', \beta', \gamma', \delta'$ of $\mathcal{O}_{q^{-1}}$, so it defines an algebra map $\varphi \colon \mathcal{O}_q \to \mathcal{O}_{q^{-1}}$, and it intertwines the two stars. The Haar moments are symmetric under $q \mapsto q^{-1}$: $(-q)^k/[k+1]_{q^2} = (-q^{-1})^k/[k+1]_{q^{-2}}$, since $[k+1]_{q^2} = q^{2k}[k+1]_{q^{-2}}$. Together with the description of both functionals on monomials, this gives $h_q = h_{q^{-1}} \circ \varphi$. Hence, for $q > 1$, $h_q(x^*x) = h_{q^{-1}}(\varphi(x)^*\varphi(x)) \ge 0$ by the case $q^{-1} < 1$.
