**Proof.** The idea is that $I_9$ removes every word whose prefix is still present, and in a prefix-closed support that is every word of length at least $2$. What is left are the words too short to have a proper prefix, the empty word and the single generators, and neither ideal can touch those.

Recall the two absorption rules of the [quotient ideals](#def:gs-quotient-ideals-I8-I9), both relative to the support $S$. Under $I_8$ a word $\sigma_i\sigma_{i+1}$ is absorbed when $\sigma_{i+1} \in S$. Under $I_9$ a word $w\,\sigma_j$ is absorbed when its prefix $w$ lies in $S$.

*Long words are absorbed.* Let $u \in S$ have length at least $2$, and write $u = w\,\sigma_j$ with $w$ of length at least $1$. Since $S$ is prefix-closed, $w \in S$, so $u$ is absorbed by $I_9$. Hence every surviving word has length $0$ or $1$.

*Short words survive.* The empty word is not of the form $\sigma_i\sigma_{i+1}$ and has no last letter to remove, so neither rule applies to it. A single generator $\sigma_i$ has length $1$, while both rules only absorb words of length $2$ or more, so it survives too.

*Counting.* By the first step the survivors lie among $\mathbf{1}, \sigma_0, \ldots, \sigma_{A-2}$, and by hypothesis 2 and the second step all of these are in $S$ and survive. These are $1 + (A - 1) = A$ distinct words, so the quotient normal form has exactly $A$ terms, one coefficient for each. $\square$

This is the content of the Lean theorems `optimal_from_prefix_closed` (survivors lie in the standard basis) and `standardBasis_not_absorbable` (the standard basis words are never absorbed).
