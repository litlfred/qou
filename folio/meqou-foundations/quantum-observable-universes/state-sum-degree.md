Take a diagram of a closed braid of a rank-two strand, with $c$ crossings. Let a positive crossing be $q - U$ and a negative one $q^{-1} - U$, where $U$ is a cup after a cap, and let a closed loop have the value $q + q^{-1}$. This is the [crossing of the Kauffman bracket](#thm:kauffman-crossing), up to scale and the sign of $U$. Choose at every crossing whether the strands pass or are cut by $U$. Each choice is a *state*, and it leaves a number of closed loops. The trace of the braid is the sum over all states.

One state has the highest power of $q$ in its crossing factors: the positive crossings are passed and the negative ones are cut. Let it have $a$ loops. Let the opposite state have $b$ loops. Changing the choice at one crossing changes the number of loops by at most one. Call the diagram *adequate* if changing any single choice in either of these two states lowers the number of loops by one.

Let $\mathrm{tr}$ be the trace of the word, and $\overline{\mathrm{tr}}$ that of its mirror word, which is $\mathrm{tr}$ with $q$ and $q^{-1}$ exchanged. For a quark strand these are the traces over isospin and over [spin](#meqou-standard-model:def:quark-spin).

1. ***(Bound.)*** $\deg_q(\mathrm{tr} \cdot \overline{\mathrm{tr}}) \le c + a + b$.
2. ***(Equality.)*** If the diagram is adequate, $\deg_q(\mathrm{tr} \cdot \overline{\mathrm{tr}}) = c + a + b$.
3. ***(Least degree is fewest crossings.)*** Consider adequate diagrams with $a + b = c + 2k$ for one fixed $k$. Their degree is $2c + 2k$. So one of them has the least degree if and only if it has the fewest crossings.
4. ***(One trace.)*** Let $w$ be the number of positive minus the number of negative crossings. If changing any single choice in the first of the two states lowers the number of loops, then $\deg_q \mathrm{tr} = \tfrac12 (c + w) + a$.

The products in items 1 to 3 do not depend on $w$. For an endomorphism of the aether with such a trace, the degree is its [dequantised action](#def:dequantised-action). Item 4 gives back two known counts, whose trace is divided by $[2]^n$ on $n$ strands. For [positive words](#prop:least-action-principle) the first state passes every crossing, so $a = n$ and the degree is $c$. For [words in $\sigma_0$ and $\sigma_1^{-1}$](#prop:alternating-word-degree) with at least two letters $\sigma_1^{-1}$ it is $c - 2$.

**Where the conditions hold.** A reduced alternating diagram is adequate and has $a + b = c + 2k$, where $k$ is the number of connected pieces of the diagram, a strand that meets no crossing counting as one \cite{kauffman1987,murasugi1987}, \cite[Ch.~5]{lickorish1997}. For every diagram $a + b \le c + 2k$. The word $(\sigma_0\sigma_1^{-1})^3$ of the nucleon is alternating, with $c = 6$, $k = 1$ and $a = b = 4$, so its degree is $14$.
