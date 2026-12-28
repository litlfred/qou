*Let $V$ be a finite set of sites, $R$ a commutative ring and $A \colon V \times V \to R$ an operator. A* response *of $A$ is a $G \colon V \times V \to R$ with $AG = g\,\mathbf 1$ for some $g \in R$. Fix a site $y$, and let $H$ be a response with $y$ removed: a function with $HA = h\,\mathbf 1$ on $V \setminus \{y\}$, where the sums omit $y$. For sites $x, z \ne y$ put*
$$\Delta = G(y,y)\,G(x,z) - G(x,y)\,G(y,z).$$

1. *$h\,\Delta = g\,G(y,y)\,H(x,z)$.*
2. *Suppose that every route from $x$ to $z$ passes through $y$: there is a set $S$ of sites with $x \in S$ and $y, z \notin S$, and $A$ vanishes between $S$ and the sites outside $S \cup \{y\}$, in both directions. Then $h\,\Delta = 0$.*
3. *Let $R$ be ordered, with $g$, $h$, $G(y,y)$ and $H(x,z)$ positive. Then $\Delta > 0$.*
4. *Let $t \in R$ be a unit and $u(n) = t^{|n|}$ for $n \in \mathbb Z$. Then $(t + t^{-1})\,u(n) - u(n-1) - u(n+1)$ is $t^{-1} - t$ for $n = 0$ and $0$ for every other $n$, and $u(m+n) = u(m)\,u(n)$ for $m, n \ge 0$.*
5. *On three mutually touching sites let $A$ be $c$ on the diagonal and $-1$ elsewhere. Then $G = c^2 - 1$ on the diagonal and $c + 1$ elsewhere is a response, with $g = (c+1)^2(c-2)$, and $\Delta = (c+1)^2(c-2)$ for its three distinct sites.*
6. *Let $R$ be ordered, and let $E$ and $k$ be functions on $R$ with $E(r+s) = E(r)\,E(s)$, $r\,k(r) = E(r)$ and $k(r) > 0$ for all $r, s > 0$. Then $k(r+s) = k(r)\,k(s)$ does not hold for all $r, s > 0$.*

**Reading for bonds.** When $\Delta = 0$ and $G(y,y)$ is invertible, the amplitude $G(x,z)$ is the product of the amplitudes to and from $y$, divided by $G(y,y)$. On a line every site between two others is such a $y$, and by item 4 the fall-off is exactly exponential. In a close-packed lattice three nucleons can touch one another, a route avoids $y$, and for $c > 2$ the amplitude no longer multiplies. The exponential fall-off of a bond therefore rests on the premise that a strand carries its amplitude along a line. That premise is assumed here, as is the nearest-step operator itself.

The [shell term](#conj:folded-yukawa-shell-term) folds its well with the Yukawa kernel, which is proportional to $e^{-r/a}/r$. By item 6 this kernel is not multiplicative in $r/a$. It shares the length $a$ with the bond amplitude $e^{-r/a}$ and is a different function; [summing it over a layer](#prop:bond-layer-and-point-response) gives the bond amplitude.
