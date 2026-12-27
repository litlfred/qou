Kontsevich and Soibelman prove, through the motivic Hall algebra, that the Donaldson-Thomas counting map is a monoid homomorphism: disjoint union goes to product. The Markov trace has the same multiplicativity, and it follows from the Markov property alone.

**Two-line proof.** 
A split braid $\beta \sqcup \beta'$ contains no generator linking the two blocks. The right-to-left Markov peel processes the two blocks independently. Hence

$$
  \mathrm{tr}_M(\beta \sqcup \beta')
  \;=\;
  \mathrm{tr}_M(\beta)\,\mathrm{tr}_M(\beta'),
$$

making $\mathrm{tr}_M$ a monoid homomorphism from the disjoint-union monoid of links to $\mathbb{Z}[q^{\pm 1/2}]$.

This applies to the disjoint-union monoidal structure, not the internal product. No wall-crossing or archimedean input is used.
