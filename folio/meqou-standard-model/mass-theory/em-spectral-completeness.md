**Setup (commutative ring of coefficients).**
Throughout, the categorical structure is $R$-enriched over

$$
  R \;=\; \mathbb{Z}\bigl[q^{\pm 1/2},\, (q - q^{-1})^{-1}\bigr].
$$

Let $(\mathbf{C}, A, \tau)$ be a rigid :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category}
$R$-enriched with self-dual :refterm[fundamental object]{#meqou-foundations:fundamental-object} $A$ of categorical
dimension $\dim_q A = [2]_q \in R$, and $\tau \colon \mathbf{C} \to
R\text{-mod}$ the fibre functor.

**Theorem (two-strand spectral completeness).**
*Assume that the Frobenius $R$-algebra $E := \mathrm{End}_{\mathbf{C}}(A \otimes A)$
is freely generated as a rank-$2$ $R$-module by $\{\mathrm{id}_{A \otimes A},\, c_{A,A}\}$, and that the
braiding satisfies the unimodular square-root Hecke relation
$(c_{A,A} - q^{1/2})(c_{A,A} + q^{-1/2}) = 0$. Put*
$$
  e_+ \;:=\; \frac{c_{A,A} + q^{-1/2}\,\mathrm{id}}{q^{1/2} + q^{-1/2}},
  \qquad
  e_- \;:=\; \frac{q^{1/2}\,\mathrm{id} - c_{A,A}}{q^{1/2} + q^{-1/2}} .
$$
*Then:*

1. *$e_+$ and $e_-$ are non-zero central idempotents of $E$ with
   $e_+ + e_- = \mathrm{id}_{A \otimes A}$ and $e_+ \cdot e_- = 0$, and they are the
   only such pair: if $f, g \in E$ are non-zero with $f + g = \mathrm{id}_{A \otimes A}$
   and $f g = 0$, then $\{f, g\} = \{e_+, e_-\}$.*
2. *Each corner is of rank one: $e_\pm\, E\, e_\pm = R\, e_\pm$. Where $\mathbf{C}$
   splits idempotents, $A \otimes A \cong V_+ \oplus V_-$ with $V_\pm$ the image of
   $e_\pm$, and $\mathrm{End}_{\mathbf{C}}(V_\pm) \cong R$.*
3. *The braiding decomposes as*
   $$
     c_{A,A} \;=\; q^{1/2}\, e_+ \;-\; q^{-1/2}\, e_-,
   $$
   *and $\{q^{1/2},\, -q^{-1/2}\}$ are exactly the eigenvalues of $c_{A,A}$ on $E$:
   for $\mu \in R$ there is a non-zero $x \in E$ with $c_{A,A}\, x = \mu\, x$ if and
   only if $\mu = q^{1/2}$ or $\mu = -q^{-1/2}$.*
4. *(Trace completeness.) The categorical trace adds over the splitting,
   $\mathrm{tr}_q(e_+) + \mathrm{tr}_q(e_-) = \mathrm{tr}_q(\mathrm{id}_{A \otimes A})
   = [2]_q^{\,2}$, and $[3]_q + 1 = [2]_q^{\,2}$. Hence the normalised traces
   $w_\pm := \mathrm{tr}_q(e_\pm) / [2]_q^{\,2}$ (in the fraction field of $R$) satisfy $w_+ + w_- = 1$, and
   $\mathrm{tr}_q(e_-) = 1$ holds exactly when $\mathrm{tr}_q(e_+) = [3]_q$.*

The identification of $V_-$ with the unit object, and the integer-power Hecke
normalisation, are discussed in
[the singlet remark](#meqou-geometry-and-mass:rem:two-strand-singlet-unit-trace).
