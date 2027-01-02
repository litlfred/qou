**The word.** Number the $A = Z + N$ nucleons of a nucleus $1, \ldots, A$. Its unreduced braid word is

$$
  \mathcal{N}_{\mathrm{raw}}(Z, N)
  =
  \prod_{1 \leq i < j \leq A}
  \sigma_{i}^{\epsilon(i, j)},
$$

where the crossing sign $\epsilon(i, j)$ is $+1$ for two protons, $-1$ for two neutrons and $0$ for a mixed pair; the sign $0$ stands for the average $\tfrac12(\sigma_i + \sigma_i^{-1})$.

**Its normal form.** Volume 1's [unique normal form](#meqou-geometry-and-mass:prop:nuclear-groebner-reduction), applied in $H_A(q)$ to this word, gives

$$
  \mathcal{N}(Z, N) := r\bigl(\mathcal{N}_{\mathrm{raw}}(Z, N), G\bigr) \in H_A(q),
$$

which exists and does not depend on the reduction path. Unless stated otherwise, $\mathcal{N}(Z, N)$ denotes this reduced form.

**Its size.** The nuclear core $\mathcal{B}_K \in H_{3A}(q)$ keeps three strands per nucleon and is assembled one nucleon at a time. One step multiplies by a typed crossing on the joining generator $\sigma_g$, which is $C_{pp} = \sigma_g$, $C_{nn} = \sigma_g^{-1}$ or $C_{pn} = \tfrac12(\sigma_g + \sigma_g^{-1})$, and then by the normal form of the next nucleon. When the supports are separated, Volume 1's [count of basis words](#meqou-geometry-and-mass:prop:separated-support-count) is exact over a ring with no zero divisors: the count is the product of the counts of the factors. Its [inductive bound](#meqou-geometry-and-mass:prop:inductive-gb-reduction) then limits the $k$-nucleon form to $\min(6 \cdot 12^{k-1}, (3A)!)$ basis words.
