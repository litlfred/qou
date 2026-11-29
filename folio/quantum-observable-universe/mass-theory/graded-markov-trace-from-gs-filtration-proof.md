**Proof sketch.**

A linear functional $J^\ell \to \mathbb{Q}(q)$ that agrees with
$\mathrm{tr}_M$ on $J^\ell$ and vanishes on $J^{\ell+1}$ exists if and
only if $\mathrm{tr}_M$ vanishes on $J^{\ell+1}$; it then factors
uniquely through $J^\ell / J^{\ell+1}$ by the universal property of the
quotient, and it is a trace because $\mathrm{tr}_M$ is
([Existence and non-degeneracy of the Markov trace (Jones, 1987)](#thm:jones-markov-trace))
and the GS filtration $J^\bullet$ is by two-sided ideals
\cite{geckpfeiffer2000, mathas1999}.

What is missing, mathematically, is the vanishing
$\mathrm{tr}_M(J^{\ell+1}) = 0$. Required for every $\ell \geq 0$, it
says that $\mathrm{tr}_M$ vanishes on $J^1$. Cyclicity and the Markov
property do not give this: $\mathbb{Q}(q)$ carries no grading
compatible with $J^\bullet$, and $\mathrm{tr}_M$ need not vanish on a
non-zero two-sided ideal.

The construction is purely algebraic — it makes no reference to
analytic continuation, complex evaluation, or roots of unity. The
companion block
[Cyclotomic residues of $\Phi_q \cdot \mathrm{tr}_{M, \ell}$ — algebraic definition](#prop:residue-at-root) supplies the
algebraic definition of the residues required to assemble the
GB-residue spectral sum
([Length-filtration spectral sequence of the Hochschild complex of $H_n(R, q)$](#prop:gb-spectral-sequence)).
