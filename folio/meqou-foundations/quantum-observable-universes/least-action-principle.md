Let $T_1, T_2, \dots$ be Hecke generators with $T_i^2 = (q - q^{-1})T_i + 1$, and let $\mathrm{tr}_M$ be the Markov trace with $z = q^3/(q^2 + 1)$.

1. *Let $q$ be an indeterminate. For every positive braid word $w$, on any number of strands, the [dequantised action](#def:dequantised-action) is the number of crossings:*
$$
  \deg_q \mathrm{tr}_M(T_w) = \ell(w) .
$$
*So in any set $F$ of positive braid words, a word has the fewest crossings if and only if it minimises the dequantised action over $F$.*
2. *Let $q$ be a positive real number with $q^3 < q^2 + 1$. Then $0 < \mathrm{tr}_M(T_1 T_2) < \mathrm{tr}_M(T_1)$, although $T_1 T_2$ has two crossings and $T_1$ has one. So the word of least trace need not be the word of least action.*

In words: a rule that selects the positive word with fewest crossings is the least-action principle for the [categorical action](#def:categorical-action), read at its $q$-degree. This covers the rule of fewest crossings for the stabiliser word in [the stabiliser table](#meqou-standard-model:rem:gluon-stabiliser-ledger), and a choice by fewest crossings among the bonds in positive letters of [the covalent-bond rule](#meqou-standard-model:rem:ilp-covalent-bond). It does not cover [the selection postulate](#meqou-empirics:rem:knot-operator-selection-postulate), which minimises the size of the trace: by item 2 that is a different rule.

Positivity is needed. On words with inverse letters leading terms can cancel, and the degree is then not the crossing count: [the muon word](#meqou-standard-model:thm:photon-vertex-least-action) has five crossings and action $1$. For the even twists there is also a version at each real $q > 1$: [the even-twist convexity](#meqou-standard-model:prop:even-twist-action-convexity) makes the shortest even twist the one of least trace.
