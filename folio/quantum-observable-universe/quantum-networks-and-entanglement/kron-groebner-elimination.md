Let $R$ be a commutative ring, let $0$ be an internal node joined to $n$ kept terminals $i \in \{1,\dots,n\}$ with outgoing conductances $c_{0j} \in R$, incoming conductances $c_{i0} \in R$ and direct terminal conductances $c_{ij} \in R$ ($i \ne j$), and put $d_0 = \sum_{j=1}^n c_{0j}$ and $d_i = c_{i0} + \sum_{j \ne i} c_{ij}$. In the polynomial ring $R[\varphi_0, \varphi_1, \dots, \varphi_n, I_1, \dots, I_n]$, consider the Kirchhoff current-law ([the network definition](#def:electrical-network)) generators

$$
f_0 = d_0\varphi_0 - \sum_{j=1}^n c_{0j}\varphi_j,
\qquad
f_i = d_i\varphi_i - c_{i0}\varphi_0 - \sum_{j \ne i} c_{ij}\varphi_j - I_i
\quad (1 \le i \le n).
$$

1. *Division-free Buchberger elimination.* Under any lexicographic monomial order with leading variable $\varphi_0$, the cleared Buchberger $S$-polynomial $S(f_i, f_0) = d_0 f_i + c_{i0} f_0$ lies in the Kirchhoff ideal $\langle f_0, f_1, \dots, f_n \rangle$, has degree $0$ in $\varphi_0$, and satisfies the exact difference-Laplacian identity
$$
d_0 f_i + c_{i0} f_0
= \sum_{j \ne i} \bigl(d_0 c_{ij} + c_{i0} c_{0j}\bigr)\,(\varphi_i - \varphi_j) - d_0 I_i
$$
over every commutative ring $R$, without assuming $c_{i0} = c_{0i}$.
2. *Reduced Gröbner generator and Kron conductances.* Over a field $K$ with $d_0 \ne 0$, the normalised generator $d_0^{-1} S(f_i, f_0)$ equals the Kirchhoff current-law polynomial of the [Kron-reduced network](#prop:kron-reduction) on $\{1,\dots,n\}$ with Schur-complement conductances
$$
c'_{ij} = c_{ij} + \frac{c_{i0} c_{0j}}{d_0} \qquad (i \ne j).
$$
3. *Series and star–triangle laws as elimination polynomials.* At degree $n = 2$ with $c_{12} = 0$, eliminating $\varphi_0$ gives $c'_{12} = c_1 c_2 / (c_1 + c_2)$ and the series resistance law $(c'_{12})^{-1} = c_1^{-1} + c_2^{-1}$ (cleared form $(c_1 + c_2)J_1 - c_1 c_2(\varphi_1 - \varphi_2)$ from the branch Ohm polynomials $J_1 - c_1(\varphi_1 - \varphi_0)$, $J_2 - c_2(\varphi_0 - \varphi_2)$ and $J_1 - J_2$). At degree $n = 3$ with $c_{ij} = 0$, eliminating $\varphi_0$ from the star $(y_a, y_b, y_c)$ gives $(y_a + y_b + y_c)J_a - y_a y_b(\varphi_a - \varphi_b) - y_a y_c(\varphi_a - \varphi_c)$, and [Kennelly's map](#prop:kennelly-stellar-exact) $y_a = s/y$, $y_b = s/z$, $y_c = s/x$ with $s = xy + yz + zx$ satisfies $c'_{ab} = x$ identically \cite{buchberger2006,kennelly1899,dorfler-bullo2013}.
4. *Multi-node block elimination.* For any finite partition $V = B \sqcup U$ into kept terminals $B$ and interior vertices $U$ over $R$ and any left inverse $M$ of the interior Laplacian block $L_{UU}$, eliminating $\varphi_U$ from $L_{UU}\varphi_U + L_{UB}\varphi_B = 0$ and $I_B = L_{BB}\varphi_B + L_{BU}\varphi_U$ yields the Dirichlet-to-Neumann response $I_B = (L_{BB} - L_{BU} M L_{UB})\varphi_B$.

Classical node-elimination in linear circuit theory is therefore the degree-$1$ commutative shadow of noncommutative Gröbner–Shirshov reduction (the method of \cite{shirshov1962}) in the [Hecke algebra](#def:hecke-normal-form) $H_n(q)$ \cite[\S 4, Prop.~4.3]{kangleeleeoh2002} (cf. the electrical braid relation \cite{lam-pylyavskyy2015}):

| Network / circuit reduction | Commutative Kirchhoff ideal $R[\varphi, I]$ | Noncommutative Hecke Gröbner–Shirshov system $H_n(q)$ |
|---|---|---|
| Disjoint subnetworks | Commuting eliminations in disjoint variables | Far commutativity $\sigma_i \sigma_j \to \sigma_j \sigma_i$ ($i > j + 1$) |
| Series two-edge collapse ($n = 2$) | $S$-polynomial $(c_1 + c_2)J_1 - c_1 c_2(\varphi_1 - \varphi_2)$ | Hecke quadratic relation $\sigma_i^2 \to h\,\sigma_i + 1$ |
| Star–triangle $\mathrm{Y}\text{–}\Delta$ pivot ($n = 3$) | Buchberger $S$-pair with $s = xy + yz + zx$ | Braid / Yang–Baxter relation $\sigma_{i+1}\sigma_i\sigma_{i+1} \to \sigma_i\sigma_{i+1}\sigma_i$ |
| Multi-mesh overlap confluence | Order independence of Schur complements ($L_{BB} - L_{BU} L_{UU}^{-1} L_{UB}$) | Bokut–Shiao completion family to a confluent Gröbner–Shirshov basis |
