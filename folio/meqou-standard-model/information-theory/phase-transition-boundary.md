Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#meqou-foundations:quantum-observable-universe} (with Haar-observable aether $A$ and rigid strand duals) containing $N$ particle knots in a region $U$. A **phase transition** occurs at a critical temperature $T_q^{(c)}$. At this temperature, the dominant saddle point of the partition function $Z_q$ jumps discontinuously between topologically distinct sectors of $\mathrm{Conf}(U)$.

The **$S^3$ boundary action** dictates the critical temperatures. It restricts the :refterm[categorical action]{#meqou-foundations:categorical-action} $\mathfrak{S}_q$ to the Hopf base $S^2$ of the fibration $S^1 \hookrightarrow S^3_q \to S^2$:
$$
  \mathfrak{S}_q^{(\partial)} = \mathrm{tr}_{M} \!\oint_{S^2} \omega_{\mathcal{F}} \,\wedge\, *\eta_q.
$$
This boundary action is an ansatz; it is not derived from $Z_q$, and its integrand is not constructed. As written, $\omega_{\mathcal{F}} \wedge *\eta_q$ is a $3$-form on the surface $S^2$ and so vanishes, and the trace of an $\mathfrak{su}(2)$-valued integral is zero; a nonzero $\mathfrak{S}_q^{(\partial)}$ needs a construction of the boundary integrand, as does the boundary term of the [bulk and boundary pressure](#meqou-geometry-and-mass:rem:quantum-pressure-remark). The critical temperatures below are therefore stated in terms of this parameter.

The gas--liquid critical temperature is
$$
  T_q^{(g \to l)} = \frac{\mathfrak{S}_q^{(\partial)}}{[2]_q}.
$$
The liquid--solid critical temperature is
$$
  T_q^{(l \to s)} = \frac{\mathfrak{S}_q^{(\partial)}}{[2]_q \cdot [n_K]_q},
$$
where $n_K$ denotes the crossing number of the particle knot.

Sublimation represents a direct solid--gas transition. It occurs when the intermediate liquid phase is not populated at any temperature between the two critical values.

Whenever $[2]_q$ is invertible, as the critical temperatures above already require, the symmetric and antisymmetric channels split, so no extension class obstructs the liquid phase or selects sublimation ([split channels](#rem:phase-transition-split-channels)).
