Let $R$ be an integral domain containing $\mathbb{Q}$. A state of $A$ nucleons is a function $\psi$ of the $A$ spins, the $A$ isospins and the $A$ positions, with values in $R$. For a pair $i<j$ let $s_{ij}$ and $t_{ij}$ exchange the two spins and the two isospins. Let $\psi \neq 0$ have total spin $S$, isospin $T$ and spin–isospin Young shape $\lambda$, with content sum $c(\lambda)$. That is, $\psi$ is a sum of images of the Specht module of $\lambda$ under maps that commute with the joint permutations of spin and isospin. Let $\psi$ change sign when two nucleons are exchanged. A pair is spatially even when the exchange of its positions acts as $+1$, and $N_{\mathrm{even}}$ is the value of $\sum_{i<j}\tfrac12(1 - s_{ij}t_{ij})$ on $\psi$. Take the contact force of [the channel split](#prop:spin-isospin-edge-channel-split), four times which is $\Sigma(1 - st) + \Delta(s - t)$, and assume *contact counting*: the $zA/2$ contacts are spread evenly over the even pairs, each carrying the mean force of its pair. This is the reading of the edge weights as unpolarised means over physical contact states, applied to the whole nucleus.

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

The shape $\lambda$ has at most four rows $\lambda_1 \ge \lambda_2 \ge \lambda_3 \ge \lambda_4 \ge 0$, so the even pairs can be counted exactly:
$$
  16\,N_{\mathrm{even}} = 3A(A+4) - D(\lambda), \qquad D(\lambda) = \sum_{i<j}(\lambda_i - \lambda_j)^2 + 4\bigl(3(\lambda_1 - \lambda_4) + (\lambda_2 - \lambda_3)\bigr) \ge 0 ,
$$
with $D(\lambda) = 0$ exactly when the four rows are equal. On $\psi$, $D(\lambda)$ is four times the Casimir operator of $\mathfrak{su}(4)$. Item 3 then reads, for every shape,
$$
  \bigl(3A(A+4) - D(\lambda)\bigr)\,(4E - zA\,\Sigma) = 3A\,\kappa_W\,\bigl(4S(S+1) - 4T(T+1)\bigr), \qquad \kappa_W = \tfrac23\,z\Delta .
$$
Four equal rows force $S = T = 0$, so there (for $A > 0$) $E = zA\Sigma/4$ and there is no isospin part. For all integers $m, T \ge 0$ there is a state with rows $(m+T, m+T, m, m)$, $S = 0$ and isospin $T$; it has $D = 4T(T+4)$, and for $A > 0$
$$
  E = \frac{zA\,\Sigma}{4} - \frac{3A\,\kappa_W\,T(T+1)}{3A(A+4) - 4T(T+4)} .
$$
The second term is $-\kappa_W\,T(T+1)/(A+4)$ times $1 + 4T(T+4)/\bigl(3A(A+4) - 4T(T+4)\bigr)$, a factor close to $1$ for $T$ small against $A$. At the coordination $z = 12$, $\kappa_W = \tfrac{32}{3}\,(w_{pn} - w_{\mathrm{like}})$. Under contact counting, the SU(4) strength $\Sigma$ adds only a constant, because every contact pair is even. The isospin numerator is $T(T+1)$; the supermultiplet Casimir $T(T+4)$ [@wigner1937] enters only through the pair count in the denominator.
