By the [bounded-window result](#prop:q-affine-bounded-window) it is enough to show that the exponents occurring in the $P_j$ stay in a fixed window. Dividing by $\{2\}_q = q + 1$ never lowers the smallest exponent, and the $+1$ cannot lower it below $0$. So there is one $N$ with $f_j = q^N P_j \in \mathbb{Z}[q]$ for all $j$, and only the degree of $f_j$ has to be bounded. The idea is to evaluate at complex $q$. An integer polynomial cannot be small on a large curve unless its degree is small, and on a well-chosen curve all the $f_j$ are bounded by one constant.

**Two regions where the orbit is bounded.** Write $t = q + 1$, so that $\{3\}_q = t^2 - t + 1$ and the steps read $t f_{j+1} = f_j$ or $t f_{j+1} = (t^2 - t + 1) f_j + q^N$.

- *Outer region*, $|t| > 1$ and $|t| > |t^2 - t + 1|$. Each step multiplies by a factor of modulus less than $1$ and adds a bounded term, so $|f_j(q)|$ is bounded for all $j$ in terms of $|f_0(q)|$.
- *Inner region*, $|t| < 1$ and $|t| < |t^2 - t + 1|$. Here the steps contract when they are read backwards. Solving for the earlier polynomial $n$ times writes $f_j$ as the first $n$ terms of a series in $t$ and $(t^2 - t + 1)^{-1}$, plus a remainder containing $f_{j+n}$. The maximum principle on $|t| \le 1/2$ gives $|f_{j+n}| \le K\, 8^n$ there, so the remainder tends to $0$ for $|t| < 1/64$, and $f_j$ equals the series near $t = 0$. The inner region is star-shaped about $t = 0$, hence connected, and both sides are holomorphic on it. They therefore agree on the whole region. The series is dominated by a geometric one, and its bound does not depend on $j$.

**A curve through both regions.** For $|u| = 1$ and $x = \operatorname{Re} u$, set
$$
q(u) + 1 \;=\; \tfrac{1}{400}\bigl(420\,u + 159 - 134\,u^{-1} - 45\,u^{-2}\bigr).
$$
Expanding gives
$$
|t|^2 - 1 = (1 - x)\bigl(x + \tfrac35\bigr)\,a(x), \qquad
|t|^2 - |t^2 - t + 1|^2 = (1 - x)\bigl(x + \tfrac35\bigr)\,b(x),
$$
with polynomials $a, b \ge 1$ on $[-1, 1]$. So the arc $x > -\tfrac35$ lies in the outer region and the arc $x < -\tfrac35$ in the inner one. The curve changes region only at $t = \pm i$ and touches the common boundary at $t = 1$. Near these three points the two bounds grow at most like $1/\bigl((1 - x)\,|x + \tfrac35|\bigr)$. The polynomial $W(v) = (1 - v)^2\bigl(1 + \tfrac65 v + v^2\bigr)$ has modulus exactly $4(1 - x)\,|x + \tfrac35|$ at $v = u^{-1}$, so there is one constant $C$ with
$$
|W(u^{-1})|\,\bigl|f_j(q(u))\bigr| \le C \qquad \text{for all } j \text{ and all } |u| = 1.
$$

**Bounded on the curve implies bounded degree.** Let $f_j \ne 0$ have degree $d$ and leading coefficient $a$. With $v = u^{-1}$, the product $v^d f_j(q(u))\, W(v)$ is a polynomial in $v$. Its value at $v = 0$ is $a\,(21/20)^d$, because $420/400 = 21/20$ is the outer coefficient of the curve. The maximum principle on $|v| \le 1$ gives $|a|\,(21/20)^d \le C$. Since $a$ is a nonzero integer, $|a| \ge 1$, and $d$ is bounded independently of $j$. This is where integrality enters: the curve has capacity $21/20 > 1$, and only finitely many degrees are possible for integer polynomials bounded on such a curve.

**Conclusion.** All $f_j$ have degree at most some $m$, so the bounded-window result applies and gives item 1. For item 2, [evaluation at $q = 1$](#prop:q-affine-syracuse-lift) carries the sequence to the Syracuse trajectory of $n$ and sends the three orbits to $\{0\}$, $\{-1\}$ and $\{1, 2\}$. $\square$
