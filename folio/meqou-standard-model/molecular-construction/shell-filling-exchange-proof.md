Everything rests on one move. If a cheap site has room and a dear site holds some electron, shifting part of that electron from the dear site to the cheap one keeps the occupation admissible and lowers the total cost, so an optimum admits no such pair.

**The exchange.** Suppose $\Phi_1^{(s)} < \Phi_1^{(t)}$, $x_t > 0$, and, for a contradiction, $x_s < 1$. The two sites differ, since their costs differ. Let $e = \min(1 - x_s,\, x_t)$, which is positive. Move $e$ from $t$ to $s$: the new occupation agrees with $x$ away from $s$ and $t$, has $x_s + e \le 1$ at $s$ and $x_t - e \ge 0$ at $t$, and the same total $Z$, so it is admissible. Its cost is
$$
  \sum_u \Phi_1^{(u)} x_u + e\,\bigl(\Phi_1^{(s)} - \Phi_1^{(t)}\bigr),
$$
strictly less than the cost of $x$, because $e > 0$ and the bracket is negative. This contradicts optimality, so $x_s = 1$. The argument uses only the order and the ring operations on the costs: nothing is divided.

**Aufbau.** Let $t$ be an occupied valence site. Under the separation hypothesis every inner site $s$ is strictly cheaper than $t$, so the exchange makes it full.

**Hund.** Let the second slot of a valence orbital $o$ be occupied. Under the pairing-gap hypothesis the first slot of any valence orbital $o'$ is strictly cheaper than that second slot, so the exchange makes it full. Pairing therefore starts only after every valence orbital is singly occupied, which is Hund's rule in this model. $\qquad\blacksquare$
