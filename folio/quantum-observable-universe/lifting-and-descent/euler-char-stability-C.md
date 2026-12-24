**Proof of part (2) and of the doubling.** In the archimedean realisation each level of the tower is a bundle over the fixed base curve $M_0$, and the two claims about Euler characteristics follow from where that base sits in the construction.

The base is stable because it is never modified. By the construction of the [recursive brane tower](#def:recursive-brane-tower), the passage from level $n$ to level $n+1$ replaces the bundle data over $M_0$ (the fibre and its structure group) and leaves $M_0$ itself unchanged. So $\chi_{\mathrm{eu}}(M_0) = 2 - 2g(M_0)$ is the same at every level, which is part (2).

The total space is not stable. The construction makes $\mathcal{S}_{n+1}$ the bundle of orthonormal frames of the first jet bundle $J^1 \mathcal{S}_n$ ([jet prolongation](#prop:jet-prolongation)), projectivised, so $\mathcal{S}_{n+1} \to \mathcal{S}_n$ is a fibre bundle with typical fibre $\mathrm{SU}(2)/\mathrm{U}(1) \cong \mathbb{P}^1(\mathbb{C}) \cong S^2$. The Euler characteristic of the total space is the product of those of the fibre and the base, and no condition on the monodromy is needed.

To see this, write $E_W$ for the part of a bundle $E \to B$ with fibre $F$ over an open set $W \subseteq B$, and consider the statement that $E_W$ and $W$ have finite homology and $\chi_{\mathrm{eu}}(E_W) = \chi_{\mathrm{eu}}(F)\,\chi_{\mathrm{eu}}(W)$. If it holds for $W_1$, $W_2$ and $W_1 \cap W_2$, it holds for $W_1 \cup W_2$: by the Mayer–Vietoris sequence both sides satisfy $\chi(W_1 \cup W_2) = \chi(W_1) + \chi(W_2) - \chi(W_1 \cap W_2)$. It holds for a small contractible $W$, because there the bundle is the product $W \times F$. If $B$ is compact and triangulated, the open stars of a fine subdivision are small, and any of them that meet do so in a contractible set. Adding the stars one at a time gives the statement for $B$, because the intersection of a new star with the earlier ones is a union of fewer such sets.

The same argument climbs the tower. Take a triangulated $\mathcal{S}_0$, and call a statement about open sets *additive* if it passes from $W_1$, $W_2$ and $W_1 \cap W_2$ to $W_1 \cup W_2$. Suppose that an additive statement about $\mathcal{S}_{n+1}$ holds for all products $W \times T$ of small contractible open sets $W \subseteq \mathcal{S}_n$ and $T \subseteq S^2$. Then it holds for all of $\mathcal{S}_{n+1}$: it passes from these products to $W \times S^2$ by adding up the sets $T \subseteq S^2$, and then to $\mathcal{S}_{n+1}$ by adding up the sets $W \subseteq \mathcal{S}_n$. So the product formula holds over every $\mathcal{S}_n$, with no triangulation above $\mathcal{S}_0$.

With $\chi_{\mathrm{eu}}(S^2) = 2$ this gives
$$
  \chi_{\mathrm{eu}}(\mathcal{S}_{n+1}) = 2\,\chi_{\mathrm{eu}}(\mathcal{S}_n).
$$
So the Euler characteristic of the total space doubles at every level, while that of the base stays fixed; the categorical trace of part (1) is a third quantity. $\square$
