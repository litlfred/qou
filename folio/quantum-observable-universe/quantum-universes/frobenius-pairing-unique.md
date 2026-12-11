The Frobenius pairing is canonical up to overall scale. Let $(\mathbf{C}, A, \tau)$ be a [quantum universe](#def:quantum-universe) such that the $R$-algebra $B := \tau(A)$ is finitely generated projective as an $R$-module and **central**: the structure map $R \to Z(B)$, $r \mapsto r \cdot 1_B$, is an isomorphism, so $Z(B) = R \cdot 1_B$. Call a Frobenius form $\int_A \colon A \to \mathbf{1}$ **non-degenerate** when, for $\lambda := \tau(\int_A) \colon B \to R$, the map $B \to B^{*}$, $a \mapsto \lambda(a\,\cdot\,)$, is an isomorphism, and **symmetric** when $\lambda(xy) = \lambda(yx)$. Any two non-degenerate symmetric Frobenius forms $\int_A^{(1)}, \int_A^{(2)}$ differ, after $\tau$, by an invertible scalar:

$$
  \tau\Bigl(\int_A^{(2)}\Bigr) \;=\; c \, \tau\Bigl(\int_A^{(1)}\Bigr)
  \qquad\text{for some } c \in R^{\times}.
$$

If moreover $\tau$ is faithful on morphisms $A \to \mathbf{1}$ (as it is on the observable quotient $\mathbf{C}_\tau$), then $\int_A^{(2)} = c \int_A^{(1)}$ with $c \in \mathrm{Aut}_{\mathbf{C}}(\mathbf{1}) \cong R^{\times}$, and the induced [Frobenius pairings](#def:frobenius-pairing) $\langle \cdot, \cdot \rangle_i = \int_A^{(i)} \circ \mu$ differ by the same scalar.

Neither hypothesis can be dropped: for $B = M_n(R)$ the forms $x \mapsto \mathrm{tr}(a x)$ with $a$ invertible and non-scalar are non-degenerate, non-symmetric, and not proportional to $\mathrm{tr}$; and for $B = R \times R$ with $2 \in R^{\times}$ the symmetric forms $(x, y) \mapsto x + y$ and $(x, y) \mapsto x + 2y$ are not proportional.
