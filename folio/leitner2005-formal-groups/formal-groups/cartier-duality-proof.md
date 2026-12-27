We prove the statement in the reading of erratum E4.12, over any commutative ring $k$. A co-group object is then a power series ring $R = k[[x_i\mid i\in\mathcal{A}]]$ with continuous algebra maps $\Delta_R\colon R\to R\,\hat\otimes\,R$ and $\mathrm{inv}\colon R\to R$ and the augmentation $f\mapsto f(0)$. On the other side stands a Hopf algebra $U$ with a basis $\{\varphi_I\}$ of divided powers, $\varphi_0 = 1$, and co-unit $\varphi_I\mapsto\delta_{I,0}$. The idea is that one pairing carries each structure map of $U$ to a structure map of $R$, and each axiom to an axiom.

**The pairing.** Let $U$ be the free module on symbols $\varphi_I$ and $R = k[[x_i]]$, with the same index set $\mathcal{A}$, and put

$$
\Bigl\langle\sum_I a_I\varphi_I,\ \sum_I f_Ix^I\Bigr\rangle := \sum_I a_If_I .
$$

The sum is finite because an element of $U$ has finitely many coefficients. The pairing makes $R$ the full linear dual of $U$. It also makes $U$ the continuous dual $R^{*c}$, since a continuous linear map $R\to k$ depends on finitely many coefficients only. The same holds for $U\otimes U$ and $R\,\hat\otimes\,R$. In particular an element on either side is determined by its pairings with the other side.

**Linear maps.** Let $U'$ and $R'$ be another such pair. A linear map $\Phi\colon U\to U'$ is given by arbitrary elements $\Phi(\varphi_I)\in U'$. A continuous linear map $\psi\colon R'\to R$ is given by its coefficients $f'\mapsto\psi(f')_I$, which are arbitrary elements of $R'^{*c} = U'$. So transposition, $\langle\Phi(\mu), f'\rangle = \langle\mu,\psi(f')\rangle$, is a bijection between the two kinds of maps, and it reverses composition.

**Co-multiplication of $U$ and multiplication of $R$.** For $f, g\in R$ the rule $\Delta\varphi_I = \sum_{J+K=I}\varphi_J\otimes\varphi_K$ gives

$$
\langle\Delta\varphi_I, f\otimes g\rangle = \sum_{J+K=I}f_Jg_K = (fg)_I = \langle\varphi_I, fg\rangle .
$$

So the divided power co-multiplication is the transpose of the multiplication of power series, for every $U$ and $R$. Likewise the co-unit of $U$ is $\langle\ ,1\rangle$, and the unit $\varphi_0$ of $U$ corresponds to the augmentation $f\mapsto f(0) = \langle\varphi_0, f\rangle$.

**Objects.** By transposition a multiplication $\mu\colon U\otimes U\to U$ is the same as a continuous linear map $\Delta_R\colon R\to R\,\hat\otimes\,R$, and an antipode $S\colon U\to U$ is the same as a continuous linear map $\mathrm{inv}\colon R\to R$. Each axiom on one side is the transpose of an axiom on the other.

| on $U$ | on $R$ |
|---|---|
| $\mu$ is associative | $\Delta_R$ is co-associative |
| $\varphi_0$ is a two-sided unit | the augmentation is a two-sided co-unit |
| $\mu$ respects $\Delta$ and the co-units | $\Delta_R$ respects products and $1$ |
| $S$ respects $\Delta$ and the co-units | $\mathrm{inv}$ respects products and $1$ |
| the two antipode identities | the two co-inverse identities |

For example, $\mu$ respects $\Delta$ if and only if $\Delta_R(fg) = \Delta_R(f)\Delta_R(g)$, because by the previous step

$$
\langle\Delta(\mu\nu), f\otimes g\rangle = \langle\mu\nu, fg\rangle = \langle\mu\otimes\nu,\Delta_R(fg)\rangle,
\qquad
\langle\Delta(\mu)\Delta(\nu), f\otimes g\rangle = \langle\mu\otimes\nu,\Delta_R(f)\Delta_R(g)\rangle
$$

for all $\mu,\nu\in U$ and $f, g\in R$. The other lines are the same computation. So Hopf algebra structures on $U$ with the given divided powers correspond one to one to co-group structures on $R$.

**Morphisms.** In the same way a linear map $\Phi\colon U\to U'$ respects co-multiplications and co-units if and only if its transpose $\psi\colon R'\to R$ is an algebra map, and $\Phi$ respects products, units and antipodes if and only if $\psi$ respects $\Delta$, the augmentations and $\mathrm{inv}$. So transposition is a bijection on morphisms.

**Conclusion.** The two assignments $U\mapsto U^{*}$ and $R\mapsto R^{*c}$ are contravariant functors, inverse to each other up to the isomorphisms $U\cong(U^{*})^{*c}$ and $R\cong(R^{*c})^{*}$ given by the pairing, which are natural. This is the asserted equivalence, between bialgebras with divided powers (with antipode) and the opposite of the category of co-group objects, which is the category of formal groups. Finally $\langle\mu\nu-\nu\mu, f\rangle = \langle\mu\otimes\nu-\nu\otimes\mu,\Delta_R(f)\rangle$ shows that $U$ is commutative if and only if $R$ is co-commutative, while $U$ is always co-commutative. This is the point of the erratum. $\square$
