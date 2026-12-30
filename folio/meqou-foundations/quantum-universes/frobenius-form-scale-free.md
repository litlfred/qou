Let $F$ be a commutative ring and $\mathbf{C}$ an $F$-linear monoidal category whose tensor product is $F$-linear in each variable. Let $A$ be an object with a multiplication $\mu \colon A \otimes A \to A$, a form $\varphi \colon A \to \emptystrand$ and a coevaluation $\tilde{\eta} \colon \emptystrand \to A \otimes A$, and let $s \in F$ be a unit.

1. If the pairing $\varphi \circ \mu$ and $\tilde{\eta}$ satisfy the left [snake identity](#def:snake-identity) of the [Frobenius pairing](#def:frobenius-pairing), so do $(s\varphi) \circ \mu$ and $s^{-1}\tilde{\eta}$; the same holds for the right snake identity.
2. For every $x \colon \emptystrand \to A$ and every $t \in F$, $(t\varphi) \circ x = t\,(\varphi \circ x)$.
3. For every $f \colon A \to A$, the closed composite $\varphi \circ \mu \circ (f \otimes \mathrm{id}_A) \circ \tilde{\eta} \colon \emptystrand \to \emptystrand$ is unchanged when $\varphi$ is replaced by $s\varphi$ and $\tilde{\eta}$ by $s^{-1}\tilde{\eta}$.

So the snake identities do not fix the scale of the Frobenius form: the value of the pairing on an open state, part 2, scales with the choice, while the closed loop of part 3, the trace that the coevaluation and the form compute together, does not.
