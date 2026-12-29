At generator $\sigma_i$, nucleon $i$ crosses each later nucleon $j$ once, contributing a factor $C_{ij}(\sigma_i) = c_j\sigma_i + d_j$. So this is the [ordered-word factorisation](#prop:ordered-word-trace-factorisation) with $m = A$ strands: its item 1 gives $a_i\sigma_i + b_i$ and the transfer matrices, its item 2 the product of generator volumes for a word in ordered form, its item 4 the failure without ordering, and its item 5 the count $\binom{A}{2}$, one step per pair of nucleons.

A change of type at nucleon $p$ changes only the factors $C_{ip}$ with $i < p$ and those at $\sigma_p$, so the volumes of the generators $i > p$ are the same for parent and daughter and cancel in the energy difference. $\square$

For the nuclear word the factorisation is conditional: far commutativity does not by itself gather the crossings at each generator into one block, so the decomposition holds when the [reduced nuclear word](#prop:nuclear-groebner-reduction) has the ordered form.
