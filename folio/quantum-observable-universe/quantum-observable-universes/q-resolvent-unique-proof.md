**Proof.** A right inverse of an element that already has a two-sided inverse is forced to be that inverse: compose it on the left with the two-sided inverse and associativity does the rest. Only composition and the identity are used, so the argument runs in any monoid, here $\mathrm{End}_{\mathbf{C}}(A)$ under composition.

*Existence.* By hypothesis $s + \widehat{\Delta_q}$ has a two-sided inverse, which is $R_q(s)$ by the definition of the [$q$-resolvent](#def:q-resolvent). In particular $(s + \widehat{\Delta_q}) \circ R_q(s) = \mathrm{id}$, so $R_q(s)$ satisfies the condition.

*Uniqueness.* Let $R$ be any morphism with $(s + \widehat{\Delta_q}) \circ R = \mathrm{id}$. Insert $\mathrm{id} = R_q(s) \circ (s + \widehat{\Delta_q})$, the other half of two-sidedness, in front of $R$ and regroup:

$$
  R = \bigl(R_q(s) \circ (s + \widehat{\Delta_q})\bigr) \circ R = R_q(s) \circ \bigl((s + \widehat{\Delta_q}) \circ R\bigr) = R_q(s).
$$

The left inverse property of $R_q(s)$ is what makes this work; without invertibility of $s + \widehat{\Delta_q}$ a right inverse need not be unique.

In Lean, `q_resolvent_unique` is the displayed computation and `q_resolvent_existsUnique` packages existence and uniqueness for a unit of a monoid. $\square$
