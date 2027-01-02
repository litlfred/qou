*Let $K$ be an integral domain and $C^0 \xrightarrow{d_0} C^1 \xrightarrow{d_1} C^2$ linear maps of finitely generated $K$-modules, and write $\dim$ for the rank of a module, the dimension after extension to the field of fractions. Then*
$$
  \dim\ker d_1 - \dim\operatorname{im}d_0 \;\ge\; \dim C^1 - \dim C^0 - \dim C^2 .
$$
*If $\dim C^0 = 30r$, $\dim C^1 = 60r$ and $\dim C^2 = 24r$ with $r \ge 1$, the left side is at least $6r$.*

The numbers $30$, $60$ and $24$ count the vertices, edges and faces of the $\{5,4\}$ map on [Bring's surface](#meqou-foundations:def:brings-surface). A flat connection of rank $r$ on that map gives such maps with $d_1d_0 = 0$, and then the left side is $\dim H^1$. So $\dim H^1 \ge 6r$ for every flat twist, abelian or not. Over an ordered field with the twist orthogonal, $H^1$ is represented by harmonic velocities, on which the twisted form $\nu(d_0d_0^{\mathsf T} + d_1^{\mathsf T}d_1)v$ of the viscous term of [the discrete Navier–Stokes equation](#prop:discrete-energy-circulation) vanishes. So viscosity leaves some modes undamped whatever orthogonal flat twist is chosen. The bound comes from the Euler characteristic $-6$ alone.

A connection with curvature does not satisfy $d_1d_0 = 0$, and nothing is said about that case.
