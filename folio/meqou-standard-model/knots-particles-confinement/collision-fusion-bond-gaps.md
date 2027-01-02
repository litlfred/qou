*In the setting of [collision transitions](#def:collision-transition) between [confined](#def:confined-particle) bond graphs:*

1. *Compound formation threshold and mirror branching symmetry.* For any connected entrance state $a$ and compound state $c$ with $\mathrm{ht}(a) \le \mathrm{ht}(c)$,
   $$
   \mathrm{gap}(a, c) \;=\; \bigl(\mathrm{ht}(c) - \mathrm{ht}(a)\bigr) + \mathrm{gap}(c, a).
   $$
   Moreover, if $\sigma$ and $\tau$ are endomorphisms of the state space preserving moves, height, and confinement that fix $c$ and exchange two exit channels $b_1 \leftrightarrow b_2$, then $c \to b_1$ and $c \to b_2$ open at the same energies and satisfy $\mathrm{gap}(c, b_1) = \mathrm{gap}(c, b_2)$. Under proton–neutron-symmetric confinement, mirror two-body exits such as ${}^2\mathrm{H} + {}^2\mathrm{H} \to {}^3\mathrm{He} + n$ and ${}^3\mathrm{H} + p$ therefore carry equal nuclear gaps prior to electromagnetic splitting.

2. *Zero open-chain balance on $2 \to 2$ rearrangements.* For a fragment list $(A_1, \dots, A_r)$ with $A_i \ge 1$ and open-chain bond count $n_{\mathrm{chain}}(A) = A - 1$, define the net bond balance $Q_n(\mathrm{reac}, \mathrm{prod}) = \sum_{B \in \mathrm{prod}} n(B) - \sum_{A \in \mathrm{reac}} n(A)$. Whenever total mass number is conserved ($\sum \mathrm{reac} = \sum \mathrm{prod}$),
   $$
   Q_{n_{\mathrm{chain}}}(\mathrm{reac}, \mathrm{prod}) \;=\; |\mathrm{reac}| - |\mathrm{prod}|.
   $$
   In particular, every $2 \to 2$ channel with $a + b = c + d$ satisfies $Q_{n_{\mathrm{chain}}}([a, b], [c, d]) = 0$: an open chain of pairwise bonds releases no net bond count in any two-body rearrangement.

3. *Proper $3$-edge-colouring stability gaps at $A = 5$ and $A = 8$.* Under the proper $3$-edge-colouring bond cap
   $$
   n_{\mathrm{Tait}}(A) \;=\; \min\!\left(\binom{A}{2},\, 3\lfloor A/2 \rfloor\right),
   $$
   the maximum bond counts for $A = 1, \dots, 12$ are $(0, 1, 3, 6, 6, 9, 9, 12, 12, 15, 15, 18)$. In particular,
   $$
   n_{\mathrm{Tait}}(5) \;=\; n_{\mathrm{Tait}}(4) + n_{\mathrm{Tait}}(1), \qquad
   n_{\mathrm{Tait}}(8) \;=\; n_{\mathrm{Tait}}(4) + n_{\mathrm{Tait}}(4), \qquad
   n_{\mathrm{Tait}}(6) \;=\; n_{\mathrm{Tait}}(4) + n_{\mathrm{Tait}}(2) + 2,
   $$
   so five-nucleon and eight-nucleon graphs gain zero bonds over ${}^4\mathrm{He} + N$ and ${}^4\mathrm{He} + {}^4\mathrm{He}$ without invoking a dimensional energy scale, whereas $A = 6$ gains two bonds over ${}^4\mathrm{He} + {}^2\mathrm{H}$ and ${}^2\mathrm{H} + {}^3\mathrm{H} \to {}^4\mathrm{He} + n$ gains $Q_{n_{\mathrm{Tait}}}([2, 3], [4, 1]) = 2$ bonds.

*Scope of uniform bond counting.* Assigning a single constant energy to every counted bond yields $Q_{n_{\mathrm{Tait}}}([3, 3], [4, 1, 1]) = 0$ on three-body breakups (${}^3\mathrm{H} + {}^3\mathrm{H}$ and ${}^3\mathrm{He} + {}^3\mathrm{He}$) and $n_{\mathrm{Tait}}(12) = 3\,n_{\mathrm{Tait}}(4) = 18$, placing ${}^{12}\mathrm{C}$ at bond-count degeneracy with three four-nucleon clusters rather than strictly bound below the three-alpha threshold; capturing exothermic $3 + 3 \to 4 + 1 + 1$ release and ${}^{12}\mathrm{C}$ binding beyond three alphas requires the rise in energy per bond with four-nucleon clique saturation rather than uniform pair counting alone.
