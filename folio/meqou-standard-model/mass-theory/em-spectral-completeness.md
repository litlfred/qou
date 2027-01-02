**Setup.**
Let $R$ be an integral domain in which $q$ and $[2]_q = q + q^{-1}$ are units. Let
$\mathbf{C}$ be an $R$-linear
:refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category} and $A$ an
object of $\mathbf{C}$ with braiding $c_{A,A}$. For item 4, assume also that $\mathbf{C}$
is pivotal with $\mathrm{End}_{\mathbf{C}}(\emptystrand) = R$, so that the categorical
trace $\mathrm{tr}_q$ has values in $R$, and that $\dim_q A = [2]_q$.

**Theorem (two-strand spectral completeness).**
*Assume that $E := \mathrm{End}_{\mathbf{C}}(A \otimes A)$ is a free $R$-module with basis
$\{\mathrm{id}_{A \otimes A},\, c_{A,A}\}$, and that there is a unit $u$ of $R$ such that the
rescaled braiding $c := u\,c_{A,A}$ satisfies the Hecke relation
$(c - q)(c + q^{-1}) = 0$. Put*
$$
  e_+ \;:=\; \frac{c + q^{-1}\,\mathrm{id}}{[2]_q},
  \qquad
  e_- \;:=\; \frac{q\,\mathrm{id} - c}{[2]_q} .
$$
*Then:*

1. *$e_+$ and $e_-$ are non-zero central idempotents of $E$ with
   $e_+ + e_- = \mathrm{id}_{A \otimes A}$ and $e_+ \cdot e_- = 0$, and they are the
   only such pair: if $f, g \in E$ are non-zero with $f + g = \mathrm{id}_{A \otimes A}$
   and $f g = 0$, then $\{f, g\} = \{e_+, e_-\}$.*
2. *Each corner is of rank one: $e_\pm\, E\, e_\pm = R\, e_\pm$. Where $\mathbf{C}$
   splits idempotents, $A \otimes A \cong V_+ \oplus V_-$ with $V_\pm$ the image of
   $e_\pm$, and $\mathrm{End}_{\mathbf{C}}(V_\pm) \cong R$.*
3. *The rescaled braiding decomposes as*
   $$
     c \;=\; q\, e_+ \;-\; q^{-1}\, e_-,
   $$
   *and $\{q,\, -q^{-1}\}$ are exactly the eigenvalues of $c$ on $E$:
   for $\mu \in R$ there is a non-zero $x \in E$ with $c\, x = \mu\, x$ if and
   only if $\mu = q$ or $\mu = -q^{-1}$. The eigenvalues of the braiding $c_{A,A}$ itself
   are $u^{-1} q$ and $-u^{-1} q^{-1}$.*
4. *(Trace completeness.) The categorical trace adds over the splitting,
   $\mathrm{tr}_q(e_+) + \mathrm{tr}_q(e_-) = \mathrm{tr}_q(\mathrm{id}_{A \otimes A})
   = [2]_q^{\,2}$, and $[3]_q + 1 = [2]_q^{\,2}$. Hence the normalised traces
   $w_\pm := \mathrm{tr}_q(e_\pm) / [2]_q^{\,2}$ satisfy $w_+ + w_- = 1$, and
   $\mathrm{tr}_q(e_-) = 1$ holds exactly when $\mathrm{tr}_q(e_+) = [3]_q$.*

Which of the two summands is the unit object, and which units $u$ occur, is discussed in
[the singlet remark](#meqou-geometry-and-mass:rem:two-strand-singlet-unit-trace).
