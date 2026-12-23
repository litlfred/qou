Let $R$ be an integral domain containing $\mathbb{Q}$. A state of $A$ nucleons is a function $\psi$ of the $A$ spins, the $A$ isospins and the $A$ positions, with values in $R$. For a pair $i<j$ let $s_{ij}$ and $t_{ij}$ exchange the two spins and the two isospins. Let $\psi \neq 0$ have total spin $S$, isospin $T$ and spin–isospin Young shape $\lambda$, with content sum $c(\lambda)$, and let it change sign when two nucleons are exchanged. A pair is spatially even when the exchange of its positions acts as $+1$, and $N_{\mathrm{even}}$ is the value of $\sum_{i<j}\tfrac12(1 - s_{ij}t_{ij})$ on $\psi$. Take the contact force of [the channel split](#prop:spin-isospin-edge-channel-split), four times which is $\Sigma(1 - st) + \Delta(s - t)$, and assume *contact counting*: the $zA/2$ contacts are spread evenly over the even pairs, each carrying the mean force of its pair. This is the reading of the edge weights as unpolarised means over physical contact states, applied to the whole nucleus.

1. *For commuting involutions $s, t$: $(1 - st)(s - t) = 2(s - t)$. So $s - t$ has the same sum over the even pairs as over all pairs.*
2. *On $\psi$ the pair sums are*
$$
  4\sum_{i<j} s_{ij} = 4S(S+1) + A(A-4), \qquad 4\sum_{i<j} t_{ij} = 4T(T+1) + A(A-4), \qquad \sum_{i<j} s_{ij}t_{ij} = c(\lambda),
$$
*so $4N_{\mathrm{even}} = A(A-1) - 2c(\lambda)$.*
3. *The contact energy $E$ satisfies*
$$
  32\,N_{\mathrm{even}}\,E = 8zA\,\Sigma\,N_{\mathrm{even}} + zA\,\Delta\,\bigl(4S(S+1) - 4T(T+1)\bigr).
$$
4. *With $3\kappa_W = 2z\Delta$ and the channel split $12\Delta = 16(w_{pn} - w_{\mathrm{like}})$: $36\,\kappa_W = 32\,z\,(w_{pn} - w_{\mathrm{like}})$.*

The shape $\lambda$ has at most four rows, so $c(\lambda) \ge A^2/8 - O(A)$, and item 1 gives $N_{\mathrm{even}} \le 3A^2/16 + O(A)$, with equality to leading order on the balanced shape of four rows of length $A/4$. On that shape item 3 gives the isospin-dependent part of the contact energy as $-\kappa_W\,T(T+1)/A$ to leading order, with $\kappa_W = 2z\Delta/3$. At the coordination $z = 12$ this is $\kappa_W = \tfrac{32}{3}\,(w_{pn} - w_{\mathrm{like}})$. Under contact counting, the SU(4) strength $\Sigma$ adds only a constant, because every contact pair is even. The isospin shape is then $T(T+1)$, not the supermultiplet Casimir $T(T+4)$ [@wigner1937].
