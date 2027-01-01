*Let $\alpha^{(n)} \in \mathrm{End}_{\mathbf{C}}(A_n)$ be the level-$n$ integrand of [the mass identity](#meqou-geometry-and-mass:def:mass-identity) on the jet tower, with ascent $\ell_n$, [descent](#meqou-foundations:lem:descent) $\mathfrak{d}_{n+1}$, $\mathfrak{d}_{n+1}\circ\ell_n = \mathrm{id}$, and [descent projection](#meqou-foundations:def:descent-involution) $\hat\tau_n = \ell_n\circ\mathfrak{d}_{n+1}$. Suppose the integrand descends, $\mathfrak{d}_{n+1}(\alpha^{(n+1)}) = \alpha^{(n)}$. Then the descended component at level $n+1$ is the level-$n$ trace,*

$$
  \mathrm{tr}\bigl(\hat\tau_n(\alpha^{(n+1)})\bigr) = \mathrm{tr}\,\alpha^{(n)},
$$

*and for every $N \ge 0$*

$$
  \mathrm{tr}\,\alpha^{(N)} = \mathrm{tr}\,\alpha^{(0)} + \sum_{n=0}^{N-1} \mathrm{tr}\bigl((1-\hat\tau_n)\,\alpha^{(n+1)}\bigr).
$$

*So the descended part enters once, at level $0$, and each higher level adds only its transient part $(1-\hat\tau_n)\,\alpha^{(n+1)}$.*

*Proof.* On endomorphisms the ascent is $Y \mapsto \ell_n \circ Y \circ \mathfrak{d}_{n+1}$, and by cyclicity of the trace $\mathrm{tr}(\ell_n Y \mathfrak{d}_{n+1}) = \mathrm{tr}(Y\,\mathfrak{d}_{n+1}\ell_n) = \mathrm{tr}\,Y$. With $Y = \mathfrak{d}_{n+1}(\alpha^{(n+1)}) = \alpha^{(n)}$ this gives the first identity. Hence the transient trace at level $n+1$ is $\mathrm{tr}\,\alpha^{(n+1)} - \mathrm{tr}\,\alpha^{(n)}$, and the sum telescopes. $\square$

The hypothesis that the integrand descends is step 2 of [the descent lemma](#meqou-foundations:lem:descent), proved there for commutative $A$. For the braid integrand it holds without commutativity: $\alpha^{(n+1)} = \rho^{(n+1)}(\beta)$ and $\alpha^{(n)} = \rho^{(n)}(\beta)$ are intertwined by $\ell_n^{\otimes k}$, by naturality of the braiding, and $r_n^{\otimes k}\circ\ell_n^{\otimes k} = \mathrm{id}$, so $r_n^{\otimes k}\,\alpha^{(n+1)}\,\ell_n^{\otimes k} = \alpha^{(n)}$. Whether the descended component equals the base trace at every level is a separate, stronger statement: it holds exactly when every transient part is traceless ([descended level zero](#prop:descended-level-zero)).
