*(a)* If $a = 0$ there is nothing to prove. Otherwise $r \ge 0$ gives $\nu\lambda a^2 \le cAba$; square and divide by $(\nu\lambda)^2a^2$.

*(b)* Put $z = q^{2n} = 1 + u$. With $w = xz$, $\lambda_{n+1} = x(w-1)(xw-1)/\bigl((x-1)^2w\bigr)$. Together with the closed form of $R$ in $z$ this makes $\rho_n$ an explicit rational function, and bounding each factor above and below for $1 < x \le 2$ and $u \ge \delta$ gives
$$
  \frac{\delta^2}{254016\,(\nu u(u+2))^2} \le \rho_n \le \frac{36\,\delta^2}{(\nu u(u+2))^2} .
$$
By hypothesis $\delta/\nu$ and $\nu/\delta$ are at most $\ell$. By Bernoulli's inequality $u \ge n\delta$, so $u(u+2) \ge (n\delta)^2$ and $u(u+2) \ge 2n\delta$, which give the two upper bounds. If $n\delta \le \tfrac12$, then $(1+\delta)^n(1 - n\delta) \le 1$ gives $u \le 2n\delta \le 1$ and $u(u+2) \le 6n\delta$, which gives the lower bound.

*(c)* $\lambda_n = x\,u\,(xu + \delta)/\bigl(\delta^2(1+u)\bigr)$ with $u = q^{2n} - 1$. For $1 < x \le 2$ this lies between $u(u+\delta)/(\delta^2(1+u))$ and $4u(u+\delta)/\delta^2$. Insert $n\delta \le u \le 2n\delta \le 1$ and $\delta/12 \le \nu \le \delta$.

*(d)* $\delta = (q-1)(q+1)$ and $\nu_q = (q-1)/(2q)$, so $\delta/\nu_q = 2q(q+1)$, which lies between $4$ and $12$ for $1 < q$, $q^2 \le 2$.

*The last remark.* By the upper bound in (c), a mode with $4u(u+\delta) \le \eta\,\delta$ has $\nu\lambda \le \eta$. The total is at most $\eta$ times the energy, an infinitesimal times a finite number. $\square$
