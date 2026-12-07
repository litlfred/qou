**Proof.** The lemma is an instance of a general and elementary fact: a homomorphism from an abelian group into the centre of a group, together with the trivial action, is always a crossed module. Both axioms then reduce to commutativity. The work is to see that the data of the lemma have this shape.

Fix a level $n$ and work sectionwise, writing $G = G_n$ for the group of the statement and $H = \mathcal{O}_M^{\times}$. Recall \cite[Def. 1.2, Rem. 1.3]{yekutieli2014-descent} that a crossed module consists of a group homomorphism $\partial \colon H \to G$ and an action of $G$ on $H$ by group automorphisms such that
$$
  \text{(i)}\ \ \partial(g \cdot a) = g\,\partial(a)\,g^{-1},
  \qquad
  \text{(ii)}\ \ \partial(a) \cdot b = a b a^{-1}
$$
for all $g \in G$ and $a, b \in H$. Axiom (i) says the boundary is equivariant; axiom (ii), the Peiffer identity, says that acting by a boundary is conjugation in $H$.

*The boundary lands in the centre.* The boundary sends a unit $a$ to the scalar $\partial(a) = a \cdot \mathbf{1}$. Scalars multiply as their coefficients do, $(ab)\cdot\mathbf{1} = (a\cdot\mathbf{1})(b\cdot\mathbf{1})$, so $\partial$ is a homomorphism, and a scalar commutes with every element, so the image of $\partial$ is central in $G$. For this to make sense, $G$ must contain the scalars $a \cdot \mathbf{1}$, $a \in \mathcal{O}_M^{\times}$. The statement takes $G$ to be the group of invertible sections of the level-$n$ algebra $\mathrm{SU}_{q_n}(2)$ and assumes it contains these scalars. The assumption does not hold for the compact matrix group $\mathrm{SU}(2)$ itself, whose only scalars are $\pm \mathbf{1}$; there the same argument applies to the restriction of $\partial$ to the units with values in $\{\pm 1\}$.

*The action is trivial.* The action is conjugation through $\partial$: $g \cdot a$ is the unit whose scalar is $g\,\partial(a)\,g^{-1}$. Since $\partial(a)$ is central, $g\,\partial(a)\,g^{-1} = \partial(a)$, so $g \cdot a = a$. The trivial action is an action by automorphisms.

*The axioms.* For (i), the left side is $\partial(g \cdot a) = \partial(a)$ because the action is trivial, and the right side is $\partial(a)$ because $\partial(a)$ is central. For (ii), the left side is $b$ because the action is trivial, and the right side is $a b a^{-1} = b$ because $\mathcal{O}_M$ is commutative, so $H$ is abelian. Both axioms hold, and $(G, H, \partial, \cdot)$ is a crossed module. $\square$

The Lean declaration `QOU.LiftingDescent.ccg_crossed_module_structure` extracts a crossed module at each level from the `crossedMod` field of the structure `CosimplicialCrossedGroupoid`, whose equivariance and Peiffer identity are themselves fields; it does not formalise the computation above for $(\mathrm{SU}_{q_n}(2), \mathcal{O}_M^{\times})$.
