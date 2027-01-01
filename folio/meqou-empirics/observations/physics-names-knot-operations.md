Physics names (alpha particle, gluon condensate, valence shell, isospin) are labels for recurring categorical structures in the Hecke algebra $H_n(R, q)$ at the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0$. The categorical structure is fundamental. The physics naming is a derived mapping that depends on the value of $q_0$.

This table records the current mapping at $q_0 = 1.109978582751381\ldots$ (proton pin). At a different :refterm[aether]{#meqou-annexes:aether} value, the categorical structures persist but their physics interpretations may differ. The recurring sub-blocks identified by the discovery cache acquire different macroscopic meaning when $q_0$ changes.

See [Table](#tbl:physics-names-knot-operations-table-data).

**Generation of the table.**
A discovery cache is populated by SDP shadow-price analysis on Hecke Wedderburn blocks. It records each recurring categorical structure as a key. A lookup table maps cache keys to physics names at the current $q_0$. The categorical cache keys are the source of truth. The physics names are the display layer.

**Aether dependency.**
Several entries carry "Depends on $q_0$" annotations. These indicate:
- The $\dim_q V_\lambda$ factor evaluates to a $q_0$-dependent number.
- The recurring sub-block is identified at the algebraic level (categorical structure independent of $q_0$), but its numerical weight depends on $q_0$.
- At a different $q_0$, the same sub-block exists but may have a different Plancherel weight, possibly vanishing. If the weight vanishes, the physics name no longer applies.

The "alpha particle" identification would require $w_{(3,3,3,3)}(q_0)$ to dominate the depth-3 chirality cells of $H_{12}$. It does not, on any reading the paper fixes today. With $w_\lambda(q) = \dim_q^2 V_\lambda/[12]_q!$ at the proton pin $q_0 = 1.109978582751381\ldots$, $w_{(3,3,3,3)}(q_0) = 7.74 \times 10^{-4}$. Read with $\mathrm{depth}(\lambda) = \ell(\lambda) - 1$, as in the [table of Plancherel weights](#meqou-standard-model:tbl:plancherel-weight-boundedness-table-data), this is $0.16\%$ of the depth-3 total $0.499$, and the largest depth-3 weight is $w_{(5,4,2,1)}(q_0) = 0.111$. The signed content of $(3,3,3,3)$ is $-6$, so it is not one of the $c_\lambda = 0$ cells of the [chirality branch](#meqou-foundations:prop:partition-content-zero-stratified-split) either. The depth of a block is a choice in the [curvature-rank mass](#meqou-foundations:prop:orthogonal-idempotent-stratified-functional). At $q_0 = 1$ (:refterm[classical limit]{#meqou-foundations:classical-limit-functor}) the weight is $462^2/12! = 4.46 \times 10^{-4}$. The "alpha particle" identification is therefore unsupported until the depth is fixed and the identification is re-derived.

**Remark.** This table is the interface between the categorical machinery ([two-strand spectral completeness](#meqou-standard-model:thm:em-spectral-completeness), [uniqueness of the scalar gauge coupling](#meqou-geometry-and-mass:cor:two-channel-symmetric-vanishing-functional-uniqueness), [the chirality / non-chirality mass split](#meqou-foundations:prop:partition-content-zero-stratified-split)) and the physics-language predictions in this chapter. Every physics name in this chapter that does not appear in this table is either an external empirical reference (CODATA \cite{codata2022}, AME \cite{ame2020}) or a forward reference to a later definition.
