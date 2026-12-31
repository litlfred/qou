Let $R$ be a strict linearly ordered :refterm[commutative ring]{#commutative-ring} (hereafter the base :refterm[ring]{#ring} $R$) with quantum-plane parameter $q \in R$ satisfying $1 < q$ ([aether deformation parameter](#meqou-foundations:def:aether-parameter)), root-of-unity contrast element $q_{\mathrm{rot}} \in R$ satisfying $q_{\mathrm{rot}}^{m_{\mathrm{rot}}} = 1$ for $m_{\mathrm{rot}} \in \mathbb{N}$, formal deformation shift $\varepsilon \in R$, sector-count scalar $k_R \in R$ satisfying $1 < k_R$, grading variable $t \in R$, bidegree indices $a, b, p, m \in \mathbb{N}$, and sector counts $k_1, k_2, k_{\mathbb{N}} \in \mathbb{N}$ with $1 \le k_{\mathbb{N}}$. On the denominator-free PBW basis $e_{a,b} = y^b x^a$ of the :refterm[quantum plane]{#quantum-plane} $A_q = R\langle x, y \rangle / (xy - qyx)$ extending the [length-filtration spectral sequence](#prop:gb-spectral-sequence) and [Anick--Koszul resolution](#thm:anick-koszul-homological-and-cubic-braid-unification), define the Koszul--Hochschild coboundary coefficients $d^0_x(q, b) := q^b - 1$, $d^0_y(q, a) := 1 - q^a$, $d^1_u(q, p) := q^p - q$, and $d^1_v(q, m) := q^m - q$, and define the $k$-plane Künneth Poincaré :refterm[polynomial]{#polynomial} $P_k(t) := (1 + t)^{2k}$ \cite{gerstenhaber1963,gerstenhaber1964,manin1988,weibel1994,kassel1995,loday-1998,polishchuk-positselski2005}. Then:

1. *Exact Koszul--Hochschild complex and $\mathrm{HH}^0$ center exhaustion.* On every bidegree $(a, b) \in \mathbb{N}^2$, the differential satisfies $d^1 \circ d^0 = 0$:

   $$
   d^0_x(q, b)\, d^1_u(q, a + 1) + d^0_y(q, a)\, d^1_v(q, b + 1) = 0.
   $$

   Because $1 < q$, a PBW basis monomial $e_{a,b}$ lies in the center $\ker d^0$ if and only if $(a, b) = (0, 0)$:

   $$
   \bigl(d^0_x(q, b) = 0 \;\land\; d^0_y(q, a) = 0\bigr) \iff (a = 0 \;\land\; b = 0).
   $$

   By contrast, at a :refterm[root of unity]{#root-of-unity} $q_{\mathrm{rot}}^{m_{\mathrm{rot}}} = 1$, every multiple bidegree $(k_1 m_{\mathrm{rot}}, k_2 m_{\mathrm{rot}})$ lies in the center: $d^0_x(q_{\mathrm{rot}}, k_2 m_{\mathrm{rot}}) = 0$ and $d^0_y(q_{\mathrm{rot}}, k_1 m_{\mathrm{rot}}) = 0$.

2. *Two-dimensional Euler torus in $\mathrm{HH}^1$ and unique degree-preserving $q$-deformation in $\mathrm{HH}^2$.* At $(1, 1)$ both $d^1$ coefficients vanish alongside $d^0(e_{0,0})$, namely $d^1_u(q, 1) = 0$, $d^1_v(q, 1) = 0$, $d^0_x(q, 0) = 0$, and $d^0_y(q, 0) = 0$, while on edge bidegrees $d^1_u(q, 0) \neq 0$ and $d^1_v(q, 0) \neq 0$. Moreover, for every bidegree $(p, m) \in \mathbb{N}^2$ with $p \neq 1$ or $m \neq 1$, at least one of $d^1_u(q, p)$ or $d^1_v(q, m)$ is non-zero, isolating $e_{1,1} = y x$ as the unique degree-preserving deformation cocycle.

3. *Multi-sector Künneth Poincaré product, diagonal-plus-cross deformation count, and multi-sector obstruction.* The Künneth Poincaré polynomial obeys $P_{k_1 + k_2}(t) = P_{k_1}(t)\, P_{k_2}(t)$ with explicit expansions $P_1(t) = 1 + 2t + t^2$, $P_2(t) = 1 + 4t + 6t^2 + 4t^3 + t^4$, and $P_3(t) = 1 + 6t + 15t^2 + 20t^3 + 15t^4 + 6t^5 + t^6$. The degree-$2$ deformation dimension splits into $k_R$ diagonal plane couplings and $2 k_R(k_R - 1)$ cross-plane twists,

   $$
   k_R(2 k_R - 1) = k_R + 2 k_R(k_R - 1),
   $$

   and satisfies the strict inequality $1 < k_R(2 k_R - 1)$ for every $k_R > 1$.

4. *Vanishing Euler characteristic and all-orders Gerstenhaber integrability.* For every $k_{\mathbb{N}} \ge 1$ the Euler characteristic vanishes identically, $P_{k_{\mathbb{N}}}(-1) = 0$. Furthermore, under any formal coupling shift $q \mapsto q + \varepsilon$, the cubic PBW overlap remains associative, $(q + \varepsilon)((q + \varepsilon)(q + \varepsilon)) = ((q + \varepsilon)(q + \varepsilon))(q + \varepsilon)$, and the deformed coboundary continues to satisfy $d^0_x(q + \varepsilon, b)\, d^1_u(q + \varepsilon, a + 1) + d^0_y(q + \varepsilon, a)\, d^1_v(q + \varepsilon, b + 1) = 0$.
