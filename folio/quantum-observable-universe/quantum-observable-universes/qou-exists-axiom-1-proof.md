**Proof.** The whole argument is one move: to show that a non-zero $a$ is seen by the pairing, pair it with its own adjoint. Faithfulness says exactly that $h(a a^*)$ is non-zero, so $b = a^*$ is a witness. Everything else is bookkeeping about where $a^*$ lives.

*Trivial left radical on $A$.* Suppose $h(ab) = 0$ for every $b \in A$. Taking $b = a^*$ gives $h(a a^*) = 0$, and faithfulness forces $a = 0$. So the only element pairing to zero with everything is $0$.

*Trivial left radical on a $*$-closed $W$.* The same move works inside $W$, provided the witness $a^*$ is still available there. This is what $*$-closure buys: if $a \in W$ pairs to zero with every $b \in W$, then $a^* \in W$ is one of those $b$, so $h(a a^*) = 0$ and $a = 0$. Without $*$-closure the argument breaks, because the witness may lie outside $W$.

*Perfectness on a finite-dimensional $W$.* The pairing defines a linear map $W \to W^{\vee}$, $a \mapsto h(a\,\cdot\,)$, and a trivial left radical says this map is injective. When $W$ is finite-dimensional, $W$ and $W^{\vee}$ have the same dimension, so an injective linear map between them is an isomorphism. Finite dimension is needed here: on an infinite-dimensional space a pairing with trivial left radical gives an injection into the dual that is not onto, which is why the perfect pairing is asserted only on finite-dimensional truncations.

The first step is `radical_trivial`, the second `truncPairing_nondegenerate`, and the isomorphism of the third is `exists_axiom_1_frobenius`, Mathlib's passage from a non-degenerate bilinear form on a finite-dimensional space to its dual; `exists_axiom_1_holds` packages the first two. $\square$
