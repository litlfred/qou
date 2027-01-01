All quantities are in lattice units and carry no physical dimension.

For an integer $L \geq 2$, two plates at distance $L$ are modelled by the truncation of the representation category at $q = e^{i\pi/L}$, the second regime of [the root-of-unity truncation](#meqou-geometry-and-mass:conj:root-of-unity-truncation). The fusion graph of $V_1$ becomes the path $A_{L-1}$ with both ends held at zero; its graph Laplacian has eigenvalues $4\sin^2(k\pi/2L)$, $k = 1, \dots, L-1$, so the modes across the gap are $\omega_k = 2\sin(k\pi/2L)$, as in part (e) of [the discrete quantum pressure](#meqou-geometry-and-mass:prop:discrete-quantum-pressure).

The half-sum of the modes is finite and equals
$$
  E(L) = \frac12 \sum_{k=1}^{L-1} \omega_k = \frac12\left(\cot\frac{\pi}{4L} - 1\right) = \frac{2L}{\pi} - \frac12 - \frac{\pi}{24L} - \delta(L),
  \qquad
  \frac{\pi^3}{5760\,L^3} \;\le\; \delta(L) \;\le\; \frac{\pi^3}{5760\,L^3}\cdot\frac{16L^2}{16L^2-1} .
$$
The three leading terms are a bulk term proportional to $L$, a boundary term, and the term $-\pi/(24L) = \tfrac{\pi}{2L}\,\zeta(-1)$, the Casimir term of one dimension across the plates. No regulator enters, because the sum is finite.
