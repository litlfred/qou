**Proof sketch.** Monoidality, the intertwining of $\ast_q$ with composition, is asserted to follow from the coproduct axiom without the computation. Moreover the construction below produces, for each $s$, an element of $\mathrm{Hom}(\mathbf{1}, A)$, whereas the statement asks for a functor $\mathrm{End}_{\mathbf{C}}(A) \to \mathrm{End}_{\mathbf{C}}(A)$; the passage from one to the other is not given.

The grouplike $\exp_q(-s\cdot) \in G(\mathcal{H}_q)$ exists by
[existence of the $q$-exponential](#prop:q-exponential-exists).  The Markov
trace $\mathrm{tr}_M \colon \mathrm{End}_{\mathbf{C}}(A) \to \mathbf{1}$
exists by the rigid structure and :refterm[Frobenius pairing]{#frobenius-pairing}.  For each $s$,
the morphism
$\mathcal{L}[f](s) = \mathrm{tr}_M(\exp_q(-s\cdot) \cdot f)$ is
therefore a well-defined element of $\mathrm{Hom}(\mathbf{1}, A)$.
Functoriality in $f$ and monoidality (intertwining $\ast_q$ with
$\cdot$) follow from the coproduct axiom on $\exp_q$.
