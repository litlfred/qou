A vector in the kernel of $G$ can be changed by a multiple of the antisymmetriser until its last coordinate is $0$, and then the leading minor $\det G_5$ kills the other five. So at the Markov parameter $z = q^3/(q^2+1)$, over every commutative ring in which $(q^4+1)(q^4+q^2+1)$ is not a zero divisor, the radical of the bilinear pairing is exactly the line of the $q$-antisymmetriser, the $(1^3)$ Wedderburn block on which $y_{(1^3)} = 0$, and the pairing is non-degenerate on the five-dimensional quotient $\mathrm{TL}_3(q)$.

Any statement about the **signature** must name its pairing. Put
$$
  a(q) = \frac{q^4+q^2+1}{(q^2+1)^2}, \qquad b(q) = \frac{q^8+q^6+2q^4+q^2+1}{q^2+1}.
$$
At $z = q^3/(q^2+1)$ the characteristic polynomial of the bilinear Gram matrix $\mathrm{tr}_M(b_i b_j)$ factors as $\lambda(\lambda - a)^3(\lambda + a)(\lambda - b)$, so its eigenvalues are $0$, $a$ (three times), $-a$ and $b$, and the bilinear pairing is indefinite. The star pairing $\mathrm{tr}_M(b_i b_j^*)$, where the Hecke star $T_w^* = T_{w^{-1}}$ exchanges $L_+ \leftrightarrow L_-$ on this basis, interchanges the columns of $L_+$ and $L_-$; its characteristic polynomial factors as $\lambda(\lambda - a)^4(\lambda - b)$, and it is positive semidefinite of signature $(5,0,1)$ ([the star form](#prop:markov-gram-star-positive)).

Both factorisations hold over every commutative ring in which $q$ and $q^2+1$ are invertible. The table $G$ does not change when $\sigma_0, \sigma_1$ are interchanged, or when $L_+, L_-$ are. So $\sigma_0 - \sigma_1$ and $L_+ - L_-$ are eigenvectors, with eigenvalues $hz + 1 - z^2 = a$ and $g_{15} - g_{34} = -a$ (for the star pairing, $+a$), and the other four eigenvalues belong to the span of $1$, $\sigma_0 + \sigma_1$, $L_+ + L_-$, $e^-$, on which the two pairings agree and the characteristic polynomial is $\lambda(\lambda-a)^2(\lambda-b)$. The indefiniteness is visible on two elements: $\mathrm{tr}_M(1 \cdot 1) = 1$ and $\mathrm{tr}_M\bigl((L_+ - L_-)^2\bigr) = -2a$, where $a > 0$ over ordered coefficients.

What survives both pairings is the single null direction.

At the paper's working value $q_0$ the bilinear spectrum is $(-0.75270211,\ 0,\ +0.75270211^{\times 3},\ +4.23033923)$, the values of $-a, 0, a, b$ there. The star form has eigenvalues $0$, $0.752702$ (four times) and $4.230339$; the repeated value $a(q_0) = 0.75270211325196540159$ is the $T = 1$ isospin projector scalar, and the zero eigenvalue is the $(1^3)$ block. The decimals are the values of these formulas at $q_0$.
