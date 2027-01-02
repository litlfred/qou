The idea is that most products $x_\lambda\, a\, y_\mu$ vanish, because two strands that are symmetrised on one side and antisymmetrised on the other give zero.

*The vanishing rule.* We have $x_\lambda T_i = q\,x_\lambda$ when $i$ and $i + 1$ are in one row of $\lambda$, and $T_i\,y_\mu = -y_\mu$ when they are in one row of $\mu'$. Every permutation is $u\,v\,u'$ with $u \in \mathfrak S_\lambda$, $u' \in \mathfrak S_{\mu'}$, $v$ of minimal length in its double coset, and added lengths. So $x_\lambda T_{uvu'}y_\mu$ is a multiple of $x_\lambda T_v y_\mu$.

Suppose $v^{-1}$ sends two numbers of one row of $\lambda$ into one row of $\mu'$. Rows are intervals. Since $v$ is minimal, $v^{-1}$ is increasing on the rows of $\lambda$ and $v$ is increasing on the rows of $\mu'$. So there are two neighbours $i, i + 1$ in one row of $\lambda$ that go to neighbours $j, j + 1$ in one row of $\mu'$, and $T_i T_v = T_v T_j$. Now $x_\lambda$ is a right multiple of $1 + T_i$, that is $x_\lambda = x'(1 + T_i)$, and $y_\mu = (1 - q^{-1}T_j)\,y'$. Since
$$
  (1 + T_j)(1 - q^{-1}T_j) = 1 + (1 - q^{-1})\,T_j - q^{-1}\bigl((q - 1)T_j + q\bigr) = 0 ,
$$
we get $x_\lambda T_v y_\mu = 0$. Hence $x_\lambda T_v y_\mu \ne 0$ needs a $v$ that *separates*: the numbers of each row of $\lambda$ go to different rows of $\mu'$, that is, to different columns of $\mu$.

*Part 1.* If $v$ separates, each column of $\mu$ has at most $r$ numbers from the first $r$ rows of $\lambda$. So $\lambda_1 + \dots + \lambda_r \le \mu_1 + \dots + \mu_r$ for every $r$, which is written $\lambda \trianglelefteq \mu$. So $x_\lambda H_n y_\mu = 0$ unless $\lambda \trianglelefteq \mu$. With the anti-automorphism $T_u \mapsto T_{u^{-1}}$ also $y_\lambda H_n x_\mu = 0$ unless $\mu \trianglelefteq \lambda$. The product $e_\lambda e_\mu$ contains $x_\lambda(\dots)y_\mu$ and $y_\lambda(\dots)x_\mu$, so it is zero for $\lambda \ne \mu$.

If $\mu = \lambda$, all these inequalities are equalities. Then a minimal separating $v$ must put the $i$-th row of $\lambda$ into the first $\lambda_i$ columns, one number in each, in order. So $v = w$ is the only one, and $x_\lambda H_n y_\lambda = K\,x_\lambda T_w y_\lambda$. This gives $e_\lambda^2 = \alpha_\lambda e_\lambda$.

*Part 2.* Let $\tau$ be the coefficient of $1$. It is a trace, with $\tau(T_a T_b) = q^{\ell(a)}$ if $b = a^{-1}$ and $0$ otherwise. The permutation $w$ is increasing on the rows of $\lambda'$, and $w^{-1}$ on the rows of $\lambda$, so $w$ is minimal in its double coset. It separates, because two cells in one row are in different columns. So $\mathfrak S_\lambda \cap w\,\mathfrak S_{\lambda'}\,w^{-1} = 1$ and $\ell(uwv) = \ell(u) + \ell(w) + \ell(v)$. So
$$
  \tau(e_\lambda) = \sum_{u, v} (-q)^{-\ell(v)}\,\tau\bigl(T_w^{-1}\,T_{uwv}\bigr) .
$$
The element $T_w^{-1}$ is a combination of $T_a$ with $\ell(a) \le \ell(w)$. So only $b = uwv$ of length at most $\ell(w)$ contribute. This leaves $u = v = 1$, and the value is $\tau(T_w^{-1}T_w) = 1$.

*Part 3.* Let $A$ be the set of $a \in H_n$ with $a\,b\,y_\lambda = 0$ for all $b \in H_n$. It is a right ideal. We show
$$
  x_\lambda L_k \equiv q^{\,c_k}\, x_\lambda \pmod A ,
$$
where $c_k$ is the content of the cell number $k$. For $k = 1$ both sides are $x_\lambda$. We go along the rows.

One step to the right: if $k$ and $k + 1$ are in one row, then $x_\lambda g_k = s\,x_\lambda$. So $x_\lambda L_{k+1} = s\,x_\lambda L_k\,g_k \equiv s\,q^{c_k}\,x_\lambda g_k = q^{c_k + 1}x_\lambda$.

