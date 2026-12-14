*Let $P$ be the HOMFLY-PT polynomial of oriented links, normalised by $P(\text{unknot}) = 1$. For oriented links $L_1$ and $L_2$ and any connected sum $L_1 \# L_2$ formed compatibly with the orientations,*

$$
  P(L_1 \# L_2) \;=\; P(L_1)\, P(L_2),
$$

*and the same holds for the Jones polynomial, which is a specialisation of $P$. Since the writhe-normalised Markov trace of a braid is $P$ of its closure \cite{jones1987}, the writhe-normalised Markov trace of a closed braid is multiplicative under connected sum; in particular it is multiplicative on the [braid words split along one shared strand](#prop:closed-braid-connected-sum).*

**Proof.** See \cite{lickorish1997}. The skein relation is applied only at crossings of the summand $L_1$; the resulting computation reduces $L_1$ to unlinks while $L_2$ is carried along unchanged, and induction with $P(\text{unknot}) = 1$ gives the product. $\square$
