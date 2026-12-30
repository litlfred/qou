On the [quantum plane](#def:quantum-plane-covariant-action) $\mathcal{O}_q = R\langle u, v\rangle/(uv = q\,vu)$, the :defterm[Wess–Zumino derivatives]{#wess-zumino-derivatives} are the $R$-linear maps $\partial_u, \partial_v : \mathcal{O}_q \to \mathcal{O}_q$ with $\partial_u(1) = \partial_v(1) = 0$ and, for every $f \in \mathcal{O}_q$,
$$
\begin{aligned}
  \partial_u(u f) &= f + q^2\, u\,\partial_u f + (q^2 - 1)\, v\,\partial_v f, &\qquad \partial_v(u f) &= q\, u\,\partial_v f,\\
  \partial_u(v f) &= q\, v\,\partial_u f, &\qquad \partial_v(v f) &= f + q^2\, v\,\partial_v f .
\end{aligned}
$$
These rules determine $\partial_u, \partial_v$ on all of $\mathcal{O}_q$, and they exist: left multiplication by $u$ and by $v$, carried together with the rules, gives two operators on $\mathcal{O}_q^{\,3}$ that satisfy the one relation $uv = q\,vu$. The :defterm[Wess–Zumino dilatation]{#wess-zumino-dilatation} is
$$
  \Lambda = 1 + (q^2 - 1)\,(u\,\partial_u + v\,\partial_v).
$$

With $df = du\,\partial_u f + dv\,\partial_v f$, these derivatives form a first-order calculus with relations $u\,du = q^2\,du\,u$, $u\,dv = q\,dv\,u + (q^2-1)\,du\,v$, $v\,du = q\,du\,v$ and $v\,dv = q^2\,dv\,v$. In its maximal prolongation, $d(u^2) = (1+q^2)\,du\,u$ forces $(1+q^2)\,du \wedge du = 0$ and $dv \wedge du = -q\,du \wedge dv$. So $du \wedge du$ vanishes whenever $1+q^2$ is a unit. At $q^2 = -1$ both second derivatives $\partial_u^2$ and $\partial_v^2$ vanish, and $du \wedge du \neq 0$, so if $R$ is a field, $q^2 = -1$ is the one place where this form can survive.
