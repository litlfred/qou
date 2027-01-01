For item 1, the four two-letter words are already linked by conjugations \cite{kassel2008}. The half twist $\Delta = s_0s_1s_0$ exchanges $s_0$ and $s_1$ under conjugation, so it sends $s_0s_1^{-1}$ to $s_1s_0^{-1}$. Conjugating $s_1s_0^{-1}$ by $s_0^{-1}$ gives $s_0^{-1}s_1$, and conjugating $s_0s_1^{-1}$ by $s_1^{-1}$ gives $s_1^{-1}s_0$. The four-letter word reduces to a two-letter one by the braid relation. The relation $s_0s_1s_0 = s_1s_0s_1$ gives $s_1^{-1}s_0s_1 = s_0s_1s_0^{-1}$, so
$$
  s_1^{-1}s_0s_1s_0^{-1} = s_0\,(s_1s_0^{-1})\,s_0^{-1},
$$
which is a conjugate of $s_1s_0^{-1}$ and hence of $s_0s_1^{-1}$.

For item 2, a cyclic $\tau$ takes one value on a conjugacy class of units, so it cannot tell apart elements that conjugation exchanges. Conjugate elements also have conjugate squares, because $(u x u^{-1})^2 = u x^2 u^{-1}$. So it is enough to compute $\tau(\gamma^2) - \tau(\gamma'^2)$ and see when it is nonzero.

Expand both squares. Terms that do not involve the vertex are the same in $\gamma^2$ and $\gamma'^2$ and cancel. The constant-times-vertex terms cancel because $\tau(V) = \tau(V')$. The vertex-squared terms cancel because $V' = \Delta V \Delta^{-1}$, so $V'^2 = \Delta V^2 \Delta^{-1}$. What remains are the products of a crossing with a vertex:

- Four of them are conjugates of a single crossing. For example $\sigma_0 V' = \sigma_0\sigma_1\sigma_0^{-1}$ has the trace of $\sigma_1$, and $\sigma_1 V = \sigma_1\sigma_0\sigma_1^{-1}$ has the trace of $\sigma_0$.
- The other four contain a square, after a cyclic rotation under τ, which the Hecke relation $\sigma_0^2 = h\sigma_0 + \mathbf{1}$ reduces. For example $\sigma_0 V = \sigma_0^2\sigma_1^{-1} = hV + \sigma_1 - h\mathbf{1}$.

Since $\tau(\sigma_0) = \tau(\sigma_1)$, collecting the terms leaves $2h\varphi_{01}(\varphi_0 - \varphi_1)(\tau(V) - \tau(\mathbf{1}))$.

On the two-dimensional block the trace of $V$ is $-(1 + h^2)$ and the trace of $\mathbf{1}$ is $2$. So $\tau(V) - \tau(\mathbf{1}) = -(3 + h^2) = -[3]_q$, and $2h[3]_q = 2(q^3 - q^{-3})$. $\square$
