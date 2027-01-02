For $n \ge 1$ let $B_n$ be the braid group on $n$ strands, with generators $\sigma_1, \dots, \sigma_{n-1}$ and the relations $\sigma_i\sigma_{i+1}\sigma_i = \sigma_{i+1}\sigma_i\sigma_{i+1}$, and $\sigma_i\sigma_j = \sigma_j\sigma_i$ for $\lvert i - j\rvert \ge 2$. The closure $\hat\beta$ of a word $\beta$ in the letters $\sigma_i^{\pm 1}$ is the oriented link diagram in which the upper end of every strand is joined to the lower end at the same place, by arcs that run around the right side, next to the last strand, and do not cross. The *Markov moves* are

- conjugation: $\alpha\beta \leftrightarrow \beta\alpha$ for $\alpha, \beta \in B_n$;
- stabilisation: $\beta \leftrightarrow \beta\,\sigma_n^{\pm 1}$ for $\beta \in B_n$, where the right side is in $B_{n+1}$.

*If two words represent the same braid, or if their braids are connected by Markov moves, then their closures are connected by Reidemeister moves.*

So the closure of a braid is well defined as an oriented link. A quantity of oriented diagrams that does not change under the Reidemeister moves gives a function of braids that does not change under the Markov moves. This is the direction that is used when a link invariant is computed from a braid. The converse is part of [Markov's theorem](#prop:markov-theorem), which is proved there in both directions for polygonal links in space. This page treats only the easy direction, for diagrams, and records which Reidemeister moves it needs. The theorem is due to Markov \cite{markov1936}, with the first complete proof by Birman \cite{birman1974}; see \cite[\S 2.5]{kassel-turaev2008}.

*Which move is used where.*

| step on words | move on diagrams |
|---|---|
| $\sigma_i\sigma_i^{-1} = 1$ | second move, both strands in the same direction |
| $\sigma_i\sigma_j = \sigma_j\sigma_i$ for $\lvert i - j\rvert \ge 2$ | none, only a deformation of the plane |
| $\sigma_i\sigma_{i+1}\sigma_i = \sigma_{i+1}\sigma_i\sigma_{i+1}$ | third move |
| conjugation | none, only a deformation of the plane |
| stabilisation | first move |

The first move changes the framing by $\pm 1$. So an invariant of framed diagrams changes under stabilisation by the factor of a curl when the curl acts as a scalar, as in [the Markov property of a trace](#thm:markov-moves-trace-identities).
