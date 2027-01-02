At $q = 1$ the observable is exactly $6$, and just below $q = 1$ it is larger. The lepton relation keeps $q$ close enough to $1$ for this to hold, and the proton relation asks for a value below $6$. So $q$ lies on the other side.

*Item 1.* Put $p = q^{-1}$. From $qp = 1$ we get $p\,h = 1 - p^2$ and $p^2(h^2 + 4) = (1 + p^2)^2$. Multiply the equation for $t$ by $p^6$:
$$t\,p^4(1 + p^2)^2 = 4p^6 + p^4(1 - p^2)^2 - 3p^2(1 - p^2)^4 - (1 - p^2)^6.$$
The left side of item 1 is $t\,p^4(1 + p^2)^2\,(1 + p^2 + p^4)$, and expanding the product gives the right side.

*Item 2.* Write $y = p^2$. The polynomial in item 1 minus $6\,p^4(1 + p^2)$ vanishes at $y = 1$ and factors as
$$(y - 1)\,\bigl(1 - y + 5y^2 + 6y^3 + 6y^4 + y^5 + y^6 - y^7\bigr).$$
For $1 \le p$ and $2p \le 3$ we have $1 \le y$ and $4y \le 9$. The last four terms of the second factor are $y^4 B$ with $B = 6 + y + y^2 - y^3$. Since $4y^3 \le 9y^2$, we get $4B \ge 24 + 4y - 5y^2$. Since $20y^2 \le 45y$, we get $16B \ge 96 + 16y - 45y = 96 - 29y$, which is positive because $4y \le 9$. The remaining terms $1 - y + 5y^2 + 6y^3$ are positive because $y \ge 1$. So $(f - 6)\,p^4(1 + p^2) \ge 0$, and $f \ge 6$.

*Item 3.* Here $M \ge 4v > 0$. The lepton relation gives $4M(1 - p)^2 = 4v \le M$, so $4(1 - p)^2 \le 1$ and $1 \le 2p \le 3$. The proton relation gives $2M|f| = m + 12 < 12M$, so $f \le |f| < 6$. If $p \ge 1$, item 2 would give $f \ge 6$. So $0 < p < 1$, and $q > 1$ because $qp = 1$. $\square$
