Summing over a layer keeps only the motion from layer to layer, and there each site has as many neighbours one layer up as one layer down.

*Item 1.* Fix a layer $n$ and compare two functions of $u$, namely $\Gamma(u) = \sum_{p(v) = n} G(u,v)$ and $\gamma(p(u), n)$. Applying $A$ to the first and using $AG = g\,\mathbf 1$ gives $g$ if $p(u) = n$ and $0$ otherwise. Applying $A$ to the second, collect the sites $w$ by their layer $m$. The sum becomes $\sum_m a(p(u), m)\,\gamma(m, n)$, which is again $g$ if $p(u) = n$ and $0$ otherwise. So $A$ takes the same value on both, and applying $H$ gives $h\,\Gamma(u) = h\,\gamma(p(u), n)$.

*Item 2.* Of the twelve neighbours of a site, six lie in its own triangular layer, three in the layer above and three in the layer below. For a function that depends only on the layer,
$$A_c f(n) = (c - 6) f(n) - 3 f(n+1) - 3 f(n-1).$$
With $c - 6 = 3(t + t^{-1})$ this is three times the equation on the line, whose solution $t^{|n|}$ and source $t^{-1} - t$ are item 4 of the [proposition on the line](#prop:bond-fall-off-along-a-line).

*Item 3.* For the square layers the twelve neighbours split as four, four and four, so $A_c f(n) = (c - 4) f(n) - 4 f(n+1) - 4 f(n-1)$, and the same argument applies with $4$ in place of $3$.

*Item 4.* Both equations say $3\delta - 4\delta' = -2$. $\square$
