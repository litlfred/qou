*Let $A$ be an algebra over a commutative ring $R$ with elements $\sigma_0, \sigma_1$ satisfying the relations of $H_3(R, q)$, for instance $\mathrm{End}(V^{\otimes 3})$ for a [Hecke self-braiding](#meqou-foundations:prop:hecke-relations-from-braiding). Let $\Delta = \sigma_0\sigma_1\sigma_0$, $V = \sigma_0\sigma_1^{-1}$ and $W = \operatorname{span}\{\sigma_0, \sigma_1, V\}$. Then:*

1. *Conjugation by $\Delta$ moves every [photon](#def:photon) to*
$$
  \Delta\,\gamma(\varphi_0, \varphi_1, \varphi_{01})\,\Delta^{-1} = 1 + \varphi_0\sigma_1 + \varphi_1\sigma_0 + \varphi_{01}\,\sigma_1\sigma_0^{-1},
$$
*and in $H_3(R, q)$ over a nontrivial ring $\sigma_1\sigma_0^{-1} \notin W$. So the plane $1 + W$ of photons is not stable under conjugation.*

2. *Let $\tau : A \to R$ be $R$-linear with $\tau(xy) = \tau(yx)$. Then $\tau(\sigma_0) = \tau(\sigma_1)$, and $\tau$ takes one value on the four neutral vertices $\sigma_0\sigma_1^{-1}$, $\sigma_1\sigma_0^{-1}$, $\sigma_0^{-1}\sigma_1$, $\sigma_1^{-1}\sigma_0$. Hence*
$$
  \tau\bigl(\gamma(\varphi_0, \varphi_1, \varphi_{01})\bigr) = \tau\bigl(\gamma(\varphi_1, \varphi_0, \varphi_{01})\bigr),
$$
*and replacing the vertex of a photon by any of the four neutral vertices leaves $\tau \circ \gamma$ unchanged.*

**Proof.** The half twist exchanges the generators: from the braid relation, $\Delta\sigma_0 = \sigma_0\sigma_1\sigma_0\sigma_0 = \sigma_1\sigma_0\sigma_1\sigma_0 = \sigma_1\Delta$, and likewise $\Delta\sigma_1 = \sigma_0\Delta$ \cite{kassel2008}. Conjugation is an algebra automorphism, so it sends $\gamma(\varphi)$ term by term to $1 + \varphi_0\sigma_1 + \varphi_1\sigma_0 + \varphi_{01}\sigma_1\sigma_0^{-1}$. In the regular representation of $H_3(R, q)$, an element of $W$ has zero coefficient on the Coxeter word $\sigma_1\sigma_0$, while $\sigma_1\sigma_0^{-1} = \sigma_1\sigma_0 - h\sigma_1$ has coefficient $1$ there; so $\sigma_1\sigma_0^{-1} \notin W$. For item 2, a cyclic $\tau$ satisfies $\tau(u x u^{-1}) = \tau(x u^{-1} u) = \tau(x)$ for every unit $u$, so it is constant on conjugacy classes of units. Conjugation by $\Delta$ gives $\tau(\sigma_0) = \tau(\sigma_1)$. The four neutral vertices form one conjugacy class: $\Delta$ sends $\sigma_0\sigma_1^{-1}$ to $\sigma_1\sigma_0^{-1}$, conjugation by $\sigma_0^{-1}$ then gives $\sigma_0^{-1}\sigma_1$, and conjugation by $\sigma_1^{-1}$ sends $\sigma_0\sigma_1^{-1}$ to $\sigma_1^{-1}\sigma_0$. Finally $\tau(\gamma(\varphi)) = \tau(1) + \varphi_0\tau(\sigma_0) + \varphi_1\tau(\sigma_1) + \varphi_{01}\tau(V)$ by linearity, which is symmetric in $\varphi_0, \varphi_1$ and depends on the vertex only through $\tau(V)$. $\square$

So the tangent picture and the trace picture of a photon ask for different amounts of structure. The plane $1 + W$, and with it the photon's tangent space at $1$, depends on a choice inside a conjugacy class; only that class is intrinsic. A trace readout sees the class and nothing more: it is affine on $1 + W$ and symmetric in the two crossing weights, as the [Markov-trace response](#prop:photon-response-determines-q) $1 + z(\varphi_0 + \varphi_1) + z(z - h)\varphi_{01}$ shows. Conjugation needs only the braiding; the readout needs a cyclic trace, which in a category comes from a pivotal structure.
