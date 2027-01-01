The :refterm[standard-part map]{#meqou-foundations:standard-part-functor} $\mathrm{st} : \mathbf{No}_{\mathrm{fin}} \to \mathbb{R}$, which sends each finite surreal $x$ (one with $|x| \leq n$ for some $n \in \mathbb{N}$) to the unique real $r \in \mathbb{R}$ with $x - r$ infinitesimal ($|x - r| < 1/n$ for every $n \in \mathbb{N}$), has a ring-theoretic reading: it is the quotient map of a valuation ring.

The finite surreals form a convex subring of $\mathbf{No}$:

$$
  \mathcal{O} = \{ x \in \mathbf{No} : \exists n \in \mathbb{N},\, -n < x < n \} = \{ x \in \mathbf{No} : \mathrm{IsFinite}(x) \}.
$$

The infinitesimals form its unique :refterm[maximal ideal]{#meqou-geometry-and-mass:maximal-ideal-defect}:

$$
  \mathfrak{m} = \{ x \in \mathcal{O} : \mathrm{IsInfinitesimal}(x) \}.
$$

The quotient $\mathcal{O} / \mathfrak{m} \xrightarrow{\sim} \mathbb{R}$ is canonically isomorphic to the real numbers, and the projection $\mathcal{O} \twoheadrightarrow \mathcal{O}/\mathfrak{m}$ is exactly $\mathrm{st}$.

The appendix's functorial constructions (point-evaluation of schemes, categorical enrichments, surreal-coefficient sheaves) all need a set-sized coefficient ring to avoid proper-class pathologies. The valuation ring $\mathcal{O}$ is set-sized; the ambient $\mathbf{No}$ is a proper class. Restricting to $\mathcal{O}$ before point-evaluation stays inside standard set-theoretic foundations.

The infinite surreals $\mathbf{No} \setminus \mathcal{O}$ are not in the domain of $\mathrm{st}$. Any arithmetic involving $\omega, \omega^2, \omega^\omega$ must be restricted to $\mathcal{O}$ before projecting. This matches the archimedean-observability boundary already implicit in the main paper's treatment of physical observables.

The main paper develops the points-and-topology framework for QOU in its categorical-foundations chapters. In that framework, points of a categorical structure live in an $R$-algebra for some coefficient ring $R$. For the surreal setting, the natural choice is $R = \mathcal{O}$ (finite surreals), with the archimedean quotient recovering $R = \mathbb{R}$. No new framework is introduced here; the Robinson standard-part construction fits the existing categorical framework.
