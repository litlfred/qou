The argument uses one property of a factorisation: a function that factors through a map is constant on the fibres of that map. The two $pn$ channels lie in one fibre of $\mathrm{content}$, so any binding that factors through content must give them the same value. The observed pattern gives them values of opposite sign, so no factorisation can reproduce it.

**The premise from the pattern.** The pattern to be reproduced assigns positive binding to the spin-triplet $pn$ channel, which is bound, and non-positive binding to the spin-singlet $pn$ channel, which is unbound. Only these two signs enter the argument; no magnitude is used.

**The contradiction.** Both channels contain one proton and one neutron, so $\mathrm{content}(pn\,{}^3S_1) = \mathrm{content}(pn\,{}^1S_0)$. If $B = \tilde B \circ \mathrm{content}$, then

$$
  B(pn\,{}^3S_1) = \tilde B\bigl(\mathrm{content}(pn\,{}^3S_1)\bigr) = \tilde B\bigl(\mathrm{content}(pn\,{}^1S_0)\bigr) = B(pn\,{}^1S_0).
$$

The premise says the left side is positive and the right side is at most zero, which is impossible for a single value in an ordered field. Hence no $\tilde B$ exists.

**Why the conclusion covers every variant.** Nothing in the argument used a property of $\tilde B$: its form, its parameters such as per-species multiplicities $m_{pp}$, $m_{nn}$, $m_{pn}$, and any refinement of it are all functions on the set of contents, and every such function is constant on the fibre that contains both $pn$ channels. The obstruction is therefore a property of the hypothesis class. A binding that reads a further label of the pair, such as the isospin $T$ that separates the two channels ([the isospin ordering](#prop:isospin-singlet-binds-more)), does not factor through content and is not affected.
