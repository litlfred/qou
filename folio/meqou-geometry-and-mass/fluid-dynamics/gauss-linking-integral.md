Let $\gamma\colon[0,a]\to\mathbb{R}^3$ and $\eta\colon[0,b]\to\mathbb{R}^3$ be closed curves without common points. Each is continuous, and differentiable outside a countable set with bounded derivative; piecewise $C^1$ curves are of this kind. Let

$$\mathrm{lk}(\gamma,\eta)=\frac1{4\pi}\int_0^a\!\!\int_0^b\frac{\gamma(s)-\eta(t)}{|\gamma(s)-\eta(t)|^3}\cdot\bigl(\gamma'(s)\times\eta'(t)\bigr)\,dt\,ds.$$

 1. $\mathrm{lk}(\gamma,\eta)$ is an integer.
 2. It does not change when the two curves move continuously through closed curves of this kind without meeting each other. A curve may cross itself on the way.
 3. Let $N$ be a unit vector. Suppose that $\eta(t)$ lies on the ray $\gamma(s)+\mathbb{R}_{\ge0}N$ for only finitely many pairs $(s,t)$, that these pairs lie in $(0,a)\times(0,b)$, and that at each of them both curves are differentiable and $N\cdot(\eta'(t)\times\gamma'(s))\ne0$. Then
$$\mathrm{lk}(\gamma,\eta)=\sum_{(s,t)}\operatorname{sign}\bigl(N\cdot(\eta'(t)\times\gamma'(s))\bigr).$$

In the picture of the two curves projected along $N$, the pairs in 3 are the crossings where $\eta$ passes over $\gamma$, and the summands are the signs of these crossings.
