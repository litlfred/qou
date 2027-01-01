*Write $\hbar_q = 1 - q^{-1}$.*

*(a) (Stability of an explicit step.) Let $K$ be an ordered field and $\delta\nu\lambda \ge 0$ in $K$. Then $|1 - \delta\nu\lambda| \le 1$ if and only if $\delta\nu\lambda \le 2$. If $K$ is Archimedean, $\delta > 0$, $\nu \ge 0$, $(\lambda_k)$ is an unbounded sequence of nonnegative elements, and $|1 - \delta\nu\lambda_k| \le 1$ for all $k$, then $\nu = 0$.*

*(b) (Integrality.) $\tfrac12\hbar_q$ at $q = i$ is $\tfrac12(1 + i)$, which is not a Gaussian integer.*

*(c) (Backward differences.) In a commutative ring, for every $h$ and $n \ge 0$ there is an $r$ with $\sum_{k<n}(1-h)^k = n - \binom n2h + h^2r$.*

*(d) (Nelson's constant.) Let $K$ be a commutative ring, $q \in K^\times$, and $c, \kappa, \hbar, m, D \in K$ with $2\kappa = \hbar_q$, $\hbar = c\,\hbar_q$, $2\kappa m = \hbar^2$ and $2mD = \hbar$, where $2$, $m$ and $\hbar_q$ are not zero divisors. Then $2cD = 1$, so $2$ and $c$ are units and $D = 1/(2c)$. So $D = \tfrac12\hbar_q$ exactly when $c\,\hbar_q = 1$, and $D = \tfrac12$ when $c = 1$.*

*(e) (The other half.) For $q > 1$ in an ordered field, $\dfrac{\hbar_q}{1+q^2} - \dfrac{\hbar_q}2 = -\dfrac{(q-1)^2(q+1)}{2q(1+q^2)} \ne 0$.*

[The viscosity remark](#rem:q-navier-stokes-viscosity) obtains $\nu_q = \tfrac12\hbar_q$ from Nelson's diffusion constant in one unit convention. In some fluids dual to a horizon, regularity of the geometry fixes the viscosity \cite{bredberg2011}, \cite{bhattacharyya2008}, and one can ask whether a regularity condition does the same here. Energy decay and parts (a)–(c) test four such conditions; (d) and (e) concern the choice of unit convention and the origin of the factor $\tfrac12$.

Energy decay, by [the discrete energy equality](#prop:discrete-energy-circulation), holds for every $\nu \ge 0$ and fixes nothing. Stability of an explicit step on an unbounded ladder of eigenvalues, such as $[k]_q^2$ for $q \geq 1$, fixes a value, but that value is $0$. Elements of the Habiro ring take values in $\mathbb{Z}[\zeta]$ at each root of unity $\zeta$ \cite{habiro2004cyclotomic}, so by (b) $\tfrac12\hbar_q$ is not one of them, while $\hbar_q$ is. Part (c) says that the backward Jackson quotient of $x^n$ with ratio $q$ is $\partial - \tfrac12\hbar_q\,x\,\partial^2$ to first order in $\hbar_q$, a term with the right coefficient but with a factor $x$ that depends on the position. In (d), $c$ is the fluid time that one unit of Reeb phase lasts, so a step that advances the phase by $\hbar_q$ lasts $c\,\hbar_q$. The value of $D$ depends on this choice: $c\,\hbar_q = 1$, one unit of time per step, gives $\tfrac12\hbar_q$. Part (e) records that replacing $\tfrac12$ by $1/(1+q^2) = q^{-2}/(1+q^{-2})$, the share of the left hop in the two hop weights $1$ and $q^{-2}$ of [the stochastic crossing](#prop:hecke-crossing-stochastic-tick), gives a different number.

So none of these conditions derives the factor by itself. This does not show that no condition does.
