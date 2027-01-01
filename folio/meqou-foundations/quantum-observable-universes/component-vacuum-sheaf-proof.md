The defining condition of $V_U$ compares only pairs of comparable events, and a prefix that contains the larger event of a pair contains the smaller one too. This is why functions on two prefixes can be glued.

**Item 1.** On the empty prefix there is one function, so $V_\varnothing = 0$. Let $f \in V_U$ and $g \in V_{U'}$ agree on $U \cap U'$. There is exactly one function $h$ on $U \cup U'$ that restricts to $f$ and to $g$. It lies in $V_{U \cup U'}$: if $x \leq y$ and $y \in U$, then $x \in U$ because $U$ is a prefix, so $h(x) = f(x) = f(y) = h(y)$, and in the same way when $y \in U'$. Gluing for the empty join and for the join of two prefixes gives gluing for every finite join, by induction on the number of prefixes.

**Item 2.** Restriction is a ring map and fixes $\delta$, so it sends roots to roots. If two roots agree on the overlap, let $h$ be the function that item 1 gives. The element $h^2 + \delta h + 1$ restricts to $0$ on both prefixes, so it is $0$ by uniqueness. This is the general statement on the [causal chirality sheaf](#prop:causal-chirality-sheaf), applied to $V$.

**Item 3.** Along each step of the chain the two events are comparable, so $u$ does not change. $\square$
