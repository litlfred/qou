A tree can use some edges of the cycle, but never all of them. On each edge that it uses the swaps offer twice the conductance. The price is that one edge is missing. The proof weighs the two: a tree that uses many edges of the cycle is hurt more often by the missing edge, but gains a factor of two for each edge it uses, and the factor wins.

*Item 1.* Fix $T \in F$ and expand the product of the conductances $w_f$ over $T$. Each term picks a set $A \subseteq T$ of edges on which the conductor of the exchange is used, and the background $b_f$ on the remaining edges of $T$. Only sets $A \subseteq Z$ contribute. Let $A$ have $k$ edges. For the loop its term is $c^k$ times the background product. For the swaps without $e$ it is $(2c)^k$ times the same product if $e \notin A$, and $0$ if $e \in A$. So in the sum over $e$ the term occurs $\ell - k$ times, and it is enough that
$$
  \ell \;\le\; (\ell - k)\,2^k .
$$
Here $k < \ell$, because $T$ does not contain all of $Z$. Put $m = \ell - k \ge 1$. Then $m\,2^k \ge m(1 + k) \ge m + k = \ell$. The factor $c^k$ and the background products are not negative, so the inequalities for the separate terms add up.

*Item 2.* If a set $T$ contained all edges of the cycle, the graph with edge set $T$ would contain the cycle. So item 1 applies. If the average over $e$ is at least the value of the loop, then so is the value for some $e$.

*Item 3.* Take the edge $e$ of item 2. The value of $S_F$ for the swaps is at least that of the loop, which is positive, so $L$ of it is at least as large, and multiplying by $-\kappa \le 0$ turns the inequality round.

*The smallest case.* On three nucleons with nothing else in the network, the loop has three spanning trees of weight $c^2$, together $3c^2$. Two swaps make one tree of weight $(2c)^2 = 4c^2$. Each costs two crossings. $\square$
