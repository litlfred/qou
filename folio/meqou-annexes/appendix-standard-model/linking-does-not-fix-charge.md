Over the three-strand words of the corpus, with linking sum
$\mathrm{linkSum} = 2\,\mathrm{lk}$ [counted on $V$](#meqou-standard-model:def:electron-knot):

1. the leptons $e = \sigma_1\sigma_2\sigma_1$, $\mu = \sigma_1^4\sigma_2^{-1}$,
   $\tau = \sigma_1^6\sigma_2^{-1}$ have linking sums $2, 4, 6$ and all carry charge $-1$;
2. the three-strand block word $(\sigma_1\sigma_2^{-1})^3$ and the neutral $4_1 = (\sigma_1\sigma_2^{-1})^2$ both
   have linking sum $0$, with charges $+1$ and $0$, so electric charge is not a function of
   the linking sum;
3. mirroring the word $\sigma_1\sigma_2\sigma_1$ negates its linking sum and leaves its strand permutation
   unchanged.

So the linking sign is the handedness of the braid, a parity-type datum, while the open
sign of [the chirality--hypercharge sign proposition](chirality-sign-is-hypercharge-sign.md)
is a charge-conjugation-type datum ($Y \mapsto -Y$). The linking number, alone, does not fix
it.

**Proof.** For a word in $B_3$ the closure has one component for each cycle of the
underlying permutation in $S_3$ (each $\sigma_i^{\pm1}$ acting as the transposition
$(i\;i{+}1)$), and $\mathrm{linkSum}$ is the sum of the signs $\pm1$ of those letters whose two
crossing strands lie in different components; this equals $2\sum_{j<k}\mathrm{lk}(K_j,K_k)$.
Label the strands $a,b,c$ by their starting positions $1,2,3$ and record, letter by letter,
which pair crosses and with which sign.

1. $e = \sigma_1\sigma_2\sigma_1$: the crossings are $(a,b)^+$, $(a,c)^+$, $(b,c)^+$ and the
   permutation is $(1\,3)$, so the components are $\{a,c\}$ and $\{b\}$. The inter-component
   crossings are $(a,b)^+$ and $(b,c)^+$, so $\mathrm{linkSum}=2$. For
   $\mu = \sigma_1^4\sigma_2^{-1}$ the crossings are $(a,b)^+$ four times and $(b,c)^-$, the
   permutation is $(2\,3)$, the components are $\{a\}$ and $\{b,c\}$, and only the four
   $(a,b)^+$ crossings count: $\mathrm{linkSum}=4$. For $\tau = \sigma_1^6\sigma_2^{-1}$ the
   same analysis gives six $(a,b)^+$ crossings and one intra-component $(b,c)^-$:
   $\mathrm{linkSum}=6$. The charges are part of the particle assignment, not computed
   from the words: the three leptons carry $-1$.
2. For $(\sigma_1\sigma_2^{-1})^3$ the six crossings are, in order,
   $(a,b)^+,(a,c)^-,(b,c)^+,(a,b)^-,(a,c)^+,(b,c)^-$ and the permutation is the identity, so
   there are three components and each pair contributes $+1-1=0$: $\mathrm{linkSum}=0$. For
   $4_1 = (\sigma_1\sigma_2^{-1})^2$ the permutation is a $3$-cycle, the closure is a knot,
   and there are no inter-component crossings: $\mathrm{linkSum}=0$. Their assigned
   charges are $+1$ and $0$, so two words with equal linking sum carry different charges and charge
   is not a function of $\mathrm{linkSum}$.
3. Mirroring replaces every $\sigma_i^{\pm1}$ by $\sigma_i^{\mp1}$. Both letters induce the
   same transposition, so the permutation, the components and the set of inter-component
   crossings are unchanged, while every sign flips. Hence $\mathrm{linkSum}$ is negated; for
   the electron it becomes $-2$. $\square$

**Scope.** This is a negative for linking alone. It does not exclude a rule that combines a
word's linking with its strand subset.
