*Proof.* Write $F(x, y)$ for the five-term relation $[x] + \bigl[\tfrac{y}{x}\bigr] + \bigl[\tfrac{1-x}{1-y}\bigr] = [y] + \bigl[\tfrac{y(1-x)}{x(1-y)}\bigr]$. Two consequences are used. The sum $[z] + [1-z]$ is the same for $z$ and $z'$, if $z - z'$ is a unit. And $2([z] + [1/z]) = 0$, if there is a unit $a$ for which $1 - a$ and $1 - az$ are units. In each case below, such an $a$ is a product of the given units and their inverses.

*Quarter turn.* Write $\{z\} = [z] + [1/z]$. The class of a crossing and the class of the turned crossing, each with its sign, differ by $\pm\bigl(\{\tfrac{w_l}{w_b}\} + \{\tfrac{w_t w_b}{w_l w_r}\} - \{\tfrac{w_t}{w_r}\}\bigr)$. For the three fractions take $a = w_r/w_t$, $a = w_l/w_b$ and $a = w_b/w_l$.

*First move.* Put $v = (w_b - w_l)/w_b$. The shapes are $1+v$, $1-v$, $\tfrac{1}{1-v^2}$ upright and $\tfrac{1}{1-v}$, $\tfrac{1}{1+v}$ upside down. The relation $F(v, v^2)$ is $2[v] + \bigl[\tfrac{1}{1+v}\bigr] = [v^2] + \bigl[\tfrac{v}{1+v}\bigr]$. Replace $[v]$, $[v^2]$ and $\bigl[\tfrac{v}{1+v}\bigr]$ by the classes of $1-v$, $1-v^2$ and $\tfrac{1}{1+v}$. The constants $[z] + [1-z]$ cancel, and
$$
  2\Bigl[\tfrac{1}{1+v}\Bigr] + [1 - v^2] = 2[1-v] .
$$
Up to $2([z] + [1/z]) = 0$, two times the class of the crossing is $4[1-v] - 4\bigl[\tfrac{1}{1+v}\bigr] - 2[1-v^2]$, which is therefore $0$.

*Second move.* The ten shapes cancel in pairs: the two shapes $\tfrac{w_t w_b}{w_l w_r}$ are equal, with opposite signs, and the other eight form four pairs $z$, $1/z$ with equal signs. For $z = w_r/w_b$ take $a = w_l/w_t$, where $t$ is the region between the crossings. Then $1 - a$ and $1 - az$ are units, since they are $w_t - w_l$ and $w_t w_b - w_l w_r$ over units. The other three pairs are alike.

*Third move.* Put $x_1 = L B_2 - X B_1$ and $x_2 = X G - T_2 B_2$. The class before minus the class after is the sum of six five-term relations, each read as left side minus right side, with the signs in the last column, up to the two consequences above:

| $x$ | $y$ | sign |
|---|---|---|
| $B_1/B_2$ | $B_1 X/(L B_2)$ | $-$ |
| $B_2/B_1$ | $B_2 Y/(B_1 G)$ | $+$ |
| $X/L$ | $T_1 X/(L T_2)$ | $-$ |
| $T_1/T_2$ | $Y/G$ | $-$ |
| $-B_2 T_2/x_2$ | $B_2 (L - X)/x_1$ | $-$ |
| $-x_2/(B_1 T_1)$ | $x_1/(B_1 (L - X))$ | $-$ |

The thirty tiles and the thirty classes in the six relations cancel, and the constants $[z] + [1-z]$ cancel too. All of $x$, $1-x$, $y$, $1-y$ and $x-y$ are, up to sign, products of the given units and their inverses. This uses identities such as $(G - Y)(L - X) = -(B_1 - B_2)(T_1 - T_2)$ and $L Y - T_1 B_1 = X G - T_2 B_2$, which follow from the two equations. $\square$
