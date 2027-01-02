*Let $k$ be a commutative ring and let $q \in k$ be a root of $x^2 - \delta x + 1$, so that $q$ is a unit with $q^{-1} = \delta - q$ and $\delta = [2]_q$. Put $h = q - q^{-1} = 2q - \delta$, and let $z \in k$ satisfy the two-row Markov relation $z\,\delta = q^2$. Let $\mathrm{tr}_M$ be the Markov trace on $H_3(q)$ with parameter $z$. For every [photon](#def:photon),*

$$
  \mathrm{tr}_M\,\gamma(\varphi_0, \varphi_1, \varphi_{01}) = 1 + z\,(\varphi_0 + \varphi_1) + z\,(z - h)\,\varphi_{01}.
$$

*If $p \in k$ is a root of $x^2 - \varepsilon x + 1$, $z' \varepsilon = p^2$, and $p$ gives the same function of $(\varphi_0, \varphi_1, \varphi_{01})$, then*

$$
  (p - q)\,[4]_q = 0, \qquad [4]_q = \delta\,(\delta^2 - 2).
$$

*Here $\delta$ is a unit, since $z\,\delta\,(\delta - q)^2 = 1$. So over an integral domain, $p = q$ or $[4]_q = 0$; since $q^4 + 1 = q^2(\delta^2 - 2)$, the second case is $q^4 = -1$.*

**Proof.** The response is a polynomial in the three photon weights, so equal responses have equal coefficients. The Markov rules give $\mathrm{tr}_M(\sigma_i) = z$ and $\mathrm{tr}_M(\sigma_0\sigma_1^{-1}) = \mathrm{tr}_M\bigl(\sigma_0(\sigma_1 - h)\bigr) = z^2 - hz$, which is the displayed formula. The coefficient of $\varphi_0$ then says $z' = z$, and the coefficient of $\varphi_{01}$ says $z(h' - h) = 0$, where $h' = 2p - \varepsilon$. No division is needed to cancel $z$: it is a unit, because $z \cdot \delta(\delta - q)^2 = q^2 (\delta - q)^2 = 1$. So $h' = h$, that is $\varepsilon = \delta + 2a$ with $a = p - q$.

It remains to see what the two root conditions allow for $a$. Substituting $p = q + a$ into $p^2 - \varepsilon p + 1 = 0$ and using $q^2 - \delta q + 1 = 0$ leaves $a(a + \delta) = 0$: the second root is $q$ itself or sits on the other branch $-q^{-1}$, where $\varepsilon = -\delta$. Equality of the Markov parameters, $p^2 \delta = q^2 \varepsilon$, reduces in the same way to $a(a\delta + 2) = 0$. Multiplying the first relation by $\delta$ and subtracting the second gives $a(\delta^2 - 2) = 0$. On the other branch the Markov parameters are $z$ with $z\delta = q^2$ and $z'$ with $z'\delta = -q^{-2}$, and $\delta(z - z') = q^2 + q^{-2} = \delta^2 - 2$, so they can agree only when $\delta^2 = 2$. Multiplying by $\delta$ gives $(p - q)[4]_q = 0$, and $[4]_q = q^3 + q + q^{-1} + q^{-3} = \delta^3 - 2\delta$ is a direct expansion. $\square$
