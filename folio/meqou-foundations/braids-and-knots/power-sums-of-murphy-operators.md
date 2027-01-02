Let $R$, $s$, $v$, $\delta$, the skein $\mathcal{C}$ of the annulus and the elements $h_n \in \mathcal{C}$ be as on [the page on the basis of Hadji and Morton](#prop:hadji-morton-basis), with every $[n]$ a unit. Define $P_m \in \mathcal{C}$, $m \ge 1$, by Newton's identities
$$
  n\,h_n = \sum_{k=1}^{n} P_k\,h_{n-k} .
$$
So if the $h_n$ are read as complete symmetric functions, $P_m$ is the power sum of degree $m$. If $R$ contains $\mathbb{Q}$, this is the definition $\sum_m P_m t^m/m = \log \sum_n h_n t^n$ of Morton.

Consider $n$ parallel strands in a disc. For $x \in \mathcal{C}$ let $\psi_n(x)$ be the tangle in which the annulus with $x$ goes once around the $n$ strands, in the direction in which all crossings of $h_1$ with the strands are positive, and let $x \sqcup 1_n$ be the tangle with the closure of $x$ in the plane beside the strands. For $1 \le j \le n$ let $T(j)$ be the braid in which strand $j$ passes once around the strands $1, \dots, j-1$ with positive crossings, $T(j) = \sigma_{j-1} \cdots \sigma_1 \sigma_1 \cdots \sigma_{j-1}$. In particular $T(1) = 1$. The $T(j)$ commute. They are the *Murphy operators* in the multiplicative form: $T(j) = 1 + (s - s^{-1})\,M(j)$, where $M(j)$ becomes the sum of the transpositions $(i\,j)$, $i < j$, at $s = 1$.

*For all $n \ge 0$ and $m \ge 1$*
$$
  \psi_n(P_m) - P_m \sqcup 1_n = (s^m - s^{-m})\,v^{-m} \sum_{j=1}^{n} T(j)^m .
$$

The element on the left is central: a tangle on the $n$ strands can be moved through the annulus. So if $s^m - s^{-m}$ is a unit, the sum of the $m$-th powers of the Murphy operators is central in the skein of the disc with $n$ strands, and this skein is [the Hecke algebra](#prop:hecke-separable-quantum-integers) $H_n(R, s)$. The formula says more: one element $P_m$ of the skein of the annulus, which does not depend on $n$, gives these central elements for all $n$.

*Example.* For $m = 1$ we have $P_1 = h_1$, a single circle. For one strand the formula says that a circle around a strand, minus the circle beside it, is $(s - s^{-1})\,v^{-1}$ times the strand. This is the skein relation, with one curl.

The theorem is due to Morton \cite[Thm. 3.9]{morton-2001-skein-murphy}.
