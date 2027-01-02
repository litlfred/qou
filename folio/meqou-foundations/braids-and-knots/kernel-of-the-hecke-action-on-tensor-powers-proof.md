Write a basis vector of $V^{\otimes N}$ as a word of $N$ letters. A permutation acts on words by $(w \cdot b)_{w(p)} = b_p$. If the letters in the places $i$ and $i + 1$ of $b$ are equal, then $\sigma_i b = q\,b$. If they are different, then $\sigma_i b$ is $s_i \cdot b$, plus a multiple of $b$ if the first letter is the smaller one.

**The form.** Let $\langle\,,\rangle$ be the bilinear form for which the words are orthonormal. The matrix of each $\sigma_i$ is symmetric. So the adjoint of $T_w$ is $T_{w^{-1}}$, and $y_\lambda$ is its own adjoint.

**The elements $y_\nu$.** Let $s_i \in \mathfrak{S}_\nu$. Then $y_\nu = y'\,(1 - q^{-1} \sigma_i)$, where $y'$ is the sum of $(-q^{-1})^{\ell(w)}\,T_w$ over the $w \in \mathfrak{S}_\nu$ with $\ell(w s_i) > \ell(w)$. As $(1 - q^{-1} \sigma_i)\,\sigma_i = -q^{-1} (1 - q^{-1} \sigma_i)$, we have $y_\nu\,\sigma_i = -q^{-1} y_\nu$. Call the places in one row of $\mathfrak{t}^\nu$ a block. Two facts follow.

- If a word $b$ has two equal letters in neighbouring places $i$, $i + 1$ of a block, then $(1 - q^{-1} \sigma_i)\,b = 0$ and $y_\nu b = 0$.
- If the letters in these places are different and the first is the larger one, then $s_i \cdot b = \sigma_i b$ and $y_\nu (s_i \cdot b) = -q^{-1}\,y_\nu b$.

So a permutation of the letters in a block changes $y_\nu b$ by a unit, and $y_\nu b = 0$ if any block has two equal letters.

**The ideal is in the kernel.** Let $n < N$. We have $Y_{n+1} = y_\nu$ for $\nu = (n + 1, 1, \dots, 1)$. Among the $n + 1$ letters in the first block two are equal, so $Y_{n+1}$ acts as zero. Let $\lambda$ be a partition with $\lambda_1 > n$. Then $\mathfrak{S}_{n+1} \subseteq \mathfrak{S}_\lambda$. Every element of $\mathfrak{S}_\lambda$ is $u w$ with $w \in \mathfrak{S}_{n+1}$, $u$ the shortest element of its coset and $\ell(u w) = \ell(u) + \ell(w)$. So $y_\lambda = \bigl(\sum_u (-q^{-1})^{\ell(u)}\,T_u\bigr)\,Y_{n+1}$. Hence all $m_{\mathfrak{s} \mathfrak{t}}$ with $\lambda_1 > n$ are in the ideal that $Y_{n+1}$ generates, and this ideal is in the kernel.

