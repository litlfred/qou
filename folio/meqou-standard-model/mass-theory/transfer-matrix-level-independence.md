*Let $R$ be a commutative ring and let $\mathrm{tr}_M$ be a Markov trace with values in $R$ on a tower of algebras $H_1 \subset H_2 \subset \cdots$ with invertible generators $\sigma_0, \sigma_1, \dots$ that satisfy the braid relations and a quadratic relation $\sigma_i^2 = h_i\,\sigma_i + 1$, such as the [Hecke tower](#meqou-geometry-and-mass:prop:markov-trace-hecke-functional). Let $z$ and $z_-$ be the factors by which $\mathrm{tr}_M$ changes when a new generator or its inverse is added, and let $\rho$ be the map from braids to the tower.*

1. *(Constituents and composite.) Let $X_i = a_i\sigma_i + b_i$ with $a_i, b_i \in R$. Then*

   $$
     \mathrm{tr}_M(X_0 X_1 \cdots X_{k-1}) = \prod_{i=0}^{k-1} (z\,a_i + b_i),
   $$

   *and every cyclic rotation of the word $X_0 X_1 \cdots X_{k-1}$ has the same trace.*

2. *(Conjugation.) Conjugate braids $\beta, \beta' \in B_N$ have $\mathrm{tr}_M(\rho(\beta)) = \mathrm{tr}_M(\rho(\beta'))$.*

3. *(Dependence on the link only.) Let $s, t$ be units of $R$ with $s^2 = z$ and $t^2 = z_-$. For $\beta \in B_N$ with exponent sum $e$ put*

   $$
     \widehat{\mathrm{tr}}_M(\beta) = s^{-(N-1+e)}\, t^{-(N-1-e)}\, \mathrm{tr}_M(\rho(\beta)).
   $$

   *There is exactly one function $F$ on the [link types](#meqou-foundations:def:polygonal-link-type) in $\mathbb{R}^3$ with $F(\hat\beta) = \widehat{\mathrm{tr}}_M(\beta)$ for every braid $\beta$ on any number of strands.*

The normalising factor is $(z\,z_-)^{-(N-1)/2}(z/z_-)^{-e/2}$, written with the chosen square roots. For a :refterm[hadron]{#hadron} $\mathfrak{H}$ whose braid word is a cyclic rotation of $X_0 X_1 \cdots$, part 1 says that the composite trace is computed from the constituent factors $\hat{V}_i = z\,a_i + b_i$. Part 3 says that the normalised [transfer operator](#def:categorical-transfer-matrix) value depends only on the link that the hadron closes up to. It does not depend on the braid word that presents the link, nor on the order in which the crossings are made.
