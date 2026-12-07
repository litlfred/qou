The [Frobenius--Hopf aether](#def:frobenius-hopf-aether) uses one comultiplication $\Delta$ for two jobs: it is the coproduct of the coalgebra, and it is the bimodule map of the Frobenius relation. Collins and Duncan keep the two apart \cite{collins-duncan2019-hopf-frobenius}. A Hopf algebra $H$ with a left integral $\Lambda$ ($y\Lambda = \varepsilon(y)\Lambda$) and a form $\lambda$ with $\sum \Lambda_{(1)}\,\lambda(\Lambda_{(2)}) = 1$ carries, besides its multiplicative $\Delta$, a second comultiplication built from $\lambda$ and $\Lambda$. That second one is the Frobenius comultiplication. The antipode is then determined by the pair:

```tex
\[
  S(a) = \sum \Lambda_{(1)}\, \lambda\bigl(a \Lambda_{(2)}\bigr)
  \qquad \text{for every } a \in H .
\]
```

This holds over any commutative ring and needs no finite dimension, only the pair $(\Lambda, \lambda)$. A finite-dimensional Hopf algebra over a field has such a pair \cite{larson-sweedler1969}, for example the small quantum group $u_q(\mathfrak{sl}_2)$ at a root of unity. A generic $U_q(\mathfrak{sl}_2)$ has no nonzero integral, so the formula does not apply there.

In the aether as defined, $S$ is constrained but not determined. The two-coproduct shape would determine it. It would also change the axioms, so it is recorded here and not adopted.

Lean: `QOU.Core.RadfordAntipode.antipode_eq_integral_formula`, `antipode_tmul_one_mul_comul_integral`.
