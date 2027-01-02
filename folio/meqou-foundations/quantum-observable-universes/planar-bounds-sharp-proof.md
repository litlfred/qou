One writes down the map. It uses the highest tensor, the coefficient of the lowest tensor, and powers of $\mathcal{F}$. The relation $1 + q^2 + \dots + q^{2N} = 0$ makes the sum that defines it close up at both ends.

**Relations.** Put $d = q - q^{-1}$. Induction on the number of factors gives
$$
  d\,(\mathcal{E}\mathcal{F} - \mathcal{F}\mathcal{E}) = K - K^{-1}, \qquad K\mathcal{F} = q^{-2}\,\mathcal{F}K . \tag{1}
$$
Next, $\mathcal{F}^{N+1} = 0$ on every $V^{\otimes m}$. Indeed, for $v = x \otimes e_0 + y \otimes e_1$ one has
$$
  \mathcal{F}^{s} v = \mathcal{F}^{s} x \otimes e_0 + \bigl(\mathcal{F}^{s} y + (1 + q^2 + \dots + q^{2s-2})\,\mathcal{F}^{s-1}K^{-1}x\bigr) \otimes e_1 \qquad (s \ge 1). \tag{2}
$$
For $s = N + 1$ the sum of powers of $q^2$ is zero, and the claim follows by induction on $m$. Multiplying the sum by $q^2 - 1$ one also sees that $q^{2(N+1)} = 1$.

**The map.** Let $t_n = e_0^{\otimes n}$, and let $\beta \colon V^{\otimes m} \to R$ be the coefficient of $e_1^{\otimes m}$. Then
$$
  \mathcal{E}t_n = 0, \quad K t_n = q^n t_n, \quad \beta \circ \mathcal{E} = 0, \quad \beta \circ K = q^{-m}\,\beta .
$$
Define
$$
  \Phi \colon V^{\otimes m} \to V^{\otimes n}, \qquad \Phi(x) = \sum_{j=0}^{N} \beta(\mathcal{F}^{j}x)\,\mathcal{F}^{N-j}t_n .
$$
The claim is that $\Phi$ commutes with $K$, $\mathcal{E}$ and $\mathcal{F}$ if
$$
  q^{2(n+1)} = 1 \quad \text{and} \quad q^{m+n+2} = 1 . \tag{3}
$$

*The operator $\mathcal{F}$.* In $\mathcal{F}\Phi(x) = \sum_j \beta(\mathcal{F}^jx)\,\mathcal{F}^{N+1-j}t_n$ the term $j = 0$ is zero, and in $\Phi(\mathcal{F}x) = \sum_j \beta(\mathcal{F}^{j+1}x)\,\mathcal{F}^{N-j}t_n$ the term $j = N$ is zero, because $\mathcal{F}^{N+1} = 0$. The other terms agree after a shift of $j$.

*The operator $K$.* By (1), $K$ multiplies $\mathcal{F}^{N-j}t_n$ by $q^{n-2(N-j)}$, and $\beta(\mathcal{F}^jKx) = q^{2j-m}\beta(\mathcal{F}^jx)$. The quotient of the two factors is $q^{m+n-2N} = q^{m+n+2}\,q^{-2(N+1)} = 1$.

*The operator $\mathcal{E}$.* Induction on $i$ with (1) gives, for $i \ge 0$,
$$
  d^2\,\mathcal{E}\mathcal{F}^{i+1}t_n = a_{n,i}\,\mathcal{F}^i t_n, \qquad d^2\,\beta(\mathcal{F}^{i+1}\mathcal{E}x) = a_{m,i}\,\beta(\mathcal{F}^ix),
$$
with the same scalars $a_{n,i} = (q^{i+1} - q^{-i-1})(q^{n-i} - q^{i-n})$. So
$$
  d^2\,\mathcal{E}\Phi(x) = \sum_{j=0}^{N-1} a_{n,N-1-j}\,\beta(\mathcal{F}^jx)\,\mathcal{F}^{N-1-j}t_n, \qquad
  d^2\,\Phi(\mathcal{E}x) = \sum_{j=0}^{N-1} a_{m,j}\,\beta(\mathcal{F}^{j}x)\,\mathcal{F}^{N-1-j}t_n .
$$
By (3) one has $q^{n+1} = q^{-n-1} = q^{m+1} = q^{-m-1}$. Call this element $a$. Then $a_{n,i} = -a\,(q^{i+1} - q^{-i-1})^2$, and the same holds for $a_{m,i}$. Let $c = q^{N+1} = q^{-N-1}$, so that $c^2 = 1$. For $i = N - 1 - j$ one has $q^{i+1} = c\,q^{-j-1}$ and $q^{-i-1} = c\,q^{j+1}$, so $(q^{i+1} - q^{-i-1})^2 = (q^{j+1} - q^{-j-1})^2$. Hence $a_{n,N-1-j} = a_{m,j}$, and $d^2\,\mathcal{E}\Phi(x) = d^2\,\Phi(\mathcal{E}x)$. Since $N \ge 1$, the element $q^2 - 1 = q\,d$ is not a zero divisor, and $\mathcal{E}\Phi = \Phi\mathcal{E}$.

**The map is not zero** if $n \ge N$. Since $\mathcal{F}e_1^{\otimes m} = 0$, only the term $j = 0$ contributes to $\Phi(e_1^{\otimes m}) = \mathcal{F}^N t_n$. For $1 \le s \le n$, formula (2) with $x = t_{n-1}$ and $y = 0$ shows that the second coordinate of $\mathcal{F}^s t_n$ is a unit times $(1 + q^2 + \dots + q^{2s-2})\,\mathcal{F}^{s-1}t_{n-1}$. If $\mathcal{F}^s t_n = 0$ with $s \le N$, then multiplying by $q^2 - 1$ gives $(q^{2s} - 1)\,\mathcal{F}^{s-1}t_{n-1} = 0$, so $\mathcal{F}^{s-1}t_{n-1} = 0$. After $s$ steps one would get $t_{n-s} = 0$, which is false because $R \neq 0$. So $\mathcal{F}^N t_n \neq 0$.

**Item 1.** Let $m = n = 2N + 1$. Then (3) holds, because both exponents are $4(N+1)$ and $q^{2(N+1)} = 1$. A planar map keeps the number of factors $e_0$ minus the number of factors $e_1$. This number is $-(2N+1)$ for $e_1^{\otimes (2N+1)}$, and it is $(2N+1) - 2N = 1$ for each term of the image $\mathcal{F}^N t_{2N+1} \neq 0$. So $\Phi$ is not planar.

**Item 2.** Let $m = N$ and $n = 2N + 1$. The exponents in (3) are $4(N+1)$ and $3(N+1)$, so (3) follows from $q^{N+1} = 1$. The map $\Phi$ is not zero because $n \ge N$.
