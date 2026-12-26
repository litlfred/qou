Let $(M^3, H, J)$ be a compact strictly pseudoconvex CR three-manifold with contact form $\theta$, let $g_\theta$ be the Fefferman metric on the circle bundle $C(M^3)$ ([CR structure and the Lorentzian lift](#prose:cr-structure-lorentzian-lift)), and let $K$ be the null generator of its circle fibres. There are a functional $\mathcal{E}[\theta]$, built from the categorical data of the [categorical action](#def:categorical-action) and natural under CR automorphisms, a coupling $\kappa \in \mathbb{Q}(q)^\times$, a constant $\Lambda$, and a fibre-coupled source $T^{\mathrm{fib}}$, a symmetric tensor on $C(M^3)$ with $\kappa\,T^{\mathrm{fib}}(K, K) = \mathrm{Ric}(g_\theta)(K, K)$, such that the Euler–Lagrange equation of

$$
  \mathfrak{S}_q[A, \theta] \;+\; \kappa^{-1}\,\mathcal{E}[\theta]
$$

under variation of $\theta$ is the Einstein equation

$$
  \mathrm{Ric}(g_\theta) - \tfrac12 R(g_\theta)\,g_\theta + \Lambda\, g_\theta \;=\; \kappa\,\bigl(T^{(q)} + T^{\mathrm{fib}}\bigr),
$$

with $T^{(q)}$ the stress-energy of the gauge and matter terms of $\mathfrak{S}_q$ ([$q$-weighted curvature–Levi functional](#def:q-yang-mills-levi)).

**Why the source has a fibre-coupled part.** An earlier form of the conjecture asked for $\mathrm{Ric}(g_\theta) - \tfrac12 R(g_\theta)\,g_\theta = \kappa\,T^{(q)}$ with $T^{(q)}$ alone. That equation has no solution for any $\kappa$, with or without a cosmological term. Evaluate both sides on $K$. Since $g_\theta(K, K) = 0$, the left side is $\mathrm{Ric}(g_\theta)(K, K)$, which is positive: it equals $\tfrac12$ on the constant Webster curvature models, from the contact twist, and it is positive for every Fefferman metric \cite{graham1987,cap-gover2006}. The fields of $\mathfrak{S}_q$ live on $M^3$ and are pulled back along $C(M^3) \to M^3$, so their stress vanishes on $(K, K)$. The source that does solve the equation on the constant Webster curvature models is the rank-one term $\tfrac12\,\xi \otimes \xi$ with $\xi = \sigma_\theta - \tfrac12 R_W\,\theta$ and $\Lambda = R_W/4$, and $\xi(K) = 1$: it couples to the fibre. Nothing in $\mathfrak{S}_q$ supplies such a term, so $T^{\mathrm{fib}}$ is new data in the conjecture.

When the conjecture holds, the **gravitational coupling** of the model is $\kappa$, and Newton's constant in the units of the model is $\kappa/8\pi$.

**What is known.** The [$q$-weighted curvature–Levi functional](#def:q-yang-mills-levi) contains no term built from the curvature of $\theta$, so $\mathcal{E}$ is not part of the present action. The [categorical Einstein equation](#conj:variational-einstein-yang-mills) is taken as a hypothesis and carries no coupling. The quantity $G_q$ of [the gravitational constant](#def:gravitational-constant) is a defined element of $\mathbb{Q}(q)$; whether it equals $\kappa/8\pi$ is part of the conjecture. In contact dimension $3$, with $\mathcal{E}$ the total Webster scalar curvature, the trace of the conjectured equation without $T^{\mathrm{fib}}$ is proved for every $\kappa$ ([the trace field equation](#prop:gravity-trace-equation-dim3)); the trace-free part and the value of $\kappa$ are open. That trace equation cannot supply the value, because rescaling the contact form carries its solutions for $\kappa$ to solutions for $\mu^2\kappa$ ([the coupling is a scale](#prop:gravitational-coupling-scale)), and coupling a function pulled back from $M^3$, held fixed while the metric varies, to the scalar curvature does not supply $T^{\mathrm{fib}}$, because the field equation is then solvable only if that coupling cancels the Einstein tensor ([no source from the scalar curvature](#prop:scalar-curvature-coupling-no-source)). The routes towards $\mathcal{E}$ and $\kappa$ are set out in [routes to a gravitational coupling](#rem:gravitational-coupling-routes).

**Scope.** The conjecture concerns an Euler–Lagrange equation and an element of $\mathbb{Q}(q)$. It makes no claim about the measured value of Newton's constant. Comparing $\kappa$ with the measured dimensionless ratio $G m_e^2/\hbar c$ is a separate, empirical question, and it is not part of this statement.
