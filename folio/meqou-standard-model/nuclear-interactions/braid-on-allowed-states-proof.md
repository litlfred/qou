The braid relation says that the half twist $P = ABA = BAB$ turns $A$ into $B$ and $B$ into $A$. So it changes the sign of the difference $A - B$. But $B$ is positive and $A$ is invertible, so $P = A^*BA$ is positive too, and then such a change of sign is possible only if the difference is zero.

*Item 1.* Put $P = ABA = BAB$ and $D = A - B$. Then
$$
  PA = (BAB)A = B(ABA) = BP, \qquad PB = (ABA)B = A(BAB) = AP .
$$
Subtract: $PD = -DP$. Now look at $x = AD$. As $A$ and $B$ are self-adjoint, $x^* = DA$, and
$$
  x^*Bx = D\,(ABA)\,D = DPD .
$$
On one side $\tau(D \cdot PD) = -\tau(D \cdot DP)$, because $PD = -DP$. On the other side $\tau(D \cdot DP) = \tau(DP \cdot D)$, because $\tau$ does not see the order of two factors. Hence $\tau(DPD) = -\tau(DPD)$, so $2\,\tau(DPD) = 0$ and $\tau(x^*Bx) = 0$. Since $B$ is positive, $x = AD = 0$. Since $A$ is invertible, $D = 0$.

*Item 2.* By item 1, $g_i = g_{i+1}$ for all neighbours, so every $g_i$ is $g_0$. The word is then a product of powers of one element, and the exponents add up.

*Item 3.* Let $e = e_1 + \cdots + e_k$. With $\varepsilon = 1$ for $e \ge 0$ and $\varepsilon = -1$ for $e < 0$, item 2 gives the value $(g_0^{\varepsilon})^{|e|}$. Each of the $k$ terms changes the sum by one, so $|e| \le k$. $\square$
