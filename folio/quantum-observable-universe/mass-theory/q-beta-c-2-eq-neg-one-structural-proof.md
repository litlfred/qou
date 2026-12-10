*Proof.* The point is that the $N{=}2$ factor is already a function of the ladder variable: $b^2\hbar_q^4$ is the square of $u_{\text{ladder}} = b\,\hbar_q^2$. Once the $N{=}2$ correction is taken to be the factor $1 - b^2\hbar_q^4$, matching it with the ladder product leaves no freedom in $c_2$. This proof is conditional on that identification of the $N{=}2$ correction, which the statement records is not derived here.

Expanding the square,

$$
1 - b^2 \cdot \hbar_q^4
\;=\; 1 - (b \cdot \hbar_q^2)^2
\;=\; 1 - u_{\text{ladder}}^2 ,
$$

a polynomial identity in any commutative ring containing $b$ and $\hbar_q$.

In the ladder product $\prod_{k \ge 2}(1 + c_k\,u_{\text{ladder}}^k)$, the only factor that contributes to order $u_{\text{ladder}}^2$ is the $k = 2$ factor, since every other factor starts at $u_{\text{ladder}}^3$ or higher. Rewriting $1 - u_{\text{ladder}}^2 = 1 + (-1)\,u_{\text{ladder}}^2$ matches the $k = 2$ ladder factor $1 + c_2\,u_{\text{ladder}}^2$ at $c_2 = -1$ identically in any commutative ring, with no reference to a value of $q$; whenever $u_{\text{ladder}}^2$ is a non-zero-divisor (as in a polynomial ring in $b$ and $\hbar_q$ over an integral domain), the difference $(c_2 + 1)\,u_{\text{ladder}}^2 = 0$ uniquely forces $c_2 = -1$. $\blacksquare$
