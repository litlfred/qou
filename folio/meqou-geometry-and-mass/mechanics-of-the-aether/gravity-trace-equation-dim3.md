Let $(M^3, H, J)$ be a compact strictly pseudoconvex CR three-manifold with contact form $\theta$, Levi metric $L_\theta$ on $H$, and Webster scalar curvature $R_\theta$. Let $A$ be a connection with curvature $F_A$. Since $\Lambda^2 H^*$ has rank one, the horizontal curvature is a multiple of the Levi area form,

$$
  F_A|_H \;=\; f_\theta \, d\theta|_H ,
$$

for a function $f_\theta$ on $M$; with the norm in which $d\theta|_H$ has unit length for $L_\theta$, $\langle d\theta|_H, F_A|_H\rangle_\theta = f_\theta$ and $\lVert F_A|_H\rVert_\theta^2 = f_\theta^2$. In contact dimension $3$ the [$q$-weighted curvature–Levi functional](#meqou-foundations:def:q-yang-mills-levi) is read with $F_A|_H$ in place of $F_A^+$:

$$
  \mathfrak{S}^{(3)}_q[A, \theta] \;=\; \int_M \bigl(1 + \lvert f_\theta \rvert\bigr)\, f_\theta^2 \; \theta \wedge d\theta ,
  \qquad
  \mathcal{E}_W[\theta] \;=\; \int_M R_\theta \; \theta \wedge d\theta .
$$

**Proposition.** Fix $A$ and a real number $\kappa \neq 0$. The contact form $\theta$ is a critical point of $\kappa^{-1}\mathcal{E}_W + \mathfrak{S}^{(3)}_q$ under pseudo-conformal variations $\theta \mapsto u^2\theta$ ($u > 0$ smooth) if and only if

$$
  R_\theta \;=\; \kappa \, \lvert f_\theta \rvert^3 \qquad \text{on } M .
$$

Integrating, every such critical point satisfies $\int_M R_\theta\,\theta\wedge d\theta = \kappa \int_M \lvert f_\theta\rvert^3\,\theta\wedge d\theta$, and this integrated identity alone is the condition for $\theta$ to be critical under homotheties $\theta \mapsto \lambda^2\theta$.

**Reading.** The scalar curvature of the Fefferman metric $g_\theta$ is a constant multiple of the pull-back of $R_\theta$ \cite{lee1986}, so the equation is the trace of an Einstein-type equation for $g_\theta$ (routes to a gravitational coupling), with coupling $\kappa$ and source $\lvert f_\theta\rvert^3$. The pure gauge density $f_\theta^2\,\theta\wedge d\theta$ is pseudo-conformally invariant and contributes no source; the source comes entirely from the weight $1 + \lvert f_\theta\rvert$. The proposition holds for every $\kappa \neq 0$. It gives the form of the trace equation, not the value of the coupling, and so it does not determine Newton's constant (the gravitational-coupling conjecture). If $A$ is varied as well and there is no matter term, the equation of $A$ forces $f_\theta = 0$, so the trace equation becomes $R_\theta = 0$ and $\kappa$ drops out. The trace-free part of the Einstein equation is not reached by pseudo-conformal variations.
