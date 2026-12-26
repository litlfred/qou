The whole proposition rests on one observation: the Jackson weight at a grid point is exactly the gap to the next grid point. Indeed $t_{k+1} = r\,t_k$, so
$$
  (r-1)\,t_k = t_{k+1} - t_k .
$$

*Part 1.* Suppose $t_0 \ne 0$, $r \ne 0$ and $r \ne 1$. Then every $t_k = t_0 r^k$ is nonzero, so the denominator $(r-1)t_k$ of $D_r^{+}F(t_k)$ is nonzero and it cancels against the weight:
$$
  D_r^{+}F(t_k)\,(r-1)\,t_k = F(r t_k) - F(t_k) = F(t_{k+1}) - F(t_k).
$$
Summing over $k < N$ telescopes to $F(t_N) - F(t_0)$; formally this is an induction on $N$ that adds one such term at each step. The backward rule works the same way on the shifted grid $r t_0, r^2 t_0, \ldots, r^N t_0$. There $(1 - r^{-1}) \ne 0$ because $r \ne 1$, and the backward neighbour of $r^{k+1}t_0$ is $r^{-1} \cdot r^{k+1} t_0 = t_k$, so the term at $r^{k+1}t_0$ is $F(t_{k+1}) - F(t_k)$, and the sum is again $F(t_N) - F(t_0)$. The third identity is the second one applied with starting point $r^{-1}t_0$ and $N+1$ terms: the shifted grid then starts at $t_0$ and ends at $r^{-1}t_0 \cdot r^{N+1} = t_N$, and the lower endpoint is $r^{-1}t_0$.

*Part 2.* For $r \ne 0$ the backward weight is a fixed multiple of the forward one, $(1 - r^{-1})\,t_k = r^{-1}(r-1)\,t_k$, that is $\Delta_- = r^{-1}\Delta_+$. Pulling the constant $r^{-1}$ out of the finite sum gives $I^{-}_{t_0,N}(f) = r^{-1} I^{+}_{t_0,N}(f)$, whatever $f$ is.

*Part 3.* With $r \ne 0, 1$ and $x \ne 0$, in each rule the three derivatives share one nonzero denominator, $(r-1)x$ for $D_r^+$ and $(1-r^{-1})x$ for $D_r^-$, so it suffices to compare numerators. Adding and subtracting $F(rx)G(x)$,
$$
  F(rx)G(rx) - F(x)G(x) = \bigl(F(rx) - F(x)\bigr)G(x) + F(rx)\bigl(G(rx) - G(x)\bigr),
$$
and dividing by $(r-1)x$ gives the first rule. Adding and subtracting $F(x)G(rx)$ instead gives the second form. The backward rule is the same computation with $r^{-1}x$ in place of $rx$ and denominator $(1-r^{-1})x$, splitting through $F(r^{-1}x)G(x)$.

*Part 4.* Here nothing is divided. The product rule is the numerator identity of part 3 with $q$ in place of $r$, valid in any commutative ring. Additivity and compatibility with constants are immediate from the definition. For a monomial, $(qx)^n - x^n = (q^n - 1)x^n$. For the composite with $y \mapsto y^m$, the point is that rescaling commutes with taking $m$-th powers: $(qx)^m = q^m x^m$, so $f\bigl((qx)^m\bigr) - f(x^m) = f(q^m x^m) - f(x^m)$, which is $\delta_{q^m}f$ evaluated at $x^m$.

*Part 5.* The composite is $y \mapsto y^4$, so by the monomial rule $\delta_2(f \circ g)(1) = 2^4 - 1 = 15$. On the other side $g(1) = 1$ and $\delta_2(y \mapsto y^2)(1) = 2^2 - 1 = 3$, so the product is $9$. The correct value $15$ is what part 4 predicts with $m = 2$: $\delta_{2^2}f(1) = 4^2 - 1 = 15$. So a composition rule must rescale $q$, and a rule that only multiplies the two differences is false.
