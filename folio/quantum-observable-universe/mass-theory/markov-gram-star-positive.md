*Let $T_w^{*} = T_{w^{-1}}$ be the Hecke star and let*

$$
  S_{ij} \;=\; \mathrm{tr}_M\!\bigl(b_i\,b_j^{*}\bigr)
$$

*be the Gram matrix of the Markov trace on the normal-form basis
$b \in \{\gamma,\, \sigma_0,\, \sigma_1,\, L_+,\, L_-,\, e^{-}\}$ of $H_3(q)$. Then
$S$ is positive semidefinite whenever every Wedderburn weight satisfies
$y_\lambda \ge 0$, and its kernel is spanned by the blocks with $y_\lambda = 0$.*

## Positivity is a block computation, not a measurement

Wedderburn decomposes $H_3(q)$ into matrix algebras, one per partition, and the
Markov trace acts on the block of $\lambda$ as $y_\lambda$ times the matrix trace.
The star form therefore splits as

$$
  \mathrm{tr}_M(a\,a^{*}) \;=\; \sum_{\lambda \vdash 3} y_\lambda \cdot
  \mathrm{tr}\!\bigl(A_\lambda A_\lambda^{*}\bigr),
$$

and on each $M_d$ the sesquilinear trace $\mathrm{tr}(AA^{*})$ is the sum of the
squares of the matrix entries. A nonnegative combination of sums of squares is
nonnegative, and it vanishes only when every block with $y_\lambda > 0$ vanishes.
Positivity of the whole form is thus equivalent to nonnegativity of the weights, and
the degeneracy locus is exactly the set of blocks the trace kills.

For $H_3(q)$ at the Markov parameter $z = q^3/(q^2+1)$, the weights of $(3)$ and $(2,1)$ are strictly positive for $q > 0$ while the weight of $(1^{3})$ vanishes identically, so $S$ acquires a one-dimensional kernel and nothing else: signature $(5,0,1)$.

That kernel is the row cap seen through the pairing. Quotienting by
it leaves a genuine inner product, which is what a Rieffel Lipschitz seminorm
requires.

## The star is what makes the form positive

Positivity is a statement about the *star* pairing and about no other. The Hecke star
sends the basis element of a word to the basis element of its inverse, which on the
normal-form basis swaps $L_+ \leftrightarrow L_-$ and fixes the remaining four
vectors. That single swap flips the sign of the one antisymmetric direction in the
mixed-symmetry block, and the sign it flips is the whole difference between the two
pairings. No signature
claim about the Markov--Gram form is meaningful until the pairing is named.

**Archimedean specialisation.** What follows sits on the archimedean side of the
algebraic→archimedean wall: it invokes real- or complex-analytic constructs --- real-valued
physical observables, real-analytic bounds, transcendental constants, or numerical
evaluation at the aether deformation parameter $q_0$. Any generic categorical or
$q$-deformation identities it draws on remain valid over an abstract coefficient ring;
only their archimedean realisation is specialised here. At $q_0$ for $z = q^3/(q^2+1)$, the star form has
eigenvalues $0$, $0.752702$ (threefold) and $4.230339$. The repeated magnitude
is $\mu_+ = 0.75270211325196540159$, the $T = 1$ isospin projector
scalar, and the single zero eigenvalue is the $(1^{3})$ block.
