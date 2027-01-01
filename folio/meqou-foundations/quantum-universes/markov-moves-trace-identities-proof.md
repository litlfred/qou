Both Markov moves say what can be pulled around a closed loop, so both reduce to the [trace calculus](#thm:categorical-trace-properties).

*Markov I.* The action is a homomorphism, so $\rho(g\beta g^{-1}) = \rho(g)\rho(\beta)\rho(g)^{-1}$, and the trace is invariant under conjugation by an isomorphism (cyclicity).

*Partial trace.* Take the dual of $Y \otimes V$ to be $V^{*} \otimes Y^{*}$ with nested cups and caps; by independence of the dual this does not change the trace, and by monoidality of the pivotal structure the closing map splits into the closing maps of $V$ and of $Y$. The trace of $g$ is then a $Y$-loop drawn around a $V$-loop, and the $V$-loop with $g$ inside it is by definition $\operatorname{ptr}_V(g)$. No morphism moves past another; only the bracketing changes.

*Markov II.* Two properties of the partial trace give it. It is natural in the open strand: a morphism $h \otimes \mathrm{id}_V$ applied before $g$ slides out of the $V$-loop, because $h$ and the cup act on different strands (interchange law), so $\operatorname{ptr}_V(g \circ (h \otimes \mathrm{id}_V)) = \operatorname{ptr}_V(g) \circ h$. And a strand $X$ that the crossing does not touch passes straight through the loop, $\operatorname{ptr}_V(\mathrm{id}_X \otimes c) = \mathrm{id}_X \otimes \operatorname{ptr}_V(c)$, by coherence alone. Applying the first with $h = \beta$ and the second to the crossing gives the open form, and item 2 turns it into the trace identity.

*Scalar curl.* If $\operatorname{ptr}_V(c) = s \cdot \mathrm{id}_V$, the closed diagram $s$ sits beside the last strand of $X \otimes V$. In a braided category the left and right actions of closed diagrams agree ([vacuum monoid](#prop:vacuum-monoid), item 4), so $s$ beside the last strand is $s$ acting on all of $X \otimes V$; it then slides past $\beta$ and, by linearity of the trace, out of the loop.

*No crossing.* This is multiplicativity, $\operatorname{tr}(\beta \otimes \mathrm{id}_V) = \operatorname{tr}(\beta)\operatorname{tr}(\mathrm{id}_V)$.
