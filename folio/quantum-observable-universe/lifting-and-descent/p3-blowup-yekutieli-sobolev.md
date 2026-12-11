Navier–Stokes regularity can be read through the [tower smoothness and obstruction level](#def:blowup-yekutieli) of a velocity field. The steps below are heuristic: the dependence of $\kappa_n(v)$ on the $n$-th jet of $v$, and the resulting link between Sobolev regularity and obstruction level, are not derived.

**Blowup as obstruction.** At $q = 1$, the spectral decay is polynomial: $|\hat{v}_k(t)| \sim k^{-s}$ for some Sobolev exponent $s$. The obstruction class $\kappa_n(v_1(t))$ at level $n$ depends on the $n$-th jet of $v$, which requires derivatives of order $n$. If $v \in H^s$ with $s$ finite, the $n$-th jet is undefined for $n > s$. The lifting fails:
$$
  \kappa_n(v_1(t)) \neq 0
  \quad\text{for}\quad
  n > s(t),
$$
where $s(t)$ is the Sobolev regularity at time $t$.

**Finite-time blowup means finite obstruction level.** If a NS solution loses regularity at time $T^*$, its Sobolev exponent $s(t) \to s^*$ as $t \to T^{*-}$ for some finite $s^* \geq 0$. The **obstruction level** is:
$$
  n^* = \lfloor s^* \rfloor + 1.
$$
The velocity field ceases to lift at this level. The blowup localises here:
- **Below $n^*$**: the velocity is smooth and lifts perfectly.
- **At $n^*$**: the obstruction class $\kappa_{n^*}$ is nonzero. The twisted 2-cocycle condition ([:refterm[descent]{#descent} condition](#prop:descent-condition)) fails.
- **Above $n^*$**: the velocity field has no lift to those levels of the tower.
