Let $R$ be a commutative ring, $s \in R$ a unit and $q = s^2$, so that $q^{j} = s^{2j}$ is defined for every spin $j \in \tfrac12\mathbb{Z}_{\geq 0}$. For $x \in \tfrac12\mathbb{Z}$ write $[x]_q$ for an element of $R$ with $(q - q^{-1})\,[x]_q = q^{x} - q^{-x}$. For whole $x$ this is the $q$-integer; for half-odd $x$ such an element exists when $s + s^{-1}$ is a unit. Let $M$ be a module on which $\mathcal{U}_q(\mathfrak{su}(2))$ acts, let $H_q$ be a [$q$-rotor](#def:vortex-q-rotor) on $M$, and assume that $q - q^{-1}$ is not a zero divisor in $R$ or on $M$.

1. **Levels.** Let $w \in M$ be a highest-weight vector of spin $j$, that is $E w = 0$ and $K w = q^{2j} w$. On every vector $F^l w$ the $q$-rotor is multiplication by

   $$
     E_j^{(q)} = \frac{\hbar_q}{2I_q}\,[j]_q\,[j+1]_q .
   $$

2. **Differences of neighbouring levels.**

   $$
     E_{j+1}^{(q)} - E_j^{(q)} = \frac{\hbar_q}{2I_q}\,[2j+2]_q .
   $$

As $q \to 1$ the bracket $[x]_q$ tends to $x$, and these become the rigid-rotor values $\frac{\hbar}{2I}\,j(j+1)$ and $\frac{\hbar}{2I}\,(2j+2)$ of ordinary angular momentum.

That a transition of a vortex changes $j$ by one is a further assumption of the model, of the same form as the classical dipole selection rule. It does not follow from items 1 and 2: the $q$-rotor alone does not say which transitions occur, and the ladder operators $E$ and $F$ change the weight within a fixed spin. Under that assumption item 2 is the energy exchanged.
