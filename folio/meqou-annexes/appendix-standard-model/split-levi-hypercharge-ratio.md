Over a commutative ring, give the two lines of $V$ additive charges $v_0, v_1$ and the three colours of $W$ the charge $w$ (so $-w$ on $W^{*}$), and set $u = v_0 - w$, $d = v_1 - w$, proton $p = 2u + d$, neutron $n = u + 2d$, and leptons $\nu = v_0 - 3w$, $e = v_1 - 3w$.

- *Separate forms.* If $v_0 + v_1 = 0$ and $3w = 0$, then $p = v_0$, $n = -v_0$, and $n = 0$ forces $v_0 = v_1 = p = 0$ as in [the separate-forms proposition](#prop:separate-volume-forms-nucleon-charges).
- *Joint form.* If only $(v_0 + v_1) - 3w = 0$, then $p = v_0$, $n = v_1$ and $3(u + d) + (\nu + e) = 0$. If moreover $n = 0$, then $p = 3w$, $3u = 2p$, $3d = -p$, $\nu = 0$ and $p + e = 0$. This matches item 3 of [the joint-form proposition](#prop:joint-volume-form-charges) under $v_0 = h + 3y$, $v_1 = -h + 3y$, $w = 2y$.

The same module models the braiding on the line object $L = \Lambda^2 V$ by a quadratic form $q$ on its group of tensor powers with bicharacter $b(g, h) = q(g + h)\,q(g)^{-1}q(h)^{-1}$ \cite{joyal1993}. Symmetry of $b$ follows from this formula. Assuming also $q(-g) = q(g)$ and that $b$ is additive in its first argument, $b(g, g) = q(g)^2$ and $q(2g) = q(g)^4$, so $b(g, g) = 1$ exactly when $q(g)^2 = 1$.

It also evaluates a one-loop photonic UV coefficient for the charged-current amplitude (legs, vertices and $\gamma W$ boxes), taken from the standard calculation as a definition. The gauge parameter drops out whenever $Q_u - Q_d = Q_\nu - Q_e$. With $p = 1$, $Q_e = -1$ and $Q_\nu = 0$, three times the cleared coefficient is $24$ under the joint form with a neutral neutron, so the coefficient is $8$ when $3$ is invertible; and the coefficient is $6$ when $Q_u + Q_d = 0$ and $Q_u - Q_d = 1$. The lepton charges in both evaluations are imposed, not derived.

> **Scope.** Only the algebra is proved. The one-loop polynomial is an input, and no measured value is compared here.
