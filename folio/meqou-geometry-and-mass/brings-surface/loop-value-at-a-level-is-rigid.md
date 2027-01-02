Let $S_n$ be the polynomials with $S_0 = 0$, $S_1 = 1$ and $S_{n+2}(x) = x\,S_{n+1}(x) - S_n(x)$. They give the quantum integers: $S_n(q + q^{-1}) = [n] = q^{n-1} + q^{n-3} + \cdots + q^{1-n}$.

Let $k \ge 0$, let $K$ be a field, and let $\zeta \in K$ be a primitive root of unity of order $2(k+2)$. At this value of $q$ we have $[k+2] = 0$. So the loop value $\delta = \zeta + \zeta^{-1}$ of the Temperley–Lieb algebras at level $k$ is a root of $S_{k+2}$.

*The derivative of $S_{k+2}$ at this root is*
$$
  S_{k+2}'(\zeta + \zeta^{-1}) = \sum_{j=0}^{k} [j+1]^2 = -\frac{2(k+2)}{(\zeta - \zeta^{-1})^2} \;\neq\; 0 .
$$

*So the loop value cannot be deformed. If $\delta(h) \in K[[h]]$ is a power series with $S_{k+2}(\delta(h)) = 0$ and $\delta(0) = \zeta + \zeta^{-1}$, then $\delta(h)$ is constant.*

The numbers $[1], \dots, [k+1]$ are the quantum dimensions of the strands $L_0, \dots, L_k$ at level $k$. The sum of their squares is the global dimension. So the slope at which $[k+2]$, as a function of the loop value $\delta$, passes through zero is the global dimension of the level. That it is not zero is what fixes the loop value. Fusion categories over an algebraically closed field of characteristic $0$ have no nontrivial deformations at all, which is known as Ocneanu rigidity \cite{etingof-nikshych-ostrik2002}. Here one sees this for one number, by a direct computation.

*Examples.* For $k = 1$, $S_3 = x^2 - 1$. With $\zeta = e^{\pi i/3}$, $\delta = 1$ and the slope is $2 = 1 + 1$. For $k = 3$, $S_5 = x^4 - 3x^2 + 1$. With $\zeta = e^{\pi i/5}$, $\delta = \varphi = (1 + \sqrt5)/2$ and the slope is $4\varphi^3 - 6\varphi = 2\varphi + 4 = 2(1 + \varphi^2)$.
