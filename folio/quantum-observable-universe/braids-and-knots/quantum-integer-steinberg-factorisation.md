Let $R$ be a commutative ring, $t \in R$, and let $u_n(t)$ be the quantum integers, $u_0 = 0$, $u_1 = 1$, $u_{n+2} = t\,u_{n+1} - u_n$, so that $u_n(q+q^{-1}) = [n]_q$. For $\ell \geq 1$ put $y = u_{\ell+1}(t) - u_{\ell-1}(t)$. Then for every $m \geq 0$
$$
  u_{\ell(m+1)}(t) \;=\; u_\ell(t)\; u_{m+1}(y).
$$
In terms of characters, the Weyl character of $V(\ell(m+1)-1)$ is the Steinberg character $[V(\ell-1)]$ times the class $u_{m+1}(y)$ of the Frobenius twist of $V(m)$, where $y$ is the class of the Frobenius twist of $V(1)$. In particular $[\ell]_q$ divides $[\ell(m+1)]_q$ for every $m$.

*Proof.* Both sides are sequences in $m$, and the idea is that they satisfy the same second-order linear recursion, so they agree as soon as their first two terms do. The quantum integers obey the Chebyshev recursion with step $1$ and coefficient $t = q + q^{-1}$. Read with step $\ell$, they obey the same kind of recursion with coefficient $y$, which at $t = q + q^{-1}$ is $q^{\ell} + q^{-\ell}$. That is the shift identity $u_{n+2\ell}(t) + u_n(t) = y\,u_{n+\ell}(t)$, which follows from the addition formula $u_{m+n+1} = u_{m+1}u_{n+1} - u_m u_n$. Induction on $m$ then gives the claim, since both sides satisfy the recursion $x_{m+2} = y\,x_{m+1} - x_m$ with the same two initial values. $\square$
