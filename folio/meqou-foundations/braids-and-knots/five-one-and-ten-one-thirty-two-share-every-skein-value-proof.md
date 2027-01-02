By the first Markov move $P(xy) = P(yx)$. We use the following rules for $x$ on the same strands as $\sigma_i$:
$$
  P(x\,\sigma_i^{-2}) = u^2\, P(x) - u z\, P(x\,\sigma_i^{-1}) , \qquad
  P(x\,\sigma_i) = u^{-2}\, P(x\,\sigma_i^{-1}) + u^{-1} z\, P(x) . \tag{1}
$$
Both are the exchange of a crossing. By $P(xy) = P(yx)$ the letter may stand at any place in the word. Let $e = u^2 d - u z$. For $x$ on $m$ strands, (1) and the other two properties give
$$
  P(x\,\sigma_m^{-2}) = e\, P(x) , \qquad z\, e = u\,(u^2 - 1 - z^2) . \tag{2}
$$

**Two strands.** Let $p_k = P(\sigma_1^{-k})$. Then $p_1 = c$ and $p_2 = e\,c$, and $p_{k+2} = u^2 p_k - u z\, p_{k+1}$ by (1). With (2)
$$
  p_3 = u^2 c - u z e\, c = u^2\, (2 - u^2 + z^2)\, c , \qquad
  p_5 = u^2 p_3 - u z\, (u^2 p_2 - u z\, p_3) = u^2 (1 + z^2)\, p_3 - u^3 z e\, c .
$$
So $p_5 = u^4 \bigl( (1 + z^2)(2 - u^2 + z^2) - (u^2 - 1 - z^2) \bigr)\, c$, and this is the value in the statement.

In the same way, $P(x\,\sigma_i^2) = u^{-2} P(x) + u^{-1} z\, P(x\,\sigma_i)$ gives $P(\sigma_1^2) = (u^{-2} d + u^{-1} z)\, c$. For $y = P(\sigma_1^3)$ we get
$$
  y = u^{-2} c + u^{-1} z\, P(\sigma_1^2) = u^{-4}\, (2u^2 - 1 + u^2 z^2)\, c . \tag{3}
$$

**Three strands.** Let $\eta = \sigma_1^3\, \sigma_2^{-1}\, \sigma_1^{-2}\, \sigma_2^{-1}$ and $H = P(\eta)$. We use (1) for $\sigma_1^{-2}$. The first term has $P(\sigma_1^3\, \sigma_2^{-2}) = e\,y$. In the second term $\sigma_2^{-1} \sigma_1^{-1} \sigma_2^{-1} = \sigma_1^{-1} \sigma_2^{-1} \sigma_1^{-1}$, and $P(\sigma_1^2\, \sigma_2^{-1}\, \sigma_1^{-1}) = P(\sigma_1\, \sigma_2^{-1}) = P(\sigma_1) = c$. So
$$
  H = u^2 e\, y - u z\, c . \tag{4}
$$
Next, $P(\sigma_2\, \eta) = P(\sigma_1^3\, \sigma_2^{-1}\, \sigma_1^{-2}) = P(\sigma_1\, \sigma_2^{-1}) = c$. From (1) for the two letters $\sigma_2^{-1}$ at the end of $\eta\,\sigma_2^{-1}$ we get $P(\eta\,\sigma_2^{-1}) = u^2 c - u z H$. Again by (1)
$$
  P(\eta\,\sigma_2^{-2}) = u^2 H - u z\, P(\eta\,\sigma_2^{-1}) = u^2 (1 + z^2)\, H - u^3 z\, c . \tag{5}
$$

**Four strands.** We have $\beta = \eta\, \sigma_3^{-1}\, \sigma_2\, \sigma_3^{-2}$. By (1)
$$
  P(\beta) = u^2\, P(\eta\,\sigma_3^{-1}\sigma_2) - u z\, P(\eta\,\sigma_3^{-1}\sigma_2\,\sigma_3^{-1}) .
$$
The first value is $P(\sigma_2\,\eta\,\sigma_3^{-1}) = P(\sigma_2\,\eta) = c$. In the second we exchange $\sigma_2$ by (1). Since $\sigma_3^{-1}\sigma_2^{-1}\sigma_3^{-1} = \sigma_2^{-1}\sigma_3^{-1}\sigma_2^{-1}$, it is
$$
  u^{-2}\, P(\eta\,\sigma_2^{-1}\sigma_3^{-1}\sigma_2^{-1}) + u^{-1} z\, P(\eta\,\sigma_3^{-2})
  = u^{-2}\, P(\eta\,\sigma_2^{-2}) + u^{-1} z e\, H .
$$
By (5) and (2) this is $(1 + z^2) H - u z\, c + (u^2 - 1 - z^2) H = u^2 H - u z\, c$. Hence
$$
  P(\beta) = u^2 (1 + z^2)\, c - u^3 z\, H .
$$
From (4), (2) and (3), $u^3 z H = u^6 (u^2 - 1 - z^2)\, y - u^4 z^2\, c = u^2 (u^2 - 1 - z^2)(2u^2 - 1 + u^2 z^2)\, c - u^4 z^2\, c$. So
$$
  P(\beta) = \Bigl( u^2 (1 + z^2) + u^4 z^2 - u^2 (u^2 - 1 - z^2)(2u^2 - 1 + u^2 z^2) \Bigr)\, c
  = u^4 \bigl( 3 - 2u^2 + (4 - u^2) z^2 + z^4 \bigr)\, c .
$$

**The closed traces.** Let $\sigma(e_i \otimes e_i) = q\, e_i \otimes e_i$, and $\sigma(e_i \otimes e_j) = e_j \otimes e_i$ for $i < j$, and $\sigma(e_i \otimes e_j) = e_j \otimes e_i + (q - q^{-1})\, e_i \otimes e_j$ for $i > j$, with $0 \le i, j < N$. Give the state $e_i$ the weight $q^{N-1-2i}$ in the trace. This trace is invariant under conjugation. A stabilisation with $\sigma_m^{\pm 1}$ multiplies it by $q^{\pm N}$, and a free strand multiplies it by $[N]$. So the product with $u^{-w}$ has the first and the third property. The second property follows from $\sigma_i - \sigma_i^{-1} = q - q^{-1}$, and $z\,d = q^N - q^{-N}$. $\square$
