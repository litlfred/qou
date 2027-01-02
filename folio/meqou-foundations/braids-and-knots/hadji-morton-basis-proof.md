We use the algebra $\mathcal{A}$ of the annulus with an arc, which is commutative, and the turn $a$.

*Three maps.* For $x \in \mathcal{C}$ let $l(x) \in \mathcal{A}$ be $x$ below the radial arc, and $r(x)$ be $x$ above it. Both are homomorphisms of algebras. For $y \in \mathcal{A}$ let $\mathrm{cl}(y) \in \mathcal{C}$ be the closure by a radial arc above everything. Then
$$
  \mathrm{cl}(y\,l(x)) = \mathrm{cl}(y)\,x , \qquad \mathrm{cl}(r(x)) = \bar\varphi(x) , \qquad \mathrm{cl}(1) = \delta .
$$
In the first case $x$ is below all arcs and can be moved away. In the second $x$ lies between the arc and the closing arc, so a circle goes around it.

*The elements $y_n$.* Take the closure of $x_{n+1}$ around the annulus, but let the first strand start at the inner point and the last one end at the outer point, and multiply by $s^{n}(1 + s^{-2} + \dots + s^{-2n})$. This is $y_n \in \mathcal{A}$; let $y_0 = 1$ and $y_{n} = 0$ for $n < 0$. The element $x_{n+1}$ is obtained from $x_n$ by the sum
$$
  (1 + s^{-2} + \dots + s^{-2n})\,x_{n+1} = (x_n \otimes 1) \sum_{i=0}^{n} s^{-i}\,\sigma_n^{-1} \sigma_{n-1}^{-1} \cdots \sigma_{n-i+1}^{-1} ,
$$
and the same holds with $s^{-1}$ and $\sigma^{-1}$ replaced by $s$ and $\sigma$, since $x_n$ and $x_{n+1}$ are fixed by the map $\sigma_i \mapsto \sigma_i^{-1}$, $s \mapsto s^{-1}$. In each sum we separate the last term, in which a strand passes all others. It gives $l(h_n)$ or $r(h_n)$. The rest is turned around the annulus and gives a multiple of $a\,y_{n-1}$. So (Hadji and Morton, Lemma 1.5; the sum with $\sigma$ gives the first equation, the sum with $\sigma^{-1}$ the second)
$$
  y_n = s^{-1} a\,y_{n-1} + l(h_n) = s\,a\,y_{n-1} + r(h_n) . \tag{1}
$$
For the strands in the other direction there are elements $y^*_n$ with
$$
  y^*_n = s\,a^{-1} y^*_{n-1} + l(h^*_n) = s^{-1} a^{-1} y^*_{n-1} + r(h^*_n) . \tag{2}
$$
In $\mathrm{cl}(y_n)$ one strand of $x_{n+1}$ is closed in the disc. The closing arc also passes the other $n$ strands. These crossings are absorbed by $x_{n+1}$ with the factor $s^{-n}$, which cancels the factor $s^n$ in $y_n$. So the sum for $x_{n+1}$ gives
$$
  \mathrm{cl}(y_n) = \kappa_n h_n , \quad \kappa_n = \delta + s^{-1} v\,(1 + s^{-2} + \dots + s^{-2(n-1)}) , \qquad
  \mathrm{cl}(y^*_n) = \kappa^*_n h^*_n , \quad \kappa^*_n = \delta + s v^{-1} (1 + s^{2} + \dots + s^{2(n-1)}) . \tag{3}
$$
From (1) we get $y_n = \sum_{k} s^{-k} a^k\,l(h_{n-k})$. We apply $\mathrm{cl}$ and compare with (3). This is the identity between the $h_n$ and the $t_k = \mathrm{cl}(a^k)$ on the page on the skein of the annulus.

