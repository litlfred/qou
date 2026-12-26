*Encode a braid word as a list of letters $\pm(i+1)$ for $\sigma_i^{\pm1}$, and let $\mathrm{lk}_2$ be twice the linking number of a two-component closure, the signed count of crossings between strands of different components. Then*

1. *the mirror word has $\mathrm{lk}_2(\mathrm{mirror}\,w) = -\mathrm{lk}_2(w)$, with the same component labels;*
2. *for even $n = 2k \ge 2$, the closure of $\sigma_0^n$ has two components and $\mathrm{lk}_2 = n$, and neither its mirror nor its reversed mirror has the same value; the carriers $\sigma_0^2, \sigma_0^4, \sigma_0^6, \sigma_0^8$ have $\mathrm{lk}_2 = 2, 4, 6, 8$;*
3. *the electron $\sigma_0\sigma_1\sigma_0$ has $\mathrm{lk}_2 = 2$, changed by the mirror, while the belted word $\sigma_0^2\sigma_1^2\sigma_0\sigma_2^{-1}\sigma_1^{-3}\sigma_2^{-1} \in B_4$ has the same $\mathrm{lk}_2$ as its mirror;*
4. *conjugating the belted word by $\sigma_0\sigma_1\sigma_2\sigma_1^{-1}\sigma_0^{-2}$ gives the same Artin automorphism of the free group $F_4$ as its mirror.*

The mirror reverses every crossing and keeps the order; reading the word backwards reverses every component (time reversal). Since the linking number is an invariant of oriented links [@rolfsen], part 2 says no $T(2,n)$ carrier is isotopic to its mirror, with or without reversal: the torus-link carriers, including the Higgs doublet carrier $T(2,8)$, are chiral. By the faithfulness of the Artin representation, part 4 says the belted word is conjugate in $B_4$ to its mirror; the repository also proves that conjugacy in $B_4$ directly (`BraidWordEquality.belted_isConj_mirror`).

> **Scope.** This decides the symmetry types of the listed words only. Which word carries which particle is fixed elsewhere, by the Higgs carrier ruling for $T(2,8)$.
