On the hyperbolic plane $\mathbb{H}^2$, the universal cover of :refterm[Bring's surface]{#meqou-foundations:brings-surface}, a geodesic circle of radius $r$ has length $2\pi\sinh r$. A straight wire carrying current $I$ has a field of constant magnitude $|B|$ on each such circle, so Ampère's law reads $|B|\cdot 2\pi\sinh r = I$ and

$$|B| = \frac{I}{2\pi\sinh r}.$$

The familiar flat field $I/(2\pi r)$ is the limit $r \to 0$, not an identity: the two fields differ exactly by the ratio $r/\sinh r$ of flat to hyperbolic circumference. Writing the circumference as $\sinh r = r(1 + r^2 u)$, the hyperbolic field is the flat field times $(1 + r^2 u)^{-1}$, so the correction starts at order $r^2$. The flat law holds exactly only when the circle's circumference is flat.

Before any number is substituted, the statement is algebra. Over a commutative ring, with the period symbol $p$ (realised as $\pi$) and the circumference factor $S$ (realised as $\sinh r$) taken as units, Ampère's equation $B\cdot 2pS = I$ has the unique solution $B = I\,(2pS)^{-1}$, which carries one factor $p^{-1}$: one period for one circulation, like a loop norm. The limit $\sinh r / r \to 1$ is the only analytic step. The three-dimensional Biot–Savart law on $S^3$ and $\mathbb{H}^3$ is due to DeTurck and Gluck \cite{deturck-gluck-electrodynamics2008}; it is cited here, not re-derived.
