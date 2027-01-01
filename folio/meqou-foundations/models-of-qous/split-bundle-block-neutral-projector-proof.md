Being $A$-neutral means that all three signs $s_0, s_1, s_2$ agree pairwise, a condition invariant under simultaneously negating all three signs.

*Item 1.* Each product $s_i s_j$ equals $+1$ if strands $i$ and $j$ have equal occupancy and $-1$ otherwise. When all three $A$-strands agree, $1 + s_0 s_1 + s_0 s_2 + s_1 s_2 = 1 + 1 + 1 + 1 = 4$; otherwise exactly one pair agrees and the sum is $1 + 1 - 1 - 1 = 0$.

*Item 2.* For each of the two $A$-neutral choices ($\varnothing$ or $\{0, 1, 2\}$ on $A$), there are two $B$-choices matching any fixed total parity, so $\operatorname{tr}(P) = 4$. For $i \in A$, the two $A$-neutral choices contribute $-2$ and $+2$ to $\operatorname{tr}(P s_i)$, cancelling to $0$. For $i \in B$, each $A$-neutral choice pairs with either $\{\varnothing, \{3, 4\}\}$ or $\{\{3\}, \{4\}\}$, in both of which strand $i$ occurs once with $s_i = +1$ and once with $s_i = -1$.

*Item 3.* Among the $A$-empty subsets, odd cardinality selects $\{3\}$ and $\{4\}$; among the $A$-full subsets, odd cardinality selects $\{0, 1, 2\}$ and $\{0, 1, 2, 3, 4\}$.

*Item 4.* A move on two $B$-strands does not alter $A$-occupancy, so it preserves $P$. A move on two $A$-strands with $a \neq b$ acts only on subsets where $n_i \neq n_j$, which are non-neutral both before and after the move. Conversely, if one strand lies in $A$ and the other in $B$, starting from an $A$-neutral subset breaks agreement on $A$; if both lie in $A$ with $a = b = 0$ (or $a = b = 1$), starting from an $A$-empty (or $A$-full) subset produces a subset with two (or one) $A$-strands, breaking neutrality, with the free $B$-strand adjusting total parity as needed.

*Items 5 and 6.* Toggling $\{0, 1, 2, 4\}$ negates $s_0, s_1, s_2$, leaving every pairwise product $s_i s_j$ unchanged while negating $s_0 + s_1 + s_2$. Four bit-flips preserve parity, and a sum of three odd integers $\pm 1$ is odd and hence nonzero. $\square$
