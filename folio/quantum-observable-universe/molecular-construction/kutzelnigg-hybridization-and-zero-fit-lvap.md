Let $R$ be a commutative ring and let $q, q^{-1} \in R$ satisfy $q q^{-1} = 1$. Write $h_A = q - q^{-1}$, $[2]_q = q + q^{-1}$, $[3]_q = q^2 + 1 + q^{-2}$, $D_{H_3}(q) = q^4 + 4 q^2 + 1$, and $W_{\mathrm{std}}(q) = (q^2 + 1)^2$.

1. (*$H_3(q)$ Wedderburn cancellation and cleared water latent-heat scaling.*) *The three-strand Plancherel--Wedderburn numerators satisfy $q^2 + W_{\mathrm{std}}(q) + q^2 = D_{H_3}(q)$, $q^2([3]_q + 3) = D_{H_3}(q)$, and $q^2 [2]_q^2 = W_{\mathrm{std}}(q)$. Whenever $E_{\mathrm{Ry}}, E_{\mathrm{mol}}, E_{\mathrm{cov},0} \in R$ satisfy $[2]_q^2 E_{\mathrm{mol}} = 2 E_{\mathrm{Ry}}$ and $([3]_q + 3) E_{\mathrm{cov},0} = 2 E_{\mathrm{Ry}}$, the factor $[2]_q^2$ cancels identically to yield $D_{H_3}(q)\,E_{\mathrm{cov},0} = W_{\mathrm{std}}(q)\,E_{\mathrm{mol}}$. For an $AX_{4-m}E_m$ valence shell with $4 - m$ single-bond [domain weights](#prop:symmetric-block-domain-weight) $q$ and $m$ lone-pair weights $q^3$, $(4 - m) q + m q^3 = q\bigl(4 + m(q^2 - 1)\bigr)$, specializing at $m = 2$ for [water](#def:h2o-molecular-braid) to $2 q + 2 q^3 = 2 q(1 + q^2) = 2 q^2 [2]_q$. Whenever $E_{\mathrm{OH}}, \eta_{\mathrm{hyb}}, L_{\mathrm{vap}} \in R$ satisfy the cleared two-centre geometric-mean relation [@pauling1932] $2 E_{\mathrm{OH}}^2 = (1 + q^2)(E_{\mathrm{cov},0}\,\eta_{\mathrm{hyb}})^2$ and $L_{\mathrm{vap}} = 2 h_A^2 E_{\mathrm{OH}}$,*
   $$
     ([3]_q + 3)^2 L_{\mathrm{vap}}^2 \;=\; 8 h_A^4 (1 + q^2) E_{\mathrm{Ry}}^2 \eta_{\mathrm{hyb}}^2,
     \qquad
     h_A^2 \;=\; (q - 1)^2 (1 + q^{-1})^2.
   $$

2. (*Kutzelnigg inner-$p$-core hybridization switch and cleared Pauling--Coulson stationarity.*) *Under the [angular self-square subshell decomposition](#prop:shell-capacity-self-square), $[1]_q^2 = 1$ and $[2]_q^2 = 1 + [3]_q$ with $[3]_q - 3 = h_A^2$. For a Group-16 $ns^2 np^4$ valence configuration with bonding $s$-character $f_s \in R$ and interbond cosine $c \in R$, the $ns \to np$ promotion count satisfies $2 - \bigl(2 f_s + 2(1 - 2 f_s)\bigr) = 2 f_s$, the cleared orthogonality condition $(1 - c) f_s = -c$ is equivalent to $(1 - f_s) c = -f_s$ (giving $3 c = -1$ when $4 f_s = 1$), and the squared directional hybrid stationarity identity [@pauling1931] reduces for every $\kappa \in R$ to*
   $$
     4(\kappa + 1)^2 f_s(1 - f_s) - 3(1 - 2 f_s)^2 \;=\; 4\bigl((\kappa + 1)^2 + 3\bigr) f_s(1 - f_s) - 3.
   $$
   *Define the inner-$p$-core Pauli orthogonalization multiplicity [@kutzelnigg1984] below principal shell $n \ge 2$ by $\kappa_p(n, q) = (n - 2)[3]_q$. Over any strict linearly ordered commutative ring $R$:*
   - *at $n = 2$, $\kappa_p(2, q) = 0 < 1$ (zero inner $p$-core, placing the promotion penalty below the two-bond tetrahedral directional gain threshold $1$);*
   - *for every $n \ge 3$, $\kappa_p(n, q) \ge 3 > 1$ with $\kappa_p(m, q) < \kappa_p(n, q)$ for $2 \le m < n$, and every stationary root $f_s \in R$ satisfying $4\bigl((\kappa + 1)^2 + 3\bigr) f_s(1 - f_s) = 3$ with $\kappa > 0$ and $0 \le 1 - 2 f_s$ obeys $0 < f_s$ and $4 f_s < 1$.*

3. (*Suslin--Goncharov pentagon factorization, nilpotent $R_N$ trilogarithm defect jet, and $3\mathrm{D}$ Mellin-$2$ selection.*) *For any $x, y \in R$, $1 - (1 - x y) = x y$, $(1 - x y) - (1 - x) = x(1 - y)$, and $(1 - x y) - (1 - y) = y(1 - x)$, and the induced five-term antisymmetric coboundary vanishes identically in every additive commutative group [@suslin1991; @goncharov1995]. For mode cutoff $K \in \mathbb{N}$, write $D_K = \prod_{k=1}^K k^3$, $D_{K,k} = \prod_{j \neq k} j^3$ ($k^3 D_{K,k} = D_K > 0$), $\widetilde{\Delta}_{B_3, K}(q^{-1}) = \sum_{k=1}^K D_{K,k}(1 - q^{-2k})$, and $\widetilde{c}_{2, K}(q, q^{-1}) = [2]_q \widetilde{\Delta}_{B_3, K}(q^{-1})$. Then $\widetilde{\Delta}_{B_3, K}(1) = 0$, $\widetilde{\Delta}_{B_3, K}(q^{-1}) > 0$ over any strict linearly ordered commutative ring whenever $K \ge 1$ and $0 \le q^{-1} < 1$, and whenever $(q - 1)^{N+1} = 0$,*
   $$
     q^{-1} \;=\; \sum_{j=0}^{N} (1 - q)^j,
     \qquad
     (q - 1)^2 = 0 \implies [2]_q = 2 \;\text{and}\; \widetilde{c}_{2, K}(q, q^{-1}) = 4(q - 1)\sum_{k=1}^K k\,D_{K,k}.
   $$
   *Moreover, first-order linear dispersion ($r = 1$) on a two-dimensional horizontal plane ($d_{\mathrm{horiz}} = 2$, $r k = d_{\mathrm{horiz}}$) and three-dimensional $S^1 \times \mathbb{R}^2$ thermal winding ($D = 2 + 1 = 3$, $k = D - 1$) both select Mellin order $k = 2$ (polylogarithmic weight $k + 1 = 3$), whereas quadratic dispersion ($r = 2$) or $D = 2$ yields $k = 1$; over any strict linearly ordered commutative ring with $K \ge 1$, $0 \le q^{-1} < 1$, $[2]_q > 0$, and $\mu_1 \neq 0$, no inverse coupling $A \in R$ satisfies the cleared Bring--Schwinger cubic simultaneously at $c_2 = 0$ and at $c_2 = \mu_1^2 \widetilde{c}_{2, K}(q, q^{-1})$.*
