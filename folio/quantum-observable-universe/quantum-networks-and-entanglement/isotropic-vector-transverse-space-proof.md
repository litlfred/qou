The vector $n$ is a partner for $k$: since $B(k, n) = 1$, the coefficient $B(n, x)$ measures how much of $k$ a vector carries, and subtracting $B(n, x)\,k$ removes it. Isotropy of $k$ means that this subtraction does not disturb orthogonality to $k$. Both parts rest on this observation, and the argument never divides.

*Part 1.* Gauge invariance comes first. For $x, y \in k^{\perp}$, expand $B(x + ak, y + ck)$ by bilinearity into $B(x, y) + c\,B(x, k) + a\,B(k, y) + ac\,B(k, k)$. The middle terms vanish because $x, y \in k^{\perp}$ and $B$ is symmetric, and the last because $k$ is isotropic.

Now define $\pi(x) = x - B(n, x)\,k$ for $x \in k^{\perp}$. It lands in $T$. Indeed, $B(k, \pi(x)) = B(k, x) - B(n, x)\,B(k, k) = 0$, and $B(n, \pi(x)) = B(n, x) - B(n, x)\,B(n, k) = 0$ by symmetry and $B(k, n) = 1$. The map $\pi$ is linear, and it is surjective because every $z \in T$ lies in $k^{\perp}$ and has $B(n, z) = 0$, so $\pi(z) = z$. Its kernel is $Rk$. If $\pi(x) = 0$, then $x = B(n, x)\,k$. Conversely, $\pi(ak) = ak - a\,B(n, k)\,k = 0$. By the first isomorphism theorem, $\pi$ induces $k^{\perp}/Rk \cong T$. The isometry follows from gauge invariance: $\pi(x)$ and $\pi(y)$ differ from $x$ and $y$ by multiples of $k$, so $B(\pi(x), \pi(y)) = B(x, y)$.

*Part 2.* Given $x \in M$, put $a = B(k, x)$ and $c = B(n, x)$, and $w = x - (c - B(n, n)\,a)\,k - a\,n$. Then $w \in T$:
$$
  B(k, w) = a - (c - B(n, n)a)\cdot 0 - a \cdot 1 = 0, \qquad B(n, w) = c - (c - B(n, n)a)\cdot 1 - a\,B(n, n) = 0 .
$$
The inverse map sends $((a, c), w)$ with $w \in T$ to $(c - B(n, n)a)\,k + a\,n + w$. Pairing this vector with $k$ gives back $a$, and pairing it with $n$ gives back $c$, because $w$ pairs to $0$ with both. Subtracting the multiples of $k$ and $n$ then gives back $w$. Composing the two maps in the other order returns $x$ by construction. Both maps are linear, so $M \cong R^2 \times T$. The coefficients $(c - B(n, n)a,\ a)$ of $k$ and $n$ are $G^{-1}(a, c)$, where $G = \begin{pmatrix} 0 & 1 \\ 1 & B(n, n) \end{pmatrix}$ is the Gram matrix of $(k, n)$ and $G^{-1} = \begin{pmatrix} -B(n, n) & 1 \\ 1 & 0 \end{pmatrix}$; this inverse has entries in $R$ because the determinant of $G$ is $-1$.

If $T$ is free of finite rank, so is $R^2 \times T$, and over a ring with the strong rank condition the rank of a finite free module is well defined and additive over products. Hence $\operatorname{rank} M = 2 + \operatorname{rank} T$. One dimension is lost to the condition $B(k, x) = 0$, and one to the quotient by $Rk$, which in the splitting is the coordinate $B(n, x)$. Rank $4$ for $M$ then gives rank $2$ for $T$.

*Part 3.* First, $(uw)^2(a^2 + b^2) = u^2E^2 = 1$, by $E^2 = w^2(a^2 + b^2)$ and $uE = 1$. So $w^2(a^2 + b^2)$ is a unit even though $w$, $a$, $b$ separately need not be. The vector $(0, -tb, ta)$ lies in $T'$ because $a(-tb) + b(ta) = 0$. For the inverse, send $e = (0, e_1, e_2) \in T'$ to $t = (uw)^2(a e_2 - b e_1)$. Then
$$
  t\cdot(-b) = (uw)^2\bigl((a^2 + b^2)e_1 - a(a e_1 + b e_2)\bigr) = e_1 - u^2 a \cdot w^2(a e_1 + b e_2) = e_1 ,
$$
since $w^2(a e_1 + b e_2) = 0$ is the defining condition of $T'$. In the same way $t a = e_2$. In the other direction, $(uw)^2(a \cdot ta + b \cdot tb) = t$. So $T' \cong R$, which has rank $1$.
