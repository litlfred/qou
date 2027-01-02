Let $R$ be a commutative ring and let $z, t \in R$ be units. The *oriented skein category* $\mathcal{OS}(z, t)$ has as objects the words in two letters $\uparrow$, $\downarrow$. A morphism from $a$ to $b$ is an $R$-linear combination of oriented diagrams in a strip, with the lower boundary $a$ and the upper boundary $b$, up to planar isotopy, the second and third Reidemeister move and the framed form of the first, with three local relations:

- a positive crossing minus a negative crossing is $z$ times two parallel strands;
- a positive curl may be removed with the factor $t$;
- a small separate circle may be removed with the factor $(t - t^{-1})/z$.

Diagrams are composed by stacking, $gf$ is $g$ on top of $f$, and $\otimes$ puts them side by side. The empty word is $\emptystrand$.

*The category $\mathcal{OS}(z, t)$ is isomorphic to the strict $R$-linear monoidal category with two generating objects $E$, $F$, four generating morphisms*
$$
  S \colon E \otimes E \to E \otimes E , \quad T \colon F \otimes E \to E \otimes F , \quad C \colon \emptystrand \to F \otimes E , \quad D \colon E \otimes F \to \emptystrand ,
$$
*and the relations*

1. $S^2 = z S + 1$;
2. $(S \otimes 1)(1 \otimes S)(S \otimes 1) = (1 \otimes S)(S \otimes 1)(1 \otimes S)$ *on* $E \otimes E \otimes E$;
3. $(D \otimes 1_E)(1_E \otimes C) = 1_E$ *and* $(1_F \otimes D)(C \otimes 1_F) = 1_F$;
4. *$T$ is invertible, and* $T^{-1} = (1_F \otimes 1_E \otimes D)(1_F \otimes S \otimes 1_F)(C \otimes 1_E \otimes 1_F)$;
5. $t\,D\,T\,C = (t - t^{-1})/z$.

*The isomorphism is the identity on words, with $E = {\uparrow}$ and $F = {\downarrow}$. It sends $S$ to the positive crossing of two upward strands, $T$ to the crossing in which the downward strand joins the lower left to the upper right corner and is on top (a negative crossing), $C$ to the cup and $D$ to the cap.*

*Use.* To define a monoidal functor from $\mathcal{OS}(z, t)$ to an $R$-linear monoidal category one has to give two objects and four morphisms, and to check the five relations. Two such $R$-linear monoidal functors that agree on $E$, $F$, $S$, $T$, $C$, $D$ up to isomorphism are isomorphic as monoidal functors. A link diagram that is not empty is an element of $\mathrm{End}(\emptystrand)$, which is $R$ by \cite[Thm. 1.2]{brundan2017}. If one removes a factor $t$ for each positive crossing and $t^{-1}$ for each negative one, this element is the Homfly polynomial times the value of one circle.

*Example.* Let $V$ be the vector representation of $U_q(\mathfrak{gl}_N)$. Then $E = V$, $F = V^*$, and the braiding of $V$ with itself, normalised to the eigenvalue $q$ on the quantum symmetric square and $-q^{-1}$ on the exterior square, is a value for $S$ with $z = q - q^{-1}$ and $t = q^N$. Here $q - q^{-1}$ has to be a unit, and the circle is the quantum integer $[N]$.

The theorem is stated in this form by Brundan \cite[Thm. 1.1]{brundan2017}, who derives it from a presentation of the category of framed tangles by Turaev \cite{turaev1994}. The category goes back to Turaev \cite{turaev1990-operator-invariants}. Its closure on an annulus is the algebra $\mathcal{C}$ of [the page on the Homfly skein of the annulus](#prop:homfly-skein-of-the-annulus), with $z = s - s^{-1}$ and $t = v^{-1}$, if $s - s^{-1}$ is a unit.
