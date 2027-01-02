Modulo the full twist, a three-strand braid is a word in an element of order two and an element of order three. The matrices of such words grow, so only the trivial word is mapped to $\pm1$.

*Surjectivity.* $\rho(\Delta) = \begin{pmatrix}0&1\\-1&0\end{pmatrix}$, and this matrix and $\rho(\sigma_0)$ generate $\mathrm{SL}(2, \mathbb Z)$.

*The structure of $B_3$.* Put $x = \Delta$ and $y = \sigma_0\sigma_1$. By the braid relation $x^2 = y^3$. Call this element $\zeta$. It is the full twist $\Delta^2$. It commutes with $x$ and $y$, and these generate $B_3$ because $\sigma_0 = y^{-1}x$ and $\sigma_1 = \sigma_0^{-1}y$. The matrices are
$$
  \rho(x) = \begin{pmatrix}0&1\\-1&0\end{pmatrix}, \qquad \rho(y) = \begin{pmatrix}0&1\\-1&1\end{pmatrix}, \qquad \rho(\zeta) = -1 .
$$

*The kernel.* Let $\rho(g) = 1$. Modulo powers of $\zeta$, which are central, $g$ is a word in which $x$ and $y^{\pm1}$ alternate. Conjugation does not change the condition that $\rho(g)$ is $1$ or $-1$. If the word has at least two letters and begins and ends with $x$, or begins and ends with a power of $y$, conjugate by this letter and reduce. The word gets shorter. If it begins with $x$ and ends with a power of $y$, conjugate by $x$, so that it ends with $x$. So after finitely many steps $g$ is conjugate, up to a power of $\zeta$, to one of the following: $1$, $x$, $y^{\pm1}$, or a non-empty product of blocks $yx$ and $y^{-1}x$. The matrices $\rho(x)$ and $\rho(y^{\pm1})$ are not $\pm1$. For the blocks
$$
  \rho(yx) = -\begin{pmatrix}1&0\\1&1\end{pmatrix}, \qquad \rho(y^{-1}x) = \begin{pmatrix}1&1\\0&1\end{pmatrix} .
$$
A non-empty product of these two matrices without the sign has entries $\ge 0$, diagonal entries $\ge 1$, and an entry off the diagonal that is $\ge 1$. So it is not $\pm1$. Hence $g$ is conjugate to a power of $\zeta$. This power is central, so $g = \zeta^n$ for some integer $n$. Then $\rho(g) = (-1)^n = 1$, so $n$ is even and $g$ is a power of $\zeta^2 = \Delta^4$. Conversely $\rho(\Delta^4) = 1$. The writhe of $\Delta^4$ is $12$, so its powers are all different.

*(b)* Let $g, h$ have writhe $0$ and let $\rho(g)$ and $\rho(h)$ be conjugate. By (a) there is $c \in B_3$ with $\rho(cgc^{-1}) = \rho(h)$, so $cgc^{-1}h^{-1} = \Delta^{4n}$ for some $n$. The writhe of the left side is $0$ and that of the right side is $12n$. So $n = 0$ and $cgc^{-1} = h$. $\square$
