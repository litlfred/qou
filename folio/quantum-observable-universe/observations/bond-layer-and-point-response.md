*Let $R$ be a commutative ring.*

1. *Let $V$ be a finite set of sites, divided into layers by a map $p \colon V \to L$. Let $A$ be an operator on $V$ with response $G$, $AG = g\,\mathbf 1$, and let $H$ satisfy $HA = h\,\mathbf 1$. Suppose that the total step $\sum_{p(w) = m} A(u,w)$ from a site $u$ into a layer $m$ depends only on the layer of $u$, and write it $a(p(u), m)$. If $\gamma$ is a response of $a$ on the layers, $a\gamma = g\,\mathbf 1$, then for every site $u$ and layer $n$*
$$h \sum_{p(v) = n} G(u,v) = h\,\gamma(p(u), n).$$
2. *On the close-packed lattice (FCC) let $A_c f$ be $c$ times the value of $f$ at a site minus the sum of its values at the twelve nearest neighbours. Let $t \in R$ be a unit and number the triangular layers by $n \in \mathbb Z$. For $c = 6 + 3(t + t^{-1})$ the function $f = t^{|n|}$ satisfies $A_c f = 3(t^{-1} - t)$ on the layer $n = 0$ and $A_c f = 0$ on every other layer.*
3. *For the square layers and $c = 4 + 4(t + t^{-1})$, the function $f = t^{|n|}$ satisfies $A_c f = 4(t^{-1} - t)$ on the layer $n = 0$ and $A_c f = 0$ on every other layer.*
4. *Let $\delta, \delta' \in R$. Then $6 + 3\delta = 4 + 4\delta'$ if and only if $3(\delta - 2) = 4(\delta' - 2)$.*

**One operator, two readings.** By items 2 and 3 a source spread over a whole layer has an exactly exponential response on the lattice, in which [distances multiply](#prop:bond-fall-off-along-a-line). By item 4, with $\delta = t + t^{-1}$ across the triangular and $\delta'$ across the square layers, one value of $c$ fixes both rates. The squares of the two layer spacings are in the ratio $4 : 3$, so to leading order near $\delta = 2$ the length of the fall-off is the same in both directions.

The response to a point source has another shape. At long distance in three dimensions it is the classical Yukawa kernel, proportional to $e^{-r/a}/r$. Its integral over a plane at distance $z$ is
$$\int_0^\infty \frac{e^{-\sqrt{\rho^2 + z^2}/a}}{\sqrt{\rho^2 + z^2}}\,2\pi\rho\,d\rho = 2\pi a\,e^{-|z|/a},$$
which is item 1 in the continuum. So the bond amplitude $e^{-r/a}$ and the kernel $e^{-r/a}/r$ of the [shell term](#conj:folded-yukawa-shell-term) are the responses of one operator, to a source spread over a layer and to a point source. That operator is assumed, and so is which response each of them reads. Two nucleons are two points, so it is not explained why their bond should read a whole layer.
