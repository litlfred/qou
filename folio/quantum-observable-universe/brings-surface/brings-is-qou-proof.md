*Item (1).*
The quantised coordinate ring $A = \mathcal{O}_q(\mathrm{SU}(2))$ is a
Hopf algebra over $R[q, q^{-1}]$ with antipode $S$, counit $\varepsilon$,
and the Haar state $h_q \colon A \to R$ furnishing a non-degenerate
Nakayama-twisted Frobenius form $\int_A = h_q$ with $h_q(ab) = h_q(b\,\nu(a))$
and bimodule self-duality $A^{\vee} \cong {}_1 A_\nu$ (non-degeneracy follows
from the faithfulness of the Haar state for compact quantum groups, while
categorical traces on representations remain untwisted via the ribbon element).  The category
$\mathbf{C} = \mathrm{Rep}(\mathrm{SU}_q(2))$ is $R$-linear, rigid
monoidal (duals given by contragredient representations), and the forgetful
functor $\tau \colon \mathbf{C} \to R\text{-}\mathrm{Mod}$ is exact,
faithful, and monoidal.  The Woronowicz left-covariant $3D$ differential
calculus \cite{woronowicz1987-twisted-su2}
$\Omega^1(A) = \ker(\varepsilon) / \ker(\varepsilon)^2$ is a
$3$-dimensional $A$-bimodule in $\mathbf{C}$, providing the differential
calculus axiom; the left-covariant (not bi-covariant) $3D$
calculus of \cite{woronowicz1987-twisted-su2} is used throughout.

*Item (2).*
The adjoint object of $\mathbf{C}$ is $\mathrm{Ad}(A) \cong V_1$, the simple
object of spin $1$ and dimension $3$
([spin labels](#prop:spin-labels)).  The quantum Casimir acts on $V_j$ by
$[j]_q[j+1]_q$, so its eigenvalues on $V_0 = \mathbf{1}$ and on $V_1$ differ by
$[1]_q[2]_q - [0]_q[1]_q = [2]_q = q + q^{-1}$.  This difference is a unit
whenever $q + q^{-1}$ is invertible; at $q = 1$ it equals $2$, a unit since
$30 \in R^{\times}$.  An intertwiner
$\mathbf{1} \to V_1$ commutes with the Casimir, hence is annihilated by this
difference, and therefore vanishes.  Thus
$\mathrm{Hom}(\mathbf{1}, \mathrm{Ad}(A)) = 0$.  (The full adjoint coaction of
$A$ on itself, by contrast, decomposes as
$\bigoplus_j \mathrm{End}(V_j)$ and contains one trivial summand for each
$j$; the observability condition concerns the adjoint object $V_1$, not this
coaction.)

*Item (3).*
By [jet prolongation](#prop:jet-prolongation), each first-order jet space
$J^1(A_n)$ is a split infinitesimal algebra extension of $A_n$ inside the
tangent prolongation $T(A_n)$ (rather than a Frobenius--Hopf bialgebra),
generating the :refterm[brane]{#brane} tower $\{A_n\}$.  Each transition
$A_n \hookrightarrow A_{n+1}$ gives a central extension of gerbes banded by
the centre $\mathcal{B} = Z(\mathrm{Aut}(A_n))$.  The obstruction class
$\kappa_n \in H^2(\mathcal{S}, \mathcal{B})$ exists by the standard gerbe
classification theorem, verifying the :refterm[Quantum lifting condition]{#yekutieli-lifting-condition}
([quantum lifting](#prop:yekutieli-lifting)).

*Item (4).*
The categorical Euler characteristic equals $-6$ on :refterm[Bring's surface]{#brings-surface}
by ([Bring Euler-characteristic computation](#lem:brings-euler-characteristic)).

*Item (5).*
A covering $\pi \colon \Sigma_4 \to \mathbb{P}(V) \cong \mathbb{P}^1$ of
degree $4$ from the genus-$4$ source has total ramification
$R_{\mathrm{tot}} = 14$ by
([Riemann--Hurwitz for $\Sigma_4 \to \mathbb{P}(V)$](#lem:brings-riemann-hurwitz));
the distribution of this ramification over $6$ branch points is the
hypothesis of that lemma, compatible with two branch points of ramification contribution $3$ and four of contribution $2$, since $2 \cdot 3 + 4 \cdot 2 = 14$.
$\square$
