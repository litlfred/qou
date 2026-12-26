The whole argument is evaluation at $q = 1$ followed by a prime-factor check. Every mass in
question is a Laurent polynomial in $q$, and an equality of two such expressions survives
evaluation at $q = 1$. There the target is $23$, a prime, while every word mass is built from
the primes $2$ and $3$; so no equality is possible.

For the trace mass, the value at $q = 1$ of the framed trace of a word with permutation $\pi$ on
$n$ strands is $2^n$ times the fraction of the $2^n$ strand labellings fixed by $\pi$; a labelling
is fixed exactly when it is constant on the cycles of $\pi$, that is, on the closure components,
so the value is $2^c$ (`CategoricalMassAtOne.mass_at_one`). An equality $2^a = 23 \cdot 2^c$
would make $23$ divide $2^a$. With two labels and $k$ colours the same reasoning counts labellings by the $2k$ pairs that are
constant on closure components, $(2k)^c$ (`card_fixedLabelling_colour`). For $1 \le k \le 3$ the
only primes in $2k$ are $2$ and $3$, so $23$, being prime, does not divide $(2k)^c$; an equality
$(2k)^c = 23 \cdot (\text{count})$ is impossible (`twentythree_not_dvd_colour`,
`coloured_ratio_ne_target`). If a jet weight $(q-1)^{j+1}$ sits on one side,
that side is $0$ at $q = 1$ while the other is a positive count, so again no equality
(`jet_up_ne_target`, `jet_down_ne_target`).

For the generation-word reading, clear the powers of $q$ from the ring mass of $\sigma_1^n$ and
from the target; the cleared numerators are integer polynomials with values $3 + (-1)^n$ and $23$
at $q = 1$. An identity $\mathrm{ring}_a \cdot q^b = \mathrm{target} \cdot \mathrm{ring}_c \cdot q^d$
would give $3 + (-1)^a = 23\,(3 + (-1)^c)$, and the left side is at most $4$ while the right is at
least $46$. A jet weight on either side again makes that side vanish while the other does not.

The Lean theorem `StrangeDownRatioAnyWord.no_word_gives_strange_down_ratio` states all of this at
once; it bundles the word, jet and colour cases above with
`StrangeDownRatioFromGenerationWords.no_ring_ratio_eq_target` and its two jet variants.
