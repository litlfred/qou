The idea is that the decoration is, by definition, the difference of the two
bar-conjugate powers $q^{w}$ and $q^{-w}$, and any such difference is divisible by
$h = q - q^{-1}$, with quotient the quantum integer $[w]_q$. That divisibility is the
quantum analogue of $x^w - y^w = (x - y)(x^{w-1} + x^{w-2}y + \cdots + y^{w-1})$ at
$x = q$, $y = q^{-1}$. The torus knot enters only through its writhe, which is a
count of crossings.

Work over any commutative ring $R$ in which $q$ is a unit, so that $q^{-1}$ exists and
no division by $h$ is ever needed.

*Step 1: the writhe of the torus braid.* The braid
$\beta_{m,p} = (\sigma_1 \sigma_2 \cdots \sigma_{m-1})^p$ is a product of $p$ copies of
a word with $m - 1$ positive generators and no inverses. Its writhe, the signed count
of crossings, is therefore $w = (m-1)p$. In the trivial representation of $H_m(q)$ each
generator acts by $q$, so $\beta_{m,p}$ acts by $q^{w}$, and
[the top-channel decoration](#def:torus-knot-top-channel-decoration) is
$\delta^{\mathrm{top}}_q(T_{m,p}) = q^{w} - q^{-w}$ by definition.

*Step 2: the quantum integer without division.* Write
$$
  [w]_q \;=\; \sum_{i=0}^{w-1} q^{i}\,q^{-(w-1-i)}
  \;=\; q^{w-1} + q^{w-3} + \cdots + q^{-(w-1)} ,
$$
a sum of $w$ terms whose exponents drop by $2$ from $w-1$ to $-(w-1)$. This is a
Laurent polynomial, defined for every $q$, including the values where $h = 0$.

*Step 3: the telescoping product.* Multiply $[w]_q$ by $q$ and by $q^{-1}$:
$$
  q\,[w]_q = q^{w} + q^{w-2} + \cdots + q^{-(w-2)},
  \qquad
  q^{-1}[w]_q = q^{w-2} + \cdots + q^{-(w-2)} + q^{-w}.
$$
The two lists share every term except the first of the left one and the last of the
right one, so subtracting gives
$$
  (q - q^{-1})\,[w]_q \;=\; q^{w} - q^{-w} .
$$
This is the geometric-sum identity $(x - y)\sum_{i<w} x^{i}y^{w-1-i} = x^w - y^w$ at
$x = q$, $y = q^{-1}$. For $w = 0$ both sides are $0$, the sum being empty.

Combining Steps 1 and 3 with $w = (m-1)p$ gives
$\delta^{\mathrm{top}}_q(T_{m,p}) = h\,[(m-1)p]_q$. Where $h$ is invertible, for
instance over a field with $q^2 \neq 1$, this is the familiar quotient
$[w]_q = (q^{w} - q^{-w})/(q - q^{-1})$.

The algebraic identity holds for every pair $(m, p)$. The hypothesis $m \le p$ plays no
role in the factorisation; it is what makes the left-hand side an invariant of the
knot, since it fixes the presentation on the braid index and hence the value of $w$.
For $m = 2$ the writhe is $w = p$ and the formula reads
$\delta^{\mathrm{top}}_q(T_{2,p}) = h\,[p]_q$. ∎
