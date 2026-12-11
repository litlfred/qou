Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe}, with fibre functor $\tau$, :refterm[recursive brane tower]{#recursive-brane-tower} $\{A_n\}_{n \geq 0}$, cosimplicial crossed groupoid structure ([cosimplicial crossed groupoid](#prop:cosimplicial-crossed-groupoid)), and :refterm[aether parameter]{#aether-parameter} $q$. Assume:

1. $A = \mathcal{O}(G)$ for an affine group $G$, and $\varphi \colon \mathcal{A}_\infty \to R$ is the vacuum state of [the vacuum-state proposition](#prop:vacuum-state), with level components $\varphi_n$ satisfying $\varphi_n \circ \mathfrak{d}_{n+1} = \varphi_{n+1}$;
2. the cofaces of the cosimplicial crossed groupoid act on observables through jet prolongation and the codegeneracies through descent, so that the restrictions of an observable $a \in \mathcal{A}_\infty$ satisfy $a|_n = \mathfrak{d}_{n+1}(a|_{n+1})$ for every $n$.

A *weak equivalence* between :refterm[brane]{#brane} levels $n$ and $m$ is a zigzag of coface and codegeneracy maps:

$$
  \mathfrak{G}_n
  \xleftarrow{\sigma}
  \mathfrak{G}_{k_1}
  \xrightarrow{\delta}
  \cdots
  \xrightarrow{\delta}
  \mathfrak{G}_m.
$$

Then for every observable $a \in \mathcal{A}_\infty$ the expectation value is invariant under weak equivalence:

$$
  \varphi\!\bigl(\iota_n(a|_n)\bigr)
  = 
  \varphi\!\bigl(\iota_m(a|_m)\bigr),
$$

where $\iota_n \colon \Gamma(J^1 \mathcal{S}_n, \mathrm{SU}_{q_n}(2)) \hookrightarrow \mathcal{A}_\infty$ is the canonical embedding and $a|_n$ restricts $a$ to level $n$. If moreover $R = \mathbb{C}$, $\mathcal{A}_\infty$ carries a $*$-structure and $\varphi$ is positive, $\varphi(a^* a) \geq 0$, then the physical states (the GNS vectors of $\varphi$) are the same whichever brane level they are computed at, so they are invariant under fluctuations of the aether parameter $q(p)$ across brane levels.
