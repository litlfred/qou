The route from the axioms to a number that can be compared with
experiment passes through a short sequence of steps, each a construction
applied to the structure above. They are stated
here in words; the mass-analysis chapter records each step with its
algorithm ([derivation chain](#prose:pre-archimedean-derivation-chain)).

1. **From processes to braids.** Follow a few strands through the
   internal time-flow and they trace out a braid. Doing one process
   after another stacks their braids. The braiding of the category
   therefore gives a representation of the [braid group](#def:braid-group) $B_n$.
   Because each crossing has exactly two eigenvalues, the
   representation factors through the Iwahori–Hecke algebra
   $H_n(q)$ ([Hecke algebra from braiding](#rem:hecke-algebra-from-braiding)).

2. **From braids to knots.** Joining the ends of a braid closes it
   into a knot or link. A theorem of Jones and Ocneanu gives, for each
   value $z$ of a single crossing, a unique normalised trace on $H_n(q)$
   compatible with closing, the *Markov trace* $\mathrm{tr}_M$, a linear
   functional on $H_n(q)$ with $\mathrm{tr}_M(1) = 1$. Up to a
   normalisation by the writhe it gives the Jones polynomial of the
   closure ([Markov trace](#thm:jones-markov-trace)). Each braid word
   thus receives a rational function of $q$.

3. **From one trace to finitely many pieces.** The algebra $H_n(q)$
   splits into matrix blocks indexed by the partitions $\lambda$ of
   $n$, exactly as $\mathbb{C}[S_n]$ does at $q = 1$. On each block
   the trace is an ordinary matrix trace, the character $\chi_\lambda$
   of the irreducible $H_n(q)$-module $S_\lambda$, times a scalar weight
   $y_\lambda$ ([Markov trace](#thm:jones-markov-trace)),
   so the Markov trace becomes a finite weighted sum
   $\mathrm{tr}_M = \sum_\lambda y_\lambda \chi_\lambda$ — the Fourier
   decomposition of the trace over the irreducible blocks
   ([Wedderburn decomposition](#prop:wedderburn-as-noncomm-fourier)).

4. **From many candidates to one element.** Which element of the
   algebra represents a given composite is decided by stated rules,
   not by comparison with data. Candidates are built by pair
   production from photons; a semidefinite program over the Frobenius
   pairing tests them, and its dual variables record which blocks the
   selected state saturates ([confinement program](#prop:confinement-sdp));
   the crossing-energy rule, an owner ruling, chooses among the
   survivors ([crossing energy](#def:crossing-energy)). Where this
   selection is complete and where it is still open is recorded
   composite by composite in the nuclear and mass chapters.

5. **From rational functions to numbers.** Everything up to this point
   is algebra in the variable $q$. The last step is the archimedean
   realisation, which lands in the real numbers $\mathbb{R}$:
   substitute the value $q_0$ solved from a measured ratio and multiply by a
   single unit of scale ([archimedean functor](#def:archimedean-realization-functor)).

> **A worked miniature.** Write $h = q - q^{-1}$, so that the quadratic
> relation reads $\sigma_i^2 = h\sigma_i + 1$ and
> $\sigma_i^{-1} = \sigma_i - h$, and let $z = q^3/(q^2+1)$ be the Markov
> parameter. Take the three-strand word $V^3 = (\sigma_0\sigma_1^{-1})^3 \in H_3(q)$,
> the core of the Borromean rings, and follow it along the route above.
>
> 1. *Braid to algebra.* Replacing each $\sigma_1^{-1}$ by $\sigma_1 - h$
>    and reducing with $\sigma_i^2 = h\sigma_i + 1$ leaves a combination of
>    the six basis elements $1, \sigma_0, \sigma_1, \sigma_0\sigma_1,
>    \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0$ of $H_3(q)$ with
>    coefficients in $\mathbb{Z}[q, q^{-1}]$.
> 2. *Trace.* The Markov trace sends these six elements to
>    $1, z, z, z^2, z^2, z(hz+1)$, and the sum collapses to
>    $\mathrm{tr}_M(V^3) = (4 + h^2 - 3h^4 - h^6)/(h^2 + 4)$.
> 3. *Blocks.* The same rational function is
>    $\sum_\lambda y_\lambda\chi_\lambda$ over
>    $\lambda = (3), (2,1), (1^3)$, with
>    $y_{(3)} = \frac{q^4+1}{(q^2+1)^2}$,
>    $y_{(2,1)} = \frac{q^2}{(q^2+1)^2}$ and $y_{(1^3)} = 0$. The sign
>    block carries no weight: this is the trace radical of $H_3(q)$
>    ([Gram degeneracy](#prop:gram-degeneracy-blocks-connes)) seen in one
>    line.
> 4. *Number.* Substituting $q_0$ gives $0.998562\ldots$. This rational
>    function enters the proton pin through
>    $F_{\mathrm{Bor}} = \lvert\mathrm{tr}_M(V^3)\rvert\,[3]_q!/q^3$
>    ([Borromean observable](#def:f-bor-borromean-observable);
>    [which pin the numbers use](#rem:epistemic-status-of-calibrations)).
>
> The first three steps of the miniature are identities in $\mathbb{Q}(q)$ and involve no measurement.
> The figure-eight word $V^2$ gives $(h^4 + 3h^2 + 1)/(h^2+4)$ by the same
> route. Every value above is obtained by exact rational arithmetic in
> $\mathbb{Q}(q)$ specialised at $q_0$.

The order matters. The categorical steps fix *shapes* — which knots,
which blocks, which weights — without reference to any measurement;
the measured world enters only at step five, in the three numbers
described next.
