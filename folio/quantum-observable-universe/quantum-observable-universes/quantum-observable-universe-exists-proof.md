**Proof.** Existence is shown by the finite model of the statement, in which the axioms of a [quantum observable universe](#def:quantum-observable-universe) can be checked by hand: each one reduces to a computation with weights in $\mathbb{Z} \times \mathbb{Z}$. The quantum-group triple of the second remark is then compared with the axioms; it satisfies them on every finite piece, but not as a whole, and the comparison says where.

### A finite witness

With $q$ as in the statement, take for $\mathbf{C}$ the category of finite free $R$-modules graded by the weight lattice $\mathbb{Z} \times \mathbb{Z}$, the grading given by a complete family of orthogonal weight idempotents with finitely many nonzero, and weight-preserving $R$-linear maps, with the bilinear form $B\bigl((a_1, a_2), (b_1, b_2)\bigr) = a_1 b_1 - a_2 b_2$. The braiding multiplies the flip of two homogeneous vectors of weights $a$ and $b$ by $q^{B(a,b)}$, and the twist acts on weight $a$ by $q^{B(a,a)}$; this is the standard way to braid a category graded by an abelian group with a bicharacter \cite{kassel1995}. Each axiom is then a weight computation.

- *Fundamental object and volume constraint.* Let $V$ be the doublet with weights $(1,0)$ and $(-1,0)$. Its antisymmetric square has weight $(0,0)$, so it is the unit object, and the braiding acts on it by $-q^{-1}$. Since $q^2 \neq 1$, the braiding on $V \otimes V$ does not square to the identity, which is the chirality part of the axiom.
- *Haar object.* Let $A = \mathrm{End}(U) \cong M_2(R)$, the $2 \times 2$ matrices on a second doublet $U$ placed at weights $\pm(1,1)$. It is free of rank $4$, hence rigid, and its Frobenius pairing is non-degenerate. The antipode is the adjugate involution $\begin{pmatrix} a & b \\ c & d \end{pmatrix} \mapsto \begin{pmatrix} d & -b \\ -c & a \end{pmatrix}$, which squares to the identity.
- *Observability.* The reduced adjoint object sits in weights $\pm(2,2)$. A morphism from the unit picks out a vector of weight $(0,0)$, and there is none, so $\mathrm{Hom}(\mathbf{1}, \mathrm{Ad}(A)) = 0$.

The placement of $U$ on the null directions $\pm(1,1)$, where $B$ vanishes, is what lets the matrix algebra carry an involutive antipode compatible with the braiding, while the pairing $B\bigl((1,0),(2,2)\bigr) = 2$ keeps the adjoint object braiding non-trivially with $V$. This witness is checked in Lean with every step proved, and the four conditions it verifies are the ones the statement names; measurability is the subject of the first remark: if the adjoint object is realised as the adjoint bundle of a principal bundle, its Chern classes are those of the bundle, which vanish when $c_1 = c_2 = 0$ ([axiom 3](#lem:qou-exists-axiom-3)).

In Lean, `QuantumObservableUniverse.exists_instance` takes exactly the hypotheses of the statement and obtains the model from this construction (`nonempty_qFaithfulQOU`).

### The quantum-group triple of the second remark

The second remark names $\mathbf{C} = \mathbf{Rep}(U_q(\mathfrak{sl}_2))$, $A = \mathcal{O}_q(\mathrm{SU}(2))$ and the forgetful functor $\tau$ \cite{chari1994guide, kassel1995}. Each axiom has a counterpart here:

- *Haar integration.* By [axiom 1](#lem:qou-exists-axiom-1), the Haar state is faithful and gives a self-dual pairing on every finite truncation.
- *Observability.* By [axiom 2](#lem:qou-exists-axiom-2), the adjoint representation of $\mathfrak{sl}_2$ is simple and non-trivial, so it has no invariant vectors. The lemma is about that representation; the adjoint coaction of $\mathcal{O}_q(\mathrm{SU}(2))$ on itself does have invariants, the class functions.
- *Measurability.* By [axiom 3](#lem:qou-exists-axiom-3), if the realisation of the adjoint object is the adjoint bundle of the given principal bundle, then its Chern classes are those of the bundle, which vanish by the hypothesis $c_1 = c_2 = 0$.
- *Volume constraint.* By [axiom 4](#lem:qou-exists-axiom-4), the $q$-determinant identifies the antisymmetric square of the standard representation with the unit. Chirality needs $q^2 \neq 1$, which excludes $q = \pm 1$.

The obstruction is rigidity. $\mathcal{O}_q(\mathrm{SU}(2))$ is the direct sum over all spins of the blocks $\mathrm{End}(V_\lambda)^{\vee}$ \cite{woronowicz1988}, so it has infinite rank and admits no coevaluation. Each finite truncation is rigid and carries a non-degenerate Haar pairing, which is why the definition phrases the Haar condition on truncations; but $A$ itself is an ind-object of $\mathbf{C}$, not a dualisable object. So the quantum-group triple satisfies the axioms truncation by truncation, as the remark says, and the existence claim rests on the finite witness above.

### Non-uniqueness (background, not part of the statement)

Any triple equivalent to one of these, with Morita-equivalent category and Hopf-equivalent Haar object, is again a model. That models are unique up to such equivalence is Tannaka–Krein reconstruction \cite{woronowicz1988}, which is background here and not proved. $\square$
