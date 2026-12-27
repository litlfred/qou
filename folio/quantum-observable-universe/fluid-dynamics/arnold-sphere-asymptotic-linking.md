Let $\mu$ be a positive volume form of class $C^1$ on the oriented sphere $S^3$. Let $\alpha$ be a $1$-form of class $C^2$ on $S^3$, and $\xi$ the vector field with $i_\xi\mu=d\alpha$. Then $\xi$ has a flow $g_t$, defined for all times.

Choose a point $p\in S^3$ and identify $S^3\setminus p$ with $\mathbb{R}^3$ by stereographic projection. The orbit of $p$ has measure zero.

A *system of short paths* is a choice of an absolutely continuous path $c_{ab}\colon[0,1]\to\mathbb{R}^3$ from $a$ to $b$ for all $a,b\in\mathbb{R}^3$, where $c_{ab}(t)$ and $\dot c_{ab}(t)$ are measurable in $(a,b,t)$. One assumes two bounds that hold for all paths of the system: one for their length on the round $S^3$, and one for the integral

$$\frac1{4\pi}\int_0^1\!\!\int_0^1\frac{\bigl|(c(s)-c'(t))\cdot(\dot c(s)\times\dot c'(t))\bigr|}{|c(s)-c'(t)|^3}\,ds\,dt$$

of two paths $c,c'$. The straight segments are such a system. On $S^3$ they are arcs of circles through $p$.

For $x$ outside the orbit of $p$ and $S>0$ let $\Gamma_S(x)$ be the orbit $g_sx$, $0\le s\le S$, closed by the short path from $g_Sx$ back to $x$. Let $\mathrm{lk}$ be Gauss's linking integral in $\mathbb{R}^3$. If the short paths are the segments and $\Gamma_S(x)$, $\Gamma_T(y)$ are disjoint, it is [an integer](#thm:gauss-linking-integral), the linking number.

The functions

$$(x,y)\longmapsto\frac{\mathrm{lk}(\Gamma_S(x),\Gamma_T(y))}{S\,T}$$

converge in $L^1(S^3\times S^3,\mu\otimes\mu)$ as $S$ and $T$ go to infinity independently of each other. The limit $\lambda_\xi$, the asymptotic linking number, is the same for all systems of short paths, and satisfies

$$\iint_{S^3\times S^3}\lambda_\xi(x,y)\,d\mu(x)\,d\mu(y)=\int_{S^3}\beta\wedge d\beta,$$

the helicity of $\xi$, for every $1$-form $\beta$ of class $C^2$ with $d\beta=i_\xi\mu$.
