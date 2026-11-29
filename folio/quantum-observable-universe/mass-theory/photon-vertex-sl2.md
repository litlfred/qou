*Let $K$ be a field, $h = q - q^{-1}$, and let $S_0, S_1$ be the images of $\sigma_0, \sigma_1$ on the two-dimensional block $V_{(2,1)}$ of $H_3(q)$. The vertex $V = S_0 S_1^{-1}$ of the [photon](#def:photon) satisfies*

$$
  \det V = 1, \qquad \operatorname{tr} V = -(1 + h^2) = 2 - [3]_q ,
$$

*and both one-dimensional characters of $H_3(q)$ send $\sigma_0\sigma_1^{-1}$ to $1$. If $K$ is ordered, then $-2 < \operatorname{tr} V$ if and only if $h^2 < 1$, $\operatorname{tr} V = -2$ if and only if $h^2 = 1$, and $\operatorname{tr} V < -2$ if and only if $h^2 > 1$. For $q > 0$, $h < 1$ if and only if $q^2 < q + 1$, that is, $q$ lies below the golden ratio $\varphi = (1 + \sqrt 5)/2$.*

**Proof.** The determinant and trace are computed from the Hecke relation and the character values of $V_{(2,1)}$. The trivial character gives $q \cdot q^{-1} = 1$ and the sign character gives $(-q^{-1})(-q) = 1$. The three cases compare $-(1 + h^2)$ with $-2$. For $q > 0$, $q - q^{-1} < 1$ is $q^2 - 1 < q$. $\square$

So the vertex acts as the identity on the two one-dimensional blocks and as an element of $\mathrm{SL}_2(K)$ on $V_{(2,1)}$. Over $\mathbb{R}$ with $1 \le q < \varphi$ it is elliptic, hence $V = \exp X$ for an element $X$ of $\mathfrak{sl}_2(\mathbb{R})$, a rotation generator; at $q = 1$ it is the rotation by $2\pi/3$. At $q = \varphi$ it is minus a unipotent element other than $-1$, and for $q > \varphi$ minus a hyperbolic one; neither is the exponential of a real element of $\mathfrak{sl}_2$. With $q = e^{\hbar}$, $\operatorname{tr} V = 1 - 2\cosh 2\hbar = -1 - 4\hbar^2 + O(\hbar^4)$ has no term of first order in $\hbar$.
