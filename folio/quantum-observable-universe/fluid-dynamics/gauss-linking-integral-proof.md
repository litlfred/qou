The idea is that of a magnetic potential. The integrand $r/|r|^3$ has no vector potential on all of $\mathbb{R}^3\setminus0$, but it has one off any ray, and changing the ray changes the potential by twice the differential of an angle.

**A potential off a ray.** For a unit vector $N$ let
$$W_N(r)=\frac{N\times r}{|r|\,(|r|+N\cdot r)}.$$
It is smooth where $|r|+N\cdot r>0$, that is, off the ray $-\mathbb{R}_{\ge0}N$, and a computation gives $\operatorname{curl}W_N=r/|r|^3$ there.

**The potential of a closed curve.** Let $x$ be a point such that $x-\eta(t)$ is never on the ray $-\mathbb{R}_{\ge0}N$. Put $\Phi_N(x)=\int_0^bW_N(x-\eta(t))\cdot\eta'(t)\,dt$. Its derivative in a direction $v$ is
$$d\Phi_N(x)v=\int_0^b\frac{x-\eta(t)}{|x-\eta(t)|^3}\cdot(v\times\eta'(t))\,dt.$$
Differentiating under the integral gives $\partial_vW_N\cdot\eta'$, and the curl identity replaces it by the right-hand side plus $\partial_{\eta'}W_N\cdot v$. That last term is the derivative of $-W_N(x-\eta(t))\cdot v$ in $t$, so it integrates to zero because $\eta$ is closed. Hence, along $\gamma$, the function $\Phi_N$ grows by $4\pi$ times the inner integral of $\mathrm{lk}$.

**There is always a direction.** The cone over $\eta$ seen from $x$ is the image of $(\lambda,t)\mapsto\lambda(x-\eta(t))$. The curve is Lipschitz, so this image has Hausdorff dimension at most $2$. Almost every direction $N$ therefore misses it.

**Two directions differ by $4\pi\mathbb{Z}$.** For $N\ne-M$ consider the complex function
$$\tau(r)=|r|(1+N\cdot M)+(N+M)\cdot r+i\,(N\times M)\cdot r .$$
One checks $|\tau|^2=2(1+N\cdot M)(|r|+N\cdot r)(|r|+M\cdot r)$, so $\tau$ has no zero where both potentials are defined, and $W_N-W_M=2\,d\arg\tau$ there. Along the closed curve $t\mapsto x-\eta(t)$ the argument of $\tau$ changes by a multiple of $2\pi$. So $\Phi_N(x)-\Phi_M(x)\in4\pi\mathbb{Z}$. For $N=-M$ go through a third direction.

**1.** By the last step $e^{i\Phi_N(x)/2}$ does not depend on $N$, and it is a function on the complement of $\eta$. Moving along $\gamma$ once multiplies it by $e^{2\pi i\,\mathrm{lk}(\gamma,\eta)}$. Since $\gamma$ is closed, this factor is $1$.

**2.** Let first $\tilde\gamma,\tilde\eta$ be curves so close to $\gamma,\eta$ that the straight-line deformation from one pair to the other never makes the curves meet. Along it the velocities depend linearly on the parameter, so $\mathrm{lk}$ is a continuous function of the parameter by dominated convergence. A continuous function with integer values is constant. In a general deformation the curves for nearby parameters are uniformly close, so $\mathrm{lk}$ is locally constant in the parameter, hence constant. Nothing is assumed about the velocities during the deformation.

**3.** Follow $\Phi_N(\gamma(s))$ for the given $N$. It is defined except at the finitely many $s$ that belong to a crossing, and between them it grows by $4\pi$ times the inner integral. It has equal values at $s=0$ and $s=a$, so $4\pi\,\mathrm{lk}(\gamma,\eta)$ is minus the sum of its jumps. To find the jump at $s_0$, compare with $\Phi_M$ for a direction $M$ that is admissible at $\gamma(s_0)$: $\Phi_M$ is continuous there. The difference is governed by the argument of $\tau(\gamma(s)-\eta(t))$, and near a crossing $(s_0,t_0)$
$$\tau(\gamma(s)-\eta(t))=\alpha(t-t_0)+\beta(s-s_0)+o(|t-t_0|+|s-s_0|),$$
where $\operatorname{Im}(\beta/\alpha)$ has the sign $\sigma$ of $N\cdot(\gamma'(s_0)\times\eta'(t_0))$. As $s$ increases through $s_0$, this short piece of a curve passes over the origin of $\mathbb{C}$ from one side to the other, and the variation of its argument jumps by $-2\pi\sigma$. So $\Phi_N$ jumps by $4\pi\sigma$. The sign in the theorem is $-\sigma$, with the two velocities interchanged. $\square$

In Lean: `MathlibExt.GaussLinking.gauss_linking`. The steps are `curl_monoField`, `cpot_fderiv_apply`, `exists_dir`, `cpot_sub`, `exists_int_gaussInt`, `gaussInt_deform`, `cpot_jump` and `gaussInt_eq_sum_crossings`.
