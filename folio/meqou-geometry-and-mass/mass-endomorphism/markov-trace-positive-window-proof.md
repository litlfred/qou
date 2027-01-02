The idea is that each weight is a product with one factor for each cell, and the sign of a factor depends only on the content of the cell.

*Step 1: the weights.* By [part 1 of the theorem on the Gram determinant](#prop:markov-trace-gram-determinant), $\mathrm{tr}_z(x) = \tau\bigl(x\,\prod_k(1 + z\tilde L_k)\bigr)$, where $\tau$ is the coefficient of $T_1$. The elements $\tilde L_k$ act on the basis vector of a standard tableau by $q^c[c]_q$, where $c$ is the content of the cell of $k$. So the product acts on the whole representation of $\lambda$ as the number $\prod_{x \in \lambda}(1 + z\,q^{c(x)}[c(x)]_q)$. For $z = 0$ the trace is $\tau$, and its weights are given by the [weight formula](#meqou-foundations:prop:wenzl-markov-trace-weights) with $X = 0$. The denominator there is fixed by $\mathrm{tr}_0(1) = 1$; it is $(1 - q^2)^{-n}$. Hence
$$
  y_\lambda = q^{2n(\lambda)}\prod_{x \in \lambda}\frac{q^2 - 1}{q^{2h(x)} - 1}\;\prod_{x \in \lambda}\bigl(1 + z\,q^{c(x)}[c(x)]_q\bigr) ,
$$
with the hook lengths $h(x)$ and $n(\lambda) = \sum_i(i - 1)\lambda_i$. Since $q > 1$, the first product is positive. Put $\phi_c = 1 + z\,q^c[c]_q$. So $y_\lambda$ has the sign of $\prod_x\phi_{c(x)}$. Here $\phi_0 = 1$, and for $k \ge 1$
$$
  \phi_k = 1 + z\,\frac{q^{2k} - 1}{q - q^{-1}} , \qquad \phi_{-k} = 1 - z\,\frac{1 - q^{-2k}}{q - q^{-1}} .
$$

*Step 2: inside the interval.* If $0 \le z \le q - q^{-1}$, then $\phi_k \ge 1$ and $\phi_{-k} \ge q^{-2k} > 0$. So all weights are positive.

*Step 3: $z > q - q^{-1}$.* Then $\phi_k > 0$ for $k \ge 0$. The numbers $\phi_{-k}$ decrease in $k$ with limit $1 - z/(q - q^{-1}) < 0$. Let $k \ge 1$ be the least number with $\phi_{-k} \le 0$. If $\phi_{-k} < 0$, the partition with one column of $k + 1$ cells has contents $0, -1, \dots, -k$, and its weight is negative. If $\phi_{-k} = 0$, then $z = q^k/[k]_q$. A partition with more than $k$ rows has a cell with content $-k$ and weight $0$. A partition with at most $k$ rows has only contents greater than $-k$, and its weight is positive.

*Step 4: $z < 0$.* Then $\phi_{-k} > 0$, and the numbers $\phi_k$ decrease to $-\infty$. We have $\phi_k = 0$ exactly for $z = -(q - q^{-1})/(q^{2k} - 1) = -q^{-k}/[k]_q$. The same argument with one row in place of one column finishes part 2.

*Step 5: the form.* In the [seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form), $\sigma_i$ sends the basis vector $v_s$ of a standard tableau $s$ to a multiple of $v_s$ plus $\frac{[\rho + 1]_q}{[\rho]_q}\,v_{s'}$. Here $s'$ is $s$ with $i$ and $i + 1$ exchanged, and $\rho$ is the content of $i + 1$ minus the content of $i$ in $s$. Put $u_s = t_s v_s$ with $t_s > 0$ and
$$
  t_s^2 = \prod \frac{[d + 1]_q}{[d - 1]_q} ,
$$
a product over the pairs $a < b$ of entries of $s$ for which $d$, the content of $a$ minus the content of $b$, is at least $2$. Let $s$ and $s'$ both be standard, with $\rho = -d$ in $s$ and $d \ge 2$. Only the factor of the pair $(i, i + 1)$ changes between them, so $t_s^2/t_{s'}^2 = [d + 1]_q/[d - 1]_q$. The two coefficients are $[d - 1]_q/[d]_q$ from $s$ to $s'$ and $[d + 1]_q/[d]_q$ back. In the basis $u_s$ they become equal. So every $\sigma_i$ is a symmetric real matrix in this basis. Therefore $x^*$ acts by the transpose $\rho_\lambda(x)^{\mathsf T}$, and
$$
  \mathrm{tr}_z(x\,x^*) = \sum_\lambda y_\lambda\,\mathrm{Tr}\bigl(\rho_\lambda(x)\,\rho_\lambda(x)^{\mathsf T}\bigr) .
$$
This is the [sum of squares for a star form](#prop:markov-gram-star-positive): the trace on the right is the sum of the squares of the entries of $\rho_\lambda(x)$. The algebra $H_n$ is the product of the matrix algebras of the $\rho_\lambda$. So each $y_\lambda$ is tested by an $x$ with $\rho_\lambda(x) \ne 0$ and $\rho_\mu(x) = 0$ for $\mu \ne \lambda$. The form is positive for $x \ne 0$ exactly when all $y_\lambda > 0$, and it is $\ge 0$ exactly when all $y_\lambda \ge 0$.
