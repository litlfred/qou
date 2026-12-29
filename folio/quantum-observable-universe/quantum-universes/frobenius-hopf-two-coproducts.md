The [Frobenius--Hopf aether](#def:frobenius-hopf-aether) uses one comultiplication $\Delta$ for two jobs: it is the coproduct of the coalgebra, and it is the bimodule map of the Frobenius relation. Collins and Duncan keep the two apart \cite{collins-duncan2019-hopf-frobenius}. A Hopf algebra $H$ with a left integral $\Lambda$ ($y\Lambda = \varepsilon(y)\Lambda$) and a form $\lambda$ with $\sum \Lambda_{(1)}\,\lambda(\Lambda_{(2)}) = 1$ carries, besides its multiplicative $\Delta$, a second comultiplication built from $\lambda$ and $\Lambda$. That second one is the Frobenius comultiplication. The antipode is then determined by the pair:

```tex
\[
  S(a) = \sum \Lambda_{(1)}\, \lambda\bigl(a \Lambda_{(2)}\bigr)
  \qquad \text{for every } a \in H .
\]
```

This holds over any commutative ring and needs no finite dimension, only the pair $(\Lambda, \lambda)$. A finite-dimensional Hopf algebra over a field has such a pair \cite{larson-sweedler1969}, for example a finite-dimensional restricted enveloping algebra at a root of unity. An infinite-dimensional enveloping algebra with no nonzero integral does not, so the formula does not apply there.

A [quantum universe](#def:quantum-universe) keeps the two apart in the same way. Its $\Delta$ is the coproduct of a Hopf object, and with the product it determines $S$. The Frobenius comultiplication is not part of the data; it is [built from the product and the pairing $\int ab$](#prop:frobenius-relation) wherever that pairing is perfect. In the Frobenius--Hopf aether, which has one comultiplication, $S$ is constrained but not determined.
