Call a [set of strands](#prop:even-strand-generation) *colour-free* if it contains none of the colour strands $0, 1, 2$ or all three. Let $P$ be the projector onto the colour-free sets, and let $s_i$ be $1$ if strand $i$ is present and $-1$ if not. A root of $\mathrm{SO}(10)$ changes two strands $i \neq j$ whose presence has given values, and sends every other state to zero.

1. **Formula.** $4P = 1 + s_0s_1 + s_0s_2 + s_1s_2$.
2. **No linear part.** On the sets with an even number of strands, and on those with an odd number, $P$ has trace $4$, and $\operatorname{tr}(P s_i) = 0$ for all five strands.
3. **The pair.** The colour-free sets with an odd number of strands are $\{3\}$ and $\{4\}$, and the complements of $\varnothing$ and of $\{3, 4\}$.
4. **Which roots keep $P$.** A root on the strands $i \neq j$ sends colour-free sets to colour-free sets and the others to others, on either half, exactly in two cases. Both strands are isospin strands, or both are colour strands of which it adds one and removes the other.
5. **The exchange.** [The conjugate exchange](#prop:higgs-pair-on-strand-sets), which changes the strands $0, 1, 2, 4$, keeps $P$ and the parity of the number of strands.
6. **A linear condensate fails.** The conjugate exchange replaces $s_0 + s_1 + s_2$ by $-(s_0 + s_1 + s_2)$, and this sum is never zero.

*What survives.* $P$ is diagonal on the sets of strands, and different roots move a given set to different sets. So an element of the Lie algebra commutes with $P$ exactly when each of its root components does. By item 4 there are $4$ roots on the isospin strands and $6$ on the colour strands. With the five diagonal charges this gives dimension $15 = 9 + 6$, the Lie algebra of $\mathrm{SU}(3) \times \mathrm{SU}(2)_L \times \mathrm{SU}(2)_R \times \mathrm{U}(1)_{B-L}$.

The subgroup of $\mathrm{SO}(10)$ that keeps $P$ has one more component. Items 1 and 2 say that $P$ is a constant plus a multiple of the four-form $\omega \wedge \omega$ on $\mathbb{R}^{10}$, where $\omega$ is the sum of the area forms of the three colour planes. An element that keeps $\omega \wedge \omega$ keeps the six colour directions, and it sends $\omega$ to $\omega$ or to $-\omega$. In the first case it lies in $\mathrm{U}(3) \times \mathrm{SO}(4)$. In the second it is such an element times the conjugate exchange. So what survives is the left--right group together with the exchange of the two doublets, and nothing else.

*What it means for the pair.* The matter states of one generation and a Higgs field with the same charges each fill one half of the $32$ sets. By item 3, $P$ separates the left doublet and the conjugate of the right one from the twelve coloured states of the same half.

That a field in the $210$-dimensional representation of $\mathrm{SO}(10)$ can break it to the left--right group with this exchange is known \cite{chang-mohapatra-parida1984}, \cite{hall-harigaya2018}. The $210$ is the space of four-forms. The proposition identifies the direction as the projector onto colour-free sets. By item 6, a condensate that measures $B - L$ itself, which lies in the $45$, breaks the exchange. $P$ depends on $(B - L)^2$ only.
