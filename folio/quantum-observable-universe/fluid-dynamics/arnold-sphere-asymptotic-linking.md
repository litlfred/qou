Let $\mu$ be a positive volume form of class $C^1$ on the oriented sphere $S^3$. Let $\alpha$ be a $1$-form of class $C^2$ on $S^3$, and $\xi$ the vector field with $i_\xi\mu=d\alpha$. Then $\xi$ has a flow $g_t$, defined for all times.

Choose a point $p\in S^3$ and identify $S^3\setminus p$ with $\mathbb{R}^3$ by stereographic projection. The orbit of $p$ has measure zero. For $x$ outside this orbit and $S>0$ let $\Gamma_S(x)$ be the orbit $g_sx$, $0\le s\le S$, closed by the straight segment in $\mathbb{R}^3$ from $g_Sx$ back to $x$. On $S^3$ this segment is an arc of a circle through $p$. Let $\mathrm{lk}$ be Gauss's linking integral in $\mathbb{R}^3$. For disjoint loops $\Gamma_S(x)$ and $\Gamma_T(y)$ it is [an integer](#thm:gauss-linking-integral), the linking number.

The functions

$$(x,y)\longmapsto\frac{\mathrm{lk}(\Gamma_S(x),\Gamma_T(y))}{S\,T}$$

converge in $L^1(S^3\times S^3,\mu\otimes\mu)$ as $S$ and $T$ go to infinity independently of each other. The limit $\lambda_\xi$, the asymptotic linking number, satisfies

$$\iint_{S^3\times S^3}\lambda_\xi(x,y)\,d\mu(x)\,d\mu(y)=\int_{S^3}\beta\wedge d\beta,$$

the helicity of $\xi$, for every $1$-form $\beta$ of class $C^2$ with $d\beta=i_\xi\mu$.
