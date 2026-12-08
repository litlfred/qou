The Markov trace of a closed braid $\hat\beta$ is built from two pieces of data
of the braid $\beta$: the Ocneanu trace of its Hecke image $T_\beta$, and a
normalising factor $d \cdot c^{e(\beta)}$ that depends on the strand count and
on the exponent sum $e(\beta)$ ([Jones–Markov trace](#thm:jones-markov-trace)).
Equal Hecke images give the first piece at once. The point is that they also
fix the second: the exponent sum can be read off the Hecke image through a
one-dimensional character.

*The Hecke image.* The generators $\sigma_i$ of $H_n(q)$ are units, with
$\sigma_i^{-1} = \sigma_i - (q - q^{-1})$, and they satisfy the braid and
far-commutation relations, so $\sigma_i \mapsto \sigma_i$ defines a group
homomorphism $B_n \to H_n(q)^\times$, $\beta \mapsto T_\beta$ (formal check:
`heckeRep`).

*The trace term.* A Markov trace on the Hecke tower is a linear functional on
each $H_n(q)$, so $T_{\beta_1} = T_{\beta_2}$ gives
$\mathrm{tr}(T_{\beta_1}) = \mathrm{tr}(T_{\beta_2})$.

*The writhe term.* The assignment $\sigma_i \mapsto q$ respects the quadratic
relation, because $q^2 = (q - q^{-1})\,q + 1$, and trivially respects the braid
and commutation relations; it therefore extends to an algebra character
$\chi : H_n(q) \to R$. On a braid image it gives $\chi(T_\beta) = q^{e(\beta)}$,
since both sides are homomorphisms on $B_n$ that agree on the generators
(formal check: `heckeChar_heckeRep`). Applying $\chi$ to
$T_{\beta_1} = T_{\beta_2}$ gives $q^{e(\beta_1) - e(\beta_2)} = 1$, and as $q$
is not a root of unity, $e(\beta_1) = e(\beta_2)$.

*Conclusion.* Both the trace and the normalising factor agree, for every choice
of the normalisation constants, so
$\mathrm{tr}_M(\hat\beta_1) = \mathrm{tr}_M(\hat\beta_2)$ (formal check:
`atom_knot_unique_markov`).

**Scope.**
Concluding that the closures themselves are isotopic would treat the Hecke
quadratic relation $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ as a Reidemeister II
move. It is not one: Reidemeister II is $\sigma_i \sigma_i^{-1} = 1$, which
holds already in $B_n$, while the quadratic relation identifies braids that are
not isotopic. $\square$
