Let $\mathbf{C}$ be an $R$-linear rigid :refterm[monoidal category]{#meqou-annexes:monoidal-category}. Let
$$
  1  \longrightarrow  \mathcal{B}
   \longrightarrow  \mathfrak{G}'
   \longrightarrow  \mathfrak{G}
   \longrightarrow  1
$$
be a central extension of gerbes on a site $\mathcal{S}$, banded by an abelian sheaf $\mathcal{B}$. One says that $\mathbf{C}$ satisfies the **:defterm[Quantum Lifting Condition]{#yekutieli-lifting-condition}** with respect to $(\mathfrak{G}', \mathfrak{G}, \mathcal{B})$ if, for every object $x \in \mathrm{Ob}(\mathfrak{G})$, the obstruction to lifting $x$ to an object $x' \in \mathrm{Ob}(\mathfrak{G}')$ is classified by a single cohomology class
$$
  \kappa(x)  \in  H^2(\mathcal{S}, \mathcal{B}),
$$
and $x$ admits a lift if and only if $\kappa(x) = 0$. The condition *holds at $x$* if this is so for the object $x$.

This is the categorical form of the gerbe central-extension obstruction of Yekutieli \cite{yekutieli2010}; one adopts the name *Quantum Lifting Condition* to emphasise its role in specialising the categorical :refterm[aether]{#meqou-annexes:aether}.

For central extensions of groups the condition holds, with both directions proved; for central extensions of gerbes on a site with a final object it holds, with the class in Čech cohomology, for the objects that have local lifts with isomorphisms on the overlaps of some cover, by the [lifting criterion](#prop:yekutieli-lifting) ([the group and gerbe cases](#rem:yekutieli-lifting-condition-cases)). The natural map $\check{H}^2 \to H^2$ is injective, because every class in $H^1$ vanishes on some cover \cite[§10]{milne2013}, so such a class vanishes in one exactly when it vanishes in the other.
