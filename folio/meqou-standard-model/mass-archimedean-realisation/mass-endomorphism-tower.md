*The mass of a vortex $\varrho$ with braid representative $\beta \in B_n$ and $n - 1$ generators evaluates as:*

$$
  \mathfrak{m}(\varrho)
  =
  \Bigl\lvert \prod_{i=0}^{n-2} \hat{V}_i^{\mathrm{full}} \Bigr\rvert
  -
  \sum_{i=0}^{n-2}
    \mathrm{Li}_2^q\!\bigl(-\lvert\hat{V}_i^{\mathrm{full}}\rvert\bigr)
  -
  \sum_{0 \leq i < j \leq n-2}
    z^2 \cdot \mathrm{Li}_2^q\!\bigl(-\lvert\hat{V}_i^{\mathrm{full}}
      \cdot \hat{V}_j^{\mathrm{full}}\rvert\bigr),
$$

*where $z = q^{3}/(q^{2}+1)$ is the Markov parameter and $\mathrm{Li}_2^q$ is the symmetric q-dilogarithm $\mathrm{Li}_2^q(z) = \sum_{n \geq 1} z^n / (n \cdot [n]_q)$.*

The three sums isolate the three types of blow-up centers in the :refterm[brane]{#meqou-annexes:brane} tower. The descended term is the base-level regular-representation trace. The single-generator blow-ups and the pair blow-ups apply the $\mathrm{Li}_2^q$ functional across the generator loci. In the grouped Markov trace the pair weight $z^2$ is the disconnected moment; the connected pair term enters with coefficient $1$.

This formula is a model on the per-generator presentation. It is not derived from [the mass identity](#meqou-geometry-and-mass:def:mass-identity), and it is not invariant under conjugation or the Markov moves. What the Markov tower does derive, and what remains open, is set out in a later section of this chapter.

The comparison at $q_0$ behind the choice of $\mathrm{Li}_2^q$ over the Faddeev $\Phi_q$ form is recorded in [this remark](#rem:mass-endomorphism-tower-phi-q-history).
