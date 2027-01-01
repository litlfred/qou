An ordering puts a different strand at each place. Exchanging two hydrogens renames strands, so it always produces a different ordering, while a $\Phi_1$ that treats the hydrogens alike cannot see the difference.

**No ordering is fixed.** An ordering is a bijection $\pi$ from the 26 places to the 26 strands. Exchanging two hydrogens is a permutation $s$ of the strands, and it turns $\pi$ into $s \circ \pi$. Suppose $s \circ \pi = \pi$. Every strand $x$ is $\pi(i)$ for some place $i$, so $s(x) = s(\pi(i)) = \pi(i) = x$. Then $s$ is the identity, but it moves the strands of the two hydrogens.

**No strict minimum.** Suppose $\pi$ were a strict minimum, with $\Phi_1(\pi) < \Phi_1(\pi')$ for every $\pi' \neq \pi$. Take $\pi' = s \circ \pi$, which differs from $\pi$. By hypothesis $\Phi_1(\pi') = \Phi_1(\pi)$, a contradiction. So minimisers come in families that an exchange of hydrogens permutes, and no one of them is preferred.

**Distances on a line.** Let $x \neq y$ and $w$ be positions with $|x - y| = |y - w| = |x - w|$. The first equality gives $x - y = \pm(y - w)$. If $x - y = -(y - w)$, then $w = x$, and the third distance is $0$. If $x - y = y - w$, then $x - w = 2(x - y)$, so $|x - w| = 2|x - y|$, which equals $|x - y|$ only when $x = y$. Neither is possible.

**The total.** A sum of four equal terms is four times one of them. $\qquad\blacksquare$
