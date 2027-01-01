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

So the vertex acts as the identity on the two one-dimensional blocks and as an element of $\mathrm{SL}_2(K)$ on $V_{(2,1)}$. Over $\mathbb{R}$ with $1 \le q < \varphi$ it is elliptic, hence $V = \exp X$ for an element $X$ of $\mathfrak{sl}_2(\mathbb{R})$, a rotation generator; at $q = 1$ it is the rotation by $2\pi/3$. At $q = \varphi$ it is minus a unipotent element other than $-1$, and for $q > \varphi$ minus a hyperbolic one; neither is the exponential of a real element of $\mathfrak{sl}_2$. With $q = e^{\hbar}$, $\operatorname{tr} V = 1 - 2\cosh 2\hbar = -1 - 4\sinh^2\hbar$ is an even function of $\hbar$, so it has no term of first order.
