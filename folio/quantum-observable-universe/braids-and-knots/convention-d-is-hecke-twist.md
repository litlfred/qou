*Let $k$ be a commutative ring, $q \in k$ a unit and $\delta = q + q^{-1}$. Let $A$ (two strands) and $B$ (one strand) be $k$-algebras, let $e \in A$ be a cup–cap with $e^2 = \delta e$, and let $P \colon A \to B$ be a $k$-linear right partial trace that closes the identity to a loop, $P(1) = \delta \cdot 1$, and straightens the cup–cap by the zigzag identity, $P(e) = 1$. Put $\sigma = q - e$. Then:*

1. *$\sigma$ is a Hecke generator: $\sigma^2 = (q - q^{-1})\,\sigma + 1$;*
2. *its curl is $P(\sigma) = q^2 \cdot 1$;*
3. *for a $k$-linear $t \colon B \to k$ with $t(1) = 1$, the Markov value $z$ defined by $z\delta = t(P(\sigma))$ satisfies $z\delta = q^2$;*
4. *if $k$ contains a unit $u$ with $u^2 = q$, the rescaled crossing $u^{-1}\sigma$ has curl $u^3 \cdot 1$.*

**Proof.** Everything reduces to the two closing rules, a loop is $\delta$ and a zigzag is a straight strand. Item 1 expands $(q - e)^2 = q^2 - 2qe + \delta e$; since $\delta - 2q = -(q - q^{-1})$, this is $q^2 - (q - q^{-1})e$, which is $(q - q^{-1})(q - e) + 1$ because $q q^{-1} = 1$. For item 2, closing the right strand of $\sigma = q - e$ turns the identity into a loop and the cup–cap into a straight strand, so $P(\sigma) = q\delta - 1 = q^2 + q q^{-1} - 1 = q^2$. Item 3 applies $t$ to item 2. For item 4, $P(u^{-1}\sigma) = u^{-1} q^2 = u^{-1} u^4 = u^3$. $\square$

In a ribbon category the curl of the braiding on $V$ is the twist $\theta_V$ \cite{turaev1994, kassel1995}, and $q - e$ is the Hecke generator of the Temperley–Lieb algebra \cite{jones1985, goodman-delaharpe-jones1989}; both are cited. Read through them, item 2 says that the Hecke-normalised twist of the fundamental strand is $\theta_V = q^2$, and item 3 says the two-row Markov parameter $z = q^2/\delta$ is the ratio "twist over dimension", $z = \theta_V/\delta$. The [exclusion process](#rem:exclusion-forces-convention-d) reaches the same value from the other side: there the Markov move is a scalar only when a particle weighs $q^2$.

Item 4 is the link with [the square-root conjecture](#conj:vacuum-ring-sqrt-q). The $U_q(\mathfrak{sl}_2)$ normalisation of the braiding is $u^{-1}\sigma$, with twist $u^3 = q^{3/2}$, and it needs the unit $u$ that the conjecture asks for. The Hecke normalisation needs nothing outside the vacuum ring: its twist $q^2$, and with it the relation $z\delta = q^2$, are already in $k$.
