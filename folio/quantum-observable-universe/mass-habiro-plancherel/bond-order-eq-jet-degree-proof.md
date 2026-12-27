*Heuristic (not a proof).* The two steps below use the word-length filtration, while the [conjecture](#conj:bond-order-eq-jet-degree) uses the filtration by Wedderburn blocks. No relation between the two is proved, and Step 1 is an expectation.

*Step 1 — the cluster sub-braid sits at its jet degree.* The canonical
:refterm[atomic braid]{#atomic-braid} word builds $\mathcal{B}_K$ by concatenating one
$3$-strand block per nucleon and inserting the inter-nucleon crossings. Adding
a nucleon to an $(n-1)$-cluster appends its block and the crossings binding it
to the cluster, raising the Gröbner--Shirshov normal-form length by a fixed
increment ([Length-filtration spectral sequence of the Hochschild complex of $H_n(R, q)$](#prop:gb-spectral-sequence)). Reading
this length through the jet-prefix order
([jet-level prefix](#def:jet-prefix-block-idempotent)) suggests placing the
$n$-nucleon cluster sub-word at jet vertical degree $n$. A fixed increment of word length does not by itself give this: it would need the blocks that meet the sub-word to be the ones at level $n$.

*Step 2 — the graded component is the cluster term.* The :refterm[standard basis]{#su2-basis}
splits the length filtration, so the associated graded $\mathrm{gr}_n$ is
spanned by exactly the normal forms of filtration degree $n$, i.e. the $n$-nucleon cluster contributions to the trace. No
contribution escapes a finite cluster degree (every sub-word has finite GS
length), so the filtration is exhaustive.

*What would follow.* Granting both steps, summing the graded components reconstructs the trace, and by
Steps 1--2 the degree-$n$ component equals the trace cluster term $W_n$:
$\sum_n W_n=\sum_n\mathrm{gr}_n$. In
[Body order equals jet degree](#conj:bond-order-eq-jet-degree) the
graded match (Steps 1--2) and exhaustiveness are the hypotheses, and
the body-order = jet-graded sum identity follows from them.
