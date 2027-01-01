Let $R$ be a commutative ring and $A$ an $R$-algebra that is finitely generated as an $R$-module. Let $F_0 \subseteq F_1 \subseteq \cdots$ be submodules of $A$ with union $A$, with $1 \in F_0$ and $F_m F_n \subseteq F_{m+n}$, such that every quotient $F_n / F_{n-1}$ is projective over $R$, where $F_{-1} = 0$ (automatic whenever $R$ is semisimple). Let
$$
\tilde A = \bigoplus_{n \ge 0} F_n\, t^n \subseteq A[t], \qquad \mathrm{gr}\,A = \bigoplus_{n \ge 0} F_n / F_{n-1}
$$
be the *Rees algebra*, an algebra over $R[t]$, and the associated graded algebra. Let $\tilde\omega = \mathrm{Hom}_{R[t]}(\tilde A, R[t])$, and let $A^*$ and $(\mathrm{gr}\,A)^*$ be the duals over $R$, with the bimodule structures and the rigidifying isomorphisms $\rho_0$ of [the theorem on the dual](#thm:dual-rigid-bimodule).

1. The algebras $A$ and $\mathrm{gr}\,A$ are finitely generated and projective over $R$, and $\tilde A$ is finitely generated and projective over $R[t]$. For every unit $u$ of $R$, the evaluation $\sum a_n t^n \mapsto \sum u^n a_n$ gives an isomorphism $\tilde A / (t - u)\tilde A \cong A$, and $\tilde A / t \tilde A \cong \mathrm{gr}\,A$.
2. Restriction of forms to these quotients gives isomorphisms of bimodules
$$
\tilde\omega / (t - u)\,\tilde\omega \;\cong\; A^*, \qquad \tilde\omega / t\,\tilde\omega \;\cong\; (\mathrm{gr}\,A)^*,
$$
and they carry the isomorphism $\rho_0$ of $\tilde\omega$ over $R[t]$ to the isomorphisms $\rho_0$ of $A^*$ and $(\mathrm{gr}\,A)^*$ over $R$.
3. Let $\tilde A^e = \tilde A \otimes_R \tilde A^{\mathrm{op}}$. For the outer action on $\tilde\omega \otimes_R \tilde\omega$, the group $\mathrm{Ext}^i_{\tilde A^e}(\tilde A, \tilde\omega \otimes_R \tilde\omega)$ is zero for $i \neq 1$, and for $i = 1$ it is isomorphic to $\tilde\omega$ as a bimodule for the inner action. If $M$ is a left $\tilde A$-module that is projective over $R$, then $\mathrm{Ext}^i_{\tilde A}(M, \tilde\omega) = 0$ for $i \ge 2$.
4. The complex $\tilde\omega[1]$, that is $\tilde\omega$ in degree $-1$, satisfies the conditions of a [rigid dualizing complex](#def:rigid-dualizing-complex) for the $R$-algebra $\tilde A$ if and only if $\tilde\omega$ has finite injective dimension as an $R$-module. This is so if $R$ has finite global dimension, for example if $R$ is regular local of finite Krull dimension or $R = \mathbb{Z}$. When it is so, $A^*$ and $(\mathrm{gr}\,A)^*$ in degree $0$ satisfy the conditions for $A$ and $\mathrm{gr}\,A$.

So the rigid dualizing complex of $A$ is obtained from that of $\tilde A$ by the shift $[-1]$ and setting $t = 1$. For filtered algebras that are not finitely generated as modules, the same shift and $t = 1$ take a rigid dualizing complex of the Rees algebra to one of $A$, under the hypotheses of [the theorem on the dualizing complex of a filtered algebra](#thm:rees-dualizing-complex).
