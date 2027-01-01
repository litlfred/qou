*Let $J_N(q) \in \mathbb{Z}[q^{\pm 1}]$ be the coloured Jones polynomial of [the diagram of the twist knot $5_2$](#meqou-geometry-and-mass:thm:coloured-jones-twist-knots) in the $N$-dimensional
representation, with value $1$ at the unknot. The coloured Jones polynomial of the closed braid*

$$
\widehat{\beta}, \qquad \beta = \sigma_1^3\, \sigma_2\, \sigma_1^{-1}\, \sigma_2,
$$

*is $J_N(q^{-1})$ for every $N \ge 1$. This holds over every commutative ring and at every unit $q^{1/4}$.*

The closure of $\beta$ is the knot $5_2$ in one of its two mirror images, and the twist knot diagram shows the other one. The value at $q^{-1}$ is the value of the mirror
image. The theorem compares the polynomials by a computation. It does not use that the two knots are the same.

**Proof.** The idea is to close one strand of the braid, and then to turn the picture by a quarter turn until only a clasp and four crossings in a row are left.

Let $V$ be the representation of dimension $N = m + 1$, let $\check R$ be the action of a crossing on $V \otimes V$, and let $\theta$ be the factor of a curl. For an operator $Z$ on $V \otimes V$ let
$\operatorname{rot} Z$ be its quarter turn: one input is bent up to an output, and one output is bent down to an input. Then $\operatorname{rot} \check R = \check R^{-1}$ and
$\operatorname{rot}\operatorname{rot} \check R^k = \check R^k$. Put $X = \operatorname{rot}(\check R^2)$ and $\bar X = \operatorname{rot}(\check R^{-2})$. These are the two clasps. Work first where $q$ is generic.

*Step 1: close the third strand.* The braid is conjugate to $\sigma_2 \sigma_1^{-1} \sigma_2 \sigma_1^3$. Only the two letters $\sigma_2$ touch the third strand. When it is closed, the first three letters
become an operator on two strands, the hook. A quarter turn of the hook is $\pm \bar X \check R$. So the state sum is

$$
(-1)^m \operatorname{tr}\bigl((K \otimes K)\, \check R\, \rho\, \bar X\bigr), \qquad \rho = \operatorname{rot}(\check R^3),
$$

where $K$ is the weight that makes the closure invariant.

*Step 2: slide a crossing through a cup.* For every $k \ge 1$

$$
\check R \cdot \operatorname{rot}(\check R^{k+1}) \;=\; (-1)^m \theta^{-1} \operatorname{rot}\bigl(\check R^{-1} \operatorname{rot}(\check R^k)\bigr).
$$

To see this, draw $\operatorname{rot}(\check R^{k+1})$ as $k + 1$ crossings with a cup below. The crossing next to the cup turns into its inverse on the other side of the cup. The other $k$ crossings now lie between
$\check R$ and $\check R^{-1}$ on the last two of three strands. By the braid relation they slide to the first two strands. The crossing that is left at the cup is a curl, and it gives the
factor $(-1)^m\theta^{-1}$.

*Step 3: turn back.* By step 2 with $k = 2$, $\check R \rho$ is $(-1)^m\theta^{-1} \operatorname{rot}(\check R^{-1} X)$. Move this quarter turn to the other factor of the trace, where it turns $\bar X$ into
$\check R^{-2}$. This leaves the trace of $\check R^{-1} X \check R^{-2}$. The two clasps differ by one crossing, $X = (-1)^m \theta^{-1} \check R^{-1} \bar X$, and $\bar X$ commutes with $\check R$. So the state sum is

$$
(-1)^m\, \theta^{-2} \operatorname{tr}\bigl((K \otimes K)\, \bar X\, \check R^{-4}\bigr).
$$

*Step 4: compare.* The state sum of the diagram of $5_2$ is the same expression with $X \check R^4$ in place of $\bar X \check R^{-4}$, by the proof of [the formula for twist knots](#meqou-geometry-and-mass:thm:coloured-jones-twist-knots).
On each irreducible summand of $V \otimes V$ these operators are numbers, and $\bar X \check R^{-4}$ at $q$ is the number of $X \check R^4$ at $q^{-1}$. The writhe of the braid is $4$ and the writhe of the diagram is
$-6$, and together with $\theta^{-2}$ the framing factors agree. So the two normalised polynomials agree for generic $q$, up to $q \mapsto q^{-1}$. Both have integer coefficients, so they agree at every unit of every
commutative ring. $\square$
