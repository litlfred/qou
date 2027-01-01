Two facts are used throughout. The meeting time is natural, so $M_{X,Y}^{n}$ commutes past $f \otimes g$. The partial closure of the $Y$ strand leaves the $X$ strand open, so a morphism on $X$ can be pulled out of it, and a morphism on $Y$ can be moved around the closed loop.

*Item 1.* Write $P \otimes \varphi$ as $P$ on the particle strand together with $\varphi$ on the probe strand. By naturality $P$ passes to the start of the diagram, before the meetings, and then out of the closure. What is left inside is the action of the probe on $X$.

*Item 2.* A morphism $f \colon X \to X'$ on the open strand slides through the meetings by naturality and never touches the closed strand, so applying it before or after the probe gives the same diagram.

*Item 3.* In $e^{-1} \circ \varphi \circ e$ the factor $e$ slides back through the meetings by naturality and then travels around the closed loop, where it meets $e^{-1}$ and cancels. This is cyclicity of the trace, applied to the probe strand only.

*Item 4.* Closing the particle strand after the probe strand is the trace over $X \otimes Y$. With $n = 0$ the two strands are unlinked, so the diagram is two separate closed diagrams, and the trace of $P \otimes \varphi$ is the product of the traces.

*Item 5.* The cup is a morphism out of the vacuum, and the vacuum has no time. By naturality of the clock, $T_{X \otimes X^{*}}^{n} \circ \mathrm{coev}_X = \mathrm{coev}_X$. The [formula for the time of a pair](#prop:categorical-time-calculus) splits the left side into $n$ meetings, $n$ turns of $X$ and $n$ turns of $X^{*}$. Because the time operator is compatible with duals, a turn of $X^{*}$ slides over the cup and becomes a turn of $X$. The $2n$ turns of $X$ then undo the $n$ meetings.
