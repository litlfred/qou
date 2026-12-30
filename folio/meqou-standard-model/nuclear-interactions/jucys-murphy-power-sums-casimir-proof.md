*(a)* Let $x \in R$ be a unit. Then $D_k(x + x^{-1}) = x^k + x^{-k}$: this is true for $k = 0, 1$, and $(x + x^{-1})(x^{k+1} + x^{-k-1}) - (x^k + x^{-k}) = x^{k+2} + x^{-k-2}$ gives the induction step. With $x = q^{a-b+1}$,
$$
  q^{k(a+b-1)}\,D_k(C_{a-b}) = q^{k(a+b-1)}\bigl(q^{k(a-b+1)} + q^{-k(a-b+1)}\bigr) = q^{2ka} + q^{2k(b-1)} .
$$
The contents of the first row are $0, 1, \dots, a-1$, and those of the second row are $-1, 0, \dots, b-2$. The two geometric sums are
$$
  (q^{2k} - 1)\sum_{t=0}^{a-1} q^{2kt} = q^{2ka} - 1, \qquad (q^{2k} - 1)\sum_{t=0}^{b-1} q^{2k(t-1)} = q^{2k(b-1)} - q^{-2k} .
$$
Add them, and then add $1 + q^{-2k}$. The result is $q^{2ka} + q^{2k(b-1)}$.

*(b)* Let $n = a + b = a' + b'$. Subtract (a) for $\mu$ from (a) for $\lambda$:
$$
  (q^{2k} - 1)\,\bigl(J_k(\lambda) - J_k(\mu)\bigr) = q^{k(n-1)}\,\bigl(D_k(C_{a-b}) - D_k(C_{a'-b'})\bigr) .
$$
Here $q^{2k} - 1 \ne 0$ and $q^{k(n-1)}$ is a unit. In an integral domain one side is zero if and only if the other is, which gives the claim. $\square$
