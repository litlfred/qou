**Conjecture.** Under the bond premise $P$, the binding of a word $W$ is $M(W) = \sum_{k \ge 1} \tau(P_k)\,\bigl(f(1/\hat R_k(W)) - f(1)\bigr)$, with weights $\tau(P_k) = [k+1]_q/[2]_q^k$, the normalised Markov state and vacuum $0$ (form S).

$\hat R_k$ is not conjugation-invariant at real $q$, so the conjecture is stated on the fixed words recorded in the witness. Under it a word whose ratios are all $1$ has zero binding (`binding_zero_of_unit_ratios`).

Lean: class `ColourFidelityBondPremise` in [`ConditionalRowConjectures.lean`](../lean/QOU/Observations/ConditionalRowConjectures.lean).
