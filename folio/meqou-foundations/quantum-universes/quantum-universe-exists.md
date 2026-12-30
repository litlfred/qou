The two [quantum universe](#def:quantum-universe) axioms and the conditions on a [model](#def:quantum-universe-model) are jointly satisfiable, over every commutative ring $R$.

Let $G$ be an abelian group, and let $\mathbf{C}$ be the category of $G$-graded $R$-modules $X = \bigoplus_{g \in G} X_g$, with the flip as braiding and $T = \mathrm{id}$. Let $A = R[G]$ be the group algebra, with basis $e_g$, placed in degree $1 \in G$. Then $(\mathbf{C}, A)$ is a quantum universe. Its frame reads the degree,
$$
  \delta_X(x) = e_g \otimes x \qquad \text{for } x \in X_g .
$$
The coefficient of $e_1$ is an invariant integral $\int \colon R[G] \to R$ with $\int e_1 = 1$. The functor $\tau$ that forgets the degree makes it a model over $R$.

For $G = 1$ this is the trivial choice $\mathbf{C} = R\text{-}\mathbf{Mod}$, $A = \emptystrand$. If $R \neq 0$ and $G \neq 1$, the augmentation ideal $\ker \varepsilon$ of $A$ is not zero, and $A$ is not isomorphic to $\emptystrand$.

**Scope.** Time stands still in these models, $T = \mathrm{id}$, so they do not see $q$. The [comodules of $\mathcal{O}_q(\mathrm{SU}(2))$](#prop:oq-su2-universal-frame) do. They do not extend to a [quantum observable universe](#def:quantum-observable-universe), whose two-strand chirality condition fails for the flip, since the flip is its own inverse.
