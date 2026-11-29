**Proof.**

A linear functional on $J^\ell / J^{\ell+1}$ whose composite with the
projection is $\mathrm{tr}_M|_{J^\ell}$ exists if and only if
$\mathrm{tr}_M$ vanishes on $J^{\ell+1}$; it then factors uniquely
through $J^\ell / J^{\ell+1}$ by the universal property of the
quotient, and it is a trace because $\mathrm{tr}_M$ is
([Existence and non-degeneracy of the Markov trace (Jones, 1987)](#thm:jones-markov-trace))
and the GS filtration $J^\bullet$ is by two-sided ideals
\cite{geckpfeiffer2000, mathas1999}.

Suppose the trace form is non-degenerate and $\mathrm{tr}_M(J^{\ell+1}) = 0$.
For $x \in J^{\ell+1}$ and any $y \in H_n(q)$ one has $xy \in J^{\ell+1}$,
since $J^{\ell+1}$ is a two-sided ideal, so $\mathrm{tr}_M(xy) = 0$ for all
$y$, and non-degeneracy gives $x = 0$. Hence $J^{\ell+1} = 0$; the converse
is immediate. $\square$

The construction is purely algebraic — it makes no reference to
analytic continuation, complex evaluation, or roots of unity. The
companion block
[Cyclotomic residues of $\Phi_q \cdot \mathrm{tr}_{M, \ell}$ — algebraic definition](#prop:residue-at-root) supplies the
algebraic definition of the residues required to assemble the
GB-residue spectral sum
([Length-filtration spectral sequence of the Hochschild complex of $H_n(R, q)$](#prop:gb-spectral-sequence)).
