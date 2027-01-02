The idea is that the mass is the value of one rational function, and the only denominators the Markov trace can produce are powers of $u$ and of $u^4+1$. Because these two are coprime already over the integers, the function splits into a Laurent polynomial and a cyclotomic term with integer coefficients, and evaluation at $u_0 > 0$ turns that identity into an identity of real numbers.

**Step 1: the mass is the trace evaluated at $q_0$.** This step, and with it claim 2, rests on the [single-level categorical mass](#prop:categorical-mass-markov), whose mass identity and descent to the quotient are taken as a hypothesis here and are not proved in this proof. By that proposition, $\mathfrak{m}_{q_0,\mathcal{K}} = \int_A \rho(\beta_\mathcal{K})$, and $\int_A$ is the Markov trace descended to the quotient by its radical, so $\int_A \rho(\beta_\mathcal{K}) = \mathrm{tr}_M(T_w)$ computed in $H_n(\mathbb{R}, q_0)$. The Markov rules ($\mathrm{tr}_M(1) = 1$, cyclicity, $\mathrm{tr}_M(x\,\sigma_k\,y) = z\,\mathrm{tr}_M(xy)$, and $\sigma_i^2 = h\,\sigma_i + 1$ with $h = q - q^{-1}$ \cite{jones1987}) have coefficients in $\mathbb{Z}[q^{\pm1}, z]$, so the value at $q_0$ is the evaluation of the generic trace. Hence $\mathfrak{m}_{q_0,\mathcal{K}} = f_w(u_0)$.

**Step 2: clearing denominators.** The trace $\mathrm{tr}_M(T_w)$ is a polynomial of degree at most $n-1$ in $z$ with coefficients in $\mathbb{Z}[h]$. Indeed the Hecke and braid relations write every element of $H_n(q)$ with coefficients in $\mathbb{Z}[h]$ as a combination of elements $a$ and $a\,\sigma_{n-1}\,b$ with $a, b \in H_{n-1}(q)$, again with coefficients in $\mathbb{Z}[h]$; the Markov rule replaces the one letter $\sigma_{n-1}$ by a factor $z$, and induction on $n$ gives the bound \cite{jones1987}. This covers the image of any braid, since $\sigma_i^{-1} = \sigma_i - h$. With $q = u^2$,
$$
  u^{2}\,h \;=\; u^{4} - 1, \qquad (u^{4}+1)\,z \;=\; u^{6},
$$
so multiplying a monomial $h^i z^k$, $k \le n-1$, by $u^{2i}(u^4+1)^{n-1}$ gives the integer polynomial $(u^4-1)^i\,u^{6k}\,(u^4+1)^{n-1-k}$. Adding up, $u^{e}(u^4+1)^{n-1} f_w = N(u)$ for some $e \ge 0$ and $N \in \mathbb{Z}[u]$.

**Step 3: partial fractions over the integers.** The polynomials $u$ and $u^4+1$ are coprime in $\mathbb{Z}[u]$, since $(u^4+1) - u \cdot u^3 = 1$; so are their powers, and Bézout gives $a\,u^{e} + b\,(u^4+1)^{n-1} = 1$ with $a, b \in \mathbb{Z}[u]$. Multiply by $N$, and divide $Na$ by $(u^4+1)^{n-1}$ and $Nb$ by $u^{e}$; both divisors are monic, so division with remainder stays in $\mathbb{Z}[u]$ \cite{lang2002algebra}. The remainders $B$ and $A$ have $\deg B < 4(n-1)$ and $\deg A < e$, and collecting the quotients into $P$,
$$
  N \;=\; P\,u^{e}(u^4+1)^{n-1} \;+\; A\,(u^4+1)^{n-1} \;+\; B\,u^{e}.
$$
Dividing by $u^{e}(u^4+1)^{n-1}$ gives $f_w = P + A\,u^{-e} + B/(u^4+1)^{n-1}$, which is claim 1. The poles of the last term are roots of $u^4+1$, of order at most $n-1$; the roots of $u^4 + 1$ are the four primitive eighth roots of unity.

**Step 4: evaluation at $u_0$.** Steps 2 and 3 are identities in any commutative ring in which $u$ and $u^4+1$ are invertible, so they hold in particular for the real number $u_0 > 0$ satisfying $u_0^2 = q_0$, where $u_0^4 + 1 > 0$. Step 1 then gives $\mathfrak{m}_{q_0,\mathcal{K}} = L(u_0) + B(u_0)/(u_0^4+1)^{n-1}$, and $B$ has integer coefficients, so the cyclotomic term is real. This is claim 2.

**Step 5: the case $n = 2$.** For $n = 2$ the exponent $n - 1$ is $1$: the cyclotomic term is $B/(u^4+1)$, and $u^4+1$ has four distinct roots, so each pole is simple. For $\sigma_1$, $(u^4+1)z = u^6 = u^2(u^4+1) - u^2$ gives $z = u^2 - u^2/(u^4+1)$. This is claim 3. ∎
