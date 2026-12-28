A full turn has no preferred end from which to read it, and that is why reading it backwards changes nothing. The half twist shows this already, because it can be built by adding the last strand on either side.

*The half twist.* Put $\Delta_1 = 1$ and $\Delta_{k+1} = \Delta_k \cdot (\sigma_k \cdots \sigma_1)$: first twist $k$ strands, then carry the last strand across them. The last strand can equally well be carried across first, which gives $\Delta_{k+1} = (\sigma_1 \cdots \sigma_k) \cdot \Delta_k$. This follows by induction on $k$, since $\sigma_k$ commutes with $\Delta_{k-1}$, a word in $\sigma_1, \ldots, \sigma_{k-2}$. Finally $\Delta_n^2 = (\sigma_1 \cdots \sigma_{n-1})^n$ \cite{garside1969, kassel2008}, so the full twist is the square of the half twist.

*(1)* Word reversal exchanges the two ways of building $\Delta_{k+1}$. If $T(\Delta_k) = \Delta_k$, then $T$ sends $\Delta_k \cdot (\sigma_k \cdots \sigma_1)$ to $(\sigma_1 \cdots \sigma_k) \cdot \Delta_k$, which is again $\Delta_{k+1}$. So $T$ fixes every half twist by induction, and therefore the full twist and all its integer powers.

*(2)* Inverting a word reverses its letters and inverts each of them, so $P(\beta) = T(\beta)^{-1}$ for every braid $\beta$: both sides are automorphisms of $B_n$ that agree on the generators. With (1), $P(\Delta_n^{2k}) = T(\Delta_n^{2k})^{-1} = \Delta_n^{-2k}$.

*(3)* The exponent sum is a homomorphism $B_n \to \mathbb{Z}$, and it takes the value $n(n-1)$ on $\Delta_n^2$. If $\Delta_n^{-2k} = \Delta_n^{2k}$, then $2k\,n(n-1) = 0$, which for $n \ge 2$ forces $k = 0$. $\square$
