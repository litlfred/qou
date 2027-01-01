**Part 1.** Fix $x < 1$. Then $(1-q)\log\Phi_n(x;q)$ is a Riemann sum, on the geometric grid $xq^k$, for

$$
  \int_0^x -\log(1-t)\,\frac{dt}{t} \;=\; \mathrm{Li}_2(x).
$$

The grid stops at $xq^n$, which tends to $0$ because $n(1-q) \to \infty$, so nothing is lost at the lower end. Both sides increase with $x$, and $\mathrm{Li}_2$ is continuous on $[0,1]$. Convergence at finitely many points therefore controls everything between them.

The last interval, next to $x = 1$, has no right end point of its own. There the first factor contributes at most $(1-q)\log\frac{1}{\eta(1-q)} \to 0$, and the remaining product has argument at most $q$, where its limit is $\mathrm{Li}_2(1)$.

**Parts 2 and 3.** The numbers $xq^k$ cross $1$ once. Read the product outward from the crossing. A factor beyond $1$ is $1-y = -y\,(1-y^{-1})$, so on both sides of the crossing the factors form a product as in part 1, with ratio below $1$ and an argument just below $1$. One side runs on to the far end and is complete in the limit. The other is cut off at the first factor, $k = 0$. Multiplying by the missing factors completes it, and these form a product with argument close to $1/x$ in part 2 and to $x$ in part 3.

So the logarithm is a combination of products that part 1 controls. The two that start at the crossing give $\mathrm{Li}_2(1) = \pi^2/6$ each, and the completing one gives $\mathrm{Li}_2(1/x)$ or $\mathrm{Li}_2(x)$. The factors next to the crossing stand alone, and the distance condition makes $(1-q)\log$ of them vanish.

In part 2 the factors $-y$ are kept, and $(1-q)\sum_{y>1}\log y \to \tfrac12\log^2 x$. The limit is

$$
  \frac{\pi^2}{6} + \Bigl(\frac{\pi^2}{6} - \mathrm{Li}_2\!\left(\tfrac1x\right)\Bigr) - \frac{\log^2 x}{2}.
$$

In part 3 the factors $-y$ are exactly what $R_n$ removes, and $1-q$ is negative. The limit is $-\frac{\pi^2}{6} - \bigl(\frac{\pi^2}{6} - \mathrm{Li}_2(x)\bigr) = \mathrm{Li}_2(x) - \frac{\pi^2}{3}$. $\square$
