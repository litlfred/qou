*Proof.* Let $h(k) = 1$ for $k \ge 0$ and $h(k) = 0$ for $k < 0$. For $m \ge 0$,
$$
  (1 - p^{k})(1 - p^{k-1}) \cdots (1 - p^{k-m+1})\; h(k) = (1 - p^{k})(1 - p^{k-1}) \cdots (1 - p^{k-m+1})\; h(k-m) .
$$
If $k \ge m$ or $k < 0$, then $h(k) = h(k-m)$. If $0 \le k < m$, then one factor is $1 - p^0 = 0$, and both sides are zero. For $m < 0$ exchange $k$ and $k - m$.

Multiply the difference equation of the sum without walls by this product for each wall. On the left the factors $h$ have the charges before the shift and on the right those after it. This is the equation with walls, and both sides carry the same extra product. At $q = 1$ each factor $1 - p^{k-i}$ becomes $1 - z$, so the product is the one stated. If it is a unit, it can be cancelled. What is left are the equations without walls, and by the theorem they are the region equations. $\square$
