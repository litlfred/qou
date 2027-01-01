Benzene ($\mathrm{C}_6\mathrm{H}_6$) is the prototypical threaded molecular ring: six carbon atoms bound by a single :refterm[threading link]{#threading-link} $T(2,6)$.

**Construction.**
The six carbon atoms form the ring $\mathcal{R}_6$:

$$
  \mathrm{C}_6^{\mathrm{ring}}
  = 
  [\mathcal{A}(6,6)_1, \ldots, \mathcal{A}(6,6)_6]
   \oplus 
  T(2,6).
$$

The threading link $T(2,6)$ has minimal crossing number $6$ (six crossings of the same sign in its two-strand braid closure $\widehat{\sigma_1^6}$, realised on six strands by the $10$-crossing positive braid $\beta_6 = (\sigma_1\sigma_2\sigma_3\sigma_4\sigma_5)^2$).

**The two components and the $\pi$ system.**
The link $T(2,6)$ has two components, each an unknotted loop winding three times through all six carbons, modelling the delocalised $\pi$ electrons across the ring as a single two-component link.

**Reduced Alexander polynomial.**

$$
  \tilde\Delta_{T(2,6)}(q)
  = 
  q^2 + 1 + q^{-2}
  = 
  (q + q^{-1})^2 - 1.
$$

Under [the ring-closure barrier conjecture](#conj:ring-closure-barrier) the :refterm[crossing energy]{#crossing-energy} is proportional to this polynomial, strictly less than the weight of 6 separate Hopf links.

**Bond order equalisation.**
Alongside the six localised $\mathrm{C}$--$\mathrm{C}$ $\sigma$ bonds of the ring backbone, the threading link distributes the $\pi$ binding uniformly across all six carbons, producing equal bond lengths and equal bond orders of $3/2$.

**Hydrogen attachment.**
The link $T(2,6)$ consumes 2 sites per carbon. One remaining site bonds to hydrogen, and one participates in the $\sigma$-backbone. Total hydrogen capacity is 6, giving $\mathrm{C}_6\mathrm{H}_6$.

**Aromaticity as threading.**
At $N = 6$, the threading link $T(2,6)$ has reduced Alexander weight $\tilde\Delta_{T(2,6)}(q) = q^2 + 1 + q^{-2} \approx 3$ near $|q| \approx 1$, half the pairwise Hopf-link sum $N = 6$. Even $N$ alone does not imply aromaticity (cyclobutadiene at $N = 4$ is anti-aromatic and cyclooctatetraene at $N = 8$ is non-aromatic); identifying the invariant that distinguishes aromatic from anti-aromatic even-$N$ rings remains open, and the odd-$N$ case requires separate treatment.

**Historical note.** That the ring is flat and hexagonal was shown by Kathleen Lonsdale in 1929, from X-ray diffraction by hexamethylbenzene \cite{lonsdale1929}.
