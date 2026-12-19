Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with :refterm[recursive brane tower]{#recursive-brane-tower} $\{A_n\}_{n \geq 0}$, a cosimplicial crossed groupoid structure as in the [cosimplicial crossed groupoid conjecture](#conj:cosimplicial-crossed-groupoid), and :refterm[aether deformation parameter]{#aether-parameter} $q$. Let $\tau \colon \mathcal{A}_\infty \to R$ be the vacuum state ([vacuum state](#prop:vacuum-state)), which exists under that proposition's hypotheses, including (H): ascent preserves units and retraction preserves counits. Assume (C): the cofaces and codegeneracies act on observables through prolongation and descent, so that the restrictions of an observable satisfy $a|_n = \mathfrak{d}_{n+1}(a|_{n+1})$ for every $n$. A *weak equivalence* between :refterm[brane]{#brane} levels $n$ and $m$ is a zigzag of coface and codegeneracy maps:

$$
  \mathfrak{G}_n
  \xleftarrow{\sigma}
  \mathfrak{G}_{k_1}
  \xrightarrow{\delta}
  \cdots
  \xrightarrow{\delta}
  \mathfrak{G}_m.
$$

For every observable $a \in \mathcal{A}_\infty$, the expectation value is invariant under weak equivalence:

$$
  \tau\!\bigl(\iota_n(a|_n)\bigr)
  = 
  \tau\!\bigl(\iota_m(a|_m)\bigr),
$$

where $\iota_n \colon \Gamma(J^1 \mathcal{S}_n, \mathrm{SU}_{q_n}(2)) \hookrightarrow \mathcal{A}_\infty$ is the canonical embedding and $a|_n$ restricts $a$ to level $n$.
