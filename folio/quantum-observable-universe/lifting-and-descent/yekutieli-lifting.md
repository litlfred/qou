Let $(\mathbf{C}, A, \tau)$ be a [quantum observable universe](#def:quantum-observable-universe). Let $\{A_n\}_{n \geq 0}$ be the [recursive brane tower](#def:recursive-brane-tower). Let $\mathfrak{G}_n$ be the stack of Hopf lifts over the Hopf algebra $T(A)$ supplied by the [jet prolongation](#prop:jet-prolongation) at level $n$ (with its splitting $r \circ \ell = \mathrm{id}_A$); it is not a stack of quantum observable universes. Assume that each $\mathfrak{G}_n$ is a gerbe banded by a sheaf of abelian groups $\mathcal{B}$, and that the transition maps form central extensions of gerbes
$$
  1  \longrightarrow  \mathcal{B}
   \longrightarrow  \mathfrak{G}_{n+1}
   \longrightarrow  \mathfrak{G}_n
   \longrightarrow  1.
$$
Then these extensions satisfy the [Quantum lifting condition](#def:yekutieli-lifting-condition), and the Hopf lift over $T(A)$ from level $n$ to level $n{+}1$ exists if and only if the [quantum characteristic class](#def:quantum-characteristic-classes) obstruction $\kappa_n \in H^2(M, \mathcal{B})$ vanishes. In the archimedean realisation the band is taken to be $\mathcal{B} = \mathcal{O}_M^{\times}$.

When $M$ is a closed surface (for example :refterm[Bring's surface]{#brings-surface}), this archimedean band carries no obstruction. The exponential sequence gives $H^2(M, \mathcal{O}_M^{\times}) \cong H^3(M, \mathbb{Z}) = 0$, since $H^2(M, \mathcal{O}_M) = 0$ in both the holomorphic and the smooth setting. So every $\kappa_n$ vanishes there. A non-vanishing obstruction on a surface requires a different band, such as $\mathbb{Z}$ or $\mathbb{Z}/2$.

**Group-level reduction.** For a tower of central group extensions $1 \to A_n \to E_n \to G_n \to 1$ and homomorphisms $\varphi_n \colon H_n \to G_n$, $\varphi_n$ lifts to $E_n$ if and only if its obstruction class $\kappa(\varphi_n) \in H^2(H_n, A_n)$ vanishes: by the class criterion of the [Quantum lifting condition](#def:yekutieli-lifting-condition) at level $n$, the obstruction cocycle is a coboundary precisely when a lift exists. Consequently, if $\kappa_0 \neq 0$ and $\kappa_n \neq 0 \Rightarrow \kappa_{n+1} \neq 0$ for every $n$, induction yields $\kappa_n \neq 0$ at every level and no level lifts; persistence enters here as an explicit hypothesis rather than an automatic property of the tower. Steps 1–3 of the proof below give the corresponding gerbe-level argument over a site.
