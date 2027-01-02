[The theorem of Kohno and Drinfeld](#prop:drinfeld-kohno-theorem) compares the monodromy of the Knizhnik–Zamolodchikov connection with the $R$-matrices of a quantum group. That page is about $\mathfrak{sl}_2$. Here we take the vector representation $V = \mathbb{C}^N$ of $\mathfrak{so}(N)$ and of $\mathfrak{sp}(N)$, with $N$ even in the second case. The parameter of the connection is near $0$.

*The connection.* Put $i' = N + 1 - i$ and let $v_1, \dots, v_N$ be the basis of $V$. Let $\mathfrak{g}$ be the Lie algebra of the form on $V$ with $(v_i, v_{i'}) = 1$ for all $i$, or of the form with $(v_i, v_{i'}) = 1 = -(v_{i'}, v_i)$ for $i < i'$, and all other values $0$. The first is $\mathfrak{so}(N)$ and the second $\mathfrak{sp}(N)$. Put $\varepsilon = 1$ for $\mathfrak{so}(N)$ and $\varepsilon = -1$ for $\mathfrak{sp}(N)$. Let $X_c$ be a basis of $\mathfrak{g}$ and $Y_c$ the dual basis for the form $\operatorname{tr}_V(XY)$. Let $n \ge 2$ and $\lambda \in \mathbb{C}$, and let $\Omega_{\alpha\beta}$ be $\sum_c X_c \otimes Y_c$ on the factors $\alpha$ and $\beta$ of $V^{\otimes n}$. As on the page for $\mathfrak{sl}_2$, the form
$$
  \omega = \lambda \sum_{\alpha < \beta} \Omega_{\alpha\beta}\; d\log(z_\alpha - z_\beta)
$$
defines a flat connection $d - \omega$, and its monodromy is a representation $\theta_\lambda$ of the braid group $B_n$ on $V^{\otimes n}$.

*The R-matrix.* Let $T(q)$ be the R-matrix of $\mathfrak{so}(N)$ or $\mathfrak{sp}(N)$ on $V \otimes V$, written out on [the page of the kernel theorem](#meqou-foundations:prop:orthogonal-symplectic-bmw-kernel) with $q = s^2$. It depends on the choice of $s$, which we fix below. Let $T_j(q)$ be $T(q)$ on the factors $j$, $j + 1$. It commutes with the quantum group, by the same page.

*Put $s = e^{\pi i \lambda / 4}$, so that $q = e^{\pi i \lambda / 2}$.* (For $\mathfrak{sp}(2) = \mathfrak{sl}_2$ the tensor $\Omega$ is the one of the page for $\mathfrak{sl}_2$, and the $q$ there is $q^2$ here.)

1. *There are a number $\rho > 0$ and an analytic function $U$ on the disc $\lvert\lambda\rvert < \rho$ with values in the invertible operators on $V^{\otimes n}$, such that*
$$
  T_j(q)\; U(\lambda) = U(\lambda)\; \theta_\lambda(\sigma_j) \qquad \text{for } 1 \le j \le n - 1 .
$$
*No scalar factor is needed.*

2. *Let $N \ge 1$, $z = q - q^{-1}$ and $r = \varepsilon\, q^{\varepsilon - N}$. For all $\lambda \ne 0$ in a neighbourhood of $0$ the operators*
$$
  t_j = \theta_\lambda(\sigma_j) , \qquad e_j = (z r)^{-1} \bigl( 1 + z\,t_j - t_j^2 \bigr)
$$
*satisfy [the relations of Birman, Murakami and Wenzl](#meqou-foundations:prop:birman-murakami-wenzl-relations-on-a-self-dual-strand) with the parameters $z$, $r$ and $\delta = 1 + (r^{-1} - r)/z$.*

The neighbourhood depends on $N$ and $n$, and we give no bound for it. The proof does not use a list of the irreducible representations of the algebra, and it does not use that the algebra is semisimple for generic parameters.

*Example.* Let $n = 2$. Then $\theta_\lambda(\sigma_1) = P\, e^{\pi i \lambda \Omega}$, where $P$ exchanges the factors. It has the eigenvalues $q$ and $-q^{-1}$ on the symmetric and the antisymmetric tensors that the form sends to $0$, and $r$ on the invariant vector. These are the eigenvalues of $T(q)$. For $\mathfrak{so}(3)$ they are $q$, $-q^{-1}$ and $q^{-2}$, with multiplicities $5$, $3$ and $1$.

**Earlier work.** The theorem is Kohno's \cite{kohno1987}, who states it for the vector representations of the classical Lie algebras. Drinfeld proved the general theorem for deformations of a Lie algebra, where $\lambda$ is a formal parameter \cite{drinfeld1990}. That the R-matrices give representations of the algebra of Birman, Murakami and Wenzl is due to Turaev \cite{turaev1988} and Wenzl \cite{wenzl1990}. We do not know a reference for the proof below, in which the two sides are compared through their kernels. Item 1 is checked in Lean, and item 2 for $n \ge 3$. For $n = 2$ item 2 is equation (1) of the proof.
