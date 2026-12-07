The proof has one engine, a discrete invariant for a damped and forced rung, and then stacks it. Each rung is held below its equilibrium value; the equilibrium of one rung becomes the forcing of the next, which gives the composed bounds $B_n$; and the dissipation-scale condition makes each $B_n$ a fixed fraction of the one before.

*(1) Per-rung equilibrium.* Write $D = \nu k_n^2$ and $M = F/(\nu k_n) = k_nF/D$. The step condition reads $u(t+1) \leq (1 - \delta D)\,u(t) + \delta k_n F$, and $1 - \delta D \geq 0$ by the hypothesis $\delta\nu k_n^2 \leq 1$. If $u(t) \leq M$, then
$$
  u(t+1) \leq (1 - \delta D)M + \delta k_n F = M - \delta D M + \delta D M = M .
$$
Since $u(0) = 0 \leq M$, induction on $t$ gives $u(t) \leq M$ for every $t$. The nonnegative coefficient $1 - \delta D$ is what lets the bound pass through the step; without the time-step condition the explicit scheme could overshoot.

*(2) Trajectory composition.* Induct on the rung. Rung $0$ is bounded by $P = B_0$. If $u_n(t) \leq B_n$ for all $t$, then, because $u_n(t) \geq 0$, also $u_n(t)^2 \leq B_n^2$, so rung $n+1$ satisfies the step condition of (1) with the constant forcing $F = B_n^2$ in place of the actual trajectory. Part (1) then gives $u_{n+1}(t) \leq B_n^2/(\nu k_{n+1}) = B_{n+1}$.

*(3) Geometric collapse.* The condition $B_n \leq \theta\,\nu k_{n+1}$ gives
$$
  B_{n+1} = \frac{B_n \cdot B_n}{\nu k_{n+1}} \leq \theta\,B_n ,
$$
so $B_n \leq \theta^n B_0 = \theta^n P$, and with (2) $u_n(t) \leq \theta^n P$.

*(4) Nonlocal transfer.* With a second source of weight $\gamma$, the forcing of rung $n$ is $k_n(P_1^2 + \gamma P_2^2)$, and part (1) applies unchanged with $F = P_1^2 + \gamma P_2^2$. Under $(1 + \gamma)\max(B_j, B_{j+1}) \leq \theta\,\nu k$, the same squaring step now shrinks the larger of each consecutive pair by $\theta$, so the pairwise maxima decay at rate $\theta$ per pair. For all-pairs coupling with weight $\lambda^{n-m-1}$, use strong induction with the hypothesis that every earlier rung is at most $B$: the forcing sum is at most $B^2\sum_{j<n}\lambda^j \leq B^2/(1 - \lambda)$, so the rung is at most $B^2/((1 - \lambda)\nu k_n) \leq \theta B \leq B$ under $B \leq \theta(1 - \lambda)\nu k_n$, which keeps the induction going.

The steps are formalised in `QOU.FluidDynamics.PhysicalLayerLeray`: (1) `rung_equilibrium_forced`, (2) `trajectory_ladder_bounds`, (3) `trajectory_tail_collapse`, (4) `rung_equilibrium_two_source`, `two_source_ladder_collapse`, `trajectory_two_source_bounds` and `multi_source_ladder_uniform`. These are statements about the shell-model ladder; full Navier–Stokes triad interactions are not covered. $\square$
