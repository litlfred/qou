Let $R$ be a commutative ring with Hecke amplitude $h \in R$ (in particular $h = q - q^{-1}$ for a unit $q \in R^{\times}$), and let $T_+ = T(h; 1, 0) = \begin{pmatrix} h & 1 \\ 1 & 0 \end{pmatrix}$ be the positive [Hecke transfer matrix operator](#def:hecke-transfer-matrix-operator) representing the generator $\sigma$ of $H_2(R, q)$ whose closure $\widehat{\sigma^n}$ is the $(2, n)$-torus link $T_{2,n}$.

The **:defterm[Hecke--Chebyshev crossing coefficients]{#hecke-chebyshev-crossing-coefficients}** $(a_n, b_n) \in R^2$ ($n \ge 0$) are the coordinates of the $n$-th power $\sigma^n = a_n \sigma + b_n$ in the basis $(\sigma, 1)$, defined inductively over $R$ by

$$
  (a_0, b_0) = (0, 1),
  \qquad
  (a_1, b_1) = (1, 0),
  \qquad
  a_{n+1} = h\,a_n + b_n,
  \qquad
  b_{n+1} = a_n \qquad (n \ge 0).
$$

Equivalently, $b_n = a_{n-1}$ for all $n \ge 1$, the single sequence $(a_n)_{n \ge 0}$ satisfies the linear recurrence $a_{n+1} = h\,a_n + a_{n-1}$ of the [transfer-matrix difference equation](#prop:transfer-matrix-difference-equation), and the $n$-th matrix power is

$$
  T_+^n \;=\; T(h; a_n, b_n) \;=\; \begin{pmatrix} a_{n+1} & a_n \\ a_n & a_{n-1} \end{pmatrix} \qquad (n \ge 1).
$$

When $h = q - q^{-1}$ for a unit $q \in R^{\times}$, the cleared closed form $(q + q^{-1})\,a_n = q^n - (-q^{-1})^n$ holds over $R$ without division (from the [transfer-matrix difference equation](#prop:transfer-matrix-difference-equation)). Over $\mathbb{C}$ (with $h = 2\sinh\theta = -2i\sin(i\theta)$), $a_n = (-i)^{n-1}\,U_{n-1}(ih/2)$, where $U_k$ denotes the Chebyshev polynomial of the second kind.
