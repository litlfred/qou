**Conditional on [q-Aubin--Lions](#conj:q-aubin-lions).** Take as initial data two anti-parallel vortex tubes with smooth bounded vorticity and a disturbance that varies along the tubes. Let $v^*$ be a weak limit, along a sequence $q_n \to 1$, of the $q$-NS solutions with these data, and let $\omega^* = \nabla \times v^*$. While $v^*$ is smooth, let $d(t)$ be the least distance between the two vortex lines, carried by the flow, that pass at time $0$ through a chosen point of maximal vorticity in each tube. For suitable data of this kind there exist a time $T^* > 0$ and constants $c_1, c_2, c_3 > 0$ such that $v^*$ is smooth on $[0, T^*)$ and, for all $t < T^*$:

$$
  c_1\sqrt{T^* - t} \leq d(t) \leq c_2\sqrt{T^* - t},
  \qquad
  \lVert \omega^*(t) \rVert_{L^\infty} \geq \frac{c_3}{T^* - t},
  \qquad
  \int_0^{T^*} \lVert \omega^*(t) \rVert_{L^\infty}\,dt = +\infty.
$$

These give, respectively, (a) separation decay, (b) a vorticity lower bound, and (c) BKM divergence. In particular, the limit solution $v^*$ loses regularity at $T^*$.

The disturbance is needed: [an exactly straight pair](#prop:straight-vortex-pair) keeps its distance for all time. By item 3 of that proposition, (c) follows from (b).