The $m_{\mathfrak{s} \mathfrak{t}}$ are a [basis](#prop:murphy-basis) of $H_N$. So both parts follow from this claim: *if $h = \sum r_{\mathfrak{s} \mathfrak{t}}\,m_{\mathfrak{s} \mathfrak{t}}$ acts as zero, then $r_{\mathfrak{s} \mathfrak{t}} = 0$ for all shapes with $\lambda_1 \le n$.* For $n \ge N$ this is all shapes.

**The vectors $z_\lambda$.** Let $\lambda_1 \le n$. Give the boxes in column $j$ the letter $c_j = n + 1 - j$. Let $e_\lambda$ be the word with the letter of its box in $\mathfrak{t}^\lambda$ at each place. So each block of $e_\lambda$ is $c_1 c_2 \cdots c_{\lambda_i}$, and its letters decrease. Let $M_\lambda$ be the span of the words with the same letters as $e_\lambda$, in which $c_j$ occurs $\lambda'_j$ times. Here $\lambda'$ is the conjugate partition. Let $z_\lambda = y_\lambda e_\lambda$. For $w \in \mathfrak{S}_\lambda$ each step of a reduced word exchanges two decreasing letters, so $T_w e_\lambda = w \cdot e_\lambda$, and
$$
  z_\lambda = \sum_{w \in \mathfrak{S}_\lambda} (-q^{-1})^{\ell(w)}\; w \cdot e_\lambda , \qquad \langle z_\lambda, e_\lambda \rangle = 1 . \tag{1}
$$

*If $y_\nu M_\lambda \ne 0$, then $\nu \trianglelefteq \lambda$ in the dominance order, and $y_\lambda M_\lambda = R\,z_\lambda$.* Let $b \in M_\lambda$ be a word with $y_\nu b \ne 0$. Its blocks for $\nu$ have different letters. So the number of places with one of the letters $c_1, \dots, c_j$ is at most $\sum_i \min(\nu_i, j) = \nu'_1 + \dots + \nu'_j$. Hence $\lambda' \trianglelefteq \nu'$, and $\nu \trianglelefteq \lambda$. Let $\nu = \lambda$. Then there is equality for every $j$. So the block $i$ has exactly $\min(\lambda_i, j)$ of the letters $c_1, \dots, c_j$, for every $j$, and its letters are $c_1, \dots, c_{\lambda_i}$. So $y_\lambda b$ is a unit times $z_\lambda$.

**The vectors $T_{d(\mathfrak{s})}\,z_\lambda$ are linearly independent.** Here $\mathfrak{s}$ runs over the standard tableaux of the shape $\lambda$. Let $a_{\mathfrak{s}}$ be the word $d(\mathfrak{s}) \cdot e_\lambda$: the letter at the place $p$ is the one of the box with the entry $p$ in $\mathfrak{s}$. For a word $b$ let $N_b(p, j)$ be the number of the places $\le p$ with one of the letters $c_1, \dots, c_j$. We show:

- the coefficient of $a_{\mathfrak{s}}$ in $T_{d(\mathfrak{s})}\,z_\lambda$ is a unit;
- if $b$ occurs in $T_{d(\mathfrak{s})}\,z_\lambda$, then $N_b(p, j) \le N_{a_{\mathfrak{s}}}(p, j)$ for all $p$, $j$.

The word $a_{\mathfrak{s}}$ determines $\mathfrak{s}$, because it gives the column of each entry. So the independence follows: in a relation $\sum r_{\mathfrak{s}}\,T_{d(\mathfrak{s})}\,z_\lambda = 0$ take a tableau $\mathfrak{s}$ with $r_{\mathfrak{s}} \ne 0$ for which the function $N_{a_{\mathfrak{s}}}$ is maximal among those with $r \ne 0$. Then $a_{\mathfrak{s}}$ occurs in no other term, and $r_{\mathfrak{s}} = 0$, a contradiction.

To prove the two statements put $x = d(\mathfrak{s})$. It maps the numbers in each row of $\mathfrak{t}^\lambda$ in increasing order, so it is the shortest element of $x\,\mathfrak{S}_\lambda$. Apply $T_x$ to the word $w \cdot e_\lambda$ in (1), step by step along a reduced word of $x$. In each step $\sigma_i b$ is a unit times $s_i \cdot b$, plus a multiple of $b$. So
$$
  T_x\,(w \cdot e_\lambda) = \sum_{y \le x} \gamma_{y, w}\; (y w) \cdot e_\lambda ,
$$
where $y$ runs over products of parts of the reduced word, that is over elements $\le x$ in the Bruhat order, and $\gamma_{x, w}$ is a unit. Take such a $y$ and a word $b = (y w) \cdot e_\lambda$. We see $b$ as the boxes of $\lambda$ put on the places $1, \dots, N$ by $y w$. Let $m_i(p)$ be the number of the boxes of row $i$ on the places $\le p$, and let $\mu_i(p)$ be the same number for $x$. So $\mu(p)$ is the shape of the part of $\mathfrak{s}$ with the entries $\le p$, a partition. As $w$ preserves the rows, $m_i(p)$ depends only on $y$. The tableau criterion for the Bruhat order says: $y \le x$ if and only if $\#\{j \le k : y(j) \le p\} \ge \#\{j \le k : x(j) \le p\}$ for all $k$ and $p$. With $k = \lambda_1 + \dots + \lambda_i$ it gives
$$
  m_1(p) + \dots + m_i(p) \;\ge\; \mu_1(p) + \dots + \mu_i(p) \qquad \text{for all } i, p . \tag{2}
$$
Let $m^+(p)$ be $m(p)$ in decreasing order. Its partial sums are at least those of $m(p)$, so $m^+(p) \trianglerighteq \mu(p)$. In row $i$ there are at most $j$ boxes in the first $j$ columns and $m_i(p)$ boxes on the places $\le p$. So
$$
  N_b(p, j) \;\le\; \sum_i \min\bigl(j, m_i(p)\bigr) \;\le\; \sum_i \min\bigl(j, \mu_i(p)\bigr) = N_{a_{\mathfrak{s}}}(p, j) .
$$
The second step is the dominance order for the conjugate partitions. The last equality holds because $\mathfrak{s}$ is standard: the boxes of row $i$ with entries $\le p$ are the first $\mu_i(p)$. This proves the second statement.

Now let $b = a_{\mathfrak{s}}$. Then there is equality for all $j$, so $m^+(p) = \mu(p)$. By (2) the partial sums of $m(p)$ are between those of $\mu(p)$ and $m^+(p)$. So $m(p) = \mu(p)$ for all $p$, and each place has a box of the same row for $y w$ and for $x$. The letters give the same column. So $y w = x$. As $x$ is the shortest element of $x\,\mathfrak{S}_\lambda$, we have $\ell(y) \ge \ell(x)$, and with $y \le x$ this gives $y = x$ and $w = 1$. So the coefficient is $\gamma_{x, 1}$. This proves the first statement.

**The claim.** Let $h = \sum r_{\mathfrak{s} \mathfrak{t}}\,m_{\mathfrak{s} \mathfrak{t}}$ act as zero, and suppose that some coefficient of a shape with at most $n$ columns is not zero. Among these shapes take a minimal one $\lambda$ in the dominance order. Let $v \in M_\lambda$. The operators $T_w$ map $M_\lambda$ to itself. So the terms of the shapes $\nu \ne \lambda$ map $v$ to zero: if $\nu_1 > n$ this was shown above, and if $\nu_1 \le n$ and $r \ne 0$, then $\nu \trianglelefteq \lambda$ is excluded. For the shape $\lambda$ there are $\varphi_{\mathfrak{t}}(v) \in R$ with $y_\lambda\,T_{d(\mathfrak{t})^{-1}}\,v = \varphi_{\mathfrak{t}}(v)\,z_\lambda$. So
$$
  0 = h\,v = \sum_{\mathfrak{s}} \Bigl( \sum_{\mathfrak{t}} r_{\mathfrak{s} \mathfrak{t}}\,\varphi_{\mathfrak{t}}(v) \Bigr)\, T_{d(\mathfrak{s})}\,z_\lambda ,
$$
and $\sum_{\mathfrak{t}} r_{\mathfrak{s} \mathfrak{t}}\,\varphi_{\mathfrak{t}}(v) = 0$ for every $\mathfrak{s}$. By (1) and the form,
$$
  \varphi_{\mathfrak{t}}(v) = \langle y_\lambda\,T_{d(\mathfrak{t})^{-1}}\,v,\ e_\lambda \rangle = \langle v,\ T_{d(\mathfrak{t})}\,z_\lambda \rangle .
$$
So $\sum_{\mathfrak{t}} r_{\mathfrak{s} \mathfrak{t}}\,T_{d(\mathfrak{t})}\,z_\lambda$ is orthogonal to $M_\lambda$. It is an element of $M_\lambda$, so it is zero, and all $r_{\mathfrak{s} \mathfrak{t}}$ of the shape $\lambda$ are zero. This is a contradiction. $\blacksquare$
