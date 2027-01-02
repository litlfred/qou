The idea is to find one tensor that must act as zero, because it would add a strand twice. The Lie algebra then carries this zero to every traceless tensor. We use it in one form: if $B$ vanishes on a pair $x, y$, then for every element $E$ of the Lie algebra
$$
B(Ex, y) + B(x, Ey) = 0 ,
$$
because $E$ acts linearly on the values of $B$ and sends the value $0$ to $0$.

*Item 1.* Take $x = e_i$. It has charge $1$ under $e_i \wedge e_i^*$, so $B(e_i, e_i)$ has charge $2$. For a linear map $S \to S$, the entry from a set $t$ to a set $s$ has charge $n_i(s) - n_i(t)$. For a bilinear form, the entry at $s, t$ has charge $1 - n_i(s) - n_i(t)$. Both numbers are $-1$, $0$ or $1$. So the entry of $B(e_i, e_i)$ is multiplied by $2$ and also by one of these numbers, and the difference is $1$, $2$ or $3$. This is not a zero divisor in $R$, so the entry is zero. For $x = e_i^*$ the charge is $-2$, and the argument is the same.

*Item 2.* Let $y \neq x^*$. If $y = x$, this is item 1. If not, take $E = y \wedge x^*$. It sends $x$ to $y$, because $x = (x^*)^*$ and $x \neq y^*$. Apply $E$ to the zero $B(x, x)$. This gives $2B(y, x) = 0$, so $B(y, x) = 0$.

*Item 3.* Let $x \neq y$. If $y = x^*$, the claim is the symmetry of $B$. If not, then $B(x, y^*) = 0$ by item 2. Apply $E = y \wedge x^*$ to this zero. It sends $x$ to $y$ as before, and it sends $y^*$ to $-x^*$. So $B(y, y^*) - B(x, x^*) = 0$.

*Item 4.* By item 2 only the terms with $y = x^*$ remain in the sum, and by item 3 they have a common factor. The sum is this factor times $\sum_x c_{x x^*} = 0$. $\square$
