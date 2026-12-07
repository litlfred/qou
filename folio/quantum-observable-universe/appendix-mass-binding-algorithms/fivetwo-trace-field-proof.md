The discriminant of three quantities does not change when they are permuted, so it can be written in the three elementary symmetric functions alone, and the hypotheses fix exactly those three numbers. The identity is therefore a substitution into one universal formula. The statements about the field are a second layer: they combine the value $-23$ with three standard facts about cubic fields and with the classical identification of the $5_2$ shapes.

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

This proves the displayed identity. The hypotheses are exactly the statement that $(X - y_1)(X - y_2)(X - y_3) = X^{3} - 2X^{2} + 3X - 1$, since a monic cubic is $X^{3} - e_1X^{2} + e_2X - e_3$; so $-23$ is the discriminant of the polynomial $f(X) = X^{3} - 2X^{2} + 3X - 1$.

**Step 3: $f$ defines a cubic field of discriminant $-23$ with one real place.** A rational root of a monic integer polynomial is an integer dividing the constant term, so it would be $\pm 1$; but $f(1) = 1$ and $f(-1) = -7$. A cubic with no rational root has no linear factor, so $f$ is irreducible and $K = \mathbb{Q}[\xi]$ with $f(\xi) = 0$ is a field of degree $3$. For the order $\mathbb{Z}[\xi]$ the discriminants satisfy $\mathrm{disc}(f) = [\mathcal{O}_K : \mathbb{Z}[\xi]]^{2}\,d_K$. The index squared divides $-23$, which is squarefree, so the index is $1$ and $d_K = -23$. Over $\mathbb{R}$, a cubic with three real roots has a nonnegative discriminant (a square of a real number), so a negative discriminant forces one real root and one complex-conjugate pair. Hence $K$ has one real embedding and one complex pair, which is the signature recorded in the statement.

**Step 4: the identification with the invariant trace field.** This step uses more than the identity. The $5_2$ complement has an ideal triangulation by three tetrahedra whose shapes lie in $\mathbb{Q}(\theta)$ for a root $\theta$ of $f$ and satisfy every gluing equation exactly ([shape fields of hyperbolic knots](#prop:hyperbolic-knot-shape-fields)). The shapes of the geometric solution are non-real, so they do not lie in $\mathbb{Q}$; since $K$ has degree $3$ it has no field strictly between $\mathbb{Q}$ and $K$, so the shapes generate all of $K$. By the theorem of Neumann and Reid \cite{neumann-reid} the shape field equals the invariant trace field. That the triangulation is a triangulation of the $5_2$ complement, with its complete hyperbolic structure, is Thurston's hyperbolisation \cite{thurston1978} together with Mostow rigidity \cite{mostow1968}; we use these classical results and do not prove them here. With them, the invariant trace field of $5_2$ is the cubic field of discriminant $-23$.

**Step 5: the one quadratic field.** Let $L$ be the splitting field of $f$. The Galois group of an irreducible cubic is $A_3$ when its discriminant is a rational square and $S_3$ otherwise; $-23$ is negative, hence not a square, so $\mathrm{Gal}(L/\mathbb{Q}) = S_3$. The group $S_3$ has exactly one subgroup of index $2$, namely $A_3$, so $L$ has exactly one quadratic subfield. For the three roots $y_1, y_2, y_3$ of $f$ in $L$, the element $\delta = (y_1 - y_2)(y_1 - y_3)(y_2 - y_3)$ is fixed by even permutations and negated by odd ones, and $\delta^{2} = -23$ by Step 2, so that subfield is $\mathbb{Q}(\delta) = \mathbb{Q}(\sqrt{-23})$. The field $K$ itself has no quadratic subfield, because $2$ does not divide $3$.

**Step 6: why $\mathbb{Q}(\sqrt{-7})$ is excluded.** By the tower law a subfield of $K$ has degree dividing $3$, so $\mathbb{Q}(\sqrt{-7})$ is not a subfield of $K$. It is not a subfield of $L$ either: the only quadratic subfield of $L$ is $\mathbb{Q}(\sqrt{-23})$, and $\mathbb{Q}(\sqrt{-7}) = \mathbb{Q}(\sqrt{-23})$ would require $(-7)(-23) = 161$ to be a rational square, which it is not. The quadratic field of the Alexander polynomial and the quadratic field of the shape field are therefore different fields, as the statement asserts. $\blacksquare$
