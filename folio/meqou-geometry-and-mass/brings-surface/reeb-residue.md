Let $R$ be a commutative ring and $t = z - 1$. A *form* on the punctured formal disc at $z = 1$ is $f(t)\,dt$ with $f \in R((t))$; the form $t^n\,dt$ has *weight* $n + 1$, so that $dt/t$ has weight $0$.

For a unit $u \in R$, the *Reeb step on forms* is $\varphi_u(t^n\,dt) = u^{n+1}\,t^n\,dt$, and $\xi_u = \varphi_u - \mathrm{id}$ is its [Reeb derivation](#meqou-foundations:def:categorical-reeb-derivation). The unit $u$ is *:defterm[thermal]{#thermal-unit}* if $u^m - 1$ is a unit of $R$ for every integer $m \neq 0$. For $q > 1$ over $\mathbb{R}$ the thermal step $u = q^{-2}$ is thermal.

The *:defterm[Reeb residue]{#reeb-residue}* of a form is its part of weight $0$,
$$
  \mathrm{Res}_\xi(f\,dt) = f_{-1}\,\frac{dt}{t}.
$$
An *:defterm[observer trace]{#observer-trace-of-forms}* is an $R$-linear map $\Phi$ from forms to $R$ that kills Reeb derivatives, $\Phi \circ \xi_u = 0$, and is normalised by $\Phi(dt/t) = 1$.
