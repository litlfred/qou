The product is invariant under the bar involution because the involution swaps its two factors, and a function of $q$ with that symmetry is a function of $q^2 + q^{-2}$. Steps 1 and 2 compute the two factors and their product; Step 3 reads off the coordinate.

**Step 1: the loop values.** Take $z = \frac{q^3}{q^2+1}$. Then
$$
z - (q - q^{-1}) = \frac{q^4 - (q^2 - 1)(q^2 + 1)}{q(q^2+1)} = \frac{1}{q(q^2+1)} = z_- ,
$$
and substituting $q^{-1}$ into $z$ gives $\frac{q^{-3}}{q^{-2} + 1} = \frac{1}{q(q^2 + 1)}$. So the [bar involution](#meqou-foundations:def:bar-involution) $q \mapsto q^{-1}$ exchanges $z$ and $z_-$. The product of the two loop values is therefore bar-invariant.

**Step 2: the product.** It simplifies to
$$
z\,z_- = \frac{q^2}{(q^2 + 1)^2} = \frac{1}{(q + q^{-1})^2} = \frac{1}{[2]_q^{\,2}} .
$$

**Step 3: the coordinate.** With $w = z\,z_-$,
$$
x = \frac{1}{2w} - 1 = \frac{q^2 + 2 + q^{-2}}{2} - 1 = \frac{q^2 + q^{-2}}{2},
$$
which is $\cosh 2\eta$ when $q = e^{\eta}$. Equivalently, $w = \frac{1}{q^2 + 2 + q^{-2}} = \frac{1}{2(\cosh 2\eta + 1)}$. For real $\eta$, $x \ge 1$, with equality only at $q = 1$, so $x$ is a genuine toroidal coordinate. With the [toroidal change of variables](#prop:toroidal-harmonics-delta-lambda), the half-integer toroidal harmonics in $\cosh 2\eta$ are exactly the solutions of its $w$-equation at $w = z\,z_-$. ∎
