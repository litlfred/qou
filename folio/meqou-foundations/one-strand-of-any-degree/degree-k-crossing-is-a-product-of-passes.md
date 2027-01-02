*Let $R$, $q$, $p = q^{-2}$, $\{m\}$ and the tile $f$ be as in [the theorem for degree two](#thm:crossing-is-a-phase-times-five-tiles). Two strands of degree $k$ come to a crossing with the states $x = (x_1, \ldots, x_k)$ and $y = (y_1, \ldots, y_k)$. For each pair $i < j$ let $n_{ij} \ge 0$ quanta pass: they raise $x_i$ and lower $x_j$ by $n_{ij}$, and they lower $y_i$ and raise $y_j$. The pairs pass one after the other, in the order $(k-1,k),\,(k-2,k),\ldots,(1,k),\,(k-2,k-1),\ldots,(1,2)$. Let $a_{ij}$ and $b_{ij}$ be the values of $x_j$ and $y_i$ just after the pass of $(i,j)$, and suppose that they are not negative. Let $s_{ij}$ be the sum of $x_c - y_c$ over $i < c < j$ at that moment. Suppose that $\{1\}\cdots\{n_{ij}\}$ is a unit for each pair, and let $x'$, $y'$ be the states at the end. Then*
$$
  q^{\,\sum_c x'_c y'_c} \prod_{i<j} q^{\,n_{ij}(n_{ij}-1)/2 \,+\, n_{ij} s_{ij}}\,
  \frac{\{a_{ij}+1\}\cdots\{a_{ij}+n_{ij}\}\;\{b_{ij}+1\}\cdots\{b_{ij}+n_{ij}\}}{\{1\}\cdots\{n_{ij}\}}
$$
*is equal to*
$$
  q^{\,C} \;\prod_{i<j}\; p^{\,a_{ij} b_{ij}}\,(p)_{a_{ij}+n_{ij}}\,(p)_{b_{ij}+n_{ij}}\; f(a_{ij})\,f(b_{ij})\,f(n_{ij}) ,
  \qquad C = \sum_c x_c \sum_c y_c + \sum_{i<j} x_j y_i - \sum_{i<j} x'_i y'_j .
$$

The first expression is the crossing of $U_q(\mathfrak{sl}_k)$ on two symmetric powers of the strand. The crossing is an ordered product with one sum for each pair of states, and then a phase \cite{kirillov-reshetikhin1990,levendorskii-soibelman1990}; this is cited. The operator of a pair that is not neighbouring is a composite one. It keeps one bracket, because $\{m\} - q\,\{m+1\} = -q^{m+1}\{1\}$, and this gives the power with $s_{ij}$. Gruen has computed these entries for the limit of large symmetric powers \cite{gruen2022-symmetric-r-matrix}. What the theorem adds is the phase: **up to $q^C$, each pair gives exactly one crossing of degree two, with its phase and its five tiles.**

**The number of tiles.** The state $x_j$ is lowered by the pairs $(i,j)$ one directly after the other. The tile $f$ after one of these passes cancels the tile $(p)$ before the next. So each state keeps at most two tiles, and $4(k-1) + k(k-1)/2$ tiles are left. These are $5$ for $k = 2$ and $11$ for $k = 3$.

**What becomes of $q^C$.** Let the regions of a diagram have $k$ charges each, so that the states of an arc are the differences of the charges $u$ on its left and $v$ on its right. Put
$$
  h(u,v) = \sum_c (u_c - v_c)^2 - 2 \sum_{i<j} (u_i v_j - u_j v_i) .
$$
Then $4C$ is a constant that depends only on the colours, plus $h$ of the two incoming arcs, minus $h$ of the two outgoing ones. For the opposite sign, $q$ is replaced by $q^{-1}$, the states are counted from the other end, and the phase $\sum_c x_c y_c$ of the states at the start replaces that of the states at the end. The same function $h$ appears. In a closed diagram every arc leaves one crossing and enters one, so these terms cancel.
