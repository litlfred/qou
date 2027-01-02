*Proof.* Write $[m] = 1 + p + \cdots + p^{m-1}$, so $(1-p)\,[m] = 1 - p^m$.

*The weights.* Since $YX = p\,XY$, the coefficient of $X^n Y$ in $(X+Y)^{n+1}$ is $[n+1]$. The products $X^i Y^j$ are independent, so the hexagon gives $c_n c_1 = [n+1]\,c_{n+1}$. Multiply by $1 - p$:
$$
  (1 - p^{n+1})\,c_{n+1} = (1-p)\,c_1\,c_n .
$$
By induction $(p)_n\,c_n = \bigl((1-p)\,c_1\bigr)^n$. Since $(p)_n f(n) = 1$ and $c_1 = g(1-p)$, this is $c_n = g^n (1-p)^{2n} f(n)$.

*The counts.* By the Leibniz rule $D(y^{m+1}) = x y^m + s\,y\,D(y^m)$. Since $yx = t\,xy$ and $st = p$, induction gives $D(y^m) = [m]\,x y^{m-1}$. With other factors, $D(u\,y^m v) = k\,[m]\;u\,x\,y^{m-1} v$. The new left factor $ux$ is again killed by $D$, and $\sigma(ux) = k w\,ux$. After $n$ steps, from $m = j + n$ down to $m = j + 1$,
$$
  D^n(u\,y^{j+n} v) = k^n\,w^{n(n-1)/2}\,[j+1] \cdots [j+n]\;u\,x^n y^j v .
$$
Here $(1-p)^n\,[j+1]\cdots[j+n]\,(p)_j = (p)_{j+n}$, so $(1-p)^n\,[j+1]\cdots[j+n] = (p)_{j+n}\,f(j)$. The same holds on the second strand.

*Together.* The product of $c_n$ and the two counts contains $(1-p)^{2n}$ once, from $c_n$, and this is what the two counts need. What remains is the formula of the proposition.

*The text after the statement.* Let the crossing $M$ of two single strands satisfy $(M-a)(M-b) = 0$. The coefficient of $e_2$ in this equation, applied to $e_1$, is $t'\,(t' c_1 - a - b)$, so $t' c_1 = a + b$. If $c_1 = 0$, then $(p)_n c_n = 0$ for $n \ge 1$, so $c_n = 0$. For the plain exchange, the entry with $j = r = 0$ and $n = 1$ is $0$, but the five tiles give $(p)_1 (p)_1 f(1) = 1 - p$. This is a unit, because $(1-p)\,f(1) = 1$. Finally, $[m+1] - p\,[m] = 1$. $\square$
