The knot $5_1$ is the torus knot $T(2, 5)$. The knot $10_{132}$ is hyperbolic \cite{livingston-moore-knotinfo}. [Their Jones polynomials agree](#rem:knot-exhaustiveness) up to mirror image. Here we show that the agreement holds for the fundamental strand of every $\mathfrak{sl}_N$. It follows from one skein rule and the Markov moves.

*Skein rules.* Let $R$ be a commutative ring, $u \in R$ a unit, and $z, d \in R$ with $z\,d = u - u^{-1}$. Let $P$ be a function that gives an element of $R$ for every braid on $m \ge 1$ strands, for all $m$. We assume three properties.

- The Markov moves do not change $P$. These are the conjugations, and $\beta \leftrightarrow \beta\,\sigma_m^{\pm 1}$ for $\beta$ on $m$ strands.
- A crossing can be exchanged: $u\, P(x\,\sigma_i) - u^{-1}\, P(x\,\sigma_i^{-1}) = z\, P(x)$.
- A strand added without crossings multiplies $P$ by $d$.

Let $c$ be the value of the braid on one strand. Its closure is the unknot.

This is the skein rule of the HOMFLY–PT polynomial. The rule for the two-variable polynomial of Kauffman is a different one.

*The two knots.* The closure of $\sigma_1^{-5}$ on two strands is $5_1$ with negative crossings. The closure of
$$
  \beta = \sigma_1^3\, \sigma_2^{-1}\, \sigma_1^{-2}\, \sigma_2^{-1}\, \sigma_3^{-1}\, \sigma_2\, \sigma_3^{-2}
$$
on four strands is $10_{132}$, in one of its two mirror forms \cite{livingston-moore-knotinfo}.

*For every such $P$*
$$
  P(\beta) = P(\sigma_1^{-5}) = u^4\, \bigl( 3 - 2u^2 + (4 - u^2)\, z^2 + z^4 \bigr)\; c .
$$

*Strands with $N$ states.* Let $q$ be a unit. For a strand with $N \ge 2$ states and the crossing with $\sigma - \sigma^{-1} = q - q^{-1}$, the closed trace of a braid, times $u^{-w}$, is such a function. Here $w$ is the sum of the exponents of the braid, $u = q^N$, $z = q - q^{-1}$ and $d = [N]$. So neither the strand with two states nor the colour strand, with $N = 3$, tells the two knots apart. Here $c = [N]$. With $N = 2$, and after division by $[2]$, the formula gives [the Jones polynomial](#thm:jones-markov-trace) $q^4 + q^8 - q^{10} + q^{12} - q^{14}$.

*Two parallel strands do tell them apart.* Replace the knot by two parallel copies with linking number zero, and take the closed trace with $N = 2$, times $u^{-w}$. The value is $1$ plus the value of the knot in the representation of dimension three of $\mathfrak{sl}_2$. This is not the strand with $N = 3$. In this representation the unknot has the value $[3]$, and the two braids have the values
$$
  \beta \colon \; -q^{-4} + 2 + q^6 + q^{10} + q^{14} + q^{16} - q^{24} - q^{30} - q^{40} + q^{44} ,
$$
$$
  \sigma_1^{-5} \colon \; q^6 + q^8 + q^{10} + q^{12} + q^{14} - q^{28} - q^{30} - q^{32} + q^{40} .
$$
We found these polynomials with a script, modulo the prime $2^{31} - 1$. Both values are Laurent polynomials in $q$ with integer coefficients, so they are different. The other mirror form of $5_1$ already has a different Jones polynomial. So two parallel strands distinguish $5_1$ from $10_{132}$.

*Strands needed.* The closure of $\beta$ has four strands, and no braid on fewer strands gives $10_{132}$ \cite{petrou-hikami2024}. The function $P$ cannot show this, since it has the same value at a braid on two strands.

**Earlier work.** The coincidence is well known. Petrou and Hikami state it for the HOMFLY–PT polynomial \cite{petrou-hikami2024}. They note that the lower bound of Morton, Franks and Williams for the number of strands is therefore only $2$ at $10_{132}$, while the true number is $4$. A skein rule with two parameters was found by Freyd, Yetter, Hoste, Lickorish, Millett and Ocneanu \cite{freyd-etal1985} and was described with traces on Hecke algebras by Jones \cite{jones1987}. Here $z$ need not be a unit, and the value $c$ is free.
