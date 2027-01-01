Let $R$ be a :refterm[commutative ring]{#meqou-annexes:commutative-ring} (hereafter the base :refterm[ring]{#meqou-annexes:ring} $R$). Fix sector strand ranks $r_V, r_W \in \mathbb{N}$, geometric-prefix cutoff $M \in \mathbb{N}$, degree cutoff $K \in \mathbb{N}$ satisfying $3 \le K$, equation count $m \in \mathbb{N}$, and product length $N \in \mathbb{N}$. Let $q, \bar{q} \in R$ be strand deformation weights ([aether deformation parameter](#meqou-foundations:def:aether-parameter)), $t, t_{\mathrm{inv}} \in R$ be grading elements satisfying $t\,t_{\mathrm{inv}} = 1$, $p, x \in R$ be Gaussian base and expansion elements, $u \in R$ be a loop-step variable, $z, z_{\mathrm{inv}} \in R$ be loop-twist elements satisfying $z\,z_{\mathrm{inv}} = 1$, $k_{\mathrm{step}}, m_{\mathrm{step}} \in R$ be finite-difference arguments, and $\Theta_{A_4}, \Theta_{A_4^*}, e_A, e_B \in R$ be level-$5$ lattice-theta and cusp elements satisfying $\Theta_{A_4} = e_A + 25 e_B$ and $\Theta_{A_4^*} = e_A + 5 e_B$. Then the following four algebraic identities hold \cite{bring1786,edge1978,polishchuk-positselski2005}:

1. *Universal $(r_V, r_W)$ Koszul Hilbert inversion and $(q, \bar{q})$-character specialization.* For any $n \in \mathbb{N}$ and $w \in R$, define the exterior Hilbert :refterm[polynomial]{#meqou-annexes:polynomial} $H_\Lambda(n; w) := (1 + w)^n \in R$, the degree-$M$ symmetric geometric prefix $S_M(n; w) := \bigl(\sum_{j=0}^M w^j\bigr)^n \in R$, and the weighted strand character $\chi_{r_V, r_W}(q, \bar{q}; w) := (1 + q w)^{r_V}(1 + \bar{q} w)^{r_W} \in R$. Then

   $$
   H_\Lambda(r_V + r_W; -t)\,S_M(r_V + r_W; t) = (1 - t^{M+1})^{r_V + r_W}, \qquad H_\Lambda(r_V + r_W; t)\,S_M(r_V + r_W; -t) = \bigl(1 - (-t)^{M+1}\bigr)^{r_V + r_W},
   $$

   together with the sector factorizations $H_\Lambda(r_V + r_W; t) = H_\Lambda(r_V; t)\,H_\Lambda(r_W; t)$ and $S_M(r_V + r_W; t) = S_M(r_V; t)\,S_M(r_W; t)$, the undeformed specialization $\chi_{r_V, r_W}(1, 1; t) = H_\Lambda(r_V + r_W; t)$, and the evaluation $\chi_{r_V, r_W}(q, \bar{q}; -1) = (1 - q)^{r_V}(1 - \bar{q})^{r_W}$.

2. *Three-strand Poincaré factorization, all-degree Bring coefficient lock, and genus-$4$ complete-intersection uniqueness.* For any $w \in R$, define the three-strand Poincaré polynomial $H_{H_3}(w) := (1 + w)(1 + w + w^2) \in R$ and, for $n \in \mathbb{N}$, the $n$-factor symmetric Poincaré polynomial $H_{S_n}(w) := \prod_{j=0}^{n-1}\bigl(\sum_{i=0}^j w^i\bigr) \in R$. Define $b : \mathbb{N} \to \mathbb{N}$ by $b_0 := 1$, $b_1 := 4$, and $b_k := 6k - 3$ for every integer $k \ge 2$, matching the graded section dimensions of :refterm[Bring's surface]{#meqou-foundations:brings-surface} ([Bring's surface](#meqou-foundations:def:brings-surface)), and define the cleared complete-intersection curve genus invariant $G_{\mathrm{CI}}(n) := 4 + n!\bigl(n(n - 1) - 4\bigr) \in \mathbb{Z}$ for $n \in \mathbb{N}$. Then:
   - $H_{H_3}(t) = 1 + 2t + 2t^2 + t^3$, $(1 - t)^3 H_{H_3}(t) = (1 - t)(1 - t^2)(1 - t^3)$, $H_{S_3}(t) = H_{H_3}(t)$, $t^3 H_{H_3}(t_{\mathrm{inv}}) = H_{H_3}(t)$, and $H_{H_3}(1_R) = 6$;
   - casting the natural numbers $b_k$, $6K + 3$, and $6K - 3$ into $R$,

     $$
     (1 - t)^2 \sum_{k=0}^K b_k t^k = H_{H_3}(t) - (6K + 3) t^{K+1} + (6K - 3) t^{K+2};
     $$

   - $(1 - t)^m H_{S_m}(t) = \prod_{j=0}^{m-1}(1 - t^{j+1})$ and $H_{S_m}(1_R) = m!$ in $R$;
   - in $\mathbb{Z}$, one has $G_{\mathrm{CI}}(1) = 0$, $G_{\mathrm{CI}}(2) = 0$, $G_{\mathrm{CI}}(3) = 16$, $G_{\mathrm{CI}}(4) = 196$, and $G_{\mathrm{CI}}(5) = 1924$; for every $n \in \mathbb{N}$ with $4 \le n$ one has $196 \le G_{\mathrm{CI}}(n)$, and for every $n \in \mathbb{N}$ with $1 \le n$ one has both $G_{\mathrm{CI}}(n) = 16 \iff n = 3$ and $0 < G_{\mathrm{CI}}(n) \iff 3 \le n$.

3. *Gaussian $p$-binomial expansion, loop super-Koszul Jacobi prefix cancellation, and rational-versus-quadratic difference boundary.* Define the Gaussian polynomial $\binom{n}{k}_p \in R$ recursively for $n, k \in \mathbb{N}$ by $\binom{n}{0}_p := 1$, $\binom{0}{k+1}_p := 0$, and $\binom{n+1}{k+1}_p := \binom{n}{k+1}_p + p^{n-k}\binom{n}{k}_p$ (with truncated natural subtraction $n - k = 0$ when $n \le k$, where $\binom{n}{k}_p = 0$ for $n < k$), write $\tau(k) := \lfloor k(k - 1)/2 \rfloor \in \mathbb{N}$ for natural-number division by $2$ (so $\tau(0) = \tau(1) = 0$ and $\tau(k) = k(k - 1)/2$), and define for $L \in \mathbb{N}$ the loop super-Koszul prefix

   $$
   \mathcal{L}_L(u, z, z_{\mathrm{inv}}) := \prod_{n=0}^{L-1} \bigl(1 - u^{2(n+1)}\bigr)\bigl(1 + z u^{2n+1}\bigr)\bigl(1 + z_{\mathrm{inv}} u^{2n+1}\bigr) \in R.
   $$

   Then:
   - $\prod_{j=0}^{N-1}(1 + x p^j) = \sum_{k=0}^N p^{\tau(k)} \binom{N}{k}_p x^k$;
   - $\mathcal{L}_1(u, z, z_{\mathrm{inv}}) = 1 + u(z + z_{\mathrm{inv}}) - u^3(z + z_{\mathrm{inv}} + u)$, there exists $R_2 \in R$ such that $\mathcal{L}_2(u, z, z_{\mathrm{inv}}) = 1 + u(z + z_{\mathrm{inv}}) + u^4(z^2 + z_{\mathrm{inv}}^2) + u^5 R_2$, and there exists $R_3 \in R$ such that $\mathcal{L}_3(u, z, z_{\mathrm{inv}}) = 1 + u(z + z_{\mathrm{inv}}) + u^4(z^2 + z_{\mathrm{inv}}^2) + u^7 R_3$;
   - in $R$, $\bigl(6(k_{\mathrm{step}} + 1) - 3\bigr) - (6 k_{\mathrm{step}} - 3) = 6$, $\bigl(6(k_{\mathrm{step}} + 2) - 3\bigr) - 2\bigl(6(k_{\mathrm{step}} + 1) - 3\bigr) + (6 k_{\mathrm{step}} - 3) = 0$, $(m_{\mathrm{step}} + 1)^2 - m_{\mathrm{step}}^2 = 2 m_{\mathrm{step}} + 1$, and $(m_{\mathrm{step}} + 2)^2 - 2(m_{\mathrm{step}} + 1)^2 + m_{\mathrm{step}}^2 = 2$.

4. *Level-$5$ $A_4 / A_4^*$ cusp elimination and Eisenstein cubic discriminant.* In $R$,

   $$
   \Theta_{A_4} - \Theta_{A_4^*} = 20 e_B, \qquad 5 \Theta_{A_4^*} - \Theta_{A_4} = 4 e_A, \qquad (-4)\cdot 5^3 - 27\cdot (-10)^2 = -2\cdot 40^2.
   $$
