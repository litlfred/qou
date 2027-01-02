The relations between different half-twists come from the braiding, and the quadratic relation comes from the value of the loop.

**Braid relations.** Items 2 and 3 hold for the crossings $\rho(\sigma_i)$ themselves. Item 3 is the exchange law: the two crossings act on
different factors. Item 2 is the Yang–Baxter equation for $V$, tensored with identities. It follows from the naturality of
the braiding and the hexagon axioms. Both sides of item 2 contain three crossings and both sides of item 3 contain two, so multiplying
every crossing by the same unit $a$ changes neither.

**The quadratic relation.** It is enough to treat two strands, because $\rho(\sigma_i)$ is $\beta_{V,V}$ tensored with identities.
Since $\delta^2 - 4$ is not a zero divisor, the
[loop value forces the crossing](#meqou-foundations:thm:crossing-from-loop-value): there is a unit $a$ with
$\delta = -(a^2 + a^{-2})$ and
$$
  \beta_{V,V} \;=\; a \cdot \mathrm{id} + a^{-1} e , \qquad e^2 = \delta\, e ,
$$
where $e$ is the cup after the cap. So $T = a\,\beta_{V,V} = q + e$ with $q = a^2$. Then $T - q = e$ and $T + q^{-1} = e + q + q^{-1} = e - \delta$, and
$$
  (T - q)(T + q^{-1}) \;=\; e\,(e - \delta) \;=\; e^2 - \delta e \;=\; 0 .
$$

The unit $a$ is found on two strands. It does not depend on $n$ or on $i$, so the same $q$ serves every sector. $\square$
