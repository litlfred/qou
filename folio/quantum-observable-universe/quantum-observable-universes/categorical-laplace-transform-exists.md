Let $R$ be a commutative ring with a unit $q$ in which the Jackson integers $[n]_q$ ($n \ge 1$) are invertible, so that the [$q$-exponential](#prop:q-exponential-exists) $\exp_q(x) = \sum_{n \ge 0} x^n/[n]_q!$ has coefficients in $R$. Let $\mathbf{C}$ be an $R$-linear category, $A$ an object, $X \in \mathrm{End}_{\mathbf{C}}(A)$ the generator through which $\exp_q(-s\cdot)$ acts on $A$, and $\mathrm{tr} \colon \mathrm{End}_{\mathbf{C}}(A) \to T$ an $R$-linear map into an $R$-module $T$ (for instance the Markov trace into $\mathrm{End}(\mathbf{1})$). For $f \in \mathrm{End}_{\mathbf{C}}(A)$ let the :refterm[categorical Laplace transform]{#categorical-laplace} be the formal power series in $s$ with coefficients in $T$
$$
  \mathcal{L}[f](s) \;=\; \mathrm{tr}\bigl(\exp_q(-sX) \circ f\bigr) \;=\; \sum_{n \ge 0} \frac{(-1)^n\,\mathrm{tr}(X^n \circ f)}{[n]_q!}\, s^n ,
$$
and let $D_{q,s}$ be the Jackson derivative in $s$, $D_{q,s}\, s^{n+1} = [n+1]_q\, s^n$. Then:

1. $f \mapsto \mathcal{L}[f]$ is $R$-linear;
2. $\mathcal{L}[f](0) = \mathrm{tr}(f)$ and $D_{q,s}\mathcal{L}[f] = -\mathcal{L}[X \circ f]$ for every $f$;
3. $\mathcal{L}$ is the only rule $f \mapsto \Lambda[f]$ assigning to each $f$ a formal power series in $s$ with coefficients in $T$ such that $\Lambda[g](0) = \mathrm{tr}(g)$ and $D_{q,s}\Lambda[g] = -\Lambda[X \circ g]$ for every $g$.
