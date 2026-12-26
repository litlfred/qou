The theorem is due to Kohno \cite{kohno1987}, who proves it by analysing the asymptotics of the Knizhnik--Zamolodchikov equation. The proof here takes another route. The monodromy and Jimbo's matrices are two representations of one Hecke algebra, both depending analytically on $\kappa$ and equal at $\kappa = 0$. Averaging over a basis of the Hecke algebra and its dual basis turns any two such representations into an intertwiner, and at $\kappa = 0$ this intertwiner is a nonzero multiple of the identity. Part 2 is a finite computation on basis vectors.

Throughout part 1 put $q = e^{2\pi i\kappa}$. Let $H = H_{N+1}(q)$ be the Iwahori--Hecke algebra with generators $g_0, \dots, g_{N-1}$, the braid relations, and the quadratic relation $(g_j - q)(g_j + q^{-1}) = 0$, that is, $g_j^2 = (q - q^{-1})\, g_j + 1$. For a permutation $w$ of $N+1$ letters let $h_w = g_{j_1} \cdots g_{j_k}$ for a reduced word $s_{j_1} \cdots s_{j_k}$ of $w$. By Proposition \ref{prop:hecke-standard-basis} this does not depend on the reduced word, and the $h_w$ form a basis of $H$ (they are the $T_w$ of that proposition).

*Step 1: the monodromy is a representation of $H$.* The form $\omega_\kappa$ is flat by Proposition \ref{prop:kz-flat-every-n}: the residues $P_{ab} - 1/d$ satisfy the infinitesimal braid relations, because $P_{ab}$ commutes with $P_{ac} + P_{bc}$ and with every $P_{ce}$ with $\{c, e\} \cap \{a, b\} = \varnothing$. The paths $\gamma_j$, and their images under permutations of the points, run inside one star-shaped region of the configuration space, where transport depends only on the endpoints. Comparing the two sides of each braid relation along such paths shows that the $\theta_\kappa(\sigma_j)$ satisfy the braid relations. For the quadratic relation, look at $\sigma_0$ near the collision of the points $0$ and $1$. In the coordinate $u = e^{i\pi t}$ along $\gamma_0$, the coefficient of the transport equation is $i\pi M(u)$ with $M$ a convergent power series whose constant term is the residue $M_0 = 2\kappa(P_{01} - 1/d)$. Exchanging the two points sends the coefficient of $u^n$ to $(-1)^n$ times its conjugate by $P_{01}$. When $M_0$ is non-resonant (its eigenvalues $2\kappa(1 - 1/d)$ and $-2\kappa(1 + 1/d)$ do not differ by a nonzero integer, that is, $4\kappa \notin \mathbb{Z} \setminus \{0\}$), the Fuchsian solution $H(u)\, e^{i\pi t M_0}$ of the transport equation, together with this symmetry, shows that $\theta_\kappa(\sigma_0)$ is conjugate to $P_{01} e^{i\pi M_0}$. On the symmetric tensors $P_{01} = 1$ and $P_{01} e^{i\pi M_0} = e^{2\pi i\kappa(1 - 1/d)}$, and on the antisymmetric tensors it is $-e^{-2\pi i\kappa(1 + 1/d)}$. Multiplied by $e^{2\pi i\kappa/d}$, the two eigenvalues are $q$ and $-q^{-1}$. So $e^{2\pi i\kappa/d}\,\theta_\kappa(\sigma_0)$ satisfies the Hecke quadratic relation. The resonant couplings are countable, the defect of the relation is continuous in $\kappa$, and it vanishes on the dense complement, so it vanishes for every $\kappa$. All the $\sigma_j$ are conjugate in the braid group, so the relation holds for every $j$. Hence

$$
  \rho_1(g_j) = e^{2\pi i\kappa/d}\, \theta_\kappa(\sigma_j)
$$

defines an algebra map $\rho_1 \colon H \to \mathrm{End}(V^{\otimes(N+1)})$.

*Step 2: Jimbo's matrices are a representation of $H$.* With $\check R(q)$ as in the statement of Proposition \ref{prop:kohno-theorem-1-2-8-type-a}, the vector $e_x \otimes e_x$ is an eigenvector with eigenvalue $q$, and for $x < y$ the matrix of $\check R(q)$ on $e_x \otimes e_y$, $e_y \otimes e_x$ has trace $q - q^{-1}$ and determinant $-1$, so its eigenvalues are $q$ and $-q^{-1}$. Hence $\check R(q)$ satisfies the quadratic relation. It satisfies the braid relation on three factors \cite{jimbo1986}, and copies on disjoint factors commute. So $\rho_2(g_j) = \check R_{j,j+1}(q)$ defines a second algebra map $\rho_2 \colon H \to \mathrm{End}(V^{\otimes(N+1)})$.

*Step 3: the average intertwines.* Let $\tau$ be the linear form on $H$ with $\tau(h_w) = 1$ for $w = 1$ and $0$ otherwise. It is a trace, $\tau(xy) = \tau(yx)$, and for this normalisation of the quadratic relation $\tau(h_w h_{v^{-1}})$ is $1$ for $w = v$ and $0$ otherwise \cite[§8.1]{geckpfeiffer2000}, so $(h_{w^{-1}})_w$ is the basis dual to $(h_w)_w$. Expanding in the two bases, $x h_w = \sum_v \tau(x h_w h_{v^{-1}})\, h_v$ and $h_{v^{-1}} x = \sum_w \tau(h_{v^{-1}} x h_w)\, h_{w^{-1}}$. The two coefficients agree by the trace property, so

$$
  \sum_w x\, h_w \otimes h_{w^{-1}} \;=\; \sum_w h_w \otimes h_{w^{-1}}\, x \qquad (x \in H).
