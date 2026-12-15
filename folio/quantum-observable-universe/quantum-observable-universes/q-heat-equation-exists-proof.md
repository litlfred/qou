The solution is the exponential of $-t\Delta_q$ applied to $u_0$, and divided powers let us write that exponential without dividing by $n!$. Because $\partial_t$ lowers $t^{[n+1]}$ to $t^{[n]}$, it acts on a divided-power series by shifting its coefficients down by one, and the equation $\partial_t u = -\Delta_q u$ becomes the recursion

$$
  u_{n+1} \;=\; -\Delta_q\, u_n \qquad (n \geq 0)
$$

on the coefficients. The coefficients $u_n = (-\Delta_q)^n u_0$ satisfy it, since $(-\Delta_q)^{n+1} u_0 = -\Delta_q \bigl((-\Delta_q)^n u_0\bigr)$, and the constant term $u_0$ is the initial datum. Only linearity of $\Delta_q$ enters, so the argument works over any commutative ring.

For the ordinary series, $\partial_t \sum c_n t^n = \sum (n+1)\, c_{n+1}\, t^n$, so the equation reads $(n+1)\, c_{n+1} = -\Delta_q c_n$. When every $n!$ is a unit, so is every $n + 1$, because it divides $(n+1)!$. The recursion $c_0 = u_0$, $c_{n+1} = (n+1)^{-1}(-\Delta_q c_n)$ then defines a solution. Multiplying out, $n!\, c_n = (-\Delta_q)^n u_0$: this holds at $n = 0$, and $(n+1)!\, c_{n+1} = n!\,(n+1)\,c_{n+1} = n!\,(-\Delta_q c_n) = -\Delta_q (n!\, c_n)$. So $c_n = (-1)^n \Delta_q^{\,n} u_0/n!$, which is the displayed series, the image of the divided-power solution under $t^{[n]} \mapsto t^n/n!$.
