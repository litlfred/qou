The $q$-integer has two faces, and each gives one bound. As a sum of positive terms it is at least its largest term, which bounds it from below. As a telescoping sum it is a difference of two powers once multiplied by $q - q^{-1}$, which bounds it from above. No division is needed, so the argument works in any ordered ring that contains $q^{-1}$.

*Positivity and monotonicity.* Since $q > 1$ and $q \cdot q^{-1} = 1 > 0$, the inverse $q^{-1}$ is positive. Every term $q^{k-1-j} q^{-j}$ is then positive, so $[k]_q \geq 0$. Taking the last term out of the sum for $[k+1]_q$ and a factor $q$ out of the rest gives the recurrence
$$
  [k+1]_q = q\,[k]_q + q^{-k}.
$$
Its first summand is at least $[k]_q$, because $q > 1$ and $[k]_q \geq 0$, and its second is positive. Hence $[k]_q \leq [k+1]_q$.

*Lower bound.* For $k \geq 1$ the claim $q^{k-1} \leq [k]_q$ is an equality at $k = 1$, and the recurrence carries it from $k$ to $k+1$: multiplying by $q$ gives $q^k \leq q\,[k]_q \leq [k+1]_q$. Both sides are non-negative, so squaring keeps the inequality and gives $q^{2k-2} \leq [k]_q^2$.

*Upper bound.* The same recurrence shows by induction that
$$
  (q - q^{-1})\,[k]_q = q^k - q^{-k}.
$$
Squaring, and using $q^k q^{-k} = 1$ in the cross term,
$$
  (q - q^{-1})^2\, [k]_q^2 = q^{2k} - 2 + q^{-2k} \leq q^{2k} + q^{-2k}.
$$
The bound is therefore off by exactly $2$, whatever $k$ is. $\square$
