*Let $S$ be a commutative ring and $A$ an $S$-algebra. Suppose $h \in S$ and $s_0, s_1, \dots \in A$ satisfy $s_i^2 = 1 + h\,s_i$ (the chain reading: Hecke generators on consecutive crossings). Then for each leg $s_i^8 - 1 = h\,(4s_i + h\,c_i)$ for some $c_i \in A$, and for any list $l$ of crossing indices*
$$\prod_{i \in l} (s_i^8 - 1) = h^{|l|}\,4^{|l|}\prod_{i \in l} s_i \;+\; h^{|l| + 1}\,r \quad\text{for some } r \in A.$$

*Proof.* Write $s^2 = 1 + hs$. Then $(s^2)^k = 1 + h(ks + hc)$ by induction, and $s^8 - 1 = (s^2)^4 - 1$ is the case $k = 4$ (`even_power_departure`, `leg_departure`). The product of the departures, each $h(4s_i + h c_i)$, has leading term $h^{|l|}4^{|l|}\prod s_i$ and a remainder divisible by $h^{|l|+1}$; induction on $l$ (`chain_order`, `chain_order_range`). $\square$

In the 36-row operator table, a degree-$k$ Higgs monomial $H^k$ is read as $k$ Higgs leg words $\sigma^8$ on consecutive crossings. Only the $h$-expansion is derived: the quadratic mass term (row 22) is $h^2\cdot 4^2 s_is_j$ plus a multiple of $h^3$, and the quartic potential (row 23) is $h^4\cdot 4^4\prod s_i$ plus a multiple of $h^5$. That the leading term is nonzero modulo $h$ is not proved here. Under the covariant-derivative reading, the kinetic word is divisible by $h^2$ and its square by $h^4$.

> **Scope.** The chain placement is a reading carried by a premise class with no instance. Coefficients and couplings stay with the Higgs class.
