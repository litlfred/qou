*Part 1.* An algebra map out of $\mathcal{U}_{q,c}$ is a choice of images of $E, F, K, K^{-1}$ that satisfy the four relations. For $\Delta$ the first relation is clear, since $K \otimes K$ and $K^{-1} \otimes K^{-1}$ are inverse. For the second,
$$
  (K \otimes K)(E \otimes K + 1 \otimes E) = KE \otimes K^2 + K \otimes KE = q^2 (E \otimes K + 1 \otimes E)(K \otimes K),
$$
and the third is the same computation with $F$ and $q^{-2}$. For the fourth, the cross terms $EK^{-1} \otimes KF$ and $K^{-1}E \otimes FK$ cancel after the second and third relations are used to move $K^{\pm1}$ past $E$ and $F$, and what is left is
$$
  [E, F] \otimes K + K^{-1} \otimes [E, F] = c\,(K - K^{-1}) \otimes K + c\,K^{-1} \otimes (K - K^{-1}) = c\,(K \otimes K - K^{-1} \otimes K^{-1}).
$$
No property of $c$ is used. The counit respects the relations because $\varepsilon$ kills $E$, $F$ and $K - K^{-1}$. Coassociativity and the two counit laws are identities between algebra maps, so it suffices to check them on the four generators, where they hold by inspection.

*Part 2.* The entries of $M$ are $0$, $1$, $E$, $K$, $K^{-1}$ and $F$, so they generate $\mathcal{U}_{q,c}$. Two algebra maps that agree on generators are equal, and the condition $\Delta'(M_{ij}) = \sum_k M_{ik} \otimes M_{kj}$ fixes $\Delta'$ on every entry. It remains to see that $\Delta$ itself satisfies it. Within the block $\bigl(\begin{smallmatrix} 1 & E \\ 0 & K \end{smallmatrix}\bigr)$ the condition reads $\Delta(1) = 1 \otimes 1$, $\Delta(K) = K \otimes K$ and $\Delta(E) = 1 \otimes E + E \otimes K$; within the other block it reads $\Delta(K^{-1}) = K^{-1} \otimes K^{-1}$ and $\Delta(F) = K^{-1} \otimes F + F \otimes 1$; the off-block entries are $0$ on both sides. These are the defining formulas.
