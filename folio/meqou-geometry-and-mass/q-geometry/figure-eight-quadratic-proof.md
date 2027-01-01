Everything rests on $q + q^{-1} = \delta$ and $q q^{-1} = 1$ in $A(\delta)$.

**Item 1.** The sequence $q^n + q^{-n}$ starts with $2$ and $\delta$. Multiplying $q^{n+1} + q^{-(n+1)}$ by $q + q^{-1}$ gives $q^{n+2} + q^{-(n+2)} + q^n + q^{-n}$, which is the recursion of $s_n$. So $q^n$ and $q^{-n}$ have sum $s_n$ and product $1$, and $q^n$ is a root of $x^2 - s_n x + 1$. A homomorphism out of $A(s_n)$ is the choice of such a root, which gives the power map.

**Item 2.** Expanding, $\{N - j\}\{N + j\} = v^{2N} + v^{-2N} - v^{2j} - v^{-2j}$. By item 1 for the unit $v^2$ this is $s_N - s_j$. In the same way $(1 - q^n)(1 - q^{-n}) = 2 - (q^n + q^{-n}) = 2 - s_n$, and the left side is the product of $1 - q^n$ and its image under the bar involution.

**Item 3.** The map $k \to A(\delta)$ is injective, because $1, q$ is a basis. So $2 - s_n = 1$ in $k$ exactly when the norm in item 2 is $1$. For the roots, use $q^{2n} + 1 = s_n q^n$ to get
$$
  q^{2n} - (T - 1)\,q^n + 1 = \bigl(s_n - (T - 1)\bigr)\,q^n .
$$
Since $q^n$ is a unit, the left side vanishes exactly when $s_n = T - 1$. The first statement is the case $T = 2$.

**Item 4.** [The gluing equations](#cor:figure-eight-bloch-class) hold exactly when both shapes are equal to one element $z$ with $z^2 - z + 1 = 0$. Conversely, such a $z$ is a unit with inverse $1 - z$, so $1 - z$ is a unit too, and $z$ gives a solution. Hence homomorphisms from the gluing ring to a ring $R$ are the roots of $x^2 - x + 1$ in $R$, and these are also the homomorphisms from $\mathbb{Z}[x]/(x^2 - x + 1)$. So the two rings are the same. For the last sentence, the norm of $1 - q$ is $2 - \delta$. If $1 - q$ is a unit, so is its norm in $A(\delta)$, and comparing the coefficients of the basis element $1$ gives an inverse in $k$. If $2 - \delta$ is a unit, then $1 - q$ divides a unit.

**Item 5.** The step $n \mapsto n + 1$ multiplies $(q;q)_n^2$ by $(1 - q^{n+1})^2$ and $q^{-m(n+1)}$ by $q^{-m}$. The step $m \mapsto m + 1$ multiplies $q^{-m(n+1)}$ by $q^{-(n+1)}$, and $J_{m+1}(1 - q^{-(m+1)}) = J_m$ by assumption.

For the two equations, put $t = x - 1$. The first gives $y = t^2$, and the second becomes $(t + 1)(t^2 - 1) = t^2$, which is $t^3 = t + 1$. Let $z = t^2 - 1$. Then $tz = t^3 - t = 1$, so $z = t^{-1}$, and dividing $t^3 = t + 1$ by $t^3$ gives $1 = z^2 + z^3$. Moreover $x = 1 + t = t^3 = z^{-3}$ and $y = t^2 = z^{-2}$. Conversely, let $z^3 + z^2 = 1$. Then $z$ is a unit with inverse $t = z^2 + z$, and $t^3 = t + 1$. So $x = t^3 = 1 + t$ and $y = t^2$ satisfy both equations. The root is unique because $z = (x - 1)^2 - 1$ is determined by $x$.
