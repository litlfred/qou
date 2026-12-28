*Let $T_w^{*} = T_{w^{-1}}$ be the Hecke star and let*

$$
  S_{ij} \;=\; \mathrm{tr}_M\!\bigl(b_i\,b_j^{*}\bigr)
$$

*be the Gram matrix of the Markov trace on the normal-form basis
$b \in \{\gamma,\, \sigma_0,\, \sigma_1,\, L_+,\, L_-,\, e^{-}\}$ of $H_3(q)$, with
$h = q - q^{-1}$, over an ordered commutative ring. At the Markov parameter
$z = q^3/(q^2+1)$, $S$ is positive semidefinite, and $x^{\mathsf T} S x = 0$ exactly
when $x$ is a multiple of the $q$-antisymmetriser $(-q^3, q^2, q^2, -q, -q, 1)$.*

*More generally, let $A$ be an algebra with an anti-involution $a \mapsto a^*$, let
$\varphi : A \to \bigoplus_\lambda M_{d_\lambda}(R)$ be an algebra map with
$\varphi_\lambda(a^*) = \varphi_\lambda(a)^{\mathsf T}$, and let
$\mathrm{tr}(a) = \sum_\lambda y_\lambda\,\mathrm{tr}\,\varphi_\lambda(a)$ with every
$y_\lambda \ge 0$. Then $\mathrm{tr}(a a^*) \ge 0$, with equality exactly when
$\varphi_\lambda(a) = 0$ for every $\lambda$ with $y_\lambda > 0$.*

**Positivity is a block computation, not a measurement**

$H_3(q)$ maps to matrix algebras, one per partition (an isomorphism when $[2]_q$ and
$[3]_q$ are units), and the Markov trace is the sum over $\lambda$ of $y_\lambda$ times the
matrix trace on the block of $\lambda$.
The star form therefore splits as

$$
  \mathrm{tr}_M(a\,a^{*}) \;=\; \sum_{\lambda \vdash 3} y_\lambda \cdot
  \mathrm{tr}\!\bigl(A_\lambda A_\lambda^{*}\bigr),
$$

and in an orthonormal basis of the block $M_d$ the trace $\mathrm{tr}(AA^{*})$ is the sum of the
squares of the matrix entries. No square root is needed: in the seminormal basis of $(2,1)$ the star
is the adjoint for the diagonal form $\mathrm{diag}(1, 1 - [2]_q^{-2})$, whose entries are positive, and
the trace is a sum of squares: the diagonal entries of the matrix of $a$ with weight $1$, and
the upper right entries of the matrices of $a$ and of $a^*$ with weight $1 - [2]_q^{-2}$. A nonnegative combination of sums of squares is
nonnegative, and it vanishes only when every block with $y_\lambda > 0$ vanishes.
This is the second statement. At $z = q^3/(q^2+1)$ the [three-strand weights](#prop:h3-markov-wenzl-weights) of $(3)$ and $(2,1)$
are positive and the weight of $(1^3)$ is zero, and the one-dimensional kernel of the
first statement is that block: the antisymmetriser spans the sign representation.
The signature of $S$ is $(5,0,1)$: in six independent coordinates the form has five positive
weights and one weight zero.

That kernel is the row cap seen through the pairing. Quotienting by
it leaves a genuine inner product, which is what a Rieffel Lipschitz seminorm
requires.

**The star is what makes the form positive**

Positivity is a statement about the *star* pairing and about no other. The Hecke star
sends the basis element of a word to the basis element of its inverse, which on the
normal-form basis swaps $L_+ \leftrightarrow L_-$ and fixes the remaining four
vectors. That single swap flips the sign of the one antisymmetric direction in the
mixed-symmetry block, and the sign it flips is the whole difference between the two
pairings. No signature claim about the Markov--Gram form is meaningful until the
pairing is named. The spectra of both pairings, and their values at $q_0$, are in
[the Gram spectra remark](#rem:frobenius-gram-matrix-spectra).
