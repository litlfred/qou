*Proof.* By [the theorem for degree two](#thm:crossing-is-a-phase-times-five-tiles), for one pair with $a$, $b$, $n$,
$$
  \frac{\{a+1\}\cdots\{a+n\}\,\{b+1\}\cdots\{b+n\}}{\{1\}\cdots\{n\}} = q^{\,(a+b)n + n(n+1)/2}\,(p)_{a+n}(p)_{b+n}\,f(a)f(b)f(n) .
$$
So the tiles agree, and only the powers of $q$ have to be compared. Since $p^{ab} = q^{-2ab}$, the claim is
$$
  \sum_c x'_c y'_c + \sum_{i<j} \bigl( n_{ij}^2 + (a_{ij} + b_{ij})\,n_{ij} + n_{ij} s_{ij} + 2 a_{ij} b_{ij} \bigr) = C .
$$

*One stage.* Take the pairs $(k-1,k), \ldots, (1,k)$ and write $n_i = n_{ik}$. After the pass of $(i,k)$ we have $a_{ik} = x_k - \sum_{c \ge i} n_c$ and $b_{ik} = y_i - n_i$, and the states in between have changed to $x_c + n_c$ and $y_c - n_c$. With $n = \sum_c n_c$ and $B = \sum_{c<k} y_c$, the sum of the terms of this stage is
$$
  2 x_k B - n\,(x_k + B - n) + \sum_{i<j<k} y_i x_j - \sum_{i<j<k} (y_i - n_i)(x_j + n_j) .
$$
This is proved by induction, adding one pair after the other. Both sides change by the same polynomial.

*All stages.* After the first stage $x_k$ and $y_k$ have their final values $x_k - n$ and $y_k + n$. The other stages are a crossing of degree $k - 1$ with the states $x_c + n_c$ and $y_c - n_c$. Its exponent is known by induction on $k$. The crossing keeps $\sum_c x_c$ and $\sum_c y_c$. Adding the two parts gives $C$.

*The text after the statement.* If $z \ge 0$ then $(p)_z f(z) = 1$, and if $z < 0$ and $m \ge 0$ then $f(z) = f(z-m) = 0$. So $(p)_z\,f(z) \cdot f(z-m) f(m) = f(z-m) f(m)$ for all $z$ and $m$, and the tiles of a state cancel between two passes that follow each other. For $x_1$ and $y_k$ nothing is left, as no pass lowers them. The formula for $4C$ is an identity of polynomials in the charges of the four regions. It is proved by induction on $k$. $\square$
