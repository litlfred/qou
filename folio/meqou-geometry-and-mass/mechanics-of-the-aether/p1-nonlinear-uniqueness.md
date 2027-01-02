Let $F$ be a finite set of modes in a commutative group, let $w_k$ be real weights, and let
$$
  B(u, v)_m = \sum_{k \in F} c_{m,k}\, u_k\, v_{m-k}, \qquad |c_{m,k}| \le |w_k| .
$$
For a real velocity $v$ with modes in $F$ put $E = \sum_k v_k^2$, $\Omega = \sum_k w_k^2 v_k^2$ and $S_F = \sum_{k \in F} (1 + w_k^2)^{-1}$. In the [$q$-Fourier model](#def:q-fourier-model), where $w_k = [k]_q$, one has $S_F \le C_q^2$ for every $F$, with $C_q$ the [Sobolev constant](#prop:q-fourier-model-spectral-sobolev).

1. *(Advection bound.)* $\displaystyle \sum_{m \in F} B(v,v)_m^2 \le S_F\,(E + \Omega)\,\Omega$.
2. *(Bound for all time.)* Let $\nu > 0$ and let $v(t)$, $t \ge 0$, solve $v_m' = -B(v,v)_m - \nu w_m^2 v_m$ for $m \in F$. Suppose that the advection does no work, $\sum_m v_m B(v,v)_m = 0$ at every time. Then for every $S \ge S_F$ and every $t \ge 0$
$$
  \Omega(t) \le \max\Bigl( \Omega(0), \frac{E(0)}{2\nu} \Bigr)
  \exp\Bigl( \frac{S\,E(0)}{2\nu} + \frac{S\,E(0)}{4\nu^2} \Bigr).
$$
3. *(Uniqueness.)* Two such solutions with the same initial value are equal for all $t \ge 0$.

With $S = C_q^2$ the bound in item 2 does not depend on the number of modes. Item 1 has the Sobolev norm $E + \Omega$ where the energy $E$ alone [is not enough](#prop:modal-plain-norm-bounds-fail).
