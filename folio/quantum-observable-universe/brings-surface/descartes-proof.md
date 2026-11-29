**Proof sketch.** Two steps are missing. Existence needs a construction, for an arbitrary object of $\mathbf{C}_{-6}$, of an Euler-characteristic-preserving QOU morphism to the Bring QOU: a general genus-$4$ curve carries no $S_5$-action, so the descent data alone do not produce a map $\Sigma \to \Sigma_4$, and a non-constant holomorphic map between two genus-$4$ curves has degree $1$ by Riemann--Hurwitz, hence is an isomorphism. Uniqueness needs that any two such morphisms coincide, whereas Tannaka--Krein reconstruction identifies fibre functors only up to isomorphism.

*Existence.*
By [QU-to-QOU lifting](#thm:qu-to-qou) and
[genus-maximal :refterm[descent]{#descent}](#prop:genus-maximal-descent), the base curve is a smooth
genus-$4$ curve $\Sigma$ with $\chi(\Sigma) = -6$.
The Hurwitz bound gives $\lvert\mathrm{Aut}(\Sigma)\rvert \leq 252$;
among genus-$4$ curves, :refterm[Bring's surface]{#brings-surface} achieves the maximum
$\lvert S_5\rvert = 120$ (Edge, 1978), and the $S_5$-equivariant structure
uniquely determines $\Sigma_4 \subset \mathbb{P}^4_R$.
The :refterm[descent]{#descent} data (branch locus with $6$ points, $S_5$-symmetric
ramification) defines a map $\Sigma \to \Sigma_4$, extending to a QOU
morphism by functoriality of the Haar state on
$\mathcal{O}_q(\mathrm{SU}(2))$.

*Uniqueness.*
By Tannaka--Krein rigidity, any two fibre-preserving monoidal functors
between Tannakian categories are correspondingly isomorphic.
