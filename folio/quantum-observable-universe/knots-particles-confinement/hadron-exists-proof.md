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

*The witness.* Let $\mathfrak{H}_p$ be the composite of two unknots
$K_1 = K_2 = 0_1$ linked by the negative Hopf link, with braid word
$\beta = \sigma_1^{-2} \in B_2$; its closure is the Hopf link, whose two
components are the two unknots. Both crossings are negative, so

$$
  \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H}_p) = -2\,q^{-1} < 0,
$$

and $\mathfrak{H}_p$ satisfies the stability condition (formal check:
`hadron_exists_stable`). $\square$
