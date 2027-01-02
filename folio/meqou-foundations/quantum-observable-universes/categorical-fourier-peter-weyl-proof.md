The integral turns the coefficients into a system that is orthogonal up to the weights. Invertible weights then allow each coefficient to be read off by a functional, so there is no linear relation between them.

*Orthogonality.* For every normalised invariant integral, $a_{(1)}\, h(a_{(2)} S(c)) = h(a\, S(c_{(1)}))\, c_{(2)}$ for all $a, c \in A$. Fix $b$ and $c$ and put $T_{ad} = h\bigl(D^{(i)}_{ab}\, S(D^{(j)}_{cd})\bigr)$. With $a = D^{(i)}_{ab}$ and $c = D^{(j)}_{cd}$ the rule says $\sum_k D^{(i)}_{ak} T_{kd} = \sum_k T_{ak} D^{(j)}_{kd}$, which is $D^{(i)} T = T D^{(j)}$. By Schur's lemma
$$
  h\bigl(D^{(i)}_{ab}\, S(D^{(j)}_{cd})\bigr) = \delta_{ij}\, \delta_{ad}\, \lambda^{(i)}_{bc},
$$
and $\lambda^{(i)}$ does not depend on $a$. Summing over $b = c$ for $a = d$ gives $\sum_b \lambda^{(i)}_{bb} = h(\varepsilon(D^{(i)}_{aa})) = 1$.

*Reading off a coefficient.* Let $\mu$ be a left inverse of $\lambda^{(i)}$. The functional $x \mapsto \sum_b \mu_{eb}\, h\bigl(D^{(i)}_{fb}\, S(x)\bigr)$ takes the value $\delta_{ij}\, \delta_{fd} \sum_b \mu_{eb}\lambda^{(i)}_{bc} = \delta_{ij}\, \delta_{fd}\, \delta_{ec}$ on $D^{(j)}_{cd}$. So it is $1$ on $D^{(i)}_{ef}$ and $0$ on all other coefficients. Applied to a linear relation it shows that every coefficient in the relation is zero. Since the $D^{(i)}_{ab}$ span $A$, they are a basis.

*The transform.* A functional is determined by its values on a basis, and these can be chosen freely. Sorted by $i$ they are the matrices $\mathcal{F}(\varphi)_i$, so $\mathcal{F}$ is a bijection. The formula for $\Delta$ gives $(\varphi * \psi)(D^{(i)}_{ab}) = \sum_k \varphi(D^{(i)}_{ak})\, \psi(D^{(i)}_{kb})$, the product of matrices, and $\varepsilon(D^{(i)}_{ab}) = \delta_{ab}$. $\square$
