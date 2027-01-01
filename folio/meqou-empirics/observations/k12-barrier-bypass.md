The Hoefsmit matrix-evaluation programme ([the Wedderburn-weighted nuclear shell-structure conjecture](#conj:magic-numbers-from-q), [Hoefsmit seminormal-form evaluation](../../meqou-foundations/quantum-observable-universes/hoefsmit-seminormal-form.md)) computes Wedderburn weights and characters from seminormal-form matrices at partition sizes $k = 3, \dots, 10$. At $k \geq 12$ the number of partitions of $k$ and the sizes of the blocks of the Hecke algebra are too large for this method. It therefore cannot test a statement at $n \in \{50, 82, 126\}$.

The homological-condensation conjecture ([Homological shell condensation: BB-stratified $E_\infty^{p,>0}(n) = 0$ at magic $n$](../../meqou-standard-model/mass-archimedean-realisation/homological-shell-condensation.md)) does not meet this barrier. It is a statement about the Białynicki-Birula stratification and does not evaluate matrices, so a proof would cover $n = 50, 82, 126$ together with the small cases. No proof is known.

**What the matrix-evaluation programme computes**

For each $n \leq 10$ and each $\lambda \vdash n$ it produces:

* The seminormal-form matrices for $\sigma_1, \dots, \sigma_{n-1}$ acting on $V_\lambda$.
* The full-twist eigenvalue $q^{2c(\lambda)}$ via direct multiplication.

It does not compute the spectral-sequence entries $E_\infty^{p, q}(n)$. No entry of this spectral sequence has been computed at a magic number, so the programme neither supports nor contradicts the homological conjecture.

**What a self-conjugate partition does and does not show**

A self-conjugate partition $\lambda \vdash n$ has $c(\lambda) = 0$, and one exists for every $n \neq 2$: self-conjugate partitions of $n$ correspond to partitions of $n$ into distinct odd parts, and $n$ itself (for $n$ odd) or $(n - 1) + 1$ (for $n \geq 4$ even) is such a partition. So the existence of a self-conjugate partition does not distinguish the magic numbers. A connection with shell closure has to come from the support of the mass endomorphism, and that is conjectural.

**What the computed signal shows**

At $K = 10$ the signal of [the Wedderburn-weighted nuclear shell-structure conjecture](#conj:magic-numbers-from-q) is positive at $Z = 8, 20, 28$. It is positive at every other even $Z$ in the computed range as well, so these values are not evidence for either conjecture. This remark interprets the conjecture that [some functional of the Wedderburn-weighted Hoefsmit character data at $q_0$ carries nuclear shell structure](#conj:magic-numbers-from-q) only.
