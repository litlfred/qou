The element $H$ is a product of two factors, and each factor is already symmetric under $q \mapsto q^{-1}$. That is the whole reason $H$ is. Write $h = q - q^{-1}$, so that $H(q) = [2]_q\,(1 - h^2\alpha)$ with $[2]_q = q + q^{-1}$.

*Item 1.* The bar involution exchanges $q$ and $q^{-1}$. It fixes their sum $[2]_q$ and negates their difference $h$. A sign change disappears on squaring, so $h^2$ is fixed too, and $\alpha$ does not involve $q$ at all. Both factors of $H$ are fixed, so $H(q^{-1}) = H(q)$.

The same fact can be seen in the Laurent expansion. Since $[2]_q h^2 = q^3 + q^{-3} - q - q^{-1}$,

$$
H(q) = (1 + \alpha)(q + q^{-1}) - \alpha\,(q^3 + q^{-3}).
$$

Only the symmetric combinations $q^k + q^{-k}$ occur, which is what bar-invariance means term by term. The odd modes $q^k - q^{-k}$, where a bar-antisymmetric quantity such as the $\mathfrak{Q}_\beta$ residue lives, are absent.

*Item 2.* The special values come from the same two factors. At $q = \pm 1$ we have $q = q^{-1}$, so $h = 0$ and the correction factor $1 - h^2\alpha$ is $1$. Then $H(\pm 1) = [2]_{\pm 1} = \pm 2$. At $\zeta_4 = i$ it is the other factor that matters: $i^{-1} = -i$, so $[2]_{\zeta_4} = 0$ and $H(\zeta_4) = 0$, whatever $\alpha$ is. $\square$