*Part 2.* Let $N = k + \ell$, and number the rows and columns of the matrix by $0, \dots, N - 1$. Row $i$ is $h^*_{w_i - j}$ with $w_i = \mu_{k-i} + i$ for $i < k$, and $h_{w_i + j}$ with $w_i = \lambda_{i-k+1} - i$ for $i \ge k$. Put $F_i(j) = y^*_{w_i - j - 1}$ for $i < k$ and $F_i(j) = y_{w_i + j}$ for $i \ge k$. By (1) and (2)
$$
  l\text{-row } i:\ \epsilon_i \bigl(F_i(j) - s^{-1} a\,F_i(j-1)\bigr) , \qquad r\text{-row } i:\ s^{-2[i<k]}\,\epsilon_i \bigl(F_i(j) - s\,a\,F_i(j-1)\bigr) ,
$$
where $\epsilon_i = -s a^{-1}$ for $i < k$ and $\epsilon_i = 1$ for $i \ge k$. Consider $D(x) = \det\bigl(F_i(j) - x F_i(j-1)\bigr)$. We expand in the columns. If a column contributes its term with $F_i(j-1)$, then so must all columns before it, as otherwise two columns are equal. So $D(x) = \sum_{m=0}^{N} (-x)^m M_m$, where $M_m$ does not depend on $x$. Let $E_j$ be the determinant $D(s^{-1}a)$ with $F_i(j)$ in place of column $j$. The same argument gives $E_j = \sum_{m \le j} (-s^{-1}a)^m M_m$. Since $(s^2 - 1)\sum_{j=m}^{N-1} s^{2j} = s^{2N} - s^{2m}$, we have
$$
  D(s a) = s^{2N} D(s^{-1}a) - (s^2 - 1) \sum_{j=0}^{N-1} s^{2j} E_j . \tag{4}
$$
We multiply by $s^{-2k}\prod_i \epsilon_i$ and apply $\mathrm{cl}$. On the left we get $\bar\varphi(Q)$ for $Q = Q_{\lambda,\mu}$. The first term on the right gives $s^{2N-2k}\,\delta\,Q$. For $E_j$ we expand along column $j$. The other entries are in the image of $l$ and can be taken out. In row $i \ge k$ the entry $y_{w_i+j}$ gives $\kappa_{w_i+j}\,h_{w_i+j}$. In row $i < k$ the entry is $-s a^{-1} y^*_{w_i - j - 1} = l(h^*_{w_i-j}) - y^*_{w_i-j}$ and gives $(\delta - \kappa^*_{w_i-j})\,h^*_{w_i-j}$. Now
$$
  (s^2 - 1)\,s^{2j}\kappa_{w+j} = s v^{-1} s^{2j} - s v\,s^{-2w} , \qquad
  (s^2 - 1)\,s^{2j}(\delta - \kappa^*_{w-j}) = s v^{-1} s^{2j} - s v^{-1} s^{2w} .
$$
For the first we used $(s^2 - 1)\delta = s(v^{-1} - v)$. Every term depends on the row only or on the column only, and the sum over the entries of a fixed row or column times their cofactors is $Q$. (For negative indices both sides are multiplied by $h = 0$.) So
$$
  \bar\varphi(Q) = s^{-2k}\Bigl( s^{2N}\delta - s v^{-1} \sum_{j=0}^{N-1} s^{2j} + s v \sum_{i \ge k} s^{-2 w_i} + s v^{-1} \sum_{i < k} s^{2 w_i} \Bigr)\,Q .
$$
We sum the geometric series in each row of $\lambda$ and $\mu$, and find that the factor is $e_{\mu,\lambda}$. The result for $\varphi$ follows in the same way with the closing arc below, where $l$ and $r$ change places and $s, v$ are replaced by $s^{-1}, v^{-1}$.

*Spanning.* The $t_j$ generate $\mathcal{C}$. This is the paragraph on generators in the proof on the page on the skein of the annulus, and it does not use the present page. The $t_j$ are polynomials in the $h_n$, $h^*_n$ by the identity above. So the monomials in the $h_n$, $h^*_n$ span $\mathcal{C}$. Give $h_n$ and $h^*_n$ the degree $n$. In the determinant $Q_{\lambda,\mu}$ the terms of highest degree are those of the two blocks on the diagonal: a permutation $\pi$ gives the degree $\sum_{i \ge k}(w_i + \pi(i)) + \sum_{i<k}(w_i - \pi(i))$, which is largest if $\pi$ maps $\{0, \dots, k-1\}$ to itself. The two blocks are the determinants of Jacobi and Trudi. So
$$
  Q_{\lambda,\mu} = s_\mu(h^*)\,s_\lambda(h) + \text{terms of lower degree} .
