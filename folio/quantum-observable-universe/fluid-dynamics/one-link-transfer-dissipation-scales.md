*Consider a model of a single link: a receiving mode with amplitude $a$, a donor mode with amplitude $b$, a velocity mode with amplitude $A$, coupling $c$, viscosity $\nu > 0$ and eigenvalue $\lambda > 0$, all in an ordered field $K$, and energy rate of the receiving mode*
$$
  r = 2\,c\,A\,b\,a - 2\nu\lambda\,a^2 .
$$

*(a) If $r \ge 0$, then $a^2 \le \rho\,A^2b^2$ with $\rho = c^2/(\nu\lambda)^2$.*

*Now let $q > 1$, $\delta = q^2 - 1 \le 1$ and $n \ge 1$, and take the link from $P_n$ to $P_{n+1}$ of [the little $q$-Legendre modes](#prop:little-q-legendre-norm-recurrence): $c^2 = R_{n-1}(q)$ as in [the range of the coupling](#prop:raising-coupling-range-near-one) and $\lambda = \lambda_{n+1}$. Write $\rho_n$ for the resulting $\rho$. Let $\ell \in \mathbb{N}$ with $\delta \le \ell\nu$ and $\nu \le \ell\delta$.*

*(b) $(n\delta)^4\rho_n \le 36\,\ell^2$. If $n\delta \le \tfrac12$, then $\dfrac{1}{9144576\,\ell^2} \le (n\delta)^2\rho_n \le 9\,\ell^2$.*

*(c) If $\nu \le \delta \le 12\nu$ and $n\delta \le \tfrac12$, then $\tfrac{1}{24}n^2\delta \le \nu\lambda_n \le 24\,n^2\delta$.*

*(d) The value $\nu_q = \tfrac12(1 - q^{-1})$ satisfies $\nu_q \le \delta \le 12\,\nu_q$ when $q^2 \le 2$, so (b) holds for it with $\ell = 12$.*

A link can feed its receiving mode only while (a) holds, so $\rho_n$ large means that transfer can win and $\rho_n$ small that viscosity does. By (b) the change happens near $n = 1/\delta$. By (c) the dissipation rate per unit energy in mode $n$ is of order $n^2\delta$, which reaches order one already near $n = \delta^{-1/2}$. So there is a window $\delta^{-1/2} \lesssim n \lesssim \delta^{-1}$ in which modes dissipate at a rate of order one or larger, up to order $\delta^{-1}$ at its upper end, and the link can still outrun the loss. It widens as $q \to 1^+$. Below the window a finite energy gives little dissipation: if $\nu \le \delta$, $\delta$ is infinitesimal and a finite set of modes with finite total energy satisfies $4u(u+\delta) \le \eta\,\delta$ with $u = q^{2n} - 1$ and $\eta$ infinitesimal, their total dissipation rate is infinitesimal.

The model keeps one coupling and one viscous term. The advection term of the [$q$-Navier–Stokes equation](#def:q-navier-stokes) on $\mathcal{O}_q(\mathrm{SU}(2))$ has not been computed, so the window is a property of the model and says nothing yet about [Part A of the regularity-breakdown conjecture](#conj:regularity-breakdown).
