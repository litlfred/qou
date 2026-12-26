*(a)* For $z < n$ we have $\min(z+1, n) = z + 1$ and $\min(z, n+1) = z$. The two sums differ by the term $i = z$.

*(b)* For $z \le m$ the smaller of $z$ and $2m - z$ is $z$, so $W(z, 2m - z) = \sum_{i<z} 4v_i$, and $W(0, 2m) = 0$. If $v_i = 0$ for $i < m - r$, all these values with $z \le m - r$ are $0$. Conversely, if they are all equal, then for $i < m - r$ the difference of the values at $z = i + 1$ and $z = i$ is $4v_i = 0$, so $v_i = 0$.

*(c)* Given $i$, take $m = i + r + 1$. Then $i < m - r$, and (b) gives $v_i = 0$.

*(d)* By (a) the two sides are $4v_{z'}$ and $4v_z$, and $v_{z'} \le v_z$ because $z \le z'$. $\square$
