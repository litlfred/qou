Let $K$ be a field, let $r, t_0 \in K$, and let $t_k = t_0 r^k$ for $k \ge 0$ be the geometric grid with ratio $r$. For functions $F, G, f \colon K \to K$, a point $x \in K$ and $N \ge 0$, define the forward and backward Jackson derivatives and the forward and backward Thomae–Jackson sums
$$
  D_r^{+}F(x) = \frac{F(rx) - F(x)}{(r-1)\,x}, \qquad
  D_r^{-}F(x) = \frac{F(x) - F(r^{-1}x)}{(1-r^{-1})\,x},
$$
$$
  I^{+}_{t_0,N}(f) = \sum_{k=0}^{N-1} f(t_k)\,(r-1)\,t_k, \qquad
  I^{-}_{t_0,N}(f) = \sum_{k=0}^{N-1} f(t_k)\,(1-r^{-1})\,t_k .
$$
In the names of Definition \ref{def:q-step}, with $r$ in place of $q$, the forward weight $(r-1)\,t_k$ is $\Delta_+ t_k$ and the backward weight $(1-r^{-1})\,t_k$ is $\Delta_- t_k$; and $D_r^{+}$ is the Jackson derivative $D_q$ of Definition \ref{def:q-exponential} with $r = q$.


1. *(Fundamental theorem.)* If $t_0 \ne 0$, $r \ne 0$ and $r \ne 1$, then for every $F$ and $N$
$$
  I^{+}_{t_0,N}\bigl(D_r^{+}F\bigr) = F(t_N) - F(t_0), \qquad
  I^{-}_{r t_0,N}\bigl(D_r^{-}F\bigr) = F(t_N) - F(t_0), \qquad
  I^{-}_{t_0,N+1}\bigl(D_r^{-}F\bigr) = F(t_N) - F(r^{-1}t_0).
$$
2. *(Backward and forward sums.)* If $r \ne 0$, then $I^{-}_{t_0,N}(f) = r^{-1}\, I^{+}_{t_0,N}(f)$ for every $f$ and $N$. That is, $\Delta_- = r^{-1}\Delta_+$, the relation $\Delta_+ = q\,\Delta_-$ of Definition \ref{def:q-step}.
3. *($q$-Leibniz rules.)* If $r \ne 0$, $r \ne 1$ and $x \ne 0$, then
$$
  D_r^{+}(FG)(x) = D_r^{+}F(x)\,G(x) + F(rx)\,D_r^{+}G(x) = F(x)\,D_r^{+}G(x) + D_r^{+}F(x)\,G(rx),
$$
$$
  D_r^{-}(FG)(x) = D_r^{-}F(x)\,G(x) + F(r^{-1}x)\,D_r^{-}G(x).
$$
4. *(Numerator form over a ring.)* Let $R$ be a commutative ring, $q \in R$, and for $f \colon R \to R$ put $\delta_q f(x) = f(qx) - f(x)$. Then $\delta_q$ is additive and commutes with multiplication by constants, and for all $f, g$, $x \in R$ and $m, n \ge 0$
$$
  \delta_q(fg)(x) = \delta_q f(x)\,g(x) + f(qx)\,\delta_q g(x), \qquad
  \delta_q\bigl(y \mapsto y^n\bigr)(x) = (q^n - 1)\,x^n, \qquad
  \delta_q\bigl(y \mapsto f(y^m)\bigr)(x) = \bigl(\delta_{q^m} f\bigr)(x^m).
$$
5. *(No naive chain rule.)* Over $\mathbb{Q}$, with $q = 2$ and $f(y) = g(y) = y^2$,
$$
  \delta_2(f \circ g)(1) = 15 \ne 9 = \delta_2 f\bigl(g(1)\bigr)\cdot\delta_2 g(1).
$$

The sums $I^{\pm}$ are finite Jackson integrals over the grid points $t_0, \ldots, t_{N-1}$, and part 1 is the discrete form of $\int_a^b F' = F(b) - F(a)$ \cite[§1.11]{gasper-rahman-2004}. Part 4 is division-free. Over a field, $\delta_q f(x) = (q-1)\,x\,D_q^{+}f(x)$ for $q \ne 1$ and $x \ne 0$, and dividing the product rule of part 4 by $(q-1)x$ gives the first rule of part 3. The composition rule of part 4 holds because $(qx)^m = q^m x^m$; it rescales $q$ to $q^m$. Part 5 shows that the product of the two differences is not the difference of the composite, even for monomials. As an immediate consequence, the same numbers refute the naive chain rule for the Jackson derivative: at $q = 2$, $x = 1$ and $g(1) = 1$ the denominators $(q-1)x$ equal $1$, so $D_2^{+}(f \circ g)(1) = 15$ while $D_2^{+}f(g(1))\,D_2^{+}g(1) = 9$.
