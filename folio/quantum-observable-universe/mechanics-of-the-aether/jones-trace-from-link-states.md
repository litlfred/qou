*Let $K$ be a commutative ring and $q, t \in K$ with $qt = 1$. Write $[n+1] = \sum_{i=0}^{n} q^{n-i}t^i$. Let $\mathrm{TL}_M$ be the Temperley–Lieb algebra on $M \ge 1$ strands, with generators $e_1, \dots, e_{M-1}$ and loop value $\delta \in K$, and put $\mathrm{TL}_0 = K$. A link state on $M$ points is a planar partial matching in which no unmatched point (defect) lies under an arc. Let $W_{M,j}$ be the free $K$-module on the link states with $j$ defects. The generator $e_i$ joins the points $i, i+1$ and joins their former partners to each other (if exactly one of $i, i+1$ was a defect, the partner of the other becomes a defect), with factor $\delta$ when $i, i+1$ were already joined and factor $0$ when both were defects. This makes $W_{M,j}$ a $\mathrm{TL}_M$-module; let $\chi_{M,j}$ be its character, with $\chi_{M,-1} = 0$. Then:*

*(a) For every loop value $\delta$, every $x \in \mathrm{TL}_M$ and every $j \ge 0$, $\chi_{M+1,j}(x) = \chi_{M,j-1}(x) + \chi_{M,j+1}(x)$. In particular $\chi_{M,j}(1)$ is the number of walks of $M$ steps $\pm 1$ on $\{0, 1, 2, \dots\}$ from $0$ to $j$.*

*(b) Let $\delta = [2] = q + t$ and $\mathrm{Tr}_M(x) = \sum_{j=0}^{M} [j+1]\,\chi_{M,j}(x)$. Then, for $x, y \in \mathrm{TL}_M$ with $M \ge 1$,*
$$
  \mathrm{Tr}_M(xy) = \mathrm{Tr}_M(yx), \qquad \mathrm{Tr}_{M+1}(x) = [2]\,\mathrm{Tr}_M(x), \qquad \mathrm{Tr}_{M+1}(x\,e_M) = \mathrm{Tr}_M(x).
$$

*(c) Let $\delta = [2]$ and suppose every $[n]$, $n \ge 1$, is a unit. If $c_0, c_1, \dots \in K$ satisfy $\sum_j c_j\,\chi_{M+1,j}(x) = [2]\sum_j c_j\,\chi_{M,j}(x)$ for all $M \ge 0$ and all $x \in \mathrm{TL}_M$, then $c_j = c_0\,[j+1]$ for every $j$.*

This is Jones's formula for the Markov trace \cite{jones1983}, \cite{goodman-delaharpe-jones1989} in the form that [the forced shunt](#prop:aether-shunt-forced) uses, with the characters taken on explicit modules and without division: (a) and (b) need only $qt = 1$. The weight $[j+1]$ appears there as the source-free amplitude on the fusion graph of $V_1$; part (c) says that compatibility with adding a strand forces the same weights on the trace. The normalised trace $[2]^{-M}\,\mathrm{Tr}_M$ needs $[2]$ to be a unit.
