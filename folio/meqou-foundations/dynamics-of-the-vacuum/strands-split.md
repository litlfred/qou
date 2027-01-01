*Let $\mathbf{C}$ be a braided monoidal category linear over a commutative ring $R$, with $R$-bilinear tensor product, and let $S$ and $T$ be families of strands, each containing a dual of each of its members.*

1. *If $S$ and $T$ are [independent](#def:independent-strands), then composition through $\varnothing$ is bijective for all $X$ in $\langle S \rangle$ and all $Y$ in $\langle T \rangle$, not only for tensor products of strands.*
2. *The families are independent if and only if the tensor product of morphisms*
$$
  \mathrm{Hom}(X, X') \otimes_R \mathrm{Hom}(Y, Y') \;\longrightarrow\; \mathrm{Hom}(X \otimes Y,\, X' \otimes Y'), \qquad f \otimes g \longmapsto f \otimes g
$$
*is bijective for all $X, X'$ in $\langle S \rangle$ and all $Y, Y'$ in $\langle T \rangle$.*
3. *Every object built from $S$ and $T$ together, by tensor products, finite sums and direct summands, is a direct summand of a finite sum of products $X \otimes Y$ with $X$ in $\langle S \rangle$ and $Y$ in $\langle T \rangle$.*
4. *Let $U$ be a third such family, and let $S$, $T$ and $U$ be independent. Then processes split into three: the tensor product of morphisms*
$$
  \mathrm{Hom}(X, X') \otimes_R \mathrm{Hom}(Y, Y') \otimes_R \mathrm{Hom}(Z, Z') \;\longrightarrow\; \mathrm{Hom}(X \otimes Y \otimes Z,\, X' \otimes Y' \otimes Z')
$$
*is bijective for $X, X'$ in $\langle S \rangle$, $Y, Y'$ in $\langle T \rangle$ and $Z, Z'$ in $\langle U \rangle$.*

So independent strands always split. Every process between products $X \otimes Y$ and $X' \otimes Y'$ is a combination of a process on the $S$ part beside a process on the $T$ part, in exactly one way, and by item 3 all mixed objects are made of such products. Antistrands are included because $\langle S \rangle$ and $\langle T \rangle$ contain the duals. Nothing is assumed about $R$ or about the modules of morphisms: they need not be free, flat or finitely generated.
