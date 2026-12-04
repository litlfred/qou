**Conjecture.** Under the bond premise $P$, the binding of a word $W$ is $M(W) = \sum_{k \ge 1} \tau(P_k)\,\bigl(f(1/\hat R_k(W)) - f(1)\bigr)$, with weights $\tau(P_k) = [k+1]_q/[2]_q^k$, the normalised Markov state and vacuum $0$ (form S).

$\hat R_k$ is not conjugation-invariant at real $q$, so the conjecture is stated on the fixed words recorded in the witness. Under it a word whose ratios are all $1$ has zero binding (`binding_zero_of_unit_ratios`).

Lean: class `ColourFidelityBondPremise` in [`ConditionalRowConjectures.lean`](../lean/QOU/Observations/ConditionalRowConjectures.lean).
**Conjecture (bond premise P).** The binding of the derived colour-fidelity mass tower is $B = \sum_{i\ge2}\bigl[M(Y_i) - M(\mathrm{bond}.Y_i)\bigr]$, one bond term per added nucleon, with the γγ bond $V(s)^{\otimes 3}$ and the provisional measure $\tau(P_k) = [k+1]/[2]^k$, vacuum $0$ and normalised Markov state.

Under the premise the binding is piece-local: in cell G every bond is the same piece, so $B(A) = (A-1)\,b$ and the chart-free ratios are forced to $B_3/B_2 = 2$ and $B_4/B_2 = 3$ at every truncation (proved). The measured ratios are about $3.8$ and $12.7$, and a separate no-go shows that no pairwise sum reaches light-nuclear binding (`QOU.MassTheory.AmeBindingNotPairwise`). The premise is therefore refuted as a model of light-nuclear binding; it stays stated because the row that uses it is still shown.

Lean: class `ColourFidelityBondPremise` and theorem `ColourFidelityBondPremise.ratios` in [`NuclearBindingConjectures.lean`](../lean/QOU/Nuclear/NuclearBindingConjectures.lean).

A second Lean form of this conjecture (`QOU.Observations.ConditionalRowConjectures`) was moved to the Recycle Bin by the owner's card tap of 2026-12-04 ("Keep tapped forms, bin the others").
