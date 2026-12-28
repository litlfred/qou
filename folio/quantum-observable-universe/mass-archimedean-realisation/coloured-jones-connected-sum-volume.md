*Let $J_N$ be the normalised coloured Jones polynomial in the $N$-dimensional representation, with $J_N(\text{unknot}) = 1$.*

1. *Let $L$ be a connected sum of the oriented links $L_1$ and $L_2$. Then $J_N(L) = J_N(L_1)\, J_N(L_2)$ for every $N \ge 1$. This holds over every commutative ring and at every unit $q^{1/4}$.*
2. *Let $K_d = 4_1 \# \cdots \# 4_1$ be a connected sum of $d \ge 0$ figure-eight knots. Then*

$$
\lim_{N \to \infty} \frac{2\pi}{N} \log \bigl| J_N(K_d;\, e^{2\pi i/N}) \bigr| \;=\; d \cdot \mathrm{Vol}(4_1) \;=\; 2d\,\mathrm{Cl}_2(\pi/3).
$$

For $d \ge 2$ the knot $K_d$ is composite, so it is not hyperbolic, but the limit is not $0$. This is why the
[volume conjecture](#conj:kashaev-volume-conjecture) is stated for hyperbolic knots only. The product formula is well known; Murakami and Murakami use it, and note
that Kashaev's conjecture for hyperbolic knots gives the limit for their connected sums \cite{murakami-murakami2001}.

**Proof.** The idea is the one for [the HOMFLY-PT polynomial](#prop:connected-sum-multiplicativity): draw the connected sum as one closed braid in which the two summands
share a single strand, and close the strands of one summand first.

*Step 1: a braid with one open strand acts as a number.* Colour every strand by the $N$-dimensional representation $V$ of quantum $\mathfrak{sl}_2$. A braid $\beta$ then acts on a tensor power of $V$. Close all
strands except the first, with the weight that makes the closure invariant. The result is a map $V \to V$ that commutes with the
action of the quantum group. Since $V$ is irreducible for generic $q$, the map is a number, and this number is $J_N$ of the closure of $\beta$. It is a Laurent polynomial in
$q^{1/4}$ with integer coefficients, so the identity carries over to every commutative ring.

*Step 2: the product formula.* Every connected sum $L$ is the closure of a [braid split along one shared strand](#prop:closed-braid-connected-sum): a braid
$\beta_1$ on the strands $1, \dots, k$ and a braid $\beta_2$ on the strands from $k$ on, whose closures are $L_1$ and $L_2$. Close the strands after $k$. They meet only
$\beta_2$, so by step 1 what is left of $\beta_2$ on the strand $k$ is the number $J_N(L_2)$. Take it out, and close the other strands of
$\beta_1$. This gives $J_N(L_1)$. The framing factors agree because the writhe is additive.

*Step 3: the limit.* By step 2, $J_N(K_d) = J_N(4_1)^d$, and $J_N(4_1; e^{2\pi i/N})$ is
[the positive sum $\langle 4_1 \rangle_N$](#thm:volume-conjecture-figure-eight-borromean). So the logarithm of the absolute value is $d$ times the one for $4_1$, and the limit is $d$ times
$\mathrm{Vol}(4_1)$. $\square$
