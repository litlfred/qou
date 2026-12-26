In each channel the vertices, edges and faces contribute powers of the same unit, so only their alternating count can matter.

*Item 1.* The term of $r$ is $d_r^{\,V - E + F}w_r = d_r^{\,2 - 2g}w_r$. The Lean statement avoids negative exponents: it writes the edges as $E = V + F + (2g - 2)$ and cancels $V + F$ pairs $d_r \cdot d_r^{-1} = 1$, which leaves $(d_r^{-1})^{2g - 2}w_r$. The four examples satisfy $V - E + F = -6$.

*Item 2.* The gluing along one diagonal is the left side of the assumed identity. For the other diagonal the second triangle carries the indices in the order $C_{b'li}$. Cyclic invariance rewrites this as $C_{ib'l}$, and the sum becomes the right side (`fhk_pachner_22_flip_invariance`).
