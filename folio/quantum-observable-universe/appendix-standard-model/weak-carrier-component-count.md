*The permutation of $\sigma_0^4 \in B_2$ is the identity, while the permutation of $(\sigma_0\sigma_1)^5 \in B_3$ is a single $3$-cycle.*

*Proof.* The permutation of a word is the product of the transpositions of its letters. $(0\,1)^4 = 1$; $\big((0\,1)(1\,2)\big)^5 = (0\,1\,2)^{\pm 5}$, whose cycle type is $\{3\}$ (`wPerm_eq_one`, `t35Perm_cycleType`, `t35_connected`, by `decide`). $\square$

The closure of a braid has one component per cycle of its permutation [@rolfsen]. So $T(2,4)$ has two components and $T(3,5)$ has one, and since the component count is unchanged by closure and Markov moves, no such moves relate the two. Under the rule of [the torus-link triplet](#ident:electroweak-higgs-torus-link-triplet) that each electroweak carrier closes to a two-component link, $T(3,5)$ is not an electroweak particle carrier; the $W$ carrier is $T(2,4)$, and the label "weak" on $T(3,5)$ names a role, not a carrier.

> **Scope.** Reading the label on $T(3,5)$ as a role is the one premise left; it is not derived.
