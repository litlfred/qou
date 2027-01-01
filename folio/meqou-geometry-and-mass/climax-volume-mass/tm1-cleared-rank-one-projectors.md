*Let $R$ be a commutative ring, and form the quadratic-Gaussian extension $R[\sigma, i]/(\sigma^2 - 6, i^2 + 1)$ equipped with the involution fixing $\sigma$ and sending $i \mapsto -i$. For $t_1, t_2 \in R$, set $z = t_1 + i t_2$, $|z|^2 = t_1^2 + t_2^2$, $D = 1 + |z|^2$, $N = 1 - |z|^2$, and $S = 6 D^2$. Let $\Pi_1, \Pi_2, \Pi_3 \in M_3(R[\sigma, i])$ be the denominator-cleared matrices corresponding to $S\,|c_1\rangle\langle c_1|$, $S\,|u_2\rangle\langle u_2|$, $S\,|u_3\rangle\langle u_3|$ with*

$$
  c_1 = \tfrac{1}{\sqrt 6}(2, -1, -1), \qquad
  c_2 = \tfrac{1}{\sqrt 3}(1, 1, 1), \qquad
  c_3 = \tfrac{1}{\sqrt 2}(0, -1, 1),
$$
$$
  u_2 = \tfrac{1}{D}\bigl(N c_2 - 2\bar z\,c_3\bigr), \qquad
  u_3 = \tfrac{1}{D}\bigl(2z\,c_2 + N c_3\bigr),
$$

*with rows and columns indexed by $0, 1, 2$. Then:*

1. *$\Pi_1 + \Pi_2 + \Pi_3 = S \cdot I_3$; each $\Pi_k$ is Hermitian with $\operatorname{tr}(\Pi_k) = S$ and $\Pi_k^2 = S\,\Pi_k$; and $\Pi_j \Pi_k = 0$ for all $j \neq k$.*
2. *$(\Pi_3)_{00} = 8|z|^2$, $3(\Pi_2)_{00} = S - 3(\Pi_3)_{00}$, and $3(S - (\Pi_3)_{00})(\Pi_2)_{00} = (S - 3(\Pi_3)_{00})(S - (\Pi_3)_{00})$.*
3. *$(\Pi_3)_{22} - (\Pi_3)_{11} = 8\sigma\,t_1 N$.*
4. *The off-diagonal product $(\Pi_2)_{01}(\Pi_3)_{10}$ has zero $i$-component and $\sigma i$-component equal to $4 t_2 N D^2$. At $t_1 = 0$, this component $J_{\sigma i}(0, t_2)$ satisfies the cleared identity*
   $$
     36 \cdot 6\,J_{\sigma i}(0, t_2)^2 \;=\; 2\,(8 t_2^2)\,\bigl(S_0 - 3(8 t_2^2)\bigr)\,S_0^2,
     \qquad S_0 = 6(1 + t_2^2)^2.
   $$
5. *If $R$ is strictly linearly ordered and $h \in R$ satisfies $0 < h^2$ and $3h^2 < 2$, then with cleared denominator $\Delta = 3(2 - h^2) > 0$, the $\mathrm{TM}_1$ numerator $\nu_1 = 2 - 3h^2$ and the $\mathrm{TM}_2$ numerator $\nu_2 = 2$ satisfy $\nu_2 - \nu_1 = 3h^2$, $0 < \nu_1$, $3\nu_1 < \Delta$ (below $\tfrac13$), and $\Delta < 3\nu_2$ (above $\tfrac13$).*

> **Scope.** $z$ is a free parameter, so nothing here predicts an angle. Any relation fixing $2 s_{13}^2 = h^2$ (with $h = q - q^{-1}$ as the intended reading) is assumed and not derived.
