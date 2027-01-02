The earlier chapters of this volume define what a braid is worth: a trace, a pairing, a volume. This chapter asks how such a value is computed, and proves that the answer does not depend on the way the computation was carried out. It works throughout with words in the tile generators $\sigma_i$ and their images in the Hecke algebra $H_n(q)$. No statement is about a particular particle; Volume 2 writes down the braid word of each particle and applies the theorems proved here.

A word can be rewritten in many ways, so the first need is an agreed form. [Normal forms](#sec:computation-normal-forms) completes the relations of the Hecke algebra until every element [reduces to one normal form](#prop:nuclear-groebner-reduction). Reduction never lowers the crossing number of a [positive braid with a full twist](#meqou-foundations:prop:positive-full-twist-braid-minimality).

In normal form a trace is a sum over the blocks of the algebra, and each block has an energy. [Confinement levels](#sec:computation-confinement-levels) reads from that sum how high in energy a braid reaches. The [level](#def:confinement-level) exists, is unique, and changes only at isolated values of $q$.

The level of each braid still leaves a choice among braids. [Confinement as an optimisation problem](#sec:computation-optimisation) treats the choice as a linear and then a [semidefinite program](#prop:confinement-sdp). The programs do not single out one braid; their use is the dual, whose [prices](#prop:lp-dual-stability) certify an optimum exactly.

[Binding blocks together](#sec:computation-binding-blocks) goes from one braid to several. A [projector](#prop:assembly-projector-exists) glues their strands, and a [cheapest assembly](#prop:nuclear-chamber-groebner-basis) of given totals is again a normal form, now of a monomial.

[Circuits, decidability and cost](#sec:computation-circuits) treats a braid as a program. At roots of unity braids are [universal](#prop:flw-jones-wenzl-density); at real $q$ the natural three-strand gate is [not a Toffoli gate](#prop:flip-amplitude-and-part), and a braid of bounded width has a trace of [linear cost](#prop:bounded-width-trace-cost).
