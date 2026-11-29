**Proof sketch.** The argument does not derive $\mathrm{Hom}(\mathbf{1}, \mathrm{Ad}(A)) = 0$ from non-degeneracy of the Frobenius pairing, as the statement asserts, but from $\mathrm{SU}(2)$ emergence and Schur's lemma; nor does it show that $\sigma$ is an involution, since the cited lemma supplies the involution $2\sigma(\rho)$ of $V$ rather than an involution built from $\sigma \colon \mathbb{P}(V) \hookrightarrow \mathrm{Ad}(A)$.

*(1) Self-duality.*
The Frobenius isomorphism $A \cong A^{\vee}$ sends
$a \mapsto \int_A \circ \mu(a \otimes -)$, which is non-degenerate by
the Frobenius--Hopf axiom.

*(2) The orbit embedding.*
By
([rank-1 projectors as a coadjoint orbit](#lem:fai-projector-coadjoint-orbit)),
the traceless components of rank-$1$ projectors give an involution
$2\sigma(\rho)$ in $\mathrm{End}(V)$ and identify
$\mathbb{P}(V) \cong G/T$ with a closed coadjoint orbit in
$\mathrm{Ad}(A)$.

*(3) Observability.*
Suppose there exists a non-zero morphism
$f \colon \mathbf{1} \to \mathrm{Ad}(A)$.  Such a morphism would
represent a $G$-invariant element in the adjoint representation.
By the $\mathrm{SU}(2)$ emergence theorem
([$\mathrm{SU}(2)$ emergence](#thm:su2-emergence)), the reconstructed
gauge group is $G \cong \mathrm{SU}(2)$, and $\mathrm{Ad}(A)$ carries
the irreducible adjoint representation $\mathfrak{su}(2)$
(dimension $3$).  By Schur's lemma, the only intertwining morphism
from the trivial representation $\mathbf{1}$ to an irreducible
non-trivial representation is the zero morphism.  Therefore
$f = 0$, contradicting the assumption.

Hence $\mathrm{Hom}(\mathbf{1}, \mathrm{Ad}(A)) = 0$: there is no
non-trivial invariant section of the adjoint bundle.
$\square$
