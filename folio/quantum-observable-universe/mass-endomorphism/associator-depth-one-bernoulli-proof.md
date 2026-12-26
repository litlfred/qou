The idea is to evaluate $\Phi$ at upper triangular $2 \times 2$ matrices over a truncated polynomial ring. There the value of $\Phi$ can be computed by hand: its diagonal is $1$, and its corner entry depends linearly on the corner entries of the arguments and records the coefficients $c_j(\Phi)$. In this setting the hexagon becomes one linear equation between power series, and its solution is the generating function of the Bernoulli numbers. The sources work with group-like associators \cite{drinfeld1991, enriquez2006}. This proof does not use group-likeness, and it isolates the coefficients of $A^j B$ through the triangular matrices.

*Triangular matrices.* Write $N = n + 1$ and $S = \mathbb{Q}[x]/(x^n)$. For $p, m, e \in S$ let $T(p, m, e)$ be the matrix with rows $(p, m)$ and $(0, e)$, and write $T(p, m) = T(p, m, 0)$. Matrix multiplication gives
$$
  T(p, m, e)\, T(p', m', e') = T(pp',\; pm' + me',\; ee') ,
$$
so $T(p_1, m_1) \cdots T(p_\ell, m_\ell) = T(p_1 \cdots p_\ell,\; p_1 \cdots p_{\ell-1} m_\ell)$. Call $T(p, m)$ *small* if $p$ is a multiple of $x$. A product of $\ell$ small matrices then has entries divisible by $x^{\ell - 1}$, so a product of $n + 1$ small matrices is $0$. The words of length $N$ in small matrices vanish, and every condition in the definition of an associator modulo degree $N$ can be applied to small matrices.

*Step 1: commuting arguments.* Let $a$ and $b$ commute, with the words of length $N$ in $\{0, a, b\}$ vanishing. Then $\Phi(a, b) = 1$. Every family below built from $0$, $a$, $b$ satisfies the Drinfeld–Kohno relations, because $a$ and $b$ commute. The pentagon with all six arguments $0$ gives $\Phi(0,0)^2 = \Phi(0,0)^3$, and inversion gives $\Phi(0,0)^2 = 1$, so $\Phi(0, 0) = 1$. The pentagon with $t_{13} = a$, $t_{34} = b$ and the other arguments $0$ reads $\Phi(a, b) = \Phi(0, b)\Phi(a, b)$, and since $\Phi(a, b)$ is invertible (its inverse is $\Phi(b, a)$), $\Phi(0, b) = 1$. The pentagon with $t_{12} = a$ and the rest $0$ gives $\Phi(a, 0) = 1$ in the same way. Finally, the pentagon with $t_{13} = a$, $t_{24} = b$ and the rest $0$ reads $\Phi(0, b)\Phi(a, 0) = \Phi(a, b)$, so $\Phi(a, b) = 1$. These are the only instances of the pentagon used in the proof.

*Step 2: the value is unipotent.* Let $a = T(xs, \alpha)$ and $b = T(xt, \beta)$. By the product formula, the value of each word in $a$, $b$ has upper left entry a product of $xs$ and $xt$, lower right entry $0$ (or $1$ for the empty word), and corner entry linear in the last letter's $\alpha$ or $\beta$. So $\Phi(a, b) = T(\phi, \alpha u + \beta v, \epsilon)$, where $\epsilon$ is the constant term of $\Phi$ and $\phi$, $u$, $v$ do not depend on $\alpha$, $\beta$. For $\alpha = \beta = 0$ the two matrices are diagonal and commute, so Step 1 gives $\Phi(a, b) = 1$. Hence $\phi = \epsilon = 1$, and for all $\alpha$, $\beta$
$$
  \Phi\big(T(xs, \alpha), T(xt, \beta)\big) = T(1,\; \alpha u + \beta v,\; 1) .
$$

*Step 3: the coefficients of $A^j B$.* Take $a = T(x, 0)$ and $b = T(0, 1)$. A word that has $B$ anywhere but at the end has value $0$, because $T(0, 1)\, T(p, m) = 0$. The word $A^j$ is diagonal, and $A^j B$ has value $T(0, x^j)$. So the corner entry of $\Phi(T(x, 0), T(0, 1))$ is
$$
  q(x) = \sum_j c_j(\Phi)\, x^j ,
$$
and likewise $q(-x)$ for $T(-x, 0)$.

*Step 4: the hexagon at the diagonals $x$, $-x$, $0$.* Take
$$
  t_{12} = T(x, 0), \qquad t_{13} = T(0, -1), \qquad t_{23} = T(-x, 1) .
$$
They are small and satisfy the three relations of the hexagon. Indeed, $t_{13} + t_{23} = T(-x, 0)$ is diagonal like $t_{12}$. The products of $t_{13}$ with $t_{12} + t_{23} = T(0, 1)$ are $0$ in both orders. And $t_{23}$ and $t_{12} + t_{13} = T(x, -1)$ multiply to $T(-x^2, x)$ in both orders. Since $T(p, m)^i = T(p^i, p^{i-1} m)$, the exponential is
$$
  E_N\big(T(p, m)\big) = T\big(E(p),\; m\, Q(p),\; 1\big), \qquad E(p) = \sum_{i < N} \frac{p^i}{2^i i!}, \quad Q(p) = \sum_{i \ge 1} \frac{p^{i-1}}{2^i i!} ,
$$
where $p\, Q(p) = E(p) - 1$ and $Q(0) = \tfrac12$. Now compute the five factors of $\Phi$ by Step 2. $\Phi(t_{12}, t_{13})$ has corner $-q(x)$ by linearity in $\beta$, so its inverse $\Phi(t_{13}, t_{12})$ has corner $q(x)$. $\Phi(t_{23}, t_{13})$ has corner $-q(-x)$: the part linear in $\beta$ is read off from Step 3, and the part linear in $\alpha$ vanishes because $\Phi(T(-x, 1), 0) = 1$ by Step 1. Let $G(x)$ be the corner of $\Phi(t_{12}, t_{23})$. Multiplying out the right side of the hexagon with the product formula, and comparing corners with the left side $E_N(T(-x, 0))$, which is diagonal, gives
$$
  q(x) - q(-x) - \tfrac12 + Q(-x) + E(-x)\, G(x) = 0 \quad\text{in } S. \tag{1}
$$

*Step 5: $G$ is odd.* Let $G'$ be the corner of $\Phi(T(-x, 0), T(x, 1))$. Step 2 with $s = -1$, $t = 1$ writes the corner of $\Phi(T(-x, \alpha), T(x, \beta))$ as $\alpha u + \beta v$, with $v = G'$. Inversion against $\Phi(t_{12}, t_{23})$ gives $u = -G(x)$. Moreover $T(-x, 1)$ and $T(x, -1)$ commute, so Step 1 gives $u - v = 0$. Hence $G' = -G(x)$.

*Step 6: eliminating $G$.* Equation (1) at $-x$ in place of $x$ (also $(-x)^n = 0$), together with Step 5, reads $-D - \tfrac12 + Q(x) - E(x)\, G(x) = 0$, where $D = q(x) - q(-x)$. In $S$ the truncated exponential satisfies $E(x)E(-x) = 1$ and $E(x)^2 = e^x$. Multiplying (1) by $E(x)^2$ and adding the equation at $-x$ removes $G$:
$$
  (e^x - 1)\, D - \tfrac12 (e^x + 1) + e^x Q(-x) + Q(x) = 0 \quad\text{in } S .
$$
Read this as a congruence of power series modulo $x^n$ and multiply by $x$. Then use $x Q(x) = e^{x/2} - 1$ and $x\, e^x Q(-x) = e^x - e^{x/2}$:
$$
  x\, D\, (e^x - 1) \equiv \frac{x}{2}(e^x + 1) - (e^x - 1) \pmod{x^{n+1}} .
$$

*Step 7: the Bernoulli numbers.* From $\dfrac{x}{e^x - 1} + \dfrac{x}{2} = \dfrac{x}{2} \cdot \dfrac{e^x + 1}{e^x - 1}$, and $B_1 = -\tfrac12$ with $B_m = 0$ for odd $m \ge 3$, the right side equals $(e^x - 1) \sum_{k \ge 1} B_{2k}\, x^{2k} / (2k)!$. Write $e^x - 1 = x\, u(x)$ with $u$ a unit power series, and cancel $x\, u(x)$:
$$
  x\, D \equiv \sum_{k \ge 1} \frac{B_{2k}}{(2k)!}\, x^{2k} \pmod{x^n} .
$$
Since $D = q(x) - q(-x) = 2 \sum_{j \text{ odd}} c_j(\Phi)\, x^j$, the coefficient of $x^{2k}$ on the left is $2\, c_{2k-1}(\Phi)$. For $2k < n$, that is $2k + 1 < N$, this gives $2\,(2k)!\, c_{2k-1}(\Phi) = B_{2k}$. One degree is lost, compared with $2k < N$. A product of $\ell$ small matrices is only divisible by $x^{\ell - 1}$, so $S = \mathbb{Q}[x]/(x^n)$ with $n = N - 1$ is the largest truncation in which the words of length $N$ in small matrices vanish, and every identity holds only modulo $x^n$. $\square$
