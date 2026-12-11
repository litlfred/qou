The discriminant of three quantities does not change when they are permuted, so it can be written in the three elementary symmetric functions alone, and the hypotheses fix exactly those three numbers. The identity is therefore a substitution into one universal formula. Irreducibility is the rational root theorem applied to a cubic, and the two non-square facts are a sign and a size check.

**Step 1: the discriminant is a polynomial in $e_1, e_2, e_3$.** Put $e_1 = y_1 + y_2 + y_3$, $e_2 = y_1y_2 + y_1y_3 + y_2y_3$ and $e_3 = y_1y_2y_3$. Exchanging two of the $y_i$ changes the sign of $(y_1 - y_2)(y_1 - y_3)(y_2 - y_3)$, so its square is invariant under every permutation. By the fundamental theorem on symmetric polynomials over $\mathbb{Z}$ it is an integer polynomial in $e_1, e_2, e_3$, namely

$$
\bigl((y_1 - y_2)(y_1 - y_3)(y_2 - y_3)\bigr)^{2}
= e_1^{2}e_2^{2} - 4e_2^{3} - 4e_1^{3}e_3 + 18\,e_1e_2e_3 - 27\,e_3^{2} .
$$

Both sides are polynomials with integer coefficients in $y_1, y_2, y_3$, and they agree after expansion. An identity of integer polynomials holds after substituting elements of any commutative ring, which is why the statement needs no ordering, no square root and no limit.

**Step 2: substitute the Vieta values.** The hypotheses say $e_1 = 2$, $e_2 = 3$, $e_3 = 1$. The right-hand side becomes

$$
4 \cdot 9 - 4 \cdot 27 - 4 \cdot 8 + 18 \cdot 6 - 27 = 36 - 108 - 32 + 108 - 27 = -23 .
$$

This proves the displayed identity. The hypotheses are exactly the statement that $(X - y_1)(X - y_2)(X - y_3) = f(X)$, since a monic cubic is $X^{3} - e_1X^{2} + e_2X - e_3$; so $-23$ is the discriminant of $f$.

**Step 3: $f$ has no rational root.** A rational root of a monic polynomial with integer coefficients is an integer, by the rational root theorem: its denominator divides the leading coefficient $1$. If an integer $n$ is a root, then $n\,(n^{2} - 2n + 3) = 1$, so $n$ divides $1$ and $n = \pm 1$. But $f(1) = 1$ and $f(-1) = -7$, so neither is a root.

**Step 4: $f$ is irreducible over $\mathbb{Q}$.** If $f$ factored over $\mathbb{Q}$ into monic factors of positive degree, the degrees would add to $3$, so one factor would be linear, $X - r$ with $r \in \mathbb{Q}$, and $r$ would be a root of $f$. Step 3 rules this out.

**Step 5: the two non-squares.** A square of a rational number is nonnegative, so $-23$ is not one. The product $(-7)(-23) = 161$ is a positive integer, and a rational number whose square is an integer is itself an integer, since its denominator is $1$; but $12^{2} = 144 < 161 < 169 = 13^{2}$, so no integer squares to $161$. $\blacksquare$
