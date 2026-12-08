The [crossing energy](#def:crossing-energy) adds one term per crossing of the
linking braid, $q$ for a positive crossing and $-q^{-1}$ for a negative one.
A linking with only negative crossings therefore has energy
$-n_-\,q^{-1}$, a negative multiple of $q^{-1}$, and $q^{-1}$ is positive
whenever $q$ is. So any composite whose linking has at least one crossing, all
negative, is stable, and the smallest example is enough.

*The energy of an all-negative linking.* Summing the per-crossing weights over a
braid word whose $n_-$ crossings are all negative gives
$\mathfrak{E}_{\mathrm{cross}} = -n_-\,q^{-1}$; this is an identity in the
Laurent ring and needs no ordering (formal check:
`crossingEnergy_of_all_negative`, with $q^{-1}$ carried as a second parameter
$q'$ satisfying $q q' = 1$).

*Its sign.* If $q > 0$ then $q^{-1} > 0$, since $q \cdot q^{-1} = 1 > 0$; with
$n_- \geq 1$ the energy $-n_-\,q^{-1}$ is negative (formal check:
`crossingEnergy_neg_of_all_negative`).

*The witness.* Let $\mathfrak{H}_p$ be the composite of two left-handed trefoils
$K_1 = K_2 = 3_1^{*}$, each the closure of $\sigma_1^{-3} \in B_2$, linked by the
negative Hopf link, with linking braid word $\beta = \sigma_1^{-2} \in B_2$, one
strand for each constituent; the closure of $\beta$ has two components, one for
each trefoil. The constituents are prime, as [hadron](#def:hadron) requires: the
trefoil has genus one, and genus is additive under connected sum, so it is not a
sum of two nontrivial knots (a classical fact that is used here, not formalised).
Both crossings of $\beta$ are negative, so

$$
  \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H}_p) = -2\,q^{-1} < 0,
$$

and $\mathfrak{H}_p$ satisfies the stability condition. The constituents' words
$\sigma_1^{-3}$ are all-negative as well, so the same two steps give each of them
energy $-3\,q^{-1} < 0$: counting their crossings too would not change the sign
(formal check: `hadron_exists_stable`). $\square$
