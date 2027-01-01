Let $R$ be a commutative ring, and let $q \in R^\times$ be an invertible [aether deformation parameter](#meqou-foundations:def:aether-parameter) with balanced quantum integers $[m]_q \in R$, quantum factorials $[m]_q! \in R$, division-free $U_q(\mathfrak{sl}_3)$ Weyl quantum dimension $\dim_q W_{(a,b)} \in R$, mass-chain step $\hbar_q = 1 - q^{-1}$, and multiplicative formal-group glide $G_q(x, y) = x + y - x y$.

1. (Cleared one-loop electroweak beta coefficients from the chiral hypercharge register.) *On the anomaly-free first-generation matter register fixed by [one neutral lepton](#prop:neutral-lepton-fixes-charges) [@baez-huerta2010] together with Yukawa-invariant scalar hypercharge $y_H^2 = 9 y_Q^2 = 9$, where $y_f = 6Y_f$ is the cleared hypercharge in the normalisation $Q = T_3 + Y$ (so $Y_H = \tfrac12$, $Y_{Q_L} = \tfrac16$), define over $R$ the cleared one-loop beta polynomials $30 b_1(N_{\mathrm{gen}}, N_H) = 40 N_{\mathrm{gen}} + 3 N_H$, $6 b_2(N_{\mathrm{gen}}, N_H) = -44 + 8 N_{\mathrm{gen}} + N_H$, $30 b_2(N_{\mathrm{gen}}, N_H) = 5\bigl(6 b_2(N_{\mathrm{gen}}, N_H)\bigr)$, and $18 b_{\mathrm{EM}}(N_{\mathrm{gen}}, N_H) = 30 b_1(N_{\mathrm{gen}}, N_H) + 3\bigl(6 b_2(N_{\mathrm{gen}}, N_H)\bigr)$ [@georgi-quinn-weinberg1974]. At three chiral generations and one complex Higgs doublet $(N_{\mathrm{gen}}, N_H) = (3, 1)$, these cleared slopes evaluate over $R$ to*
   $$
     30 b_1(3, 1) = 123, \qquad
     6 b_2(3, 1) = -19, \qquad
     30 b_1(3, 1) - 30 b_2(3, 1) = 218, \qquad
     18 b_{\mathrm{EM}}(3, 1) = 66,
   $$
   *corresponding over $\mathbb{Q}$ to $b_1 = 41/10$, $b_2 = -19/6$, $b_1 - b_2 = 109/15$, and $b_{\mathrm{EM}} = 11/3$.*

2. (Cleared Georgi--Quinn--Weinberg running identities from the trace-normalized ultraviolet boundary.) *For any elements $\alpha_U^{-1}, \alpha_1^{-1}, \alpha_2^{-1}, \alpha_{\mathrm{EM}}^{-1}, s_W^2, t \in R$ satisfying the cleared one-loop evolution laws $10 \alpha_1^{-1} = 10 \alpha_U^{-1} + 41 t$, $6 \alpha_2^{-1} = 6 \alpha_U^{-1} - 19 t$, and $3 \alpha_{\mathrm{EM}}^{-1} = 5 \alpha_1^{-1} + 3 \alpha_2^{-1}$ downward from [the categorical Weinberg-angle boundary](#meqou-standard-model:conj:weinberg-angle-categorical) [@georgi-quinn-weinberg1974], the inverse electromagnetic coupling satisfies $6 \alpha_{\mathrm{EM}}^{-1} = 16 \alpha_U^{-1} + 22 t$; whenever $3 \alpha_{\mathrm{EM}}^{-1} = 8 \alpha_U^{-1} + 11 t$ and $\alpha_{\mathrm{EM}}^{-1} s_W^2 = \alpha_2^{-1}$, the cleared weak mixing observable satisfies*
   $$
     24 \alpha_{\mathrm{EM}}^{-1} s_W^2 = 9 \alpha_{\mathrm{EM}}^{-1} - 109 t
     \qquad\text{and}\qquad
     24 \alpha_{\mathrm{EM}}^{-1}(1 - s_W^2) = 15 \alpha_{\mathrm{EM}}^{-1} + 109 t.
   $$

3. (Unique minimal non-singlet rank-two split-bundle channel without dimension input.) *Inside tensor powers of the split fundamental strand bundle $V_2 \oplus W_3^*$ over $U_q(\mathfrak{sl}_2) \times U_q(\mathfrak{sl}_3)$ [@wenzl1988; @kassel1995], write $k_{\min}(n, a, b) = (n - 1) + 2 a + b$ for the minimal tensor degree realizing the irreducible summand $V_n \otimes W_{(a,b)}$. For every triple $(n, a, b) \in \mathbb{N}^3$ with non-singlet spin or weak-isospin multiplicity $n \ge 2$ and two-body $U_q(\mathfrak{sl}_3)$ Dynkin rank $a + b \ge 2$, the realizing degree satisfies $k_{\min}(n, a, b) \ge 3$, with equality $k_{\min}(n, a, b) = 3$ if and only if $(n, a, b) = (2, 0, 2)$, selecting the symmetric antiquark channel $V_2 \otimes \operatorname{Sym}_q^2(W_3^*)$ without assuming classical dimension twelve.*

4. (Division-free quantum-dimension decompositions and formal-group tangent ultraviolet gap.) *On the unique minimal channel $(n, a, b) = (2, 0, 2)$, the division-free quantum dimension and the first-step formal-group tangent ultraviolet cutoff $1 + G_q(0, \hbar_q) = 2 - q^{-1}$ satisfy over $R$ the exact identities*
   $$
     [2]_q \dim_q W_{(0,2)} = [3]_q [4]_q = [2]_q + [4]_q + [6]_q, \qquad
     [4]_q! = [2]_q!\,\bigl([3]_q [4]_q\bigr), \qquad
     q - \bigl(1 + G_q(0, \hbar_q)\bigr) = q \hbar_q^2.
   $$
