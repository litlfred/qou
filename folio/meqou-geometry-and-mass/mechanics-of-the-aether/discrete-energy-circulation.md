Let $C^0 \xrightarrow{d_0} C^1 \xrightarrow{d_1} C^2$ be the cochain complex of a finite oriented $2$-complex over a commutative ring $R$, with the pairing $\langle x, y\rangle = \sum_i x_i y_i$ on each $C^k$ and transposes $d_k^{\mathsf T}$. Let $\Delta_1 = d_0 d_0^{\mathsf T} + d_1^{\mathsf T} d_1$. Suppose a velocity $v \in C^1$ with rate of change $\dot v$ obeys the discrete Navier--Stokes equation

$$
  \dot v = -B - d_0 p - \nu\, \Delta_1 v
$$

with pressure $p \in C^0$, viscosity $\nu \in R$ and advection $B \in C^1$. Write $\omega = d_1 v$ for the vorticity.

1. **Hodge orthogonality.** $\langle d_0 a, d_1^{\mathsf T} w\rangle = 0$ for all $a \in C^0$ and $w \in C^2$. If $v$ is incompressible, $d_0^{\mathsf T} v = 0$, then the pressure does no work: $\langle v, d_0 p\rangle = 0$.
2. **Energy equality.** If $v$ is incompressible and the advection does no work, $\langle v, B\rangle = 0$, then
$$
  \langle v, \dot v\rangle = -\nu\, \langle \omega, \omega\rangle .
$$
Over an ordered ring with $\nu \ge 0$ this gives $\langle v, \dot v\rangle \le 0$.
3. **Harmonic circulation.** If $h \in C^1$ is harmonic, $d_1 h = 0$ and $d_0^{\mathsf T} h = 0$, then $\langle h, \dot v\rangle = -\langle h, B\rangle$: neither pressure nor viscosity changes the circulation along $h$.
4. **Total circulation.** If the faces sum to a cycle, as on a closed oriented surface, then $\sum_f \omega_f = 0$ for every $v$.
