The idea is to bound each dimension from above and then to see that there is no room for a strict inequality. The Hecke algebra ties the coordinates of a tensor in the $\lambda$-part of $V^{\otimes n}$ to each other so tightly that only one coordinate for each semistandard tableau is free. So $\dim V_\lambda$ is at most the number $K_\lambda$ of semistandard tableaux of shape $\lambda$ with entries in $\{1, \dots, N\}$. Both the dimensions and the numbers $K_\lambda$ add up, with the multiplicities $\dim S^\lambda$, to $N^n$, so the bound is attained for every $\lambda$. The product formula is then a statement about counting tableaux.

*Setting.* A tensor $x \in V^{\otimes n}$ is a function on words $w = w_1 \cdots w_n$ in the letters $1, \dots, N$. The $R$-matrix acts by
$$
  (\sigma_i x)(w) =
  \begin{cases}
    q\, x(w) & w_i = w_{i+1}, \\
    x(s_i w) + (q - q^{-1})\, x(w) & w_i < w_{i+1}, \\
    x(s_i w) & w_i > w_{i+1},
  \end{cases}
$$
where $s_i w$ is $w$ with the letters in positions $i$ and $i+1$ exchanged. Let $f^\lambda = \dim S^\lambda$ be the number of standard tableaux of shape $\lambda$, let $E^\lambda_{TS} \in H_n(q)$ be the matrix units of the [seminormal representations](#prop:hoefsmit-seminormal-form), whose construction uses only that $q$ is not a root of unity; fix a standard tableau $b$ of shape $\lambda$, and realise $V_\lambda$ as $M_\lambda = E^\lambda_{bb} V^{\otimes n}$, as in the proof of the duality. For $x \in M_\lambda$ and a standard tableau $T$ put $x_T = E^\lambda_{Tb}\, x$. Then $x_b = x$, and $\sigma_i$ acts on the $x_T$ by the seminormal matrix:
$$
  \sigma_i\, x_T = a(\delta)\, x_T + (\text{a multiple of } x_{s_i T}), \qquad
  a(\delta) = \frac{q - q^{-1}}{1 - q^{-2\delta}},
$$
where $\delta$ is the content of the box of $i+1$ in $T$ minus the content of the box of $i$ (never $0$, since consecutive entries do not lie on one diagonal), and the second term is absent when $i$ and $i + 1$ share a row or a column of $T$, so that $s_i T$ is not standard.

*Step 1: the values at weakly decreasing words determine $x$.* Suppose every $x_T$ vanishes at all weakly decreasing words. If $w_i < w_{i+1}$, put $u = s_i w$. Then $u_i > u_{i+1}$, so $x_T(w) = (\sigma_i x_T)(u)$, and this is a combination of the values $x_S(u)$. The word $u$ is closer to weakly decreasing: $\sum_k k\, u_k < \sum_k k\, w_k$. By induction on this sum every $x_T(w)$ is zero, so $x = x_b = 0$.

*Step 2: only some pairs $(w, T)$ matter.* Let $w$ be weakly decreasing with $w_i = w_{i+1}$. Reading $\sigma_i x_T$ at $w$ in the two ways gives
$$
  (q - a(\delta))\, x_T(w) = (\text{a multiple of } x_{s_i T}(w)).
$$
Because $q$ is not a root of unity, $a(\delta) = q$ holds only for $\delta = 1$. Suppose the box of $i + 1$ is not in a later column of $T$ than the box of $i$. Then it lies in a lower row, since entries increase along rows and columns, so $\delta < 0$, and $x_T(w)$ is a multiple of $x_{s_i T}(w)$, or zero if $s_i T$ is not standard. Going from $T$ to $s_i T$ moves the larger entry $i+1$ to the later column, so the sum over the boxes of entry times column index grows. After finitely many such moves one reaches zero or a tableau $T$ with the property
$$
  w_i = w_{i+1} \implies i + 1 \text{ sits in a later column of } T \text{ than } i. \tag{$*$}
$$
So $x$ is determined by the values $x_T(w)$ at the pairs $(w, T)$ with $w$ weakly decreasing and $(*)$.

*Step 3: these pairs are semistandard tableaux.* Given such a pair, write the letter $w_k$ in the box of $T$ that contains $k$. The letters weakly decrease along rows. They strictly decrease down columns: if two boxes of a column contained the same letter, all the entries of $T$ between theirs would carry this letter too, and by $(*)$ the column index would increase from each to the next. Different pairs give different fillings, since $T$ is read back by numbering the boxes in order of decreasing letter, and from left to right among equal letters. Replacing each letter $e$ by $N + 1 - e$ gives a semistandard tableau. Hence $\dim M_\lambda \le K_\lambda$.

*Step 4: a generating function for tableaux.* Let $s_\lambda(x_1, \dots, x_N) = \sum_T \prod_{\square} x_{T(\square)}$, the sum over the fillings of step 3, so that $s_\lambda(1, \dots, 1) = K_\lambda$. For exponents $\alpha_1 < \dots < \alpha_N$ let $a_\alpha = \det(x_i^{\alpha_j})$, and let $\alpha(\lambda)$ be the sequence of the numbers $\beta_i = \lambda_i + N - i$ in increasing order. Then, when $\lambda$ has at most $N$ rows,
$$
  a_{\alpha(\lambda)} = a_{\alpha(\varnothing)}\, s_\lambda .
$$
This follows by induction on $N$, because both sides satisfy the same recursion. In a filling the boxes with the lowest letter are the ends of the rows, at most one in each column; removing them leaves a filling, with one letter fewer, of a shape $\nu$ with $\lambda_1 \ge \nu_1 \ge \lambda_2 \ge \nu_2 \ge \cdots \ge \lambda_N$, and every filling of every such $\nu$ arises once. So $s_\lambda(x_1, \dots, x_N) = \sum_\nu x_1^{|\lambda| - |\nu|} s_\nu(x_2, \dots, x_N)$. In the determinant, subtract $x_1^{\alpha_j - \alpha_{j-1}}$ times column $j - 1$ from column $j$, for $j = N, \dots, 2$. The first row becomes $(x_1^{\alpha_1}, 0, \dots, 0)$, and in the row of $x_i$ the entry becomes
$$
  x_i^{\alpha_{j-1}} \bigl(x_i^{m} - x_1^{m}\bigr) = (x_i - x_1) \sum_{k=0}^{m-1} x_1^{m-1-k}\, x_i^{\alpha_{j-1}+k}, \qquad m = \alpha_j - \alpha_{j-1}.
$$
Expanding along the first row and then in each column, with $\alpha = \alpha(\lambda)$, the exponents that occur in $x_2, \dots, x_N$ are the sequences $\alpha(\nu)$ for the same shapes $\nu$, and
$$
  a_{\alpha(\lambda)}(x_1, \dots, x_N) = \prod_{i>1}(x_i - x_1)\, \sum_\nu x_1^{|\lambda| - |\nu|}\, a_{\alpha(\nu)}(x_2, \dots, x_N).
$$
For $\lambda = \varnothing$ this is $a_{\alpha(\varnothing)}(x_1, \dots, x_N) = \prod_{i>1}(x_i - x_1)\, a_{\alpha(\varnothing)}(x_2, \dots, x_N)$, and the two recursions agree.

*Step 5: the total.* One has $a_\alpha \cdot (x_1 + \dots + x_N) = \sum_j a_{\alpha + e_j}$, where $e_j$ raises $\alpha_j$ by $1$: expand the determinant over permutations, and multiply each monomial by the variables one at a time. A term with two equal exponents is $0$, and the others are exactly the ways to add a box to $\lambda$ within $N$ rows. By step 4, after cancelling the nonzero polynomial $a_{\alpha(\varnothing)}$, $s_\lambda \cdot (x_1 + \dots + x_N)$ is the sum of the $s_\mu$ over the shapes $\mu$ obtained from $\lambda$ by adding a box; a shape with more than $N$ rows has $s_\mu = 0$, since a column would need more than $N$ letters. Starting from the empty shape and adding $n$ boxes in all ways gives $(x_1 + \dots + x_N)^n = \sum_{\lambda \vdash n} f^\lambda s_\lambda$, since a standard tableau is an order in which to add the boxes. At $x_i = 1$ this is $\sum_\lambda f^\lambda K_\lambda = N^n$. The decomposition $V^{\otimes n} \cong \bigoplus_\lambda M_\lambda \otimes S^\lambda$ gives $\sum_\lambda f^\lambda \dim M_\lambda = N^n$ as well. Every $f^\lambda$ is positive and $\dim M_\lambda \le K_\lambda$, so $\dim M_\lambda = K_\lambda$ for every $\lambda$.

*Step 6: the product formula.* If $\lambda$ has more than $N$ rows, $K_\lambda = 0$, and the box in row $N + 1$ of the first column has content $-N$, so the product is $0$ too. Otherwise put $x_i = Q^{i-1}$ in step 4. Then $a_\alpha$ is a Vandermonde determinant in the numbers $Q^{\alpha_j}$, and
$$
  s_\lambda(1, Q, \dots, Q^{N-1}) = \prod_{i < j} \frac{Q^{\beta_i} - Q^{\beta_j}}{Q^{N-i} - Q^{N-j}} .
$$
Dividing each factor above and below by $Q - 1$ and setting $Q = 1$ gives $K_\lambda = \prod_{i<j} (\beta_i - \beta_j)/(j - i)$. It remains to recognise the hooks. The hook length of the box in row $i$ and column $t$ is $\lambda_i - t + \lambda'_t - i + 1$, where $\lambda'_t$ is the length of column $t$. Along row $i$ these are $\lambda_i$ different numbers between $1$ and $\beta_i$. None of them is a difference $\beta_i - \beta_j$ with $j > i$: equality would mean $\lambda_j + \lambda'_t + 1 = j + t$, but the left side is at least $j + t + 1$ if $\lambda_j \ge t$ and at most $j + t - 1$ if $\lambda_j < t$. The $N - i$ differences and the $\lambda_i$ hook lengths together therefore fill $\{1, \dots, \beta_i\}$, so $\prod_{j > i} (\beta_i - \beta_j) \prod_{t} h(i,t) = \beta_i!$. Since $\prod_{i<j} (j - i) = \prod_i (N - i)!$,
$$
  K_\lambda = \prod_{i=1}^{N} \frac{\beta_i!}{(N - i)!\, \prod_t h(i, t)}
  = \prod_{i=1}^{N} \prod_{t=1}^{\lambda_i} \frac{N + t - i}{h(i,t)},
$$
and $t - i$ is the content of the box in row $i$ and column $t$.

*Step 7: commutative rings.* Write $[k]_q = q^{k-1} + q^{k-3} + \cdots + q^{1-k}$ and $[-k]_q = -[k]_q$. The hypothesis of (ii) says that $[k]_q$ is a unit for $1 \le |k| \le n$. The matrix units exist over $R$ by [the seminormal splitting](#prop:hecke-semisimple-criterion), and $a(\delta) = q^{\delta}/[\delta]_q$. Step 1 divides by nothing. Step 2 divides only by
$$
  q - a(\delta) = \frac{q\,[\delta]_q - q^{\delta}}{[\delta]_q} = \frac{[\delta - 1]_q}{[\delta]_q}
$$
for $\delta < 0$. Two contents in a diagram with $n$ boxes differ by at most $n - 1$, so $1 \le |\delta| \le n - 1$ and $|\delta - 1| \le n$, and this is a unit. Hence, over $R$ as well, reading off the values $x_T(w)$ at the pairs of step 3 is an injective map $M_\lambda \to R^{K_\lambda}$ on $M_\lambda = E^\lambda_{bb} V^{\otimes n}$. Take the direct sum of these maps over all $\lambda$, each repeated $f^\lambda$ times:
$$
  V^{\otimes n} \cong \bigoplus_\lambda M_\lambda^{f^\lambda} \longrightarrow \bigoplus_\lambda \bigl(R^{K_\lambda}\bigr)^{f^\lambda} .
$$
Both sides are free of rank $N^n$, by the count in step 5. The hypotheses pass to the field $R/\mathfrak{m}$ for every maximal ideal $\mathfrak{m}$, and the map reduces to the same map there. It is injective between spaces of equal finite dimension, so it is bijective. A map between free modules of finite rank $N^n$ that is bijective modulo every maximal ideal has a determinant outside every maximal ideal, that is, a unit, and is bijective. So each of its summands $M_\lambda \to R^{K_\lambda}$ is bijective, and $M_\lambda$ is free of rank $K_\lambda$. $\square$
