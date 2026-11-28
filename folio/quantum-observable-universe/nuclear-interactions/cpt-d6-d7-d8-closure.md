*The three discrete symmetries close consistently: there exist actions $C$, $P$, $T$ on closed-braid representatives of $H_n(q)$ such that*

1. *$C$ is the color-sheet flavor-swap $u \leftrightarrow \bar u$, $d \leftrightarrow \bar d$;*
2. *$P$ is the braid-diagram mirror reflection, or writhe sign flip;*
3. *$T$ is the Markov-trace word reversal, or trace-cyclicity dual.*

*The composite $C \cdot P \cdot T$ preserves the Markov trace $\mathrm{tr}_M \colon H_n(q) \to R$. That is, $\mathrm{tr}_M((C \cdot P \cdot T)\beta) = \mathrm{tr}_M(\beta)$ for every closed-braid representative $\beta$.*

The joint statement is that they compose to the CPT theorem at the Markov-trace level. The three components are not logically independent; they collectively constitute the conjecture. Only the components are conjectural: if each of $C$, $P$ and $T$ preserves $\mathrm{tr}_M$, so does their composite, so the joint statement reduces to the three component conjectures. Each component asserts that the named realisation of its symmetry is trace-preserving, and none is proved.

The conjecture is stated over the closed-braid space $B$, the trace $\mathrm{tr}$ and the CPT action $\mathrm{cpt}$ it concerns. Downstream results that require CPT closure take it as an explicit hypothesis. Here $R$ is the coefficient ring of the trace—canonically $\mathbb{Z}[q, q^{-1}]$, with an archimedean evaluation $R := \mathbb{R}$ arising only on the observation side of the :refterm[aether]{#aether}–archimedean wall.

## Status (2026-11-27): refuted in the stated form

$C$ acts on color-sheet flavor labels and not on Hecke generators, so on a braid word the composite $C\cdot P\cdot T$ is the mirror of the reversed word, that is braid inversion $\beta \mapsto \beta^{-1}$. This does not preserve the Markov trace: on $\sigma_0 \in B_2$ it changes $z$ to $z - (q - q^{-1})$. Lean: `QOU.IwahoriHecke.MarkovTraceSymmetries.cpt_not_trace_preserving`. The component $T$ does preserve the trace (see [conj:t-from-trace-cyclicity](t-from-trace-cyclicity.md)), so the failure comes entirely from $P$ (see [conj:p-from-braid-mirror](p-from-braid-mirror.md)).

**qCPT (proved).** CPT becomes a symmetry of the Markov trace once the parameter moves with it. With $a = q - q^{-1}$, the trace at $(q, z)$ of $\mathrm{CPT}(\beta)$ equals the trace at $(q^{-1}, z - a)$ of $\beta$, for every braid and every number of strands. Lean: `QOU.IwahoriHecke.MarkovTraceSymmetries.qcpt_law`. For the writhe-normalised (HOMFLY-type) invariant $\mu^{e(\beta)}\,\mathrm{tr}(\beta)$, where $\mu$ is a unit with $\mu^2 z = z - a$, the shift of $z$ is absorbed. The mirror data are normalised by $\mu^{-1}$ with the same loop value $D = \mu z$, and the normalised invariant of $\mathrm{CPT}(\beta)$ at $(q, \mu)$ equals that of $\beta$ at $(q^{-1}, \mu^{-1})$. Lean: `isNormaliser_inv`, `normalised_qcpt_law`.
