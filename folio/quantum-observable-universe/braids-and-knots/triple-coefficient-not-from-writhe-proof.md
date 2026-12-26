Two words with equal writhe and different $\mu$ are enough for item 2, and item 1 supplies them.

*Item 1.* The writhes are sums of signs. The empty word fixes $x_2$, whose image is $1 + X_2$, and $\sigma_0\sigma_1^{-1}$ sends $x_2$ to $x_1$, whose image is $1 + X_1$; both have no term of degree $2$ or $3$. For $\beta$ the reduced word is $x_1x_3x_1^{-1}x_3^{-1}\,x_2\,x_3x_1x_3^{-1}x_1^{-1}$ (`artinBraid_relations_and_borromean_commutator`). The commutator maps to $1 + (X_1X_3 - X_3X_1) + \cdots$, where the dots have degree at least $3$, so conjugation changes $1 + X_2$ only by

$$
  (X_1X_3 - X_3X_1)X_2 - X_2(X_1X_3 - X_3X_1)
$$

up to degree $3$. There is no term of degree $2$, and the coefficient of $X_1X_3X_2$ is $1$. The word $(\sigma_1\sigma_0^{-1})^3$ is $\beta^{-1}$, which conjugates by the inverse commutator to this order and gives $-1$. Lean carries out the expansion modulo degree $4$ over $\mathbb{Z}$ (`derived_writhe_and_magnusMuBar123_values`).

*Item 2.* A function of $w$ takes the same value on $\beta$ and on the empty word, since both have writhe $0$. But $\mu$ takes the values $1$ and $0$, and so does $\mu - \operatorname{sign}(w)$, because $\operatorname{sign}(0) = 0$.
