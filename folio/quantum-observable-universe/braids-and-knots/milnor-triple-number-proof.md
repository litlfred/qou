The colouring is replaced by numbers that count crossings. The coefficient $z$ then becomes a sum of one term for each crossing, and each claim is a statement about such sums. Write $[P]$ for $1$ if $P$ holds and $0$ otherwise.

**Counting labels.** Give each strand $x$ of $I$, $J$ or $K$ three numbers $u_I(x)$, $u_J(x)$, $u_K(x)$ in $R$. When $x$ passes under a strand of another of the three components, say $D$, at a crossing of sign $\varepsilon$, the number $u_D(x)$ grows by $\varepsilon$; nothing else changes. If the labels start at $0$, the numbers $u_D$ collected by all strands of $E$ in one passage through the braid add up to $\ell_{ED}$.

**When labels close up.** Suppose the labels are the same after the braid as before. Then the sum of $u_D$ over the strands of $E$ has not changed, so $\ell_{ED} = 0$ in $R$. Conversely, let $\ell_{ED} = 0$ in $R$. The braid permutes the strands of $E$ in one cycle, and the numbers collected along this cycle add up to $0$, so their partial sums, taken from any strand of $E$, are starting values for $u_D$ that the braid gives back. Hence labels that close up exist exactly when all linking numbers of the three components vanish in $R$. Any two choices differ by a constant on each component.

**From colours to labels.** Multiplying out,
$$
(1 + Y + b\,XY)^{-1}(1 + X + a\,XY)(1 + Y + b\,XY) = 1 + X + (a+1)\,XY ,
$$
$$
(1 + X + a\,XY)^{-1}(1 + Y + b\,XY)(1 + X + a\,XY) = 1 + Y + (b-1)\,XY ,
$$
and colours of the same component commute. So the $XY$ coefficient of a strand of $I$ changes as $u_J$ does, and that of a strand of $J$ changes as $-u_I$ does. A colouring that closes up is therefore the same as closed values of $u_J$ on $I$ and of $u_I$ on $J$, and by the previous step it exists exactly when $\ell_{IJ} = 0$ in $R$. The symmetry $\ell_{IJ} = \ell_{JI}$ holds because the number of pairs consisting of a strand of $I$ and a strand of $J$ to its left changes by $1$ in opposite directions at the two kinds of crossing, and is the same before and after the braid.

**The longitude as a sum over crossings.** Let a strand of $K$ carry the product $1 + AX + BY + zXY$ collected so far. Passing under $1 + X + a\,XY$ changes $(A, B, z)$ to $(A+1, B, z+a)$. Passing under $1 + Y + b\,XY$ changes it to $(A, B+1, z+b+A)$. So $A$ and $B$ count as $u_I$ and $u_J$ do, and once around the closure they reach $\ell_{KI}$ and $\ell_{KJ}$. With $a = u_J(y)$ and $b = -u_I(y)$, a positive crossing at which $x$ passes under $y$ adds to $z$
$$
w_{IJK}(x,y) = [x \in K,\, y \in J]\,\bigl(u_I(x) - u_I(y)\bigr) + [x \in K,\, y \in I]\, u_J(y) .
$$
A negative crossing undoes a positive one, so it adds $-w_{IJK}(x,y)$, where the labels of $x$ and $y$ are those after the crossing.

**Dependence on the colouring.** For $\delta, \varepsilon \in R$ the map $z \mapsto z + \delta a + \varepsilon b$ on the $XY$ coefficient is an automorphism of the group of truncated series. It carries colourings to colourings and changes the coefficient of the longitude by $\delta\,\ell_{KI} + \varepsilon\,\ell_{KJ}$. If the coefficient does not depend on the colouring, both linking numbers therefore vanish in $R$. Conversely, let all three vanish in $R$. Then labels close up, and since they may be shifted by constants on components, they can be chosen to show the given colours. Let $x_0, x_1, \dots$ be the strands of $K$ in the order of the longitude, and put $h_n = 1 + u_I(x_n)X + u_J(x_n)Y$. The product collected on $x_n$ is $h_n^{-1}h_{n+1}$ times a series $1 + c_nXY$, and such series commute with everything. The $h_n$ cancel around the closure, so the longitude is $1 + rXY$ with $r = \sum_n c_n$, the total of $w_{IJK}$ over the crossings of the braid. Another choice of labels, shifted by constants $\delta_{E,D}$ in $u_D$ on $E$, changes the total by
$$
(\delta_{K,I} - \delta_{J,I})\,\ell_{KJ} + \delta_{I,J}\,\ell_{KI} = 0 .
$$
So $r$ depends neither on the colouring nor on the starting strand. This proves item 1.

**The ring $\mathbb{Z}/\Delta\mathbb{Z}$.** The three integers vanish in $R$ exactly when $\Delta$, which is an integer combination of them and divides each of them, vanishes in $R$, and this is the condition for a homomorphism $\varphi : \mathbb{Z}/\Delta\mathbb{Z} \to R$. Let $\bar\mu(IJK)$ be the value for the ring $\mathbb{Z}/\Delta\mathbb{Z}$ itself. The homomorphism $\varphi$ carries closed labels to closed labels and the total weight to the total weight, so the value over $R$ is $\varphi(\bar\mu(IJK))$. This is item 2.

**Permutations.** It is enough to treat the exchange of $I$ and $J$ and the cyclic shift. In both cases the difference of two total weights is the change, from the start to the end of the braid, of a sum over the strands. That change is $0$ when the labels close up.

For the exchange, $w_{IJK} + w_{JIK} = [x \in K, y \in J]\,u_I(x) + [x \in K, y \in I]\,u_J(x)$, which is the change of $\sum_{s \in K} u_I(s)\,u_J(s)$ at the crossing. So $\bar\mu(JIK) = -\bar\mu(IJK)$.

The cyclic shift uses the order of the strands in the braid. Let $L_D(s)$ be the number of strands of $D$ to the left of $s$. The numbers $u_D(s) - L_D(s)$ change only when $s$ passes over a strand of $D$. Checking the nine pairs of components at a crossing shows that $w_{IJK} - w_{JKI}$ is the change of
$$
-\sum_{s \in I} L_K\,u_J + \sum_{s \in K} u_J\,(u_I - L_I) - \sum_{s \in J} (u_K - L_K)(u_I - L_I) .
$$
So $\bar\mu(IJK) = \bar\mu(JKI)$, and item 3 follows.

**Markov moves.** That the total weight depends on the braid and not on the word is the identity
$$
w(x,y) + w(x',z) = w(x,z) + w(x'',y''),
$$
where $x'$ is the label of $x$ after passing under $y$, and $x''$, $y''$ are the labels of $x$ and $y$ after passing under $z$. Conjugating $b$ by $g$ replaces closed labels by their image under $g$; the weights of $g$ and of $g^{-1}$ cancel. Stabilising adds one strand with the same labels as the old last strand. The new crossing is a crossing of a component with itself, so it changes no label and has weight $0$. The linking numbers are such sums as well, with weight $[x \in I, y \in J]$. This proves item 4.

**The Borromean braid.** Each component of the closure of $(\sigma_0\sigma_1^{-1})^3$ is one strand. Starting with all labels $0$ and following the six crossings, the labels return to $0$ and the total weight is $1$ or $-1$, depending on the order of the components. Since labels close up over $\mathbb{Z}$, all linking numbers are $0$. $\square$
