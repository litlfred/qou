The blocks do not talk to each other. The equation is a system with one unknown for each block, and on a block $\Delta$ is a number.

**It is a solution.** Since $\Delta\, e_\lambda = \mu_\lambda(q)\, e_\lambda$, the derivative of the summand $e^{-\mu_\lambda t} e_\lambda u_0$ is $-\Delta$ times that summand. The sum is finite, so it can be differentiated term by term. At $t = 0$ it is $\sum_\lambda e_\lambda u_0 = u_0$, because the idempotents add up to $1$.

**It is the only one.** Let $u$ be any solution. For each $\lambda$ the function $e^{\mu_\lambda t}\, e_\lambda u(t)$ has the derivative $e^{\mu_\lambda t}(\mu_\lambda e_\lambda u - e_\lambda \Delta u) = 0$, so it is constant, with the value $e_\lambda u_0$ that it has at $t = 0$. Hence $e_\lambda u(t) = e^{-\mu_\lambda t} e_\lambda u_0$, and summing over $\lambda$ gives back $u(t)$.

**The weights.** Multiply $\sum_\nu d_\nu e_\nu = 1$ by $e_\lambda$. Orthogonality leaves only $d_\lambda e_\lambda = e_\lambda$. In the heat kernel of a compact group a factor $d_\lambda$ does occur, but there it stands in front of a character, and $d_\lambda$ times the convolution with that character is already the projection. $\square$
