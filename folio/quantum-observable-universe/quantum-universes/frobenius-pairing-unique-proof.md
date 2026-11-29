Uniqueness is Schur's lemma applied to $\mathrm{Hom}_{\mathbf{C}}(A, \mathbf{1})$.
The unit object is simple, since $\mathrm{End}_{\mathbf{C}}(\mathbf{1}) \cong R$
([quantum universe](#def:quantum-universe)), and $A$ is simple by hypothesis.
A non-degenerate Frobenius form $\int_A^{(i)} \colon A \to \mathbf{1}$ is
non-zero, so by Schur's lemma it is an isomorphism.  Set
$c := \int_A^{(2)} \circ \bigl(\int_A^{(1)}\bigr)^{-1} \in \mathrm{End}_{\mathbf{C}}(\mathbf{1})$.
It is a composite of isomorphisms, hence $c \in \mathrm{Aut}_{\mathbf{C}}(\mathbf{1})$,
and $\int_A^{(2)} = c \circ \int_A^{(1)} = c \int_A^{(1)}$.  Composing with
$\mu$ gives $\int_A^{(2)} \circ \mu = c \cdot \int_A^{(1)} \circ \mu$, so the
induced Frobenius pairings differ by the same scalar.  No dual object of
$A$ is used: a quantum universe is not assumed rigid, and the argument
takes place entirely in $\mathrm{Hom}_{\mathbf{C}}(A, \mathbf{1})$.  $\square$