One step down: let the row before the cell $k$ have the numbers $t, t + 1, \dots, k - 1$, and let $m = k - t$ be its length. Put $D_i = g_{k-1}g_{k-2} \cdots g_{k-i}$ and $D_i^* = g_{k-i} \cdots g_{k-1}$, with $D_0 = 1$.

First,
$$
  \sum_{i=0}^m s^i\,x_\lambda D_i \in A . \qquad (1)
$$
For $x_\lambda$ is a left multiple of the sum of $T_u$ over the permutations of $\{1, \dots, k - 1\}$ that preserve the rows of $\lambda$. This sum times $\sum_i T_{k-1} \cdots T_{k-i}$ is the same kind of sum with $k$ added to the row before it. That row now has $m + 1$ numbers, so the partial sums exceed those of $\lambda$. By the vanishing rule the product with $H_n\,y_\lambda$ is zero. Here the rule and the count in part 1 are used for rows whose lengths need not decrease; they use only that the rows are intervals.

Multiply (1) on the right by $L_t$. For $i < m$ it commutes with $D_i$, and $x_\lambda L_t \equiv q^{c_t}x_\lambda$. For $i = m$ use $L_k = D_m L_t D_m^*$. With (1) again this gives
$$
  s^m\,x_\lambda L_k\,(D_m^*)^{-1} \equiv -q^{c_t}\sum_{i<m} s^i\,x_\lambda D_i \equiv q^{c_t}\,s^m\,x_\lambda D_m ,
$$
so $x_\lambda L_k \equiv q^{c_t}\,x_\lambda D_m D_m^*$. By $g_i^2 = (s - s^{-1})g_i + 1$,
$$
  D_m D_m^* = 1 + (s - s^{-1})\sum_{i=1}^m D_i D_{i-1}^* .
$$
By the braid relations $D_i D_{i-1}^* = g_{k-i} \cdots g_{k-2}\, g_{k-1}\, g_{k-2} \cdots g_{k-i}$. The first $i - 1$ letters act on $x_\lambda$ by $s$ each, so $x_\lambda D_i D_{i-1}^* = s^{i-1}x_\lambda D_i$. With (1),
$$
  x_\lambda D_m D_m^* = x_\lambda + (s - s^{-1})\,s^{-1}\sum_{i=1}^m s^i x_\lambda D_i \equiv \bigl(1 - (s - s^{-1})\,s^{-1}\bigr)\,x_\lambda = q^{-1}x_\lambda .
$$
So $x_\lambda L_k \equiv q^{c_t - 1}x_\lambda$, and $c_t - 1$ is the content of the first cell of the next row.

Since $A$ is a right ideal, $x_\lambda L_1 \cdots L_n \equiv q^{\sum c}\,x_\lambda$. The elements $L_1 \cdots L_n$ and $\sum_k L_k^{\pm1}$ are central, because $g_i$ commutes with $L_k$ for $k \ne i, i + 1$, with $L_iL_{i+1}$ and with $L_i + L_{i+1}$, and so with $L_i^{-1} + L_{i+1}^{-1}$. A central element $z$ with $x_\lambda z \equiv \zeta\,x_\lambda$ has $z\,e_\lambda = x_\lambda z\,T_w y_\lambda T_w^{-1} = \zeta\,e_\lambda$.

*Part 4.* If all $1 - s^k$ with $k \ne 0$ are units, the differences of two different powers of $q$ are units, and so are the sums $1 + q + \dots + q^{k-1}$. So $H_n$ is a [product of matrix algebras](#prop:hecke-semisimple-criterion), one for each partition of $n$, and the standard tableaux index a basis on which each $L_k$ acts by the power $q^c$ for the content $c$ of the cell $k$. Different standard tableaux have different sequences of contents. Let $p$ be the product of the factors $(L_k - q^d)/(q^{c_k} - q^d)$ over all $k$ and all $d \ne c_k$ with $|d| < n$; the $L_k$ commute. Then $p$ is $1$ on the basis vector of the tableau of $\lambda$ that is numbered along the rows, and $0$ on all others. So $p$ is a diagonal matrix unit, and $p\,H_n\,p = K\,p$. By part 3, $x_\lambda\,p \equiv x_\lambda$. Put $a = x_\lambda\,p$ and $b = p\,T_w y_\lambda T_w^{-1}$. Then $a\,b = e_\lambda$, and $b\,a = p\,(\dots)\,p = \alpha\,p$ for some $\alpha \in K$. So $e_\lambda^2 = a\,(b\,a)\,b = \alpha\,e_\lambda$. Apply the trace: $1 = \tau(a\,b) = \tau(b\,a) = \alpha\,\tau(p)$. So $\alpha$ is a unit, and $\alpha^{-1}e_\lambda$ and $p$ are equivalent idempotents.
