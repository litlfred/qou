Let $R$ be a commutative ring with $q, q^{-1} \in R$, $q q^{-1} = 1$, and a ring involution $\overline{(\cdot)}$ of $R$ with $\overline{q} = q^{-1}$ ([bar involution](#meqou-foundations:def:bar-involution)). Put $[3]_q = q^2 + 1 + q^{-2}$ and let $g = -q^4[3]_q$ be the $q$-analogue of the Georgi--Jarlskog factor $-3$ \cite{georgi-jarlskog1979} of the second-generation vertex.

1. **Norm of the vertex.** $\overline{g} = -q^{-4}[3]_q$, the norm $g\,\overline{g} = [3]_q^2$ is bar-even, and
   $$
   g^2 - \overline{g}^{\,2} = (q^8 - q^{-8})\,[3]_q^2 .
   $$
2. **The coefficient.** Assume [premise B](#conj:bar-even-vertex-conjugate-mass) for this vertex, with mass-square ratio $N = g\, g^{C}$ and conjugate-block coupling $g^{C} \in \{\overline{g}, g\}$, and assume $(q^8 - q^{-8})[3]_q^2 \neq 0$. Then $g^{C} = \overline{g}$, and the charm-lock coefficient is
   $$
   c_{10} = N = [3]_q^2 .
   $$
3. **Charm lock and lepton-square lock.** Write a primed coupling for the conjugate block, so that $y\,y'$ is the norm of $y$. Under the hypotheses of item 2, if $y_b y_b' = y_\tau y_\tau'$ (P2 in norm form) and $y_\mu y_\mu' = g\, g^{C}\, y_s y_s'$ (P3 in norm form), then
   $$
   y_b y_b'\, y_c = [3]_q^2\, y_s y_s'\, y_t \iff y_\tau y_\tau'\, y_c = y_\mu y_\mu'\, y_t .
   $$
   P2 and P3 in each block, $y_b = y_\tau$, $y_b' = y_\tau'$, $y_\mu = g y_s$, $y_\mu' = g^{C} y_s'$, imply their norm forms.

Item 2 is where the value $c_{10} = [3]_q^2$ of the charm lock in [the Pendleton--Ross and Georgi--Jarlskog proposition](#prop:heavy-quark-pendleton-ross-georgi-jarlskog), item 4, comes from. A charm lock written with $g^2$ in place of $g\,\overline{g}$ would carry the extra factor $q^{8}$, which item 1 shows is not bar-even.
