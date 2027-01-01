The idea is to bend strands. A process from $X \otimes Y$ to $X' \otimes Y'$ becomes a process from the $S$ side to the $T$ side once $X'$ is bent down on the left and $Y$ is bent up on the right. Such a process passes through the vacuum, and at the vacuum it is cut into two.

*Item 1.* Both sides of the composition map are additive functors in $X$ and in $Y$, and the map is natural. If $X$ is a direct summand of $A \oplus B$, the map for $X$ is a direct summand of the maps for $A$ and $B$, and a direct summand of bijective maps is bijective. Every object of $\langle S \rangle$ is reached from tensor products of strands by taking finite sums and direct summands, because a tensor product of two such summands is again one. The same holds for $Y$.

*Item 2, from independent to split.* As in item 1 each of the four variables can be cut into summands, so let $X, X'$ and $Y, Y'$ be tensor products of strands. Then $X'$ has a dual $D$ and $Y$ has a dual $E$, again tensor products of strands of the same family, since the dual of a product is the product of the duals in the opposite order. The snake identities give bijections
$$
  \mathrm{Hom}(X \otimes Y, X' \otimes Y') \cong \mathrm{Hom}(D \otimes X, Y' \otimes E), \quad
  \mathrm{Hom}(X, X') \cong \mathrm{Hom}(D \otimes X, \varnothing), \quad
  \mathrm{Hom}(Y, Y') \cong \mathrm{Hom}(\varnothing, Y' \otimes E),
$$
the last two linear over $R$. Under them $f \otimes g$ goes to the composite of the bent $f$ with the bent $g$: the two parts sit on different strands, so one may be finished before the other begins. Hence the tensor product of morphisms is bijective for $X, X', Y, Y'$ exactly when composition through $\varnothing$ is bijective for $D \otimes X$ and $Y' \otimes E$. The first is a product of members of $S$ and the second a product of members of $T$, so it is bijective. No crossing has been used.

*Item 2, from split to independent.* Take $X' = \varnothing$ and $Y = \varnothing$. Then $f \otimes g$ is $g \circ f$, up to the unit isomorphisms.

*Item 3.* This is the one place where strands cross. In a tensor product of strands of both kinds, the braiding moves the strands of $S$ to the left, one crossing at a time, which gives an isomorphism to a product $X \otimes Y$. Sums and direct summands are carried along as in item 1.

*Item 4.* The objects $X \otimes Y$ and $X' \otimes Y'$ are built from $S$ and $T$ together. So item 2, used for $S$ and $T$ together beside $U$, splits off the part between $Z$ and $Z'$, and item 2 for $S$ beside $T$ splits the rest. $\square$
