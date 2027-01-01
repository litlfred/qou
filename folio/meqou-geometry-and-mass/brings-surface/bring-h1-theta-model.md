*Let $V_4 = \mathbb{F}_2^4$ carry the standard representation $\rho$ of $S_5$: $\rho(\sigma)u$ is obtained by extending $u$ to $(u_0, u_1, u_2, u_3, u_0 + u_1 + u_2 + u_3) \in \mathbb{F}_2^5$, permuting the five coordinates by $\sigma$, and keeping the first four. Let $\rho^*$ be its contragredient with respect to the dot product, so that $\rho(\sigma^{-1})u \cdot v = u \cdot \rho^*(\sigma)v$. On $H = V_4 \times V_4$ put $\Phi(\sigma)(u, v) = (\rho(\sigma)u, \rho^*(\sigma)v)$ and $\omega\bigl((u, v), (u', v')\bigr) = u \cdot v' + u' \cdot v$. Let $J$ be the $4 \times 4$ all-ones matrix, and define*

$$
  \Theta \colon H^1(\mathrm{Bring}; \mathbb{F}_2) \to H, \qquad \Theta[z] = \bigl(z_{0,\cdot},\ (J - I)\, z_{1,\cdot}\bigr),
$$

*where $z_{a,\cdot} \in \mathbb{F}_2^4$ are the two rows of periods from [the period isomorphism](#prop:bring-h1-mod-two). Then $\Theta$ is a bijection, $\Theta(\sigma \cdot x) = \Phi(\sigma)\,\Theta(x)$ for every $\sigma \in S_5$, and for all cocycles $z, w$*

$$
  \langle z \smile w, [\mathrm{Bring}]\rangle = \omega\bigl(\Theta[z], \Theta[w]\bigr).
$$

Theta characteristics of a genus-4 curve correspond to quadratic refinements of the mod-2 intersection form on $H^1(\,\cdot\,; \mathbb{F}_2)$. The model $(V_4 \times V_4, \omega, \Phi)$ is where those refinements and their $S_5$-orbits are classified in the Lean development (module `BringThetaCharacteristicsSymplectic`), following [@braden-disney-hogg-2022, §5.2–5.3]. This proposition identifies the model with the actual cohomology of the map, cup form and $S_5$-action included. So the classification and the orbit counts become statements about the map itself, not about an abstract symplectic space.
