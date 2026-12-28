Let $R$ be a commutative ring with a unit $q$, let $h = q - q^{-1}$, and let $A$ be an $R$-algebra with elements $\sigma_0, \sigma_1$ that satisfy $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$ and $\sigma_i^2 = h\,\sigma_i + 1$. Let $T = (\sigma_0\sigma_1)^3$ be the full turn, let

$$
  \gamma = w\,\mathbf{1} + \varphi_0\,\sigma_0 + \varphi_1\,\sigma_1 + \varphi_{01}\,\sigma_0\sigma_1^{-1}, \qquad s = \varphi_0 + \varphi_1 ,
$$

with $w = 1$ for the standard representative of the [photon](#def:photon), and for $c \in R$ let

$$
  S_c = 1 + c\,\sigma_0 + c\,\sigma_1 + c^2 \sigma_0\sigma_1 + c^2 \sigma_1\sigma_0 + c^3 \sigma_0\sigma_1\sigma_0, \qquad S_+ = S_{q}, \quad S_- = S_{-q^{-1}} .
$$

1. **A turn sorts the channels.** $T\,S_+ = q^{6}\,S_+$ and $T\,S_- = q^{-6}\,S_-$.
2. **Listening to three turns.** With $\kappa = h^2\,(q^4 + 1 + q^{-4})$,
   $$
     (T - 1)(T - q^{-6}) = \kappa\,S_+, \qquad (T - 1)(T - q^{6}) = \kappa\,S_- .
   $$
3. **One number in each outer channel.** $\gamma\,S_+ = (w + q\,s + \varphi_{01})\,S_+$ and $\gamma\,S_- = (w - q^{-1} s + \varphi_{01})\,S_-$.
4. **Three numbers at most.** If $\tau \colon A \to R$ is linear with $\tau(xy) = \tau(yx)$ and $k \in A$ is central, then
   $$
     \tau(k\,\gamma) = w\,\tau(k) + s\,\tau(k\,\sigma_0) + \varphi_{01}\,\tau(k\,\sigma_0\sigma_1^{-1}) .
   $$
