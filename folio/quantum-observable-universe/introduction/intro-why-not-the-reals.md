The paper works over a commutative ring $R$ and not over the real
numbers. The reason given here is mathematical and holds independently
of any physical reading; the observational reason is in
[observation as a cut](#prose:intro-observation-as-cut).

**The mathematical reason.** Every construction in the paper is
algebraic: braids, Hecke algebras, Markov traces, Frobenius pairings
and characters are all defined by finitely many polynomial identities.
Identities of this kind hold over every commutative ring at once, so a
proof carried out over a general $R$ proves the statement over
$\mathbb{Z}[q, q^{-1}]$, over $\mathbb{Q}(q)$, over a finite field,
over the $h$-adic power series and over $\mathbb{R}$ or $\mathbb{C}$,
all at the same time ([base-field independence](#rem:base-field-independence);
[generic ground ring](#rem:q-generic-ground-ring)). Specialising to
$\mathbb{R}$ early would add nothing to such a proof and would hide
which hypotheses it actually uses. Where a hypothesis on $R$ is needed,
for example that $q^2 - 1$ be invertible, the ring makes it visible as
an explicit unit condition rather than leaving it implicit in "$q \neq 1$".

**Why the surreal numbers.** The usual $\varepsilon$–$\delta$ analysis
treats an error as a small real number and forgets where it came from.
That forgets too much. An error term in this paper is typically a
$q$-series, a cyclotomic expansion or an element of a Bloch group, and
its algebraic and number-theoretic structure is exactly what later
arguments use. The algebraic route to the volume conjecture shows this.
There the asymptotics of the Kashaev invariant are tracked through its
Habiro expansion and through the Bloch group, rather than through a
limit of real numbers ([Habiro ring](#def:habiro-ring);
[Kashaev volume conjecture](#conj:kashaev-volume-conjecture)). Conway's
surreal numbers give a field large enough to name infinitesimal and
infinite errors as genuine elements, ordered and with arithmetic. In
them the error of an approximation keeps its algebraic form instead of
collapsing to a single real bound. The [surreal appendix](#app:surreals)
develops this, and the classical statements are recovered from it by
taking standard parts.
