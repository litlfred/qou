Let $F$ be a commutative ring and $\mathbf{C}$ an $F$-linear monoidal category whose tensor product is $F$-linear in each variable. Let $A$ be an object with a multiplication $\mu \colon A \otimes A \to A$, a form $\lambda \colon A \to \mathbf{1}$ and a coevaluation $\tilde{\eta} \colon \mathbf{1} \to A \otimes A$, and let $s \in F$ be a unit.

1. If the pairing $\lambda \circ \mu$ and $\tilde{\eta}$ satisfy the left [snake identity](#def:snake-identity) of the [Frobenius pairing](#def:frobenius-pairing), so do $(s\lambda) \circ \mu$ and $s^{-1}\tilde{\eta}$; the same holds for the right snake identity.
2. For every $x \colon \mathbf{1} \to A$ and every $s \in F$, $(s\lambda) \circ x = s\,(\lambda \circ x)$.
3. For every $f \colon A \to A$, the closed composite $\lambda \circ \mu \circ (f \otimes \mathrm{id}_A) \circ \tilde{\eta} \colon \mathbf{1} \to \mathbf{1}$ is unchanged when $\lambda$ is replaced by $s\lambda$ and $\tilde{\eta}$ by $s^{-1}\tilde{\eta}$.

So the snake identities fix the Frobenius form only up to a unit: the value of the pairing on an open state, part 2, scales with the choice, while the closed loop of part 3, the trace that the coevaluation and the form compute together, does not.
