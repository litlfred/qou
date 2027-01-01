Let $\mathbf{C}$ be a braided monoidal category linear over a commutative ring $R$, with $R$-bilinear tensor product.

1. **Independent strands have no maps between them.** *Let $S$ and $T$ be [independent families](#meqou-foundations:def:independent-strands), let $X$ be a tensor product of members of $S$ and $Y$ one of members of $T$. If $\mathrm{Hom}(X, \varnothing) = 0$ or $\mathrm{Hom}(\varnothing, Y) = 0$, then $\mathrm{Hom}(X, Y) = 0$.*
2. **A joined strand is not a sum.** *Let $X$ and $Y$ be complementary parts of an object $Z$: there are maps $i \colon X \to Z$, $p \colon Z \to X$, $j \colon Y \to Z$ and $r \colon Z \to Y$ with $p\,i = \mathrm{id}_X$, $r\,j = \mathrm{id}_Y$ and $r\,i = 0$. If the crossing of $Z$ with itself satisfies*
$$
  \beta_{Z,Z}^2 = a\,\beta_{Z,Z} + b\,\mathrm{id}, \qquad a, b \in R,
$$
*then $a \cdot \mathrm{id}_{X \otimes Y} = 0$. In particular, if $a$ is a unit, then $X \otimes Y = 0$.*
3. **The mixing term.** *On the letters $z_1, \dots, z_n$ of the vector strand of $\mathrm{SU}_q(n)$, with $q$ a unit of $R$, let*
$$
  \beta(z_a \otimes z_a) = q\, z_a \otimes z_a, \qquad
  \beta(z_a \otimes z_b) = z_b \otimes z_a + (q - q^{-1})\, z_a \otimes z_b, \qquad
  \beta(z_b \otimes z_a) = z_a \otimes z_b \qquad (a < b).
$$
*Then $\beta^2 = (q - q^{-1})\,\beta + 1$, and the full turn of two different letters is*
$$
  \beta^2(z_a \otimes z_b) = (q - q^{-1})\, z_b \otimes z_a + \bigl(1 + (q - q^{-1})^2\bigr)\, z_a \otimes z_b \qquad (a < b).
$$
*It is a multiple of $z_a \otimes z_b$ only if $q = q^{-1}$.*
4. **Twelve mixed pairs.** *Of the $25$ pairs of one letter and one dual letter, for three colour letters and two weak letters, exactly $12$ join a colour letter with a weak letter.*

Item 2 is about one braided category. It does not forbid a larger symmetry that breaks. It says that the crossing of the larger strand cannot survive when the strand falls apart into a sum.
