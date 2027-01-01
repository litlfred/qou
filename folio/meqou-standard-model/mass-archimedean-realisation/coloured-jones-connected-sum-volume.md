*Let $J_N$ be the normalised coloured Jones polynomial in the $N$-dimensional representation, with $J_N(\text{unknot}) = 1$.*

1. *Let $L$ be a connected sum of the oriented links $L_1$ and $L_2$. Then $J_N(L) = J_N(L_1)\, J_N(L_2)$ for every $N \ge 1$. This holds over every commutative ring and at every unit $q^{1/4}$.*
2. *Every two links have a connected sum. Let $L$ be obtained by connected sums from $a$ figure-eight knots, $b$ copies of the Borromean rings, $c$ knots $5_2$
and any number of torus knots. Then $J_N(L; e^{2\pi i/N}) \ne 0$ for all large $N$, and*

$$
\lim_{N \to \infty} \frac{2\pi}{N} \log \bigl| J_N(L;\, e^{2\pi i/N}) \bigr| \;=\; a \cdot \mathrm{Vol}(4_1) + b \cdot \mathrm{Vol}(\mathrm{Bor}) + c \cdot \mathrm{Vol}(5_2)
\;=\; 2a\,\mathrm{Cl}_2(\pi/3) + 8b\,\mathrm{Cl}_2(\pi/2) + c \cdot \mathrm{Vol}(5_2).
$$

The knots $5_2$ are given as closures of the braid $\sigma_1^3\sigma_2\sigma_1^{-1}\sigma_2$. A sum of $a \ge 2$ figure-eight knots is a composite knot, so it is not hyperbolic, but the limit is not $0$. This is why the
[volume conjecture](#conj:kashaev-volume-conjecture) is stated for hyperbolic knots only. The product formula is well known; Murakami and Murakami use it, and note
that Kashaev's conjecture for hyperbolic knots gives the limit for their connected sums \cite{murakami-murakami2001}.

**Proof.** The idea is the one for [the HOMFLY-PT polynomial](#meqou-foundations:prop:connected-sum-multiplicativity): draw the connected sum as one closed braid in which the two summands
share a single strand, and close the strands of one summand first.

*Step 1: a braid with one open strand acts as a number.* Colour every strand by the $N$-dimensional representation $V$ of quantum $\mathfrak{sl}_2$. A braid $\beta$ then acts on a tensor power of $V$. Close all
strands except the first, with the weight that makes the closure invariant. The result is a map $V \to V$ that commutes with the
action of the quantum group. Since $V$ is irreducible for generic $q$, the map is a number, and this number is $J_N$ of the closure of $\beta$. It is a Laurent polynomial in
$q^{1/4}$ with integer coefficients, so the identity carries over to every commutative ring.

*Step 2: the product formula.* Every connected sum $L$ is the closure of a [braid split along one shared strand](#meqou-foundations:prop:closed-braid-connected-sum): a braid
$\beta_1$ on the strands $1, \dots, k$ and a braid $\beta_2$ on the strands from $k$ on, whose closures are $L_1$ and $L_2$. Close the strands after $k$. They meet only
$\beta_2$, so by step 1 what is left of $\beta_2$ on the strand $k$ is the number $J_N(L_2)$. Take it out, and close the other strands of
$\beta_1$. This gives $J_N(L_1)$. The framing factors agree because the writhe is additive.

*Step 3: connected sums exist.* Write both links as closed braids and let the two braids share one strand. The closure of the combined braid is a connected
sum of the two links.

*Step 4: the limit.* For the summands the limit is known: it is the volume for
[the figure-eight knot and the Borromean rings](#meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture) and for [the knot $5_2$](#thm:volume-conjecture-five-two), and $0$ for [torus knots](#meqou-geometry-and-mass:thm:torus-knot-kashaev-volume-zero).
For $5_2$ the theorem is about a diagram. The closed braid has [the same polynomials at $q^{-1}$](#thm:coloured-jones-five-two-braid), and at a root of unity this is the complex conjugate, with the same absolute value.
In each case $J_N \ne 0$ for large $N$, because the absolute value grows, or stays above $1/2$ for torus knots. By step 2 the value at $L$ is the product of the values at
the summands, so it is not $0$ for large $N$, and the logarithm of its absolute value is the sum of their logarithms. So the limits add. $\square$
