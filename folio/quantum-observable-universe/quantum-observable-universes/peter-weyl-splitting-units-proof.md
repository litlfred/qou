A complement of the constants is the same as an averaging functional, and the average of $(\beta\gamma)^k$ has the denominator $[k+1]_{q^2}$. If the average exists over $R$, the denominator is invertible in $R$.

**The functional.** Let $h \colon A \to R$ be the projection to $R \cdot 1$ along $C$, so $h(1) = 1$ and $h(C) = 0$. For $x \in C$ the element $(h \otimes \mathrm{id})\Delta(x)$ lies in $h(C) \cdot A = 0$. Hence $(h \otimes \mathrm{id})\Delta(x) = h(x)\,1$ for every $x \in A$: the functional $h$ is invariant.

**Raising operator.** Let $X$ be the operator on $A$ with $X\beta = \alpha$, $X\delta = \gamma$, $X\alpha = X\gamma = 0$ and the twisted product rule $X(xy) = X(x)\,T(y) + x\,X(y)$, where $T$ is the automorphism $(\alpha, \beta, \gamma, \delta) \mapsto (q^{-1}\alpha, q\beta, q^{-1}\gamma, q\delta)$. It has the form $X = (\mathrm{id} \otimes \xi)\Delta$ for a functional $\xi$ with $\xi(1) = 0$. By invariance $h(Xx) = \xi\bigl((h \otimes \mathrm{id})\Delta x\bigr) = h(x)\,\xi(1) = 0$ for all $x$.

**The recursion.** Put $\zeta = \beta\gamma$. The product rule and $\alpha\delta = 1 + q\zeta$ give
$$
  X(\zeta^k \beta\delta) = q\,[k+1]_{q^2}\,\zeta^k + [k+2]_{q^2}\,\zeta^{k+1} .
$$
Applying $h$ gives $[k+2]_{q^2}\, h(\zeta^{k+1}) = -q\,[k+1]_{q^2}\, h(\zeta^k)$. Since $h(1) = 1$, induction on $k$ yields
$$
  [k+1]_{q^2}\, h(\zeta^k) = (-q)^k .
$$
The right side is a unit, so its factor $[k+1]_{q^2}$ is a unit.

**The Laurent polynomials.** The ring homomorphism $\mathbb{Z}[q, q^{-1}] \to \mathbb{Z}/2$ with $q \mapsto 1$ sends $[2]_{q^2} = 1 + q^2$ to $0$. So $1 + q^2$ is not a unit there. $\square$
