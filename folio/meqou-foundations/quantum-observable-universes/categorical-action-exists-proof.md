The coevaluation is defined by what it does, not by a formula: it is the
element of $M \otimes M^\vee$ that stands for the identity map. Inserting
$\Phi$ turns it into the element that stands for $\Phi$, and evaluation reads
off the trace of whatever map an element stands for. So the composite is the
trace of $\Phi$, and no basis is ever chosen.

*Step 1: tensors as maps.* Write $\Psi \colon M^\vee \otimes M \to
\mathrm{End}_R(M)$, $f \otimes m \mapsto (x \mapsto f(x)\,m)$. After the swap,
$\mathrm{coev}_M(1)$ is the element $c$ with $\Psi(c) = \mathrm{id}_M$. It
exists and is unique because $\Psi$ is a bijection for finitely generated free
$M$.

*Step 2: insert $\Phi$.* Applying $\Phi$ to the $M$ factor commutes with the
swap, so $\mathrm{swap}\bigl((\Phi \otimes \mathrm{id})(\mathrm{coev}_M(1))\bigr)
= (\mathrm{id} \otimes \Phi)(c)$. On a pure tensor,
$\Psi\bigl(f \otimes \Phi(m)\bigr)(x) = f(x)\,\Phi(m) = \Phi\bigl(f(x)\,m\bigr)$,
so $\Psi\bigl((\mathrm{id} \otimes \Phi)(t)\bigr) = \Phi \circ \Psi(t)$ for every
$t$ by linearity. With $t = c$ this is $\Phi \circ \mathrm{id}_M = \Phi$.

*Step 3: evaluation is the trace.* For finitely generated free $M$ the module
trace satisfies $\mathrm{tr}_R(\Psi(t)) = \mathrm{ev}_M(t)$ for every $t$: on a
pure tensor both sides are $f(m)$, the trace of the rank-one map
$x \mapsto f(x)\,m$. Hence
$$
  \mathfrak{S}_\Phi = \mathrm{ev}_M\bigl((\mathrm{id} \otimes \Phi)(c)\bigr)
  = \mathrm{tr}_R\bigl(\Psi((\mathrm{id} \otimes \Phi)(c))\bigr)
  = \mathrm{tr}_R(\Phi).
$$

*The basis formula.* For a finite basis $(b_i)$ with dual basis $(b_i^\vee)$,
$\Psi\bigl(\sum_i b_i^\vee \otimes b_i\bigr)(x) = \sum_i b_i^\vee(x)\,b_i = x$,
so by uniqueness in Step 1, $\mathrm{coev}_M(1) = \sum_i b_i \otimes b_i^\vee$.
Unfolding the definitions with it, the composite is $\sum_i b_i^\vee(\Phi b_i)$, the sum of the diagonal
entries of the matrix of $\Phi$, which the theorem identifies with
$\mathrm{tr}_R(\Phi)$ for every basis. $\square$

The argument is the rigid-category picture read on a module: in a rigid
braided category the same composite is the definition of the categorical
trace, and the coevaluation is pinned down by the zig-zag identity, which is
Step 1's condition $\Psi(c) = \mathrm{id}_M$.
