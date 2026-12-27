The proof follows the one for [fields on $\mathbb{R}^3$](#thm:helicity-asymptotic-linking). Two things are new. The flow lives on the sphere, so its invariant measure needs an argument there. And in the chart $\mathbb{R}^3$ the field no longer has compact support, so the integrals converge only because the $2$-form $i_\xi\mu$ is small near infinity.

By a rotation of $\mathbb{R}^4$ one may take $p=(0,0,0,1)$.

**The flow and its invariant measure.** Extend the density $\rho$ of $\mu$ and the coefficients of $\alpha$ to $\mathbb{R}^4$. Then $\rho\,\xi$ is, up to the sign convention for the star, the restriction to $S^3$ of the field $Z={*}(\theta\wedge d\alpha)$ on $\mathbb{R}^4$, where $\theta=\sum x_i\,dx_i$. This field is tangent to all spheres about the origin, and $\operatorname{div}Z=0$ because $\theta$ and $d\alpha$ are closed. Let $\tilde\xi=\chi(|x|)\,\rho^{-1}Z$ with a cut-off function $\chi$ that is $1$ near $1$. It has compact support, so its flow $G_t$ exists for all times. It preserves $|x|$, and on $S^3$ it is $g_t$. Also $\operatorname{div}(\rho\,\tilde\xi)=0$.

Let $\varphi$ be a Lipschitz function with compact support. Then $\psi=\varphi\circ G_t$ is Lipschitz, so it is differentiable almost everywhere, and

$$\frac{d}{dt}\int\varphi(G_tx)\,\rho\,dx=\int d\psi(\rho\,\tilde\xi)\,dx=-\int\psi\,\operatorname{div}(\rho\,\tilde\xi)\,dx=0.$$

So $G_t$ preserves $\rho\,dx$ on $\mathbb{R}^4$. Because it also preserves $|x|$, one may take $\varphi(x)=\eta(|x|)f(x)$ with an arbitrary smooth $\eta$ with compact support in $(0,\infty)$. This gives the invariance of the integral over each sphere, hence $\int_{S^3}f(g_tx)\,d\mu=\int_{S^3}f\,d\mu$.

**The orbit of $p$.** It is a differentiable curve in a $3$-dimensional manifold, so it has measure zero. Every other orbit stays in $\mathbb{R}^3$ for all times.

**The field in the chart.** Let $h=(1+|x|^2)^{-1}$, let $\sigma\colon\mathbb{R}^3\to S^3$ be the inverse of the projection, and write $\sigma^*\alpha=A\cdot dx$. The map $\sigma$ multiplies lengths by $2h$, so $\sigma^*\mu=8h^3\rho\,dx$. With $v$ for the field $\xi$ in the chart,

$$\operatorname{curl}A=8h^3\rho\,v,\qquad|A|\le C\,h,\qquad|\operatorname{curl}A|\le C\,h^2 .$$

The first equation is $i_\xi\mu=d\alpha$. The estimates say that a $1$-form and a $2$-form on $S^3$ are bounded.

**Helicity as a double integral.** With $K(z)=z/(4\pi|z|^3)$ and $J=\operatorname{curl}A$ the claim is that

$$\int_{S^3}\alpha\wedge d\alpha=\int J\cdot A\,dx=\iint K(x-y)\cdot\bigl(J(x)\times J(y)\bigr)\,dx\,dy.$$

The first equality is the change of variables. For the second, replace $A$ by $A_n=\chi_n A$, where $\chi_n(x)=\chi_1(x/n)$ is a smooth function with compact support that is $1$ on the ball of radius $n$. For $A_n$ the equality is known from the case of $\mathbb{R}^3$. One has $|\operatorname{curl}A_n|\le C'(h^2+h/n)$, and $h\le C'n^2h^2$ on the support of $A_n$. Therefore

$$|\operatorname{curl}A_n(x)|\,|\operatorname{curl}A_n(y)|\le C''\bigl(h(x)h(y)^2+h(x)^2h(y)\bigr).$$

The product of the right-hand side with $|x-y|^{-2}$ is integrable, because $\int|x-y|^{-2}h(x)\,dx$ is bounded in $y$ and $\int h^2<\infty$. Now let $n\to\infty$ by dominated convergence.

In the chart $J\,dx$ is $v\,d\mu$. So the double integral is $\iint F\,d\mu\,d\mu$ for $F(x,y)=K(x-y)\cdot(v(x)\times v(y))$, and $F\in L^1(\mu\otimes\mu)$.

**The part with both points on the orbits.** Divided by $ST$ it is the double time average of $F$. By the mean ergodic theorem it converges in $L^1(\mu\otimes\mu)$ to a function $\lambda_\xi$ with $\iint\lambda_\xi=\iint F$.

**The parts with a short path.** The lengths of the paths in $\mathbb{R}^3$ are no longer bounded, so the estimate must use the length on $S^3$, which is $\int2h\,d\ell$.

 - *Orbit against short path.* Let $c$ run over a short path, and let $\ell$ be its arc length in $\mathbb{R}^3$. By the invariance of $\mu$ this part is, integrated over $x$, at most a constant times $S\iint|x-c|^{-2}h(x)^2\,dx\,d\ell(c)$. Since $h(c)^{-1}\le2h(x)^{-1}+2|x-c|^2$, the inner integral is at most a constant times $h(c)$. The integral of $h$ over the path is half its length on $S^3$, which is bounded by assumption. For segments it is at most $\pi$, the integral over the whole line. So this part is at most a constant times $S$, and the other mixed part is at most a constant times $T$.
 - *Short path against short path.* This part is bounded by assumption. For segments it is at most $\tfrac12$, as in the case of $\mathbb{R}^3$.

After division by $ST$ these parts tend to zero in $L^1(\mu\otimes\mu)$. The construction of $\lambda_\xi$ uses only the flow in the chart and $\mu$. So $\lambda_\xi$ does not depend on the short paths, and the formula for the helicity holds for every potential $\beta$. $\square$

In Lean: `MathlibExt.ArnoldSphere.arnold_sphere_paths`, and `arnold_sphere` for the segments. The steps are `divE_Zf`, `integral_comp_flow_weight`, `integral_sphere_comp_flow`, `volS_poleOrbit`, `area_apply`, `curl_pull`, `helicity_decay`, `Dominated.lintegral_seg_le` and `Track.asymptotic_linking`. By `exists_int_chartOrbit` the linking integrals of disjoint loops are integers.
