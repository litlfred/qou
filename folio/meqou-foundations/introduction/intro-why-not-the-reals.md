Beyond the ontological and observational reasons for transcribing
through $\tau$ into a commutative counting ring $R$
([Philosophical Ramblings](#prose:intro-philosophical-ramblings);
[observation as a cut](#prose:intro-observation-as-cut)), working over
$R$ rather than $\mathbb{R}$ serves two strictly mathematical purposes.
It exposes exact invertibility hypotheses, and it preserves algebraic
error terms.

**Explicit unit hypotheses.** Braids, :refterm[Iwahori–Hecke algebras]{#meqou-annexes:hecke-algebra}, :refterm[Markov traces]{#meqou-annexes:markov-trace},
and :refterm[Frobenius pairings]{#frobenius-pairing} are defined by finite polynomial
identities, so a proof over $R$ transfers intact along every ring
homomorphism $R \to R'$
([base-field independence](#rem:base-field-independence);
[generic ground ring](#rem:q-generic-ground-ring)). Working over a
field such as $\mathbb{R}$ silently turns every non-zero expression
into an invertible denominator and hides which divisors a theorem
actually needs. Over $R$, each division must be declared as an explicit
unit hypothesis, such as $q \in R^\times$, $q^2 - 1 \in R^\times$, or
$[n]_q \in R^\times$. That declaration separates identities holding
universally in $\mathbb{Z}[q, q^{-1}]$ from constructions that
degenerate at cyclotomic roots of unity where $[n]_q$ vanishes.

**Why the surreal numbers.** The usual $\varepsilon$–$\delta$ analysis
treats an error as a small real number and forgets where it came from.
That forgets too much. An error term in this paper is typically a
$q$-series, a cyclotomic expansion or an element of a Bloch group, and
its algebraic and number-theoretic structure is exactly what later
arguments use. The algebraic route to the volume conjecture shows this.
There the asymptotics of the Kashaev invariant are tracked through its
Habiro expansion and through the Bloch group, rather than through a
limit of real numbers ([Habiro ring](#meqou-geometry-and-mass:def:habiro-ring);
[Kashaev volume conjecture](#meqou-standard-model:conj:kashaev-volume-conjecture)). Conway's
surreal numbers give a field large enough to name infinitesimal and
infinite errors as genuine elements, ordered and with arithmetic. In
them the error of an approximation keeps its algebraic form instead of
collapsing to a single real bound. The [surreal appendix](#meqou-annexes:app:surreals)
develops this, and the classical statements are recovered from it by
taking standard parts.
