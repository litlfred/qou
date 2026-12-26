*Part 1* (`cs_conjIf_mirror`, `readout_mirror_conj`). Both the mirror and the bit $c$ negate the second entry and keep the first, so applying both is the identity and applying one is negation; the result depends on $m \oplus c$, which is unchanged when both bits flip.

*Parts 2 and 3* (`no_readout_recovers_conj`, `no_readout_recovers_mirror`). By part 1, $\epsilon(0, 0) = \epsilon(1, 1)$ and $\epsilon(0, 1) = \epsilon(1, 0)$. A function recovering $c$ would send the common value $\epsilon(0, 0) = \epsilon(1, 1)$ to both $0$ and $1$; one recovering $m$ likewise. $\square$
