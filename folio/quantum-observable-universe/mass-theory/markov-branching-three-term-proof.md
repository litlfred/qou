The weights are given in closed form, $y_{(n-k,k)} = [n-2k+1]_q/[2]_q^{\,n}$. So coherence with the inclusion $H_n(q) \subset H_{n+1}(q)$ is a statement about $q$-integers alone. Adding a box moves one level down the tower, which multiplies the denominator by $[2]_q$. It also shifts the row difference by $\pm 1$, which moves the numerator to its two neighbours. The three-term recursion says exactly that the two neighbours add up to $[2]_q$ times the middle term.

**Reduction to the recursion.** Fix a two-row shape $(n-k,k)$ and set $m = n - 2k$, so that the parent weight is $[m+1]_q/[2]_q^{\,n}$. Adding a box to the first row gives $(n+1-k,k)$, whose row difference is $m+1$, so its weight is $[m+2]_q/[2]_q^{\,n+1}$. Adding a box to the second row gives $(n-k,k+1)$, whose weight is $[m]_q/[2]_q^{\,n+1}$. Multiplying the coherence identity
$$
  \frac{[m+2]_q}{[2]_q^{\,n+1}} + \frac{[m]_q}{[2]_q^{\,n+1}} = \frac{[m+1]_q}{[2]_q^{\,n}}
$$
by $[2]_q^{\,n+1}$ turns it into $[m+2]_q + [m]_q = [2]_q\,[m+1]_q$. Since $[2]_q \neq 0$, the converse also holds: dividing the recursion by $[2]_q^{\,n+1}$ gives back the coherence identity. So the two statements are equivalent, level by level and shape by shape. One edge case needs no separate treatment. When $n = 2k$ the second child $(k,k+1)$ is not a Young diagram, but then $m = 0$ and its formal weight is $[0]_q = 0$, so the identity reads $y_{(k+1,k)} = y_{(k,k)}$, which is the true branching rule for that shape.

**The recursion.** Write $r$ for the inverse of $q$, so $qr = 1$ and $[j]_q = (q^j - r^j)/(q - r)$. Put $X = q^m$ and $Y = r^m$. The numerators of $[m+2]_q$, $[m]_q$ and $[m+1]_q$ are then $Xq^2 - Yr^2$, $X - Y$ and $Xq - Yr$, all over the same denominator $q - r$. Expanding the right-hand side,
$$
  (q + r)(Xq - Yr) = Xq^2 + X\,qr - Y\,qr - Yr^2 = Xq^2 + X - Y - Yr^2 ,
$$
where the middle step uses $qr = 1$ twice. This is the sum of the first two numerators. The common denominator cancels and $q + r = [2]_q$, so $[m+2]_q + [m]_q = [2]_q[m+1]_q$. The computation uses only the ring axioms and $qr = 1$. It uses no positivity and no representation theory, and it holds for every integer $m$.

**Where $[2]_q \neq 0$ is used.** The polynomial identity holds for every $q$, but the weights divide by $[2]_q^{\,n}$. If $q + r = 0$ then $q^2 = -qr = -1$. No ordered field contains such a $q$, and for real $q > 0$ we have $[2]_q = q + q^{-1} \ge 2$. Over $\mathbb{C}$ with $q = \pm i$ the weights are undefined and the coherence statement has no content. So the proposition is a statement about the tower at real positive $q$, and the hypothesis $[2]_q \neq 0$ is the only one it needs.

Coherence at every level and for every shape is therefore the single identity of the second step, applied with $m = n - 2k$. ∎
