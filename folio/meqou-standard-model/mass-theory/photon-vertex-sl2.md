*Let $K$ be a commutative ring, $q \in K$ a unit, $h = q - q^{-1}$, and let $S_0, S_1$ be the images of $\sigma_0, \sigma_1$ on the two-dimensional block $V_{(2,1)}$ of $H_3(q)$. The vertex $V = S_0 S_1^{-1}$ of the [photon](#def:photon) satisfies*

$$
  \det V = 1, \qquad \operatorname{tr} V = -(1 + h^2) = 2 - [3]_q ,
$$

*and both one-dimensional characters of $H_3(q)$ send $\sigma_0\sigma_1^{-1}$ to $1$. If $K$ is ordered, then $-2 < \operatorname{tr} V$ if and only if $h^2 < 1$, $\operatorname{tr} V = -2$ if and only if $h^2 = 1$, and $\operatorname{tr} V < -2$ if and only if $h^2 > 1$. For $q > 0$, $h < 1$ if and only if $q^2 < q + 1$, that is, $q$ lies below the golden ratio $\varphi = (1 + \sqrt 5)/2$.*

**Proof.** Everything follows from two facts about the generators: each satisfies the Hecke quadratic relation, and on $V_{(2,1)}$ they act by explicit $2 \times 2$ matrices. Writing $q^{-1}$ for the inverse of $q$, the Specht matrices

$$
  S_0 = \begin{pmatrix} q & 1 \\ 0 & -q^{-1} \end{pmatrix}, \qquad
  S_1 = \begin{pmatrix} -q^{-1} & 0 \\ 1 & q \end{pmatrix}
$$

each satisfy $S^2 = h S + 1$, and they satisfy the braid relation $S_0 S_1 S_0 = S_1 S_0 S_1$; so they define a representation of $H_3(q)$, the block $V_{(2,1)}$.

*The inverse.* The quadratic relation reads $S_1 (S_1 - h) = 1$, so $S_1^{-1} = S_1 - h$, and the vertex is a polynomial in the generators with no division: $V = S_0 S_1 - h S_0$.

*The determinant.* Each generator has eigenvalues $q$ and $-q^{-1}$, so $\det S_0 = \det S_1 = -1$, and $\det V = \det S_0 \cdot (\det S_1)^{-1} = (-1)(-1) = 1$.

*The trace.* Multiplying out, $S_0 S_1 = \begin{pmatrix} 0 & q \\ -q^{-1} & -1 \end{pmatrix}$, so $\operatorname{tr}(S_0 S_1) = -1$, while $\operatorname{tr} S_0 = q - q^{-1} = h$. Hence $\operatorname{tr} V = \operatorname{tr}(S_0 S_1) - h \operatorname{tr} S_0 = -1 - h^2$. Since $[3]_q = q^2 + 1 + q^{-2} = h^2 + 3$, this is also $2 - [3]_q$.

*The one-dimensional characters.* The trivial character sends $\sigma_0 \mapsto q$ and $\sigma_1^{-1} \mapsto q^{-1}$, so $\sigma_0\sigma_1^{-1} \mapsto q \cdot q^{-1} = 1$; the sign character sends $\sigma_0 \mapsto -q^{-1}$ and $\sigma_1^{-1} \mapsto -q$, so $\sigma_0\sigma_1^{-1} \mapsto (-q^{-1})(-q) = 1$.

*The ordered cases.* In an ordered ring, $-(1 + h^2)$ compared with $-2$ is $1$ compared with $h^2$, which gives the three cases. For $q > 0$, multiplying $q - q^{-1} < 1$ by $q$ gives the equivalent $q^2 - 1 < q$, that is $q^2 < q + 1$, whose positive boundary is $\varphi$. $\square$

So the vertex acts as the identity on the two one-dimensional blocks and as an element of $\mathrm{SL}_2(K)$ on $V_{(2,1)}$. Over $\mathbb{R}$ its type is as follows.

- *If $h^2 < 1$, in particular if $1 \le q < \varphi$, $V$ is elliptic:* $V = \cos\theta + \sin\theta\,J = \exp(\theta J)$ with $J^2 = -1$, $\operatorname{tr} J = 0$ and $2\cos\theta = \operatorname{tr} V$. So $V$ is the exponential of an element of $\mathfrak{sl}_2(\mathbb{R})$. At $q = 1$, $\theta = 2\pi/3$ and $V^3 = 1$.
- *If $h^2 = 1$, in particular if $q = \varphi$,* then $(-V - 1)^2 = 0$ and $V \neq -1$, so $-V$ is unipotent and not the identity. *If $h^2 > 1$,* then $\operatorname{tr}(-V) > 2$, so $-V$ is hyperbolic. In both cases $V$ is not the exponential of any real matrix.

For the first case, put $c = \cos\theta = \tfrac12\operatorname{tr} V$, which lies strictly between $-1$ and $1$, and $J = (V - c)/\sin\theta$. The Cayley–Hamilton equation $V^2 = 2cV - 1$ gives $(V - c)^2 = c^2 - 1 = -\sin^2\theta$, so $J^2 = -1$, and $\exp(\theta J) = \cos\theta + \sin\theta\,J$ as for complex numbers. For the second case, $(V + 1)^2 = (\operatorname{tr} V + 2)V = (1 - h^2)V$. An exponential $\exp X$ is the square of $W = \exp(X/2)$. If $W^2 = V$, then $(\det W)^2 = 1$ and $\operatorname{tr} V = (\operatorname{tr} W)^2 - 2\det W$. For $\det W = -1$ this is at least $2$, which is impossible. For $\det W = 1$ it is at least $-2$, so $\operatorname{tr} V = -2$ and $\operatorname{tr} W = 0$, and then $V = W^2 = -\det W = -1$. But the upper right entry of $V = S_0S_1^{-1}$ is $q^{-1}$, not $0$.

With $q = e^{\hbar}$, $\operatorname{tr} V = 1 - 2\cosh 2\hbar = -1 - 4\sinh^2\hbar$ is an even function of $\hbar$, so it has no term of first order.
