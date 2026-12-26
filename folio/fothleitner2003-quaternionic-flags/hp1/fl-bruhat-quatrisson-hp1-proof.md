The fact that $\kappa$ is a quatrisson structure on $\mathrm{Sp}(2)$ is nothing more than the fact that $[\kappa,\kappa]\in\bigwedge^7\chi(\mathrm{Sp}(2))=0$. To show that $\aleph$ is $\Sigma$-invariant, and hence descends, we may apply the same formalism of the Poisson case and show that for any $X\in\mathfrak{s}$ we have $\mathrm{ad}_X(\Lambda)=[X,\Lambda]=0$. This follows readily from the above commutator relations and the Leibniz rule of the Schouten bracket. It is clear that $[\aleph,\aleph]=0$. $\square$

> **Erratum E4.3** *(settled by the author, 2026-12-22)*. The proposition holds, but the first reason does not: $\dim\mathrm{Sp}(2)=10$, so $\bigwedge^7\chi(\mathrm{Sp}(2))\ne0$. The proof below replaces it.

**Proof (this edition, erratum E4.3).** The idea is to compute $[\kappa,\kappa]$ on the group. Left- and right-invariant fields commute, so it splits into a left and a right copy of $[\Lambda,\Lambda]$, and this bracket vanishes because $\Lambda$ is a product of only four vectors. On the quotient the bracket has too high a degree; there the work is to see that $\aleph$ is well defined and smooth.

For $X\in\mathfrak{sp}_2$ let $X^L(g)=L_{g*}X$ and $X^R(g)=R_{g*}X$ be the left- and right-invariant fields.

*Brackets of invariant fields.* We need
$$
[X^L,Y^L]=[X,Y]^L,\qquad [X^R,Y^R]=-[X,Y]^R,\qquad [X^L,Y^R]=0 .
$$
The first is the definition of the bracket of $\mathfrak{sp}_2$, together with the fact that left translations preserve brackets. For the second, let $\iota(g)=g^{-1}$. Since $\iota\circ R_g=L_{g^{-1}}\circ\iota$ and $\iota_*=-1$ on $\mathfrak{sp}_2$, the diffeomorphism $\iota$ takes $X^L$ to $-X^R$, so it takes the first identity to the second. For the third, fix $g$ and let $f$ be a smooth function near $g$. Put $F(a,b)=f(agb)$ for $a,b$ near $1$. Then $Y^Rf$ is the derivative of $F$ in $a$ along $Y$, and $X^Lf$ is its derivative in $b$ along $X$. So $X^LY^Rf$ and $Y^RX^Lf$ at $g$ are the two mixed second derivatives of $F$ at $(1,1)$, and these are equal.

*Multivector fields.* Extend $X\mapsto X^L$ and $X\mapsto X^R$ to products, $P\mapsto P^L$ and $P\mapsto P^R$. The Schouten bracket is determined by its values on vectors and functions through the Leibniz rule, and constants have zero bracket with everything. So the three identities extend from vectors to products:
$$
[P^L,Q^L]=[P,Q]^L,\qquad [P^R,Q^R]=-[P,Q]^R,\qquad [P^L,Q^R]=0,
$$
where the bracket on the right is the Schouten bracket of $\bigwedge\mathfrak{sp}_2$. With $\kappa=\Lambda^L-\Lambda^R$ this gives $[\kappa,\kappa]=[\Lambda,\Lambda]^L-[\Lambda,\Lambda]^R$, and it is enough to see that $[\Lambda,\Lambda]=0$.

*The bracket $[\Lambda,\Lambda]$.* Write $\Lambda=x_0\wedge x_1\wedge x_2\wedge x_3$. By the Leibniz rule $[\Lambda,\Lambda]$ is a sum of terms $\pm[x_i,x_j]\wedge\hat x_i\wedge\hat x_j$, where $\hat x_i$ is the product of the three factors other than $x_i$. The product $\hat x_i\wedge\hat x_j$ has six factors taken from four vectors, so two of them are equal and it is $0$.

*The descent.* Let $\sigma=\mathrm{diag}(\sigma_1,\sigma_2)\in\Sigma$. Then $\mathrm{Ad}_\sigma$ maps the matrix with entry $u\in\mathbb{H}$ at $(1,2)$ and $-\bar u$ at $(2,1)$ to the one with entry $\sigma_1u\bar\sigma_2$. Multiplication by unit quaternions on either side has determinant $1$ on $\mathbb{H}=\mathbb{R}^4$, and $\Lambda$ is the volume element of this copy of $\mathbb{H}$, so $\mathrm{Ad}_\sigma\Lambda=\Lambda$, that is, $\kappa(\sigma)=0$. Let $p(h)=\Sigma h$. For all $g,h$ we have $\kappa(gh)=L_{g*}\kappa(h)+R_{h*}\kappa(g)$: the terms $L_{g*}R_{h*}\Lambda$ on the right cancel ([Lemma 5.3](#lem:fl-kappa-multiplicative)). So $\kappa(\sigma h)=L_{\sigma*}\kappa(h)$. Since also $p\circ L_\sigma=p$, the value $p_*\kappa(h)$ depends only on $p(h)$. This defines $\aleph(p(h))=p_*\kappa(h)$. In the same way $\kappa(h\sigma)=R_{\sigma*}\kappa(h)$, so $\aleph$ is invariant under $\Sigma$.

*The field $\aleph$ is smooth.* Let $\gamma(X)$ be the vector field on $\mathbb{HP}^1$ whose value at $y$ is the derivative of $t\mapsto y\cdot\exp(tX)$ at $0$, and extend $\gamma$ to products. Then $p_*\Lambda^L(h)=\gamma(\Lambda)(p(h))$, and $p_*\Lambda^R(h)=\gamma(\mathrm{Ad}_{h^{-1}}\Lambda)(p(h))$. For a basis $b_i$ of $\bigwedge^4\mathfrak{sp}_2$ write $\mathrm{Ad}_{h^{-1}}\Lambda=\sum_if_i(h)\,b_i$. The functions $f_i$ are smooth, and they are functions of $p(h)$ because $\mathrm{Ad}_\sigma\Lambda=\Lambda$. A function on $\mathbb{HP}^1$ is smooth when its pull-back along the submersion $p$ is, so the $f_i$ are smooth functions on $\mathbb{HP}^1$, and
$$
\aleph=\gamma(\Lambda)-\sum_if_i\,\gamma(b_i)
$$
is a smooth $4$-vector field. Its bracket $[\aleph,\aleph]$ is a $7$-vector field on a manifold of dimension $4$, so it is $0$. $\square$

Lean: `FothLeitner2003.FlagManifold.prop_4_1` proves the proposition with these steps, on the Lie group $\mathrm{Sp}(2)$ and the $4$-dimensional manifold $\Sigma\backslash\mathrm{Sp}(2)$, which is taken as the definition of $\mathbb{HP}^1$. The charts of $\mathrm{Sp}(2)$ are Cayley transforms, and those of $\Sigma\backslash\mathrm{Sp}(2)$ come from a local slice of $\Sigma$ (`UnitaryLie.Expectation.exists_slice`). The formula $[\kappa,\kappa]=[\Lambda,\Lambda]^L-[\Lambda,\Lambda]^R$ holds there for every Lie group and every $\Lambda$ (`br_kappaVF`).
