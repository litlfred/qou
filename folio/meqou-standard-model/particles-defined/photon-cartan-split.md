*Let $R$ be a commutative ring in which $q$ and $[2]_q = q + q^{-1}$ are units, $h = q - q^{-1}$ and $[3]_q = q^2 + 1 + q^{-2}$. On the two-dimensional representation $V_{[2,1]}$ of $H_3(R,q)$, in the basis adapted to $H_2 \subset H_3$ (Gelfand–Tsetlin flag), take*

$$
  \sigma_0 \mapsto \begin{pmatrix} q & 0 \\ 0 & -q^{-1}\end{pmatrix},\qquad
  \sigma_1 \mapsto \frac{1}{[2]_q}\begin{pmatrix} -q^{-2} & [3]_q \\ 1 & q^{2}\end{pmatrix}.
$$

*Then:*

1. *These matrices satisfy the quadratic relation $\sigma^2 = h\sigma + 1$ and the braid relation. Moreover $\operatorname{tr}\sigma_1 = h$ and $\det\sigma_1 = -1$.*
2. *The photon vertex $V = \sigma_0\sigma_1^{-1}$ is $\frac{1}{[2]_q}\begin{pmatrix} -q^{3} & q[3]_q \\ -q^{-1} & -q^{-3}\end{pmatrix}$, with $\operatorname{tr}V = -(1 + h^2)$ and $\det V = 1$.*
3. *(Cartan split.) Let $\mathfrak k = \{X : \sigma_0X = X\sigma_0\}$ and $\mathfrak p = \{X : \sigma_0X + X\sigma_0 = hX\}$. In any $R$-algebra containing an element $\sigma_0$ with $\sigma_0^2 = h\sigma_0 + 1$, in particular in $H_3(R,q)$ itself, $[\mathfrak k, \mathfrak p] \subseteq \mathfrak p$ and $[\mathfrak p, \mathfrak p] \subseteq \mathfrak k$. Every $X$ splits uniquely as $X = X_{\mathfrak k} + X_{\mathfrak p}$: with the idempotent $e = [2]_q^{-1}(\sigma_0 + q^{-1})$, $X_{\mathfrak k} = eXe + (1-e)X(1-e)$ and $X_{\mathfrak p} = eX(1-e) + (1-e)Xe$, and $\mathfrak k \cap \mathfrak p = 0$. On $V_{[2,1]}$ the element $J = [2]_q^{-1}(2\sigma_0 - h)$ of $H_2$ acts as $\operatorname{diag}(1,-1)$, so $\mathfrak k$ and $\mathfrak p$ are the diagonal and off-diagonal matrices, and $[[\mathfrak p,\mathfrak p],\mathfrak p] \subseteq \mathfrak p$ makes $\mathfrak p$ a Lie triple system. The generator $\sigma_0$ lies in $\mathfrak k$. The $\mathfrak p$ parts of $\sigma_1$ and $V$ have lower entries $[2]_q^{-1}$ and $-q^{-1}[2]_q^{-1}$, both units. For the photon $\gamma = \mathbf 1 + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}V$, the $\mathfrak p$ part has entries $(\varphi_1 + q\varphi_{01})[3]_q/[2]_q$ and $(\varphi_1 - q^{-1}\varphi_{01})/[2]_q$.*
4. *(Off-diagonal product.) $V_{01}V_{10} = -[3]_q/[2]_q^2 = -\bigl(1 - [2]_q^{-2}\bigr)$. This equals $-\mathrm{tr}_M(P_+)$, where $P_+ = (\sigma + q^{-1})/[2]_q$ and $\mathrm{tr}_M$ is the Markov trace at $z = q - 1/[2]_q$. It also equals $\kappa_4 = (z - q)(qz + 1)/q$.*
5. *(Transverse mode.) $\sigma_0 - \sigma_1$ is traceless on $V_{[2,1]}$. On every one-dimensional representation it acts by $0$, so it is supported on the $(2,1)$ block alone.*

The split of item 3 is fixed by $\sigma_0$ alone, not by a basis: it is the Peirce decomposition of $H_3$ for the idempotent $e$, the projection onto the $q$-eigenspace of $\sigma_0$. The Gelfand–Tsetlin basis only makes it visible, as the diagonal and off-diagonal matrices. Replacing $\sigma_0$ by a conjugate $g\sigma_0g^{-1}$ conjugates the split by $g$. The matrices themselves depend on the basis; their traces and determinants do not. The off-diagonal product of item 4 is an invariant of the pair $(\sigma_0, V)$, not of $V$ alone. For any $M$,

$$
  [2]_q^2\,M_{01}M_{10} = \bigl(\operatorname{tr}(\sigma_0 M) + q^{-1}\operatorname{tr}M\bigr)\bigl(q\operatorname{tr}M - \operatorname{tr}(\sigma_0 M)\bigr) - [2]_q^2\det M,
$$

so the product is unchanged by any simultaneous change of basis of $\sigma_0$ and $M$, in particular by the diagonal rescalings that fix the flag. It is not invariant under a change of basis of $M$ alone.

The coincidence in item 4 is structural for this block. Both values are $-([2]_q^2 - 1)/[2]_q^2$, and $[2]_q^2 - 1 = [1]_q[3]_q$ is the case $n = 1$ of the Chebyshev identity $[n+1]_q^2 - 1 = [n]_q[n+2]_q$. That identity is both Hoefsmit's off-diagonal product at axial distance $2$ and the quantum-dimension ratio of $V_{1/2}\otimes V_{1/2} = V_0 \oplus V_1$.

In terms of the loop value $\delta = [2]_q$ ([vacuum-ring descent](#meqou-foundations:prop:q-integers-over-vacuum-ring)), $[3]_q = \delta^2 - 1$, $\operatorname{tr}V = -(1 + h^2) = 3 - \delta^2$ and $\det V = 1$ lie in the vacuum ring, and $V_{01}V_{10} = -(\delta^2 - 1)/\delta^2$ lies there once $\delta$ is inverted. The Chebyshev identity is the Cassini identity $u_{n+1}^2 - u_n u_{n+2} = 1$ of the recursion $u_{n+2} = \delta u_{n+1} - u_n$, an identity in $\delta$ alone.
