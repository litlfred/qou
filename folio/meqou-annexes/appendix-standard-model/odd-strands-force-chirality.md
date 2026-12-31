Label a state of $n$ strands by the subset $S \subseteq \{0,\dots,n-1\}$ it
carries, take matter to be the even part ($|S|$ even), and let the conjugate of $S$ be its
complement $S^c$, so that $y_{S^c} = -y_S$ for every traceless diagonal charge $y$. Then:

1. $|S^c|$ is even exactly when $|S|$ and $n$ have the same parity;
2. if $n$ is even, every matter state's conjugate is matter; if $n$ is odd, no matter state's
   conjugate is matter;
3. the matter part equals its conjugate exactly when $n$ is even;
4. if $n$ is even, $\sum_{|S| \text{ even}} f(y_S) = \sum_{|S| \text{ even}} f(-y_S)$ for every
   $f$, so, for charges in a ring with no additive torsion such as $\mathbb{Q}$, every odd
   moment of the charges, the cubic anomaly included, vanishes with no
   cancellation condition: the matter is vector-like.

So chiral matter (no matter state whose conjugate is also matter) is equivalent to an odd
number of strands. The oddness used in
[the even-strand generation proposition](even-strand-generation.md) follows from chirality and is
not a separate input.

**Proof.** $|S^c| = n - |S|$, which gives 1. Item 2 follows from 1, and 3 from 2 together
with the test state $S = \varnothing$, whose conjugate has $n$ strands. For 4, reindex the
sum by $S \mapsto S^c$ using 3 and $y_{S^c} = -y_S$. Items 1--3 and the symmetry in 4 hold for every $n$, with charges in any commutative ring.
The vanishing of odd moments needs one more step: the symmetry gives $\sum y_S^k = -\sum y_S^k$
for odd $k$, so it needs the charge ring to have no additive torsion ($m\,x = 0$ only for $m = 0$ or
$x = 0$), as $\mathbb{Q}$ has; in characteristic $2$ it gives nothing.

**What stays open.** Why matter is the even part rather than the odd part (the chirality
sign), and why $n = 5$ rather than another odd number. A single charge such as the
electric charge can still have a symmetric spectrum on chiral matter; chirality here is a
statement about states, not about one charge.

*Volume 0 core:* Standard Model specialization of Volume 0 [chiral even-exterior space forces an odd strand count](#meqou-foundations:prop:odd-rank-exterior-chirality) (interpreting the even exterior space as chiral matter and diagonal trace-zero gradings as charges).
