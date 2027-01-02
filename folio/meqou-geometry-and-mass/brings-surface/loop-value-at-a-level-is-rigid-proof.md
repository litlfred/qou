The idea is to differentiate $[n] = (q^n - q^{-n})/(q - q^{-1})$ in $q$, at a point where the numerator is zero.

*Step 1: the derivative.* Write $N = k + 2$. In the field of rational functions in $q$ over $K$, with $x = q + q^{-1}$,
$$
  (q - q^{-1})\,S_N(q + q^{-1}) = q^N - q^{-N} .
$$
Take the derivative in $q$ and put $q = \zeta$. There $S_N(\zeta + \zeta^{-1}) = [N] = 0$, because $\zeta^{2N} = 1$. The order of $\zeta$ is $2N$, so $\zeta^N = -1$. This gives
$$
  (\zeta - \zeta^{-1})\,(1 - \zeta^{-2})\,S_N'(\zeta + \zeta^{-1}) = N\zeta^{-1}(\zeta^N + \zeta^{-N}) = -2N\zeta^{-1} .
$$
Since $1 - \zeta^{-2} = \zeta^{-1}(\zeta - \zeta^{-1})$, and $\zeta \ne \pm1$ because $2N \ge 4$,
$$
  S_N'(\zeta + \zeta^{-1}) = -\frac{2N}{(\zeta - \zeta^{-1})^2} .
$$

*Step 2: the sum of squares.* We have
$$
  (\zeta - \zeta^{-1})^2 \sum_{j=0}^{k} [j+1]^2 = \sum_{j=1}^{N-1} (\zeta^j - \zeta^{-j})^2 = \sum_{j=0}^{N-1} \bigl(\zeta^{2j} + \zeta^{-2j} - 2\bigr) = -2N ,
$$
because $\zeta^2$ is a primitive root of unity of order $N \ge 2$, and the sum of all its powers is $0$. This is the same value as in step 1.

*Step 3: it is not zero.* A field that contains a primitive root of unity of order $2N$ has a characteristic that does not divide $2N$. So $2N \ne 0$ in $K$.

*Step 4: no deformation.* Let $\delta(h) = \delta_0 + D$, where $D$ has no constant term. Expanding the polynomial,
$$
  0 = S_N(\delta_0 + D) = S_N(\delta_0) + S_N'(\delta_0)\,D + D^2 R = D\,\bigl(S_N'(\delta_0) + D R\bigr)
$$
for some power series $R$. The second factor has the constant term $S_N'(\delta_0) \ne 0$, so it is invertible. Hence $D = 0$. $\square$
