Fix a level $n$ and work sectionwise, writing $G = \mathrm{SU}_{q_n}(2)$ and $H = \mathcal{O}_M^{\times}$. Recall \cite[Def. 1.2, Rem. 1.3]{yekutieli2014-descent} that a crossed module consists of a group homomorphism $\partial \colon H \to G$ and an action of $G$ on $H$ by group automorphisms such that

$$
  \text{(i)}\ \ \partial(g \cdot a) = g\,\partial(a)\,g^{-1},
  \qquad
  \text{(ii)}\ \ \partial(a) \cdot b = a b a^{-1}
$$

for all $g \in G$ and $a, b \in H$.

*The boundary.* The central extension identifies a unit $a$ with the scalar element $\partial(a) = a \cdot \mathbf{1}$ of $G$, and $(ab)\cdot\mathbf{1} = (a\cdot\mathbf{1})(b\cdot\mathbf{1})$, so $\partial$ is a homomorphism. Its image is central in $G$.

*The action.* Through $\partial$, the conjugate $g a g^{-1}$ is computed in $G$; since $\partial(a)$ is central, $g\,\partial(a)\,g^{-1} = \partial(a)$, so $g \cdot a = g a g^{-1} = a$. The conjugation action is therefore the trivial action, which is an action by automorphisms.

*Axiom (i).* Both sides equal $\partial(a)$: the left because $g \cdot a = a$, the right because $\partial(a)$ is central.

*Axiom (ii).* The left side is $b$, since the action is trivial. The right side is $b$, since $\mathcal{O}_M$ is commutative and so $H$ is abelian.

Both axioms hold, so $(G, H, \partial, \cdot)$ is a crossed module. $\square$
