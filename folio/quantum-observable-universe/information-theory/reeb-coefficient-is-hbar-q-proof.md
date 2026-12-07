**Proof.** The two quantities are written differently but have the same
definition once the fraction is cleared, so the proof is one line of algebra.
The content of the proposition is the identification, not the computation.

The Reeb coefficient of $D_\nabla$ is $1 - q^{-1}$, and the quantum Planck
constant is defined as $\hbar_q = (q - 1)/q$. For $q \neq 0$,
$1 - q^{-1} = q/q - 1/q = (q - 1)/q$. Hence the coefficient equals $\hbar_q$, and
the two coefficients of the splitting, $q^{-1}$ and $1 - q^{-1}$, add to $1$.
The identity holds in any commutative ring in which $q$ is a unit; it is
checked in Lean as `QOU.QBeta.GramSignature.reeb_coefficient_eq_hbar_q`. The
readings of $\hbar_q$ as a weight and of $t_P = 1/\hbar_q$ as a count of Reeb
operations, given after the statement, are interpretation. $\square$
