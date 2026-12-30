The idea is that the Reeb derivation is invertible on every weight except $0$, so a trace that kills its image can only see the weight-$0$ part of a form, and that part is the residue.

*Weights.* The part of weight $k$ of a form is $c\,t^{k-1}dt$, and $\xi_u$ multiplies it by $u^k - 1$. For $k \neq 0$ this is a unit because $u$ is thermal, so $c\,t^{k-1}dt = \xi_u\bigl((u^k - 1)^{-1}c\,t^{k-1}dt\bigr)$ is a Reeb derivative. The part of weight $0$, $f_{-1}\,dt/t$, is killed by $\xi_u$. Hence $\omega - \mathrm{Res}_\xi\,\omega$ is a Reeb derivative for every $\omega$, and the kernel of $\xi_u$ is exactly the line of weight $0$.

*Uniqueness.* If $P$ has both properties, then $P\omega$ and $\mathrm{Res}_\xi\,\omega$ both lie in the line of weight $0$ and differ by a Reeb derivative. A Reeb derivative has no part of weight $0$, since $\xi_u$ multiplies that part by $u^0 - 1 = 0$; so the difference is $0$ and $P = \mathrm{Res}_\xi$. The identity is not such an operator, because its value at $dt$ is $dt$ and $\xi_u(dt) = (u - 1)\,dt \neq 0$.

*Traces.* An observer trace kills Reeb derivatives, so $\Phi(\omega) = \Phi(\mathrm{Res}_\xi\,\omega) = \omega_{-1}\,\Phi(dt/t) = \omega_{-1}$.

*The unit particle.* Since $\log_q z = t + O(t^2)$, the series $1/\log_q z$ is $1/t$ plus a power series, so its coefficient of $dt/t$ is $1$. $\square$
