*Proof.* Write $F(x, y)$ for the five-term relation $[x] + \bigl[\tfrac{y}{x}\bigr] + \bigl[\tfrac{1-x}{1-y}\bigr] = [y] + \bigl[\tfrac{y(1-x)}{x(1-y)}\bigr]$. Write $\{z\} = [z] + [1/z]$. Three consequences are used.

- The sum $[z] + [1-z]$ is the same for $z$ and $z'$, if $z - z'$ is a unit.
- $\{z z'\} = \{z\} + \{z'\}$, if $1-z$, $1-z'$ and $1-zz'$ are units.
- $2\{z\} = 0$, if there is a unit $a$ for which $1 - a$ and $1 - az$ are units.

In each case below, such an $a$ is a product of the given units and their inverses.

*Quarter turn.* The class of a crossing and the class of the turned crossing, each with its sign, differ by $\pm\bigl(\{\tfrac{w_l}{w_b}\} + \{\tfrac{w_t w_b}{w_l w_r}\} - \{\tfrac{w_t}{w_r}\}\bigr)$. The product of the first two fractions is the third, so this is $0$.

*First move.* Put $v = (w_b - w_l)/w_b$. The shapes are $1+v$, $1-v$, $\tfrac{1}{1-v^2}$ upright and $\tfrac{1}{1-v}$, $\tfrac{1}{1+v}$ upside down. The relation $F(v, v^2)$ is $2[v] + \bigl[\tfrac{1}{1+v}\bigr] = [v^2] + \bigl[\tfrac{v}{1+v}\bigr]$. Replace $[v]$, $[v^2]$ and $\bigl[\tfrac{v}{1+v}\bigr]$ by the classes of $1-v$, $1-v^2$ and $\tfrac{1}{1+v}$. The constants $[z] + [1-z]$ cancel, and
$$
  2\Bigl[\tfrac{1}{1+v}\Bigr] + [1 - v^2] = 2[1-v] .
$$
Since $\{1-v^2\} = \{1+v\} + \{1-v\}$, the class of the crossing, with sign $+1$, is $2[1+v] + 2[1-v] - [1-v^2]$. By the last equation this is $2\{1+v\}$, which is $0$, with $a = 1 - v$.

*Second move.* The two shapes $p = \tfrac{w_t w_b}{w_l w_r}$ are equal, with opposite signs, and cancel. Here $t$ is the region between the crossings. The other eight shapes form the sum $\pm\bigl(\{\tfrac{w_r}{w_b}\} + \{\tfrac{w_l}{w_b}\} - \{\tfrac{w_t}{w_r}\} - \{\tfrac{w_t}{w_l}\}\bigr)$. Now $\{\tfrac{w_l}{w_b}\} + \{p\} = \{\tfrac{w_t}{w_r}\}$ and $\{\tfrac{w_r}{w_b}\} + \{p\} = \{\tfrac{w_t}{w_l}\}$. So the sum is $\mp 2\{p\} = 0$, with $a = w_r/w_t$.

*Third move.* Put $x_1 = L B_2 - X B_1$ and $x_2 = X G - T_2 B_2$. The class before minus the class after is the sum of six five-term relations, each read as left side minus right side, with the signs in the last column, and of terms $[z] + [1-z]$ and $\pm\{z\}$:

| $x$ | $y$ | sign |
|---|---|---|
| $B_1/B_2$ | $B_1 X/(L B_2)$ | $-$ |
| $B_2/B_1$ | $B_2 Y/(B_1 G)$ | $+$ |
| $X/L$ | $T_1 X/(L T_2)$ | $-$ |
| $T_1/T_2$ | $Y/G$ | $-$ |
| $-B_2 T_2/x_2$ | $B_2 (L - X)/x_1$ | $-$ |
| $-x_2/(B_1 T_1)$ | $x_1/(B_1 (L - X))$ | $-$ |

The constants $[z] + [1-z]$ cancel. The product of the $z$ in the terms $\{z\}$ is a square. With eight products $zz'$, for which $1-z$, $1-z'$ and $1-zz'$ are units, the sum of these terms becomes a sum of terms $2\{z\}$, so it is $0$. All of $x$, $1-x$, $y$, $1-y$ and $x-y$ are, up to sign, products of the given units and their inverses. This uses identities such as $(G - Y)(L - X) = -(B_1 - B_2)(T_1 - T_2)$ and $L Y - T_1 B_1 = X G - T_2 B_2$, which follow from the two equations. $\square$
