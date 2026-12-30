The categorical [braid-group action](#meqou-foundations:prop:braid-action-tensor) has a hydrodynamic interpretation on the :refterm[brane]{#meqou-annexes:brane} fluid.

**Arnold's geodesic framework.**
Arnold \cite{arnold1966} showed that the incompressible Euler equation on $(M, g)$ is the geodesic equation on the volume-preserving diffeomorphism group $\mathrm{SDiff}(M)$ equipped with the right-invariant $L^2$ metric: $\nabla_{\dot\phi}\dot\phi = 0$. The Eulerian velocity field $v = \dot\phi \circ \phi^{-1}$ solves $\partial_t v + \nabla_v v = -\nabla p$.

**$q$-deformed diffeomorphisms.**
The [state bundle](#meqou-foundations:ex:c-quantum-observable-universe) promotes the classical $\mathrm{SDiff}(M)$ group to $\mathrm{SDiff}_q(\mathcal{S})$. This changes two things:

1. The $L^2$ metric becomes the [Tanaka–Webster inner product](#meqou-foundations:sec:webster-inner-product). The resulting geodesics solve the [quantum Euler equation](#rem:madelung-fluid) subject to pressure $Q_q$.
2. Confining the state space to flows with vorticity concentrated along $n$ filaments projects the dynamics onto $B_n$, since $\pi_1(\mathrm{Conf}_n(M)/S_n) \cong B_n$.

**Braid generators as vortex exchanges.**
The Artin generator $\sigma_i$ is the half-twist spatial exchange of filaments $i$ and $i+1$. The representation $\rho_n(\sigma_i) = \mathrm{id}^{\otimes(i-1)} \otimes c_{V,V} \otimes \mathrm{id}^{\otimes(n-i-1)}$ ([braid action on tensor powers](#meqou-foundations:prop:braid-action-tensor)) represents the $\mathrm{SU}(2)$ holonomy along the exchange path. The [Yang--Baxter equation](#meqou-foundations:prop:r-matrix-braiding-structure) enforces Reidemeister III, so three-vortex braiding is path-independent.

**The dictionary.**

See [Table](#tbl:braid-fluid-table-data).

**Hecke relation as scattering.**
The quadratic rule $(T - q)(T + q^{-1}) = 0$ restricts two-vortex interactions to exactly two terminal eigenvalues: $q$ (symmetric unperturbed pass-through) and $-q^{-1}$ (antisymmetric core reconnection). The universal intensity ratio

$$
  \frac{\text{reconnection}}{\text{pass-through}}
  = q^{-2}
$$

depends only on the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter}. This ratio establishes the fluid-dynamical source mechanism for the [skein crossing asymmetry](#meqou-standard-model:rem:skein-crossing-asymmetry).

**Helicity as Markov trace.**
The [Jones polynomial](#meqou-foundations:thm:jones-markov-trace) $J_L(q)$, the normalised Markov trace of the closed tangle, serves as the **topological helicity** governing the vortex tangle. This categorical metric refines classical helicity $H = \int v \cdot \omega \, dV$, distinguishing topological states invisible to $H$ (separating the trefoil from the unknot). It is evaluated on the **closed** tangle: each vortex strand is closed by a return arc that adds no crossing, and the closure is a trace on the braid algebra, so it cannot see conjugation ([closure](#meqou-foundations:prop:closure-unseen-subword)).
