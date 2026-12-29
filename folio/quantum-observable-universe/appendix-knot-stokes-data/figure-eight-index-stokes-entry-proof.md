*Finiteness.* Let $s, u \in \mathbb{Z}$. By the [degree bound](#prop:tetrahedron-index-degree) the term $q^{-ab}F(a+s,b)F(b+u,a)$ starts at $q$-degree $\delta = \tfrac12\bigl(d(a+s,b) + d(b+u,a) + sb + ua\bigr)$ or later. The function $d$ is a quadratic on each of three cones. Checking the nine pairs of cones gives $a^2 + b^2 \le 8\delta + 20(s^2+u^2+1)$. So for fixed $s$ and $u$ each power of $q$ receives finitely many terms, and lattice shifts are allowed in all sums below.

*The recursion of $L_i$.* Let $M_i = \sum_{a,b} q^{-ab} F(a-i,b)\,F(b-1,a)$. Use the first recursion $F(m,e) = F(m+1,e) + q^{-m}F(m,e+1)$ of the [index](#prop:tetrahedron-index-triality). Applied to $F(a-i,b)$, with the shift $b \mapsto b-1$ in the second sum, it gives $L_i - L_{i-1} = q^i M_i$. Applied to $F(b-1,a)$, with the shift $a \mapsto a-1$, it gives $M_i - L_i = q\,M_{i+1}$. So
$$
  L_{i+1} - L_i = q^{i+1}M_{i+1} = q^i(M_i - L_i) = (L_i - L_{i-1}) - q^i L_i .
$$

*The same recursion for the right side.* The [figure-eight series](#prop:ggm-figure-eight-wronskian-all-indices) satisfy $y_{i+1} + y_{i-1} = (2 - q^i)y_i$ for $y = G^0$ and $y = G^1$. So $B_i = G^0_0 G^1_i + G^1_0 G^0_i$ satisfies it too.

*Columns of $F$.* Fix $K \ge 1$ and compute modulo $q^K$. Let $e \ge 0$ and $h_e = \sum_{l=1}^{e} q^l/(1 - q^l)$. From the definition and the degree bound, $F(m,e) \equiv 0$ for $m \ge K$ and $F(m,e) \equiv 1/(q)_e$ for $m \le -K$. The claim is that
$$
  \sum_{|m|<K} F(m,e) \equiv \frac{K - 2h_K + h_e}{(q)_e} . \tag{1}
$$
Let $w_e/(q)_e$ be the left side. Sum the second recursion $F(m,e) = q^e F(m-1,e) + F(m,e-1)$ over the window. The boundary terms are $q^e F(-K,e) \equiv q^e/(q)_e$ and $q^e F(K-1,e) \equiv 0$ for $e \ge 1$. So $w_e = w_{e-1} + q^e/(1 - q^e)$, that is, $w_e = w_0 + h_e$. To find $w_0$ take $e = K$. There $F(m,K) \equiv 0$ for $m \ge 1$, and for $0 \le c < K$ Euler's identity gives
$$
  F(-c,K) \equiv \frac{1}{(q)_K}\sum_{n \ge 0}\frac{(-1)^n q^{\,n(n+1)/2 + nc}}{(q)_n} = \frac{(q^{c+1};q)_\infty}{(q)_K} \equiv \frac{1}{(q)_c} .
$$
Since $1/(q)_l - 1/(q)_{l-1} = q^l/(q)_l$,
$$
  \sum_{c<K}\frac{1}{(q)_c} = \frac{K}{(q)_K} - \sum_{l=1}^{K}\frac{l\,q^l}{(q)_l} \equiv \frac{K - h_K}{(q)_K} .
$$
The last step is the derivative at $x = 1$ of Euler's identity $\sum_l x^l q^l/(q)_l = 1/(xq;q)_\infty$, reduced modulo $q^K$. So $w_K = K - h_K$ and $w_0 = K - 2h_K$, which is (1).

*Convolution.* Let $n \ge 2K$. If $m_1 + m_2 = -n$, then $m_1 \le -K$ or $m_2 \le -K$, and $F(m,e) \equiv 1/(q)_e$ at such an argument. The pairs with $|m_1| < K$, and those with $|m_2| < K$, each contribute (1) times $1/(q)_e$. There are $n - 2K + 1$ pairs with both arguments $\le -K$, and all other pairs vanish. So
$$
  \sum_{m_1+m_2=-n} F(m_1,e)\,F(m_2,e) \equiv \frac{n + 1 - 4h_K + 2h_e}{(q)_e^2} . \tag{2}
$$

*Large $i$.* Let $i \ge 2K$. The terms of $L_i$ with $b < 0$ start at $q$-degree $-ib/2 \ge K$ or later, since $d \ge 0$. For $b \ge 0$ the [symmetry](#prop:tetrahedron-index-triality) in terms of $F$ reads $F(b,a) = (-1)^b q^{\,b(b+1)/2 + ab} F(-a-b,b)$. So by (2) with $e = b$ and $n = i + b$,
$$
  L_i \equiv \sum_{b \ge 0}\frac{(-1)^b q^{\,b(b+1)/2}}{(q)_b^2}\,\bigl(i + b + 1 - 4h_K + 2h_b\bigr).
$$
On the other side $G^0_i \equiv 1$ and $G^1_i \equiv 2i + E_1$ with $E_1 \equiv 1 - 4h_K$, and $\sum_{j \le b}\tfrac{1+q^j}{1-q^j} = b + 2h_b$. So
$$
  B_i \equiv \sum_{b \ge 0}\frac{(-1)^b q^{\,b(b+1)/2}}{(q)_b^2}\,\bigl(2i + 2E_1 + 2b + 4h_b\bigr) \equiv 2L_i .
$$

*(b)* The difference $D_i = 2L_i - B_i$ satisfies $D_{i-1} = (2 - q^i)D_i - D_{i+1}$ and vanishes modulo $q^K$ for $i \ge 2K$. So it vanishes modulo $q^K$ for all $i \ge 0$. As $K$ is arbitrary, $D_i = 0$.

*(a)* For $i = 0$ this is $2L_0 = 2G^0_0G^1_0$. Also $L_0 = \sum q^{-ab}F(a,b)F(b,a) = \sum I(a,b)I(b,a)$. The definition of $S^+$ gives $S^+_{11} = G^0_0 G^1_0$.

*(c)* The recursions at $i = 0$ give $2L_{-1} = G^0_0G^1_{-1} + G^1_0G^0_{-1}$. The definition of $S^+$ gives $S^+_{12} = 2G^0_0G^1_0 - \tfrac12\bigl(G^0_0G^1_{-1} + G^1_0G^0_{-1}\bigr) = 2L_0 - L_{-1}$.

*(d)* $G^0_0 = 1 - q + O(q^2)$ and $G^1_0 = 1 - 7q + O(q^2)$, so the coefficient is $-8$. $\square$
