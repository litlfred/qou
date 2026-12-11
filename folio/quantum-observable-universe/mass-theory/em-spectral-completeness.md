**Setup (commutative ring of coefficients).**
Throughout, the categorical structure is $R$-enriched over the Laurent ring

$$
  R \;=\; \mathbb{Z}\bigl[q^{\pm 1}\bigr],
  \qquad
  [2]_q = q + q^{-1},
  \qquad
  [3]_q = q^{2} + 1 + q^{-2}.
$$

Only $[2]_q$ is ever inverted, and only where the idempotents themselves are
needed; we write $R' = R\bigl[[2]_q^{-1}\bigr]$ for that localisation. The
element $q - q^{-1}$ is not inverted.

Let $(\mathbf{C}, A, \tau)$ be a rigid :refterm[braided monoidal category]{#braided-monoidal-category}
$R$-enriched with self-dual :refterm[fundamental object]{#fundamental-object} $A$ and
$\tau \colon \mathbf{C} \to R\text{-mod}$ the fibre functor. The braiding
$c = c_{A,A}$ satisfies the Iwahori--Hecke relation
([eigenvalue extraction](#prop:braiding-eigenvalue-extraction))

$$
  c^{2} \;=\; (q - q^{-1})\, c \;+\; \mathrm{id}_{A \otimes A},
  \qquad\text{equivalently}\qquad
  (c - q)(c + q^{-1}) = 0 .
$$

The pivotal structure is the one twisted by the Frobenius--Schur sign of $A$,
so that the loop value is $\dim_q A = +[2]_q$ (not $-[2]_q$).

**Theorem (two-strand spectral completeness).**
*The Frobenius $R$-algebra $E := \mathrm{End}_{\mathbf{C}}(A \otimes A)$
is a free $R$-module of rank $2$, with basis $\mathrm{id}, c$, and the
following structure. Write $U := q\cdot\mathrm{id} - c$ for the unnormalised
Temperley--Lieb element.*

1. *(Idempotents.) Over $R'$ there exist exactly two non-zero central
   idempotents $e_+, e_- \in E \otimes_R R'$ with $e_+ + e_- = \mathrm{id}_{A \otimes A}$
   and $e_+ \cdot e_- = 0$, namely*
   $$
     e_- \;=\; [2]_q^{-1}\, U,
     \qquad
     e_+ \;=\; [2]_q^{-1}\,\bigl(c + q^{-1}\,\mathrm{id}\bigr).
   $$
   *Their cleared forms hold in $E$ itself:
   $[2]_q\, e_- = U$, $[2]_q\, e_+ = c + q^{-1}\,\mathrm{id}$,
   $U + (c + q^{-1}\,\mathrm{id}) = [2]_q\,\mathrm{id}$ and
   $U\,(c + q^{-1}\,\mathrm{id}) = 0$.*
2. *Each $e_\pm$ projects onto a simple summand:*
   $$
     A \otimes A \;\cong\; V_+ \oplus V_-,
     \qquad e_\pm A^{\otimes 2} = V_\pm.
   $$
   *The summand $V_-$ is canonically isomorphic to the unit object
   $\mathbf{1}$ — a singlet of $R'$-rank one.*
3. *(Braiding.) The eigenvalues of $c$ on $A \otimes A$ are exactly $q$ and
   $-q^{-1}$:*
   $$
     c\,(c + q^{-1}\,\mathrm{id}) = q\,(c + q^{-1}\,\mathrm{id}),
     \qquad
     c\,U = -q^{-1}\,U,
     \qquad
     U^{2} = [2]_q\, U ,
   $$
   *all in $E$ over $R$. Over $R'$ the braiding decomposes as
   $c = q\, e_+ - q^{-1}\, e_-$; in cleared form,
   $[2]_q\, c = q\,(c + q^{-1}\,\mathrm{id}) - q^{-1}\, U$.*
4. *(Trace completeness.) With $\dim_q V_+ = [3]_q$ and $\dim_q V_- = 1$, the
   normalised categorical traces $w_\pm := \mathrm{tr}_q(e_\pm)/\mathrm{tr}_q(\mathrm{id}_{A \otimes A})$
   satisfy, in cleared form,*
   $$
     [2]_q^{\,2}\; w_\pm \;=\; \dim_q V_\pm ,
   $$
   *and $w_+ + w_- = 1$, because $[3]_q + 1 = [2]_q^{\,2}$ holds in $\mathbb{Z}[q^{\pm 1}]$.*

**Remark (comparison with the Jones and Kauffman normalisations).**
Values quoted from the Jones polynomial and the Kauffman bracket use half
powers of $q$. Over $\mathbb{Z}[q^{\pm 1/2}]$, the parameter change
$q \mapsto q^{1/2}$ turns item 3 into the unimodular relation
$(c - q^{1/2})(c + q^{-1/2}) = 0$, with the same idempotents and
$c = q^{1/2}\, e_+ - q^{-1/2}\, e_-$. No rescaling $c \mapsto \lambda c$ by a
scalar connects the two forms: a rescaling keeps the ratio of the two
eigenvalues, which is $-q^{2}$ in item 3 and $-q$ after the parameter change.
The Kauffman bracket with variable $A_K$ and $A_K^{2} = q$ has braiding
$\sigma_K = A_K\,\mathrm{id} + A_K^{-1}\, e_K$ with $e_K = -U$ and loop value
$-A_K^{2} - A_K^{-2} = -[2]_q$; its eigenvalues are $A_K$ and $-A_K^{-3}$, so
$\sigma_K = A_K^{-1}\, c$, a writhe factor $A_K^{-1}$ per crossing, and the
sign of the loop value is the untwisted pivotal sign. The Jones variable is
$t = A_K^{-4} = q^{-2}$.
