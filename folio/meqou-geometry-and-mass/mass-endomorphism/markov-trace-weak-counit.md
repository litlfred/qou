Whenever the quotient $A$ of the Hecke algebra by the radical of the Markov trace is finitely generated projective over the commutative base ring $R$ with unimodular trace pairing, the Markov trace is a Frobenius form on $A$. A Frobenius form is the counit of the coproduct that it induces, but this coproduct is not multiplicative in general. One can ask whether some other coproduct on $A$ has the trace as its counit and is compatible with the product. A *weak bialgebra*, in the sense of Gabriella Böhm, Florian Nill and Kornél Szlachányi \cite{bohm-nill-szlachanyi1999-weak-hopf}, asks for the least: the coproduct is coassociative and multiplicative, the counit $\varepsilon$ need not be multiplicative, and

$$
  \varepsilon(xyz) = \sum \varepsilon(x y_{(1)})\,\varepsilon(y_{(2)} z) = \sum \varepsilon(x y_{(2)})\,\varepsilon(y_{(1)} z),
$$

with two similar conditions on $\Delta(1)$ in place of $\Delta(1) = 1 \otimes 1$. Every bialgebra and every weak Hopf algebra is a weak bialgebra.

**Statement**

*Let $R$ be a commutative ring, $q \in R$ a unit, $n \geq 2$, and let $\mathrm{tr}$ be a Markov trace on the Hecke algebras over $R$ with parameter $z$. Let $A$ be the quotient of $H_n(R, q)$ by the radical $\{x : \mathrm{tr}(xy) = 0 \text{ for all } y\}$, with the induced form $\int_A$.*

1. *There is a coproduct on $A$ that makes it a weak bialgebra with counit $\int_A$ if and only if $(z - q)(z + q^{-1}) = 0$.*
2. *If $z\,[d] = q^{d}$ with $d \geq 1$ and $[d] = q^{1-d} + q^{3-d} + \cdots + q^{d-1}$, this condition is $[d-1]\,[d+1] = 0$.*

For the mass, $d = 2$ and $z = q^3/(1 + q^2)$, and the condition is $q^2 + 1 + q^{-2} = 0$. So over any commutative ring $R$ in which $q^2 + 1 + q^{-2} \neq 0$ (for example any integral domain in which $q^2$ is not a primitive third root of unity, and $q^2 \neq 1$ if $3 = 0$ in $R$), the integral $\int_A$ is not the counit of a weak Hopf algebra on $A$, for any number $n \geq 2$ of strands. The compatible structure is the Frobenius algebra $V^{\otimes n} \otimes (V^{\otimes n})^*$, whose counit gives $[2]^n$ times the Markov trace ([the mass of a closed braid](#thm:mass-of-a-closed-braid)).
