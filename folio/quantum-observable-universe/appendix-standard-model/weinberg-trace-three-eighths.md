*Take one generation $\mathbf{16} = \mathbf{1} \oplus \mathbf{10} \oplus \bar{\mathbf{5}}$ with charges cleared by $36$, so that $36T_3^2$ and $36Q^2$ are integers on every state. Weight the states in a commutative ring $R$: $a$ on the upper member ($T_3 = +\tfrac12$) of every weak doublet, $b$ on the lower member, $s$ on every weak singlet, and give each colour triplet the total colour weight $\gamma$ (spread over its colours in any way, since no charge depends on colour). Write $\mathrm{Tr}_w$ for the weighted trace. Then*

1. *$8\,\mathrm{Tr}_w(36T_3^2) - 3\,\mathrm{Tr}_w(36Q^2) = 12\big((2\gamma + 6)a + (5\gamma - 3)b - (5\gamma + 9)s\big)$;*
2. *with colour normalised, $\gamma = 3$, the deviation is $144\,(a + b - 2s)$, so $8\,\mathrm{Tr}_w(36T_3^2) = 3\,\mathrm{Tr}_w(36Q^2)$ whenever $a + b = 2s$;*
3. *with isospin-blind weights, $a = b = s$, the deviation is $24\,(\gamma - 3)\,s$.*

The classical trace ($a = b = s = 1$, $\gamma = 3$) gives $8 \cdot 72 = 3 \cdot 192$, the ratio $3/8$. Part 2 says any normalised state (for instance a Haar or KMS state of the quantum groups, which gives each multiplet a total weight equal to its dimension, the same average weight per state) keeps $3/8$ at every $q$. Part 3 says that when isospin is blind, the colour weight is the only lever: a categorical colour weight $\gamma = [3]_q \neq 3$ is exactly what moves the ratio off $3/8$.

> **Scope.** This fixes no value of $\sin^2\theta_W$; it says which reweightings of one generation can move the trace ratio. The running to $M_Z$ is the business of [the one-loop Weinberg block](#thm:weinberg-rg-and-strange-meson-channel).