$$
The Schur functions are a basis of the ring of symmetric functions over $\mathbb{Z}$. By induction on the degree, in the polynomial ring $\mathbb{Z}[h_n, h^*_n]$ the formal determinants $Q_{\lambda,\mu}$ are a basis over $\mathbb{Z}$. Hence they span $\mathcal{C}$.

*Independence over a universal ring.* Let $U'$ be the subring of $\mathbb{Q}(s, v)$ generated by $s^{\pm1}$, $v^{\pm1}$, $\delta = (v^{-1} - v)/(s - s^{-1})$ and all $[n]^{-1}$. The eigenvalues $e_{\lambda,\mu}$ are different for different pairs, because the coefficients of $v^{-1}$ and $v$ give the number of cells of each content, and this determines a partition. If $\sum c_{\lambda,\mu} Q_{\lambda,\mu} = 0$ over $U'$, we apply the product of $\varphi - e$ over the other eigenvalues in the sum and get $c\,Q_{\lambda,\mu} = 0$ with $c$ a non-zero multiple of $c_{\lambda,\mu}$. It remains to see that this is impossible.

We fill the hole of the annulus. This gives a homomorphism from $\mathcal{C}$ to the skein of the plane, and the Homfly polynomial gives a value in $\mathbb{Q}(s, v)$ for every diagram in the plane. By the sum for $x_{n+1}$ the value of $h_n$ and of $h^*_n$ is
$$
  \prod_{i=0}^{n-1} \frac{v^{-1}s^{i} - v s^{-i}}{s^{i+1} - s^{-i-1}} .
$$
Put $v = s^m$ with a large $m$. As a Laurent series in $s$ this starts with $(-1)^n s^{n^2 - nm}$ for $0 \le n \le m$. A permutation $\pi$ gives a term of order $\sum_i (n_i^2 - m\,n_i)$ in the determinant, where $n_i = w_i \pm \pi(i) \ge 0$ are the indices. For large $m$ the order is smallest if $\sum_i n_i$ is largest, so $\pi$ preserves the two blocks. Among these $\sum_i n_i^2$ is smallest only for the identity, because $w_i$ decreases strictly for $i \ge k$ and increases strictly for $i < k$. So the value of $Q_{\lambda,\mu}$ is not zero; it starts with $\pm 1$ times a power of $s$. A non-zero $c \in U'$ remains non-zero at $v = s^m$ for all large $m$. So $c\,Q_{\lambda,\mu} \ne 0$.

*Parts 1 and 3.* The skein over $R$ is obtained from the one over $U'$ by a change of rings, if we map $s$, $v$, $\delta$ to the given elements; the $x_n$ go to the $x_n$, because they are unique. This is possible: $U'$ is the quotient of $\mathbb{Z}[s^{\pm1}, v^{\pm1}, \delta]$ by the relation between $\delta$, $s$ and $v$, with the inverses of the $[n]$. So the $Q_{\lambda,\mu}$ are a basis over every $R$. They are also a basis of the polynomial ring $R[h_n, h^*_n]$, and the map from this ring to $\mathcal{C}$ carries one basis to the other.

*Part 4.* By the above there are integers $d$ with $Q_{\lambda,\mu} Q_{\lambda',\mu'} = \sum d_{\alpha,\beta}\,Q_{\alpha,\beta}$ in $\mathbb{Z}[h_n, h^*_n]$. Map $h_n$ to the character of the $n$-th symmetric power of the standard representation of $\mathrm{GL}_N(\mathbb{C})$, and $h^*_n$ to the character of its dual. If $N$ is at least the sum of the numbers of parts of $\alpha$ and $\beta$, then $Q_{\alpha,\beta}$ becomes the irreducible character with highest weight $(\alpha, 0, \dots, 0, -\beta)$ \cite{koike1989}. For large $N$ this holds for all terms, and the characters are different. So $d_{\alpha,\beta}$ is the multiplicity of an irreducible representation in a tensor product.
