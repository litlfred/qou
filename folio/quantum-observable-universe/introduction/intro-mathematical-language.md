The natural home for such a structure is category theory, the study
of how processes combine. A category records objects and the
processes (morphisms) between them, and says how processes compose;
a :refterm[monoidal category]{#monoidal-category} also says how two
processes run side by side. The language describes structure and
transformation without committing to any picture of what the
underlying objects "really are". The guiding example is familiar from
a first course on Lie groups: the finite-dimensional representations
of $\mathrm{SU}(2)$, with their tensor products, duals, and the
forgetful map that remembers only the underlying vector space. From
that data alone the Tannaka–Krein theorem reconstructs the group
itself ([Tannaka–Krein reconstruction](#prop:tannaka-krein-reconstruction));
the symmetry is recovered from how its representations compose rather
than assumed in advance.

The central thesis is that the everyday observations above, once
stated carefully, single out one kind of structure: a category of
processes rich enough to integrate, to differentiate, and to be
measured against. Each observation becomes one ingredient. Duality —
every process has a reverse — is the rigidity of the category.
Consistent measurement is a *fibre functor* $\tau$, which sends each
object to the vector space an instrument reads. Integration is a
*trace*: on the $\mathrm{SU}(2)$ example it is exactly the Haar
integral over the group ([Frobenius pairing on $\mathrm{SU}(2)$](#ex:frobenius-pairing-su2)).
Volume is the requirement that this trace be non-degenerate. A
structure that meets all of these requirements, including that its
states be observable and its measurements consistent, is called
a **quantum observable universe** (QOU)
([definition](#def:quantum-observable-universe)). The force of the
thesis is that the observations *determine* the ingredients; nothing
else is added by hand.

The approach is relational in the sense Gottfried Wilhelm
Leibniz set out in his 1715--1716 correspondence with Samuel Clarke
\cite{leibniz-clarke1717,earman1989}: sequential composition ($\circ$)
records the chronological order of successions, the monoidal product
and braiding ($\otimes, \sigma$) record the order of coexistences, and
the Principle of the Identity of Indiscernibles equates processes that
agree on every closed trace pairing. On the $n$-strand Iwahori--Hecke
braid algebra $H_n(q)$ equipped with the Jones--Markov trace $\tau_q$
at parameter $z = q^3/(q^2 + 1)$, the trace radical
$\mathrm{rad}\,\tau_q = \{a \in H_n(q) : \tau_q(a b) = 0 \text{ for all } b\}$
vanishes for $n \le 2$ and is nonzero for every $n \ge 3$, where
three-strand antisymmetrisation annihilates all trace pairings and
blocks any finite spectral distance on $H_n(q)$
([Gram degeneracy](#prop:gram-degeneracy-blocks-connes)). Quotienting
by that null ideal in the algebraic sense of Israel M. Gelfand, Mark A.
Naimark, and Irving E. Segal \cite{gelfand-naimark1943,segal1947} yields,
for nonzero $q \in \mathbb{C}$ with $q^k \neq 1$ ($k \ge 1$), the
planar Temperley--Lieb algebra
$H_n(q)/\mathrm{rad}\,\tau_q \cong TL_n(q + q^{-1})$
([Temperley--Lieb trace-radical quotient](#ex:rieffel-quotient-temperley-lieb)),
on whose faithful state space Marc A. Rieffel's compact quantum metric
seminorms \cite{rieffel1999} induce a finite Kantorovich--Rubinstein
transport metric
([Rieffel quotient faithfulness](#rem:rieffel-metric-quotient-faithfulness)).
Unlike the classical relational mechanics of Julian B. Barbour and
Bruno Bertotti \cite{barbour-bertotti1982}, which quotients a
pre-existing Euclidean configuration space $\mathbb{R}^{3N}$ by rigid
motions, and unlike Carlo Rovelli's relational quantum mechanics
\cite{rovelli1996}, which indexes Hilbert-space state vectors to pairs
of observers while leaving the spacetime metric external, a quantum
observable universe posits no spatial manifold at the outset and
enforces inter-observer consistency through the shared fibre functor
$\tau$. Downstream, this relational chain yields strictly pseudoconvex
contact Cauchy--Riemann three-manifolds whose canonical circle bundle
carries Charles L. Fefferman's kinematic $(3, 1)$ Lorentzian metric,
while dynamical Einstein field equations on that four-manifold remain
conjectural
([Lorentzian circle-bundle lift](#prose:cr-structure-lorentzian-lift),
[Gravity and Spacetime Emergence](#chap:gravity-spacetime-emergence)).

The categorical language then recovers, as internal pieces of the
structure, the concepts that describe a universe's mechanics. The
Dirac operator is a connection twisted by the system's own internal
time-flow ([categorical Dirac operator](#def:categorical-dirac-operator));
the Lagrangian is an endomorphism built from it, and the action is
the trace of that endomorphism, the categorical integral
([categorical action](#def:categorical-action)); curvature, the gauge
field and the matter current are specific processes in the category.
Each is a construction the axioms allow, not an entry borrowed from
the classical dictionary.
