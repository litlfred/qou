Write $K(z)=z/(4\pi|z|^3)$ and $G(x,y)=K(x-y)\cdot(\xi(x)\times\xi(y))$. The idea is Arnold's: along the two orbits the integrand of the linking integral is $G(g_sx,g_ty)$, so the linking integral divided by $ST$ is a time average of $G$, and time averages converge.

**The flow.** A bounded Lipschitz field has solutions for all times, one for each starting point. The flow preserves volume. To see this without differentiating it, compare $g_h$ with one Euler step $\psi_h(x)=x+h\,\xi(x)$. They differ by $O(h^2)$, and $\det D\psi_h=1+h\operatorname{div}\xi+O(h^2)=1+O(h^2)$. So $\int\varphi(g_hx)\,dx=\int\varphi\,dx+O(h^2)$ for every Lipschitz function $\varphi$ with compact support. Replace $\varphi$ by $\varphi\circ g_t$: the function $t\mapsto\int\varphi(g_tx)\,dx$ has derivative zero, hence is constant. Such functions $\varphi$ approximate the indicator functions of compact sets, so volumes are preserved. Finally $g_t$ maps $D$ to $D$, because a point where $\xi=0$ does not move.

**Helicity as a double integral.** The Biot--Savart field $A_0(y)=\int\xi(x)\times K(y-x)\,dx$ is a $C^1$ potential of $\xi$. Two potentials differ by a gradient, and $\int\xi\cdot\nabla f=0$ since $\operatorname{div}\xi=0$. So $\int\xi\cdot A=\int\xi\cdot A_0=\iint G(x,y)\,dx\,dy$. The last integral converges absolutely, because $|K(z)|\le|z|^{-2}$ is integrable near $0$ in dimension $3$.

**The part with both points on the orbits.** Divided by $ST$ it is

$$\frac1{ST}\int_0^S\!\!\int_0^TG(g_sx,g_ty)\,dt\,ds,$$

the double time average of $G\in L^1(D\times D)$ for two commuting measure-preserving flows, one in $x$ and one in $y$. By von Neumann's mean ergodic theorem, carried from $L^2$ to $L^1$ by approximation, it converges in $L^1(D\times D)$ to a function $\lambda_\xi$. Averaging does not change the integral, so $\iint\lambda_\xi=\iint G=\int\xi\cdot A$.

**The parts with a closing segment.** They disappear in the limit.

 - *Orbit against segment.* Let $\Delta$ bound the distances in $D$, so that the segment has length at most $\Delta$. Fix $y$ and a point $c$ of its segment, and integrate over $x\in D$ at time $s$. The substitution $x\mapsto g_sx$ preserves volume and leaves $\int_D|x-c|^{-2}dx$, which is bounded by a constant independent of $c$. So this part is at most a constant times $S$ in $L^1$, and the other mixed part is at most a constant times $T$.
 - *Segment against segment.* For two straight lines $x+su$ and $y+tv$ the integral of $|K\cdot(u\times v)|$ over the whole plane of $(s,t)$ is at most $\tfrac12$: seen from one line, the other sweeps out at most half of the sphere of directions.

Together the parts with a segment are at most $k(S+T)+c$ in $L^1(D\times D)$, and after division by $ST$ they tend to zero. The same bounds show that the linking integral converges absolutely for almost all pairs $(x,y)$. $\square$

In Lean: `MathlibExt.AsymptoticLinking.asymptotic_linking`. The steps are `exists_flow`, `volume_preserving_flow`, `helicity_eq_gauss`, `exists_tendsto_avg₂`, and `lintegral_lines_le` for the two segments.