$$

Apply $\rho_2$ to the left factors and $\rho_1$ to the right factors, and multiply. With

$$
  U'(\kappa) \;=\; \sum_w \rho_2(h_w)\, \rho_1(h_{w^{-1}}),
$$

this gives $\rho_2(x)\, U'(\kappa) = U'(\kappa)\, \rho_1(x)$ for every $x \in H$. For $x = g_j$:

$$
  \check R_{j,j+1}(q)\, U'(\kappa) \;=\; e^{2\pi i\kappa/d}\; U'(\kappa)\, \theta_\kappa(\sigma_j).
$$

Now let $\mathcal{R}$ be the operator that reverses the order of the basis of $V$ in every tensor factor, and put $U(\kappa) = \mathcal{R}\, U'(\kappa)$. Checking basis vectors, $T(q^{-1}) = q^{-1}\, \mathcal{R}\, \check R(q)\, \mathcal{R}$ on $V \otimes V$: the diagonal entry $q^{-1} \cdot q = 1$, the exchange coefficient $q^{-1}$, and $q^{-1}(q - q^{-1}) = 1 - q^{-2}$ on the pairs whose order the reversal turns around. Hence $\mathcal{R}\, \check R_{j,j+1}(q) = q\, T_{j,j+1}(q^{-1})\, \mathcal{R}$, and

$$
  U(\kappa)\, \theta_\kappa(\sigma_j)
  = e^{-2\pi i\kappa/d}\, \mathcal{R}\, \check R_{j,j+1}(q)\, U'(\kappa)
  = e^{-2\pi i\kappa/d}\, q\; T_{j,j+1}(q^{-1})\, U(\kappa)
  = e^{2\pi i\kappa(1 - 1/d)}\; T_{j,j+1}\bigl(e^{-2\pi i\kappa}\bigr)\, U(\kappa).
$$

This is the identity of part 1, for every $\kappa$.

*Step 4: $U$ is analytic.* The transport $W_j(1)$ solves a linear differential equation whose coefficient depends linearly on $\kappa$, so it is an entire function of $\kappa$, and so is $\rho_1(g_j)$. The matrix $\check R(q)$ is affine in $q$ and $q^{-1}$, and $q = e^{2\pi i\kappa}$ is entire and never zero, so $\rho_2(g_j)$ is entire. Each $\rho_i(h_w)$ is a product of these generators, and $U$ is a finite sum of products of them, so $U$ is entire in $\kappa$.

*Step 5: $U$ is invertible near $0$.* At $\kappa = 0$ the form vanishes, so $W_j(1) = 1$ and $\theta_0(\sigma_j) = P_{j,j+1}$; and $q = 1$, where $\check R(1)$ is the exchange of the two factors. So at $\kappa = 0$ both $\rho_1$ and $\rho_2$ send $g_j$ to $P_{j,j+1}$. A reduced word of $w$ multiplies out to $w$, so both send $h_w$ to the permutation operator $P_w$ of $w$, and $U'(0) = \sum_w P_w P_{w^{-1}} = (N+1)!$. Hence $U(0) = (N+1)!\, \mathcal{R}$ is invertible. The invertible operators form an open set and $U$ is continuous, so there is $\varepsilon > 0$ with $U(\kappa)$ invertible for $|\kappa| < \varepsilon$. This proves part 1. Nothing in steps 3 to 5 needs $q$ to avoid the roots of unity: the averaging works for every $q$, and only the value at $\kappa = 0$ is used for invertibility.

*Part 2.* The operators are compared on the basis vectors $e_a = e_{a_0} \otimes \cdots \otimes e_{a_N}$ of $V^{\otimes(N+1)}$, words in the letters $0, \dots, d-1$. Put $q = s^2$. By the computation of step 3 with $q$ in place of $q^{-1}$, $T_{j,j+1}(q)$ is $q\, \mathcal{R}\, \check R_{j,j+1}(q^{-1})\, \mathcal{R}$, so it suffices to show that Jimbo's matrix commutes with the reversed operators. Conjugation by $\mathcal{R}$ sends $E_i$ to $F_{d-2-i}$, $F_i$ to $E_{d-2-i}$ and $K_i$ to $K_{d-2-i}^{-1}$, and $\Delta^{(N+1)}(X)$ of a matrix unit $X$ is, up to a scalar, $K_i^{\otimes(N+1)}$ times the coproduct $\sum_k 1^{\otimes k} \otimes X \otimes (K_i^{-2})^{\otimes(N-k)}$ with all the weight in the tail. Three facts about Jimbo's matrix then finish the proof.

- $\check R_{j,j+1}$ commutes with $K^{\otimes(N+1)}$ for every diagonal $K$. On a word, $\check R_{j,j+1}$ either rescales it or exchanges the letters at the sites $j, j+1$ and adds a multiple of the word itself, and $K^{\otimes(N+1)}$ multiplies a word by the product of the weights of its letters, which neither operation changes.
- On $V \otimes V$, $\check R$ commutes with the two-site coproducts of the raising and lowering matrix units. This is a direct check on the basis words $e_x \otimes e_y$ of $V \otimes V$ \cite{jimbo1986}.
- At adjacent sites the statement on $N + 1$ sites follows from the two-site one. In the coproduct on $N+1$ sites, the terms with $X$ at site $j$ or $j+1$ give the two-site coproduct on the pair, and every other term acts on the pair by a diagonal weight that is symmetric in the two sites, which $\check R$ commutes with.

These facts hold over every commutative ring in which $s$ is a unit. The complex statement is read off the entries of the operators on the basis $e_a$: commuting operators have commuting matrices. $\square$
