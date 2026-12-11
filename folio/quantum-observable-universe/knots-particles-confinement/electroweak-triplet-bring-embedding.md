*The even-twist 2-component torus links $T(2,4), T(2,6), T(2,8)$ — the closures of the braids $\sigma_1^{2k} \in B_2$ for $k = 2, 3, 4$ — have canonical Seifert surfaces, the surfaces given by Seifert's algorithm on the closed braid, of genera $1, 2, 3$ respectively. These genera strictly increase and satisfy $g \leq 4 = g(\Sigma_4)$, the genus of :refterm[Bring's surface]{#brings-surface}, and $k \in \{2, 3, 4\}$ are the only even twists $T(2, 2k)$ whose canonical genus lies in $\{1, 2, 3\}$.*

**Proof.**

The genus is read off from the Euler characteristic, which Seifert's algorithm makes a count of strands and crossings. The closure of $\sigma_1^{c}$ on two strands gives a surface built from two discs, one per strand, joined by $c$ bands, one per crossing, so $\chi = 2 - c$. A connected orientable surface of genus $g$ with $\mu$ boundary circles has $\chi = 2 - 2g - \mu$, so the genus follows once the number $\mu$ of components of the link is known.

*Components.* The components of a braid closure correspond to the cycles of the braid's permutation. The permutation of $\sigma_1$ is the transposition of the two strands, so $\sigma_1^{2k}$ induces the identity, which has two cycles: $T(2, 2k)$ has $\mu = 2$ components (`closureComponents_even`).

*Genus.* With $c = 2k$ and $\mu = 2$, the equation $2 - 2k = 2 - 2g - 2$ has the single solution $g = k - 1$ (`isSeifertGenus_iff`). At $k = 2, 3, 4$ this gives $1, 2, 3$.

*Order and enumeration.* Since $g = k - 1$ increases with $k$, more twists give a strictly larger genus (`isSeifertGenus_strictMono`), and the largest of the three, $3$, is at most $4$. The genus lies in $\{1, 2, 3\}$ exactly when $k \in \{2, 3, 4\}$ (`ew_enumeration`). The whole statement is `electroweak_triplet_bring_embedding`. $\square$

**Consequences proved elsewhere.**
These are not part of the proposition and are not proved here. The canonical surface of a positive braid closure has minimal genus \cite{bennequin1983}, so $1, 2, 3$ are the Seifert genera of the three links. By the embeddability bound $g(K) \leq g(\Sigma_4) = 4$ of [the torus embeddability result](#prop:torus-embeddable-complete), the three links co-embed in the genus-$4$ Seifert fiber of Bring's surface alongside the saturating force-carriers $\{T(2,9), T(3,5)\}$. The pairwise orthogonality of the Hoefsmit idempotents of the three cells in $\mathrm{End}_R(V^{\otimes 6})$ is item 2 of [the Hoefsmit cell content of the far-commuting triple](#thm:hoefsmit-ew-cell-content).

**Scope.**
This proposition supplies the genus count behind the electroweak torus-link story. It does not fix which link carries $W^\pm$ versus $Z$ versus $H$. That physical identification constitutes the subsequent conjecture. This conjecture relies on the open selection, charge, and spin sub-conjectures.
