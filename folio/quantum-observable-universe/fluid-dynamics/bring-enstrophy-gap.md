*Let $d_0$ and $d_1$ be the coboundary maps of the Bring map $\{5,4\}$, with $30$ vertices, $60$ edges and $24$ pentagonal faces ([the Bring map](#lem:bring-map-euler-characteristic)). Let $\Delta_1 = d_0 d_0^{\mathsf T} + d_1^{\mathsf T} d_1$ act on edge cochains, let $\Delta_2 = d_1 d_1^{\mathsf T}$ act on face cochains, and write $\omega = d_1 v$ for the vorticity of an edge cochain $v$. Work over an ordered commutative ring $K$ that contains $\sqrt5$. Then:*

1. *For every face cochain $w$ with $\sum_f w_f = 0$,*
$$
  (5 - \sqrt5)\,\langle w, w\rangle \;\le\; \langle w, \Delta_2 w\rangle ,
$$
*and equality holds for a non-zero such $w$, so $5 - \sqrt5$ is the largest constant with this property.*

2. *Let $\nu \ge 0$. If $\dot v = -d_0 p - \nu\,\Delta_1 v$ (the Stokes part of the discrete Navier–Stokes system, with pressure $p$), then*
$$
  \langle \omega, \dot\omega\rangle \;\le\; -\nu\,(5 - \sqrt5)\,\langle \omega, \omega\rangle ,
$$
*so the enstrophy $|\omega|^2$ satisfies $\tfrac{d}{dt}|\omega|^2 \le -2\nu(5 - \sqrt5)\,|\omega|^2$.*
