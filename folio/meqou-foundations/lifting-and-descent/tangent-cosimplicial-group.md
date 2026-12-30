Let $A$ be a commutative Hopf algebra over a commutative ring $R$, let $A_n = T^n(A)$ be the levels of the [recursive brane tower](#def:recursive-brane-tower), and let $G = \operatorname{Spec} A$, so that $A_n = \mathcal{O}(T^n G)$. Let $r \colon T(B) \to B$ be the augmentation, with $r(\ell b) = b$ and $r(db) = 0$, and let $\nu \colon T(B) \to T(T(B))$ be the algebra map with

$$
  \nu(\ell b) = \ell\ell b,
  \qquad
  \nu(db) = d(\ell b) + \ell(db).
$$

1. *Structure maps.* $T$ is a comonad on commutative Hopf algebras with counit $r$ and comultiplication $\nu$. Under duality, $r$ is the zero section $G \to TG$, and $\nu$ is the addition of the two tangent vectors, $T^2 G \to TG$.
2. *Cosimplicial group.* The affine group schemes $X^n = T^{n+1} G$, with cofaces $\delta^i \colon T^{n+1}G \to T^{n+2}G$ dual to $T^i(r)$ and codegeneracies $\sigma^j \colon T^{n+2}G \to T^{n+1}G$ dual to $T^j(\nu)$, satisfy the [cosimplicial identities](#def:ccg-cosimplicial-identities). The zero section $G \to TG$ is a coaugmentation: its composites with the two cofaces $TG \to T^2 G$ agree.
3. *Prolongation and descent.* On the algebras $T^n(A)$, if the coface is taken to be the prolongation $\ell$ and the codegeneracy the descent $r$, at every level and for every index, then the mixed identity $\sigma^1 \delta^0 = \delta^0 \sigma^0$ on $T(A)$ holds if and only if $\Omega^1_{A/R} = 0$.
