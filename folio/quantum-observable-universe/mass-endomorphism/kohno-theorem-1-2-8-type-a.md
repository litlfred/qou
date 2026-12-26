Proposition \ref{prop:drinfeld-kohno-theorem} compares the Knizhnik--Zamolodchikov monodromy with the $R$-matrix representation for $\mathfrak{sl}_2$ and every finite-dimensional module, at one coupling at a time with $q$ not a root of unity. Kohno's Theorem 1.2.8 \cite{kohno1987} treats the vector representation of every non-exceptional simple Lie algebra, with one conjugator that depends analytically on the coupling near $0$. This proposition is its type A case: $\mathfrak{sl}_d$ for every $d \ge 2$, on any number of strands. It extends Proposition \ref{prop:drinfeld-kohno-theorem} in three ways: from $\mathfrak{sl}_2$ to $\mathfrak{sl}_d$; from a pointwise equivalence to one analytic family of conjugators on a disc of couplings, roots of unity included; and by the commutation with $\mathcal{U}_q(\mathfrak{sl}_d)$. It is narrower in two ways: only the vector representation $\mathbb{C}^d$ is covered, and the couplings are those in a small disc $|\kappa| < \varepsilon$ around $0$, where Proposition \ref{prop:drinfeld-kohno-theorem} allows every coupling with $q$ not a root of unity.

## Statement

*Let $d \ge 1$ and $N \ge 0$ be integers, let $V = \mathbb{C}^d$ with basis $e_0, \dots, e_{d-1}$, and let $P_{ab}$ exchange the tensor factors $a$ and $b$ of $V^{\otimes(N+1)}$. For $\kappa \in \mathbb{C}$ let*

$$
  \omega_\kappa \;=\; \kappa \sum_{a \ne b} \Bigl(P_{ab} - \frac{1}{d}\Bigr)\, d\log(z_a - z_b)
  \;=\; 2\kappa \sum_{a < b} \Bigl(P_{ab} - \frac{1}{d}\Bigr)\, d\log(z_a - z_b)
$$

*on the space of configurations of $N+1$ distinct points of $\mathbb{C}$. For $0 \le j < N$ let $\gamma_j$ be the path from the configuration $(0, 1, \dots, N)$ that turns the points $j$ and $j+1$ counterclockwise by a half-turn about their midpoint and fixes the others, parametrise $\gamma_j$ by $t \in [0,1]$, and let $W_j$ solve $W_j'(t) = \omega_\kappa(\gamma_j(t))(\gamma_j'(t))\, W_j(t)$ with $W_j(0) = 1$, and put $\theta_\kappa(\sigma_j) = P_{j,j+1} W_j(1)$. This defines the monodromy representation $\theta_\kappa$ of the braid group $B_{N+1}$ on $V^{\otimes(N+1)}$. For $q \in \mathbb{C}$ let $T(q)$ be Kohno's operator on $V \otimes V$,*

$$
  T(q)(e_x \otimes e_x) = e_x \otimes e_x, \qquad
  T(q)(e_x \otimes e_y) = q\, e_y \otimes e_x + [\,y < x\,]\,(1 - q^2)\, e_x \otimes e_y \quad (x \ne y),
$$

*and let $T_{j,j+1}(q)$ be $T(q)$ acting on the factors $j, j+1$ of $V^{\otimes(N+1)}$.*

1. *There are $\varepsilon > 0$ and a map $U$ from the disc $|\kappa| < \varepsilon$ to $\mathrm{End}(V^{\otimes(N+1)})$, analytic in $\kappa$, such that for every $\kappa$ in the disc $U(\kappa)$ is invertible and*

$$
  U(\kappa)\, \theta_\kappa(\sigma_j) \;=\; e^{2\pi i \kappa (1 - 1/d)}\; T_{j,j+1}\bigl(e^{-2\pi i \kappa}\bigr)\, U(\kappa) \qquad (0 \le j < N).
$$

2. *Let $s \in \mathbb{C}$ be nonzero, $0 \le i \le d-2$ and $0 \le j < N$. Let $K_i$ be the diagonal operator on $V$ with $K_i e_i = s\, e_i$, $K_i e_{i+1} = s^{-1} e_{i+1}$ and $K_i e_a = e_a$ otherwise, let $E_i e_{i+1} = e_i$ and $F_i e_i = e_{i+1}$, both zero on the other basis vectors, and for an operator $X$ on $V$ let*

$$
  \Delta^{(N+1)}(X) \;=\; \sum_{k=0}^{N} K_i^{\otimes k} \otimes X \otimes \bigl(K_i^{-1}\bigr)^{\otimes (N-k)} .
$$

*Then $T_{j,j+1}(s^2)$ commutes with $\Delta^{(N+1)}(E_i)$, with $\Delta^{(N+1)}(F_i)$ and with $K_i^{\otimes(N+1)}$.*

The two parts are the two clauses of Kohno's theorem in type A. In part 2, $\Delta^{(N+1)}$ is Kohno's iterated coproduct $\Delta(X) = X \otimes K^{-1} + K \otimes X$, $K_i$ is the image of the Cartan generator of $\mathcal{U}_q(\mathfrak{sl}_d)$ at $q = s^2$, and $E_i$, $F_i$ are the images of its Chevalley generators. Part 2 asserts only the commutation with these operators.

The residue $P_{ab} - 1/d$ is the action on $V \otimes V$ of the Casimir tensor of $\mathfrak{sl}_d$ for the trace form, so $\omega_\kappa$ is Kohno's connection, with $\Omega$ normalised by the trace form, at $\lambda = 2\kappa$, and part 1 says that the monodromy is conjugate to $\sigma_j \mapsto e^{\pi i\lambda(d-1)/d}\, T_{j,j+1}(e^{-\pi i\lambda})$. Let $\check R(q)$ be Jimbo's matrix \cite{jimbo1986}, $\check R(q)(e_x \otimes e_x) = q\, e_x \otimes e_x$ and $\check R(q)(e_x \otimes e_y) = e_y \otimes e_x + [\,x < y\,](q - q^{-1})\, e_x \otimes e_y$ for $x \ne y$. Then $T(q)$ is $q\, \check R(q^{-1})$ after the order of the basis of $V$ is reversed. So with $q = e^{2\pi i\kappa} = e^{\pi i\lambda}$, part 1 conjugates the monodromy to $e^{-2\pi i\kappa/d}$ times Jimbo's $\check R_{j,j+1}(q)$ in the reversed basis. For $d = 2$ the connection is that of Proposition \ref{prop:drinfeld-kohno-theorem} for $V = \mathbb{C}^2$, with the same $q = e^{\pi i\lambda}$, and for $|\kappa| < \varepsilon$ part 1 gives that case up to a scalar on each generator and the order of the basis, now with one conjugator analytic in $\kappa$. This last reading uses the classical fact, not formalised here, that Jimbo's $\check R(q)$ on $\mathbb{C}^2 \otimes \mathbb{C}^2$ is a scalar multiple of the $R$-matrix of $\mathcal{U}_q(\mathfrak{sl}_2)$ on its vector representation followed by the exchange. The conjugacy holds for every $\kappa$ in the disc. Since $\varepsilon > 0$, the disc contains $\kappa = 1/m$ for every large integer $m$, so it includes couplings where $q$ is a root of unity.
