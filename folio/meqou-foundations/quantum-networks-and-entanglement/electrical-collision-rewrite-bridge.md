Let $N = (V, c)$ be a finite passive [electrical network](#def:electrical-network) over an ordered field $K$, or a finite electrical network over a commutative ring $R$, obtained from the checkerboard shading of a braid diagram whose kept terminal vertices represent external particle ports.

1. *Elastic moves preserve terminal response, block traces, and interior writhe.*
   - **Star–triangle ($\mathrm{Y}$–$\Delta$) exactness.** On a three-strand pocket $\sigma_i \sigma_{i+1} \sigma_i \leftrightarrow \sigma_{i+1} \sigma_i \sigma_{i+1}$, eliminating the degree-$3$ interior star vertex with conductances $(s/y,\, s/z,\, s/x)$ where $s = xy + yz + zx \ne 0$ recovers the triangle conductances $(x, y, z)$ simultaneously on all three terminal pairs ([Kron-exact refinements](#prop:kennelly-stellar-exact)), leaving the [Kron-reduced](#prop:kron-reduction) terminal response unchanged. The conductance identity itself holds over any commutative ring in which $x$, $y$, $z$ and $s$ are units.
   - **Series and signed-parallel cancellation.** Eliminating a degree-$2$ midpoint with equal legs $2c$ recovers conductance $c$, and superposing opposite parallel conductances $+\delta$ and $-\delta$ over any commutative ring $R$ leaves the Ohm currents and graph Laplacian $\Delta_N \varphi$ identically unchanged.
   - **Conjugation and writhe.** Over any commutative ring $R$, conjugating an endomorphism word $W \in \mathrm{End}_R(R^n)$ by an invertible element $g$ preserves $\operatorname{tr}(g W g^{-1}) = \operatorname{tr}(W)$. The signed crossing-exponent sum $w$ is invariant under interior inverse-pair ($\sigma_i \sigma_i^{-1} \leftrightarrow 1$) and braid ($\sigma_i^\varepsilon \sigma_j^\varepsilon \sigma_i^\varepsilon \leftrightarrow \sigma_j^\varepsilon \sigma_i^\varepsilon \sigma_j^\varepsilon$) moves, whereas inserting a single endpoint twist $\sigma_i^\varepsilon$ shifts $w$ by $\pm 1 \ne 0$.

2. *Thomson current localization and rank-one bridge sensitivity.* For any potential $\varphi : V \to K$ and active edge $uv$ with $c(u,v) > 0$, the edge Thomson power $\frac{1}{2} c(u,v)(\varphi(u) - \varphi(v))^2$ vanishes if and only if the edge current $J(u,v) = c(u,v)(\varphi(u) - \varphi(v))$ vanishes, if and only if $\varphi(u) = \varphi(v)$. Modifying a single unordered edge $\{u,v\}$ ($u \ne v$) by $\delta c$ shifts the quadratic Dirichlet energy by
   $$
   \frac{1}{2}\langle \varphi, \Delta_{N'}\varphi \rangle - \frac{1}{2}\langle \varphi, \Delta_N \varphi \rangle
   \;=\; \frac{1}{2}\,\delta c\,\bigl(\varphi(u) - \varphi(v)\bigr)^2,
   $$
   so first-order conductance perturbations vanish identically on zero-current spectator subgraphs and concentrate on current-carrying inter-component bridges.

3. *Inward compliance saturation and outward rebound force.* When two positive-definite subnetworks with port vector $e$ are coupled across a contact bridge of strength $y \ge 0$, the port resistance $R(y) = e^{\mathsf{T}}(M + y C)^{-1} e$ is convex and antitone in $y$. For the $A$-fold complete-graph gluing with coupling $c \ge 0$, set $R_A = \bigl(R(0) + (A-1)\,R(Ac)\bigr)/A$ and $D(A) = R(0) - R_A$; then the sub-pairwise compliance bounds $D(3) \le 2 D(2)$ and $D(4) \le 3 D(2)$ hold. Here the subnetworks are taken over $\mathbb{R}$, with $M$ positive definite and $C$ positive semidefinite. For a rank-one contact port $C = g g^{\mathsf{T}}$ with $\alpha = (g^{\mathsf{T}} M^{-1} e)^2 > 0$ and $\beta = g^{\mathsf{T}} M^{-1} g > 0$, the inward compliance drop
   $$
   D(y) \;=\; R(0) - R(y) \;=\; \frac{\alpha y}{1 + \beta y}
   $$
   satisfies $0 \le D(y) < \alpha / \beta \le R(0)$: the internal particle graphs can absorb at most a finite compliance energy as $y \to \infty$. Combining inward compliance absorption $-\kappa D(y)$ ($\kappa > 0$) with a quadratic overlap-violation wall $\frac{\rho}{2} y^2$ ($\rho > 0$) gives the effective interaction potential
   $$
   U_{\mathrm{eff}}(y) \;=\; \frac{\rho}{2}\,y^2 - \kappa D(y), \qquad
   F_{\mathrm{rebound}}(y) \;=\; \rho y - \frac{\kappa \alpha}{(1 + \beta y)^2}.
   $$
   This potential satisfies:
   - *Grazing inward pull:* $F_{\mathrm{rebound}}(0) = -\kappa \alpha < 0$, drawing energy inward into the two internal graphs at initial contact;
   - *Strong convexity:* for all $y_1, y_2 \ge 0$,
     $$
     U_{\mathrm{eff}}(y_2) - U_{\mathrm{eff}}(y_1) - F_{\mathrm{rebound}}(y_1)(y_2 - y_1)
     \;=\; (y_2 - y_1)^2\left(\frac{\rho}{2} + \frac{\kappa \alpha \beta}{(1 + \beta y_1)^2(1 + \beta y_2)}\right)
     \;\ge\; \frac{\rho}{2}(y_2 - y_1)^2;
     $$
   - *Outward rebound past saturation:* for every $y > \kappa \alpha / \rho$, $F_{\mathrm{rebound}}(y) > 0$, generating a strictly repulsive outward restoring force once inward compliance saturates.

4. *Restitution arithmetic.* For $E_{\mathrm{cm}} > 0$ put $e^2(Q, \Delta H) = (E_{\mathrm{cm}} - Q - \Delta H)/E_{\mathrm{cm}}$. Then
   - $e^2(E_{\mathrm{cm}}, 0) = 0$;
   - $e^2(0, 0) = 1$;
   - $0 < e^2(0, \Delta H) < 1$ whenever $0 < \Delta H < E_{\mathrm{cm}}$.

**Remark (restitution regimes).** Read $E_{\mathrm{cm}}$ as the incident centre-of-mass collision energy, $Q$ as the dissipative loss $Q_{\mathrm{diss}}$ and $\Delta H$ as the trapped internal excitation $\Delta H_{\mathrm{int}}$, so that $e^2$ is the squared restitution ratio. The three values in item 4 then describe three regimes, under physical premises that item 4 does not prove:
- a purely Ohmic resistive network is taken to dissipate $Q_{\mathrm{diss}} = E_{\mathrm{cm}}$ irreversibly, giving $e^2 = 0$ (overdamped sticking with no rebound);
- a unitary reactive braid network below both the topological saddle and the lowest internal excitation gap is taken to have $Q_{\mathrm{diss}} = 0$ and $\Delta H_{\mathrm{int}} = 0$, so that it returns all inward-stored compliance energy through the contact port at the turning point, giving $e^2 = 1$ (elastic rebound);
- above an internal excitation threshold, with $Q_{\mathrm{diss}} = 0$ and $0 < \Delta H_{\mathrm{int}} < E_{\mathrm{cm}}$, retaining an excited internal mode gives $0 < e^2 = 1 - \Delta H_{\mathrm{int}}/E_{\mathrm{cm}} < 1$ (inelastic rebound).
