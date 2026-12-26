*Let $K$ be an ordered field and let $d_0^2$, $\Omega_0$ and $r$ be positive elements of $K$. For $0 \le t < d_0^2/r$ put $d^2(t) = d_0^2 - rt$ and $\Omega(t) = \Omega_0\,d_0^2/d^2(t)$, and let $c = r/(d_0^2\,\Omega_0)$.*

*(a) $d^2(t)\,\Omega(t) = d_0^2\,\Omega_0$ and $\Omega(t) = \dfrac{\Omega_0}{1 - c\,\Omega_0\,t}$. If $0 \le s$ and $t + s < d_0^2/r$, then $\dfrac1{\Omega(t)} - \dfrac1{\Omega(t+s)} = c\,s$.*

*(b) If $\delta \ge 0$ and $t + \delta < d_0^2/r$, then $\Omega(t+\delta) \ge \Omega(t) + c\,\delta\,\Omega(t)^2$.*

*(c) For every $M > \Omega_0$ there is a $t$ with $0 < t < d_0^2/r$ and $\Omega(t) = M$.*

*(d) Let $V(t) \ge 0$ satisfy $V(t)^2 = V_0^2\,d_0^2/d^2(t)$ with $V_0 > 0$. If $d^2(t)^3 \le V_0^2\,d_0^2$, then $V(t) \ge d^2(t)$.*

The two functions solve $(d^2)' = -r$ and $\Omega' = (r/d^2)\,\Omega$, a model of the [Biot–Savart approach](#rem:townsend-biot-savart-strain) of an anti-parallel pair with $r = \Gamma/\pi$, in which the strain grows as the separation closes. By (a) this phase is the equation $\Omega' = c\,\Omega^2$ with a constant $c$, and by (b) every time step before the collision satisfies the hypothesis of [part (d) of the step bounds](#prop:enstrophy-step-bounds). By (c) the enstrophy of the model has no bound before the collision time $d_0^2/r$.

The phase ends before that. In (d), $V$ is a squared core radius that is stretched at the rate $V' = rV/(2d^2)$, without viscosity. This is half the rate $2\alpha V = rV/d^2$ of [the Townsend equations](#rem:townsend-biot-savart-strain); with that rate the cores would overlap at $(d^2)^2 = V_0\,d_0^2$, again at a positive separation. The cores overlap when $V \ge d^2$, which happens at the latest when $(d^2)^3 = V_0^2\,d_0^2$, at a positive separation. This is the engagement separation used in [the Crow estimate](#rem:crow-approach-amplification), and it does not depend on $r$. All of this concerns the two-dimensional model and not a solution of the Navier–Stokes equation.
