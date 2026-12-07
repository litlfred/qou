**Proof.** The proposition joins two decompositions, and only one of them is a
theorem about torus links. The number of components of $T(2,n)$ is a parity
fact, proved below. The identification of one component with $\alpha_V \neq 0$
and two components with $\alpha_V = 0$ is the proposition's reading of the
vertical projection, and the proof states exactly where it rests on that
reading.

*Components.* $T(2,n)$ is the closure of $\sigma_1^n \in B_2$. The permutation
of $\sigma_1^n$ is the transposition of the two strands raised to the power
$n$: the transposition for $n$ odd and the identity for $n$ even. The components
of a braid closure are the cycles of its permutation, so $T(2,n)$ has one
component for $n$ odd and two for $n$ even. Equivalently, the number of
components is $\gcd(2,n)$.

*Even $n$.* Each component is the closure of one strand. With the antiparallel
orientation fixed in the statement, the two components traverse the Reeb
direction in opposite senses, so if $\pi_V$ is additive over components and
odd under reversal of orientation, the two vertical projections cancel and
$\pi_V = 0$. Both properties of $\pi_V$ are inputs of the reading; with the
parallel orientation of the standard torus link the projections would add.

*Odd $n$.* There is one component, so there is nothing to cancel. That its
vertical projection is nonzero, $\pi_V(\alpha) \neq 0$, is not derived here; it
is the content of the reading, not a consequence of the component count.

So the parity statement, odd $n$ for one component and even $n$ for two, is
proved, and the matching with $\alpha_V \neq 0$ and $\alpha_V = 0$ holds in the
even case under the two stated properties of $\pi_V$ and is assumed in the odd
case. The spin--statistics reading of the two cases is interpretation and is
not part of the proof. The Lean sibling checks only the arithmetic
$\gcd(2,n) = 1 \iff n$ odd. $\square$
