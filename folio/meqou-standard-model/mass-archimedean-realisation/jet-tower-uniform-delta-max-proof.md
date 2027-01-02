The idea is that $\ell$ vanishes at $0$ at least linearly. Passing to the next level
multiplies the arguments by $z$ or by $z^2$, so each of the finitely many terms shrinks by at
least the factor $z$.

**Step 1: a linear bound on $\ell$.** For $q > 0$ we have $[m]_q = q^{m-1} + q^{m-3} + \cdots + q^{1-m} \ge 1$,
because either the first or the last of these positive terms is at least $1$. So for $|x| \le r < 1$

$$
  |\ell(x)| \;\le\; \sum_{m \ge 1} \frac{|x|^m}{m\,[m]_q} \;\le\; \sum_{m \ge 1} |x|^m
  \;=\; \frac{|x|}{1-|x|} \;\le\; \frac{|x|}{1-r} .
$$

Put $C = 1/(1-r)$.

**Step 2: one level.** Let $t = z^{n-1}$, so $0 \le t \le 1$. A single-generator term of
$\mathfrak{m}(tV)$ is $\ell(t|V_i|)$. Its argument is at most $t|V_i| \le r$ in absolute value, so
the term is at most $C\,t\,|V_i|$. A pair term is $\ell(t^2 V_iV_j)$. Since $t^2 \le t$, it is at
most $C\,t\,|V_iV_j|$. Adding these up with the weights $1$ and $z^2$ gives

$$
  |\mathfrak{m}(tV)| \;\le\; C\, w(V)\, t .
$$

**Step 3: the difference.** The same holds for $U$. By the triangle inequality
$|\Delta^{(n)}| \le C\,(w(V) + w(U))\,z^{n-1}$.

Steps 2 and 3 use only $|\ell(x)| \le C|x|$, so they hold for every function with this property,
over every ordered commutative ring.
