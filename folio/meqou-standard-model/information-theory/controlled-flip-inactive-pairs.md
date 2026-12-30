Strand types are $1$ for a :refterm[proton]{#categorical-proton} and $0$ for a :refterm[neutron]{#categorical-neutron}, and the crossings act on them as in item 4 of [the proposition on the flip amplitude](#prop:flip-amplitude-and-part), with $q \neq 0$ and $\hbar_\times = q - q^{-1}$. Take two control strands, one target strand, and $m \geq 0$ extra strands to their right. The extra strands count what else enters and leaves the interaction, so only the total number of protons is conserved.

An *inactive pair* is the two-strand state $|01\rangle - q\,|10\rangle$. A crossing multiplies it by $-q^{-1}$, and at $q = 1$ it is the isospin singlet.

Let $X$ be a sum of products of crossings of neighbouring strands, with any coefficients. This includes the inverse crossings, since $\sigma_i^{-1} = \sigma_i - \hbar_\times$. Call $X$ a *controlled flip* for a state $a$ of the extra strands if, for a neutron target and each choice of proton or neutron on the controls,

- the controls are returned unchanged,
- the target ends as a proton exactly when both controls are protons, and
- the final state for two proton controls is not zero.

The extra strands may end in any state, and that state may depend on the controls.

**Statement.** If the extra strands start as inactive pairs and neutrons, side by side in any order, then no such $X$ is a controlled flip. This holds for every $q \neq 0$, including $q = 1$, and for every number of extra strands.
