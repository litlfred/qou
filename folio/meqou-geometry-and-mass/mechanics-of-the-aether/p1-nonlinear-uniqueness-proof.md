The advection is a convolution, so its size is controlled by the sum of the absolute values of the modes of $v$. That sum is where the Sobolev norm enters. After that, the energy inequality supplies an integrable bound on the enstrophy, and Gronwall's inequality does the rest.

*Item 1.* Since $|c_{m,k}| \le |w_k|$, the mode $B(v,v)_m$ is at most $\sum_k |w_k v_k|\,|v_{m-k}|$. Young's inequality for convolutions gives
$$
  \sum_m B(v,v)_m^2 \le \Bigl( \sum_k |v_k| \Bigr)^2 \Omega .
$$
Write $|v_k| = (1 + w_k^2)^{-1/2} \cdot (1 + w_k^2)^{1/2} |v_k|$ and apply Cauchy--Schwarz: $\bigl( \sum_k |v_k| \bigr)^2 \le S_F\,(E + \Omega)$.

*Item 2.* Differentiate the energy. The advection does no work, so $E' = -2\nu\,\Omega$. In particular $E$ decreases, and the integral of $\Omega$ over any time interval is at most $E(0)/2\nu$.

Differentiate the enstrophy: $\Omega' = -2 \sum_m w_m^2 v_m B(v,v)_m - 2\nu \sum_m (w_m^2 v_m)^2$. The elementary inequality $2|xy| \le 2\nu x^2 + y^2/2\nu$ absorbs the factor $w_m^2 v_m$ into the viscous term and leaves $\tfrac{1}{2\nu} \sum_m B(v,v)_m^2$. By item 1,
$$
  \Omega' \le \frac{S}{2\nu}\,(E + \Omega)\,\Omega .
$$
This is a linear inequality for $\Omega$ whose coefficient has a known integral. The function $g(t) = \frac{S E(0)}{2\nu}\, t - \frac{S}{4\nu^2}\, E(t)$ has $g' \ge \frac{S}{2\nu}(E + \Omega)$, because $-E' = 2\nu\,\Omega$. So $\Omega\, e^{-g}$ decreases, and over a time $t$
$$
  \Omega(t) \le \Omega(0) \exp\Bigl( \frac{S E(0)\,t}{2\nu} + \frac{S E(0)}{4\nu^2} \Bigr).
$$
This bound still grows with $t$. To remove the growth, restart the clock. For $t \ge 1$ consider the window $[t-1, t]$. The energy falls by at most $E(0)$ there, so by the mean value theorem there is a time $r$ in the window with $2\nu\,\Omega(r) \le E(0)$. Apply the last bound from $r$ to $t$, a time at most $1$. For $t \le 1$ start at $0$. Both cases give the stated bound.

*Item 3.* Let $z = u - v$ and $Z = \sum_k z_k^2$. Since $B$ is bilinear, $B(u,u) - B(v,v) = B(u,z) + B(z,v)$. The first term is bounded as in item 1 by $S_F\,\Omega_u\,(Z + \Omega_z)$ and the second by $S_F\,(E_v + \Omega_v)\,\Omega_z$, where the subscript names the velocity. Pair both with $2z$ and absorb each factor $\Omega_z$ into the viscous term $2\nu\,\Omega_z$. What is left is
$$
  Z' \le \Bigl( \nu + \frac{S_F}{\nu}\,(\Omega_u + E_v + \Omega_v) \Bigr) Z .
$$
The energy $E_v$ decreases, so by item 2 the bracket is bounded by a constant $K$ for all time. So $Z(t) \le Z(0)\,e^{Kt} = 0$. $\square$
