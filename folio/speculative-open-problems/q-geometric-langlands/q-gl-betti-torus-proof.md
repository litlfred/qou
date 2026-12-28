Local systems are representations of the fundamental group. When the centre of $E$ acts by powers of $q$, the group ring of $E$ becomes the quantum torus. This gives the equivalence in each degree, and the condition on the degrees is the same on both sides.

**The group $E$.** Write $E$ as $L \times \mathbb{Z}$ with
$$
  (v, m)(w, n) = (v + w,\ m + n + c(v, w)) .
$$
This is a group because $c$ is bilinear, and its commutator is $c(v, w) - c(w, v) = \omega(v, w)$. A central extension of a free abelian group by $\mathbb{Z}$ is determined by its commutator, so this is the group $E$ of the statement. A form $c$ exists: write the elements of $L$ in a symplectic basis of $H_1(X, \mathbb{Z})$ as $(a_i, b_i)_{i \leq g}$ with $a_i, b_i \in \Lambda$ and take $c(v, v') = \sum_i \kappa(a_i, b_i')$. Its commutator is $\sum_i \bigl( \kappa(a_i, b_i') - \kappa(b_i, a_i') \bigr) = \omega(v, v')$.

**Item 1.** Let $M$ be an $\mathcal{O}_q$-module. Let $(v, n) \in E$ act as $q^n X_v$. The product of the actions of $(v, m)$ and $(w, n)$ is $q^{m + n} X_v X_w = q^{m + n + c(v, w)} X_{v + w}$, so this is an action of $E$, and $(0, 1)$ acts as $q$. An $R$-linear map commutes with the action of $E$ exactly when it commutes with all $X_v$, because the powers of $q$ are scalars. The $X_v$ span $\mathcal{O}_q$. So this functor is fully faithful. Conversely let $E$ act on $M$ with $(0, 1)$ acting as $q$, and let $X_v$ act as $(v, 0)$. Since $(v, 0)(w, 0) = (0, c(v, w))(v + w, 0)$, the relation $X_v X_w = q^{c(v, w)} X_{v + w}$ holds, and $M$ is an $\mathcal{O}_q$-module. So the functor is an equivalence. Take it in every degree. The condition that $q^{\kappa(\lambda, \mu)}$ acts as $1$ on $M_\lambda$ is about scalars, so it holds on one side exactly when it holds on the other.

The shift by $\lambda_0$ replaces $M_\lambda$ by $M_{\lambda - \lambda_0}$ on both sides. It keeps the condition, because $q^{\kappa(\lambda, \mu)} = q^{\kappa(\lambda - \lambda_0, \mu)}$ when $q^{\kappa(\lambda_0, \mu)} = 1$.

**Item 2.** For $q = 1$ all scalars $q^{\kappa(\lambda, \mu)}$ are $1$. The relation becomes $X_v X_w = X_{v + w}$, which is the group ring of $L$. Its spectrum is $\mathrm{Hom}(L, \mathbb{G}_m) = \mathrm{Hom}(H_1(X, \mathbb{Z}), \check T)$. A $\Lambda$-grading is an action of $\check T$, so graded modules are sheaves on the product with $B\check T$.

**Item 3.** Choose $\mu$ with $q^{\kappa(\lambda, \mu)} \neq 1$. The element $r = q^{\kappa(\lambda, \mu)} - 1$ of $R$ is not zero, and it acts on $M_\lambda$ as $0$. Since $M_\lambda$ has no torsion, $M_\lambda = 0$. $\square$
