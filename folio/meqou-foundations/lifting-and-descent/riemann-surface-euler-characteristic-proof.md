A meromorphic function turns $X$ into a branched covering of the sphere, whose Euler characteristic is known. The branching is then counted a second time, by the differential of the same function.

*The function as a map.* The meromorphic functions on $X$ form a finite extension of the field $\mathbb{C}(t)$, and the image $F$ of $t$ is a non-constant meromorphic function on $X$. Send a pole of $F$ to $\infty$ and any other point to its value. This is a holomorphic map from $X$ to the Riemann sphere $\mathbb{C} \cup \{\infty\}$, whose coordinates are $z$ away from $\infty$ and $1/z$ away from $0$: near a point where $F$ is finite it is $F$, and near a pole it is $1/F$ in the second coordinate, which is holomorphic there and vanishes at the pole. The map is not constant. Let $d$ be its degree and $e_x$ its multiplicity at $x$. Where $F(x)$ is finite, $e_x$ is the order of vanishing of $F - F(x)$. At a pole, $e_x$ is the order of the pole.

*First count.* The Riemann sphere is homeomorphic to $S^2$, so its Euler characteristic is $2$. By the [Riemann--Hurwitz formula](#lem:riemann-hurwitz),
$$
  \chi(X) = 2d - \sum_{x \in X} (e_x - 1) .
$$

*Second count.* The differential $dF$ has order $e_x - 1$ at a point where $F$ is finite, because there $F - F(x)$ is $z^{e_x}$ times a non-vanishing function. At a pole $F$ is $z^{-e_x}$ times a non-vanishing function, so $dF$ has order $-e_x - 1 = (e_x - 1) - 2e_x$. The poles are the fibre over $\infty$, so their multiplicities add up to $d$. Adding up the orders of $dF$ at all points gives
$$
  \sum_{x \in X} (e_x - 1) - 2d .
$$
On the other hand, by the theorem of Riemann and Roch for the field of meromorphic functions of $X$, the divisor of a non-zero meromorphic differential has degree $2g - 2$. The genus of this field is the dimension $g$ of the space of holomorphic differentials, since dividing by $dF$ identifies these differentials with the functions whose poles are bounded by the divisor of $dF$.

So $\sum (e_x - 1) - 2d = 2g - 2$, and the first count gives $\chi(X) = 2 - 2g$. Over the ring $k$ the sphere has Euler characteristic $2\,\ell(k)$ and the sum in the Riemann--Hurwitz formula is multiplied by $\ell(k)$, which gives $\ell(k)\,(2 - 2g)$. $\square$
