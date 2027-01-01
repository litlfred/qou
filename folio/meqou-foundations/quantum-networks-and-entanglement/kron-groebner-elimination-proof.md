*Item 1.* As a linear combination $d_0 f_i + c_{i0} f_0$ of two generators, $S(f_i, f_0)$ lies in $\langle f_0, f_1, \dots, f_n \rangle$, and the leading terms $-d_0 c_{i0}\varphi_0$ and $+c_{i0} d_0\varphi_0$ cancel in $R[\varphi_0, \varphi_1, \dots, \varphi_n, I_1, \dots, I_n]$. Splitting $d_0 = c_{0i} + \sum_{j \ne i} c_{0j}$ gives the degree identity
$$
d_0 d_i - c_{i0} c_{0i}
= c_{i0}(d_0 - c_{0i}) + d_0 \sum_{j \ne i} c_{ij}
= \sum_{j \ne i} \bigl(d_0 c_{ij} + c_{i0} c_{0j}\bigr)
$$
over $R$, without symmetry of $c$. Substituting this coefficient of $\varphi_i$ rewrites $S(f_i, f_0)$ as $\sum_{j \ne i}(d_0 c_{ij} + c_{i0} c_{0j})(\varphi_i - \varphi_j) - d_0 I_i$, in which $\varphi_0$ does not appear.

*Item 2.* Multiplying the identity of item 1 by $d_0^{-1} \in K$ replaces each cleared edge weight $d_0 c_{ij} + c_{i0} c_{0j}$ by $c_{ij} + c_{i0} c_{0j} / d_0$ and $-d_0 I_i$ by $-I_i$.

*Item 3.* At $n = 2$ with $c_{12} = 0$, $d_0 = c_1 + c_2$ and $c'_{12} = c_1 c_2 / (c_1 + c_2)$, whose inverse in $K$ is $(c_1 + c_2)/(c_1 c_2) = c_1^{-1} + c_2^{-1}$; over $R$, expanding $c_2(J_1 - c_1(\varphi_1 - \varphi_0)) + c_1(J_2 - c_2(\varphi_0 - \varphi_2)) + c_1(J_1 - J_2)$ cancels $\varphi_0$ and $J_2$. At $n = 3$, expanding $(y_b + y_c)(J_a - y_a(\varphi_a - \varphi_0)) - y_a(J_b - y_b(\varphi_b - \varphi_0)) - y_a(J_c - y_c(\varphi_c - \varphi_0)) + y_a(J_a + J_b + J_c)$ cancels $\varphi_0$, $J_b$ and $J_c$; under $y_a = s/y$, $y_b = s/z$, $y_c = s/x$ with $s = xy + yz + zx$, the denominator is $s(xz + xy + yz)/(xyz) = s^2/(xyz)$, so $y_a y_b / (y_a + y_b + y_c) = (s^2/(yz)) / (s^2/(xyz)) = x$.

*Item 4.* Applying $M$ on the left to $L_{UU}\varphi_U + L_{UB}\varphi_B = 0$ and using $M L_{UU} = 1$ gives $\varphi_U = -M L_{UB}\varphi_B$. Substituting into $I_B = L_{BB}\varphi_B + L_{BU}\varphi_U$ gives $(L_{BB} - L_{BU} M L_{UB})\varphi_B$.
