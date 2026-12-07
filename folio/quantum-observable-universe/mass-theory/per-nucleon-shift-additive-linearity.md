*Conjecture. The atomic Markov-trace denominator shift exponent of the canonical atomic braid (pppnnn ordering) obeys the additive recurrence*

$$
  \mathrm{shift}(Z+1, N) \;-\; \mathrm{shift}(Z, N) \;=\; 18,
  \qquad
  \mathrm{shift}(Z, N+1) \;-\; \mathrm{shift}(Z, N) \;=\; 21,
$$

*for all $(Z, N)$ with $A = Z + N \geq 2$, and hence, with base case $\mathrm{shift}(1, 1) = 40$,*

$$
  \mathrm{shift}(Z, N) \;=\; 18Z + 21N + 1.
$$

**Evidence.** The closed form follows from the two increments by induction on $Z$ and $N$ from the base case $40 = 18 + 21 + 1$, so the content of the conjecture is the increments. Both are exact for the computed transitions up to $A = 6$ (deuteron through ${}^6$Li). Two values are established by exact symbolic Hoefsmit pole-order computation: for the proton, $\mathrm{ord}_{u=0}\,\mathrm{tr}_M(\mathcal{B}_p) = 19 = 18 + 1$; for the deuteron, the per-term orders $\mathrm{ord}_{u=0}(y_\lambda \chi^\lambda)$ in $H_6(q)$ have a unique maximum $40$ at $\lambda = (4,1,1)$, so no cancellation can lower it and $\mathrm{ord}_{u=0}\,\mathrm{tr}_M(\beta_D) = 40$. A proof for all $(Z, N)$ needs a general argument for the $u = 0$ pole order of $\mathrm{tr}_M$ when one nucleon block is appended, including that the leading term does not cancel. Each new nucleon adds $12$ generators to the braid word, so the increments correspond to pole increments of $9$ and $10.5$, that is cancellations of $3$ and $1.5$ against the generator count; these cancellation counts are observed, not derived.
