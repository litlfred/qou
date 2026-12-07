**Proof.** The proposition is a statement about representatives. A braid word
can be rewritten in many ways, but its image in the Hecke algebra has exactly
one reduced form, so comparing normal forms is the same as comparing elements
of $H_n(R, q)$. Anything computed from the element, the Markov trace included,
then agrees. The converse direction, from equal elements back to isotopic
braids, is not claimed, because the map from braids to the Hecke algebra is not
injective.

Let $\beta, \beta'$ be braid words for the two hadrons, with images $T_\beta, T_{\beta'} \in H_n(R, q)$. Gröbner–Shirshov reduction for the Hecke presentation terminates and is confluent, so every element of $H_n(R, q)$ has exactly one reduced representative, its :refterm[Hecke normal form]{#hecke-normal-form}, and two elements with the same normal form are equal. Hence equal normal forms give $T_\beta = T_{\beta'}$, so the two hadrons, which share crossing partition and localisation point $p$ by hypothesis, define the same Hecke class. Conversely, braid isotopy preserves the image in $H_n(R, q)$, since the braid relations hold there, so isotopic braids have the same normal form. Consequently any invariant that factors through $H_n(R, q)$, such as the Markov trace $\mathrm{tr}_M$, takes equal values on the two hadrons. $\square$
