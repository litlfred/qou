**Setup (commutative ring of coefficients).**
Throughout, the categorical structure is $R$-enriched over

$$
  R \;=\; \mathbb{Z}\bigl[q^{\pm 1/2},\, (q - q^{-1})^{-1}\bigr].
$$

Let $(\mathbf{C}, A, \tau)$ be a rigid :refterm[braided monoidal category]{#braided-monoidal-category}
$R$-enriched with self-dual :refterm[fundamental object]{#fundamental-object} $A$ of categorical
dimension $\dim_q A = [2]_q \in R$, and $\tau \colon \mathbf{C} \to
R\text{-mod}$ the fibre functor.

**Theorem (two-strand spectral completeness).**
*The Frobenius $R$-algebra $E := \mathrm{End}_{\mathbf{C}}(A \otimes A)$
is a free $R$-module of rank $2$ with the following structure.*

1. *There exist exactly two non-zero central idempotents
   $e_+, e_- \in E$ with $e_+ + e_- = \mathrm{id}_{A \otimes A}$ and
   $e_+ \cdot e_- = 0$.*
2. *Each $e_\pm$ projects onto a simple summand:*
   $$
     A \otimes A \;\cong\; V_+ \oplus V_-,
     \qquad e_\pm A^{\otimes 2} = V_\pm.
   $$
   *The summand $V_-$ is canonically isomorphic to the unit object
   $\mathbf{1}$ — a singlet of $R$-rank one.*
3. *In the unimodular half-power normalisation $(c_{A,A} - q^{1/2})(c_{A,A} + q^{-1/2}) = 0$, the braiding decomposes as*
   $$
     c_{A,A} \;=\; q^{1/2}\, e_+ \;-\; q^{-1/2}\, e_-,
   $$
   *and $\{q^{1/2},\, -q^{-1/2}\}$ are the only eigenvalues of
   $c_{A,A}$ on $A \otimes A$. The integer-power Iwahori--Hecke relation $\sigma^2 = (q - q^{-1})\sigma + 1$, with eigenvalues $\{q,\, -q^{-1}\}$ and the same central idempotents $e_\pm$, is obtained from this one by the substitution $q^{1/2} \mapsto q$; no rescaling of $c_{A,A}$ produces it, since a rescaling preserves the eigenvalue ratio $-q$.*
4. *(Trace completeness.) With $\dim_q V_+ = [3]_q$ and $\dim_q V_- = 1$,
   the normalised categorical traces of the idempotents*
   $$
     w_\pm \;:=\; \frac{\mathrm{tr}_q(e_\pm)}{\mathrm{tr}_q(\mathrm{id}_{A \otimes A})}
     \;=\; \frac{\dim_q V_\pm}{[2]_q^{\,2}}
   $$
   *satisfy $w_+ + w_- = 1$, because $[3]_q + 1 = [2]_q^{\,2}$.*
