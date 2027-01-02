Let $R$ be a commutative ring, $\delta \in R$, and let $e_1, e_2$ in an $R$-algebra satisfy the Temperley–Lieb relations $e_i^2 = \delta e_i$, $e_1 e_2 e_1 = e_1$, $e_2 e_1 e_2 = e_2$. For $\alpha, \beta \in R$ put $\sigma_i = \alpha + \beta e_i$. Then:

1. $\sigma_1\sigma_2\sigma_1 - \sigma_2\sigma_1\sigma_2 = \beta(\alpha^2 + \delta\alpha\beta + \beta^2)(e_1 - e_2)$;
2. if $\beta$ is a unit and $e_1 - e_2$ is not killed by any non-zero scalar (true in the standard $2 \times 2$ representation $e_1 = \begin{pmatrix}\delta & 1\\ 0 & 0\end{pmatrix}$, $e_2 = \begin{pmatrix}0 & 0\\ 1 & \delta\end{pmatrix}$), then $\sigma_1, \sigma_2$ satisfy the braid relation if and only if $u = \alpha/\beta$ satisfies $u^2 + \delta u + 1 = 0$;
3. for such $u$, the element $\sigma = u + e$ is invertible with inverse $u^{-1} + e$, and $\sigma - \sigma^{-1} = u - u^{-1}$, whose square is $\delta^2 - 4$;
4. hence, in a faithful algebra (the map from $R$ is injective, as in the standard representation), $\sigma = \sigma^{-1}$ forces $\delta^2 = 4$, and over a reduced ring in such an algebra the converse holds: a braiding is its own inverse exactly where $\delta^2 = 4$, which over a domain means the branch points $\delta = \pm 2$;
5. over $\mathbb{R}$ with $\delta = -(q + q^{-1})$ and $q > 1$, the discriminant is $(q - q^{-1})^2 > 0$.

So a braiding on Temperley–Lieb with loop value $\delta$ is the same thing as a root of the loop quadratic of [the vacuum extension](#prop:vacuum-loop-extension), and the two roots give the two chiralities $\sigma$ and $\sigma^{-1}$. The classical case over $\mathbb{C}$ is \cite{kauffman1987} (Prop. 2.5 and p. 405, $\sigma = A + A^{-1}e$); the classification of braidings on trivalent categories is \cite{morrison-peters-snyder2017}, §8. The result here holds over any commutative ring and needs no square root of $q$.

Item 5 is a statement about the real evaluation only: the discriminant is positive, but it is a square in a subring only when $q - q^{-1}$ lies in that subring.
