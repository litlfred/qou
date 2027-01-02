The only way to leave $B = 1$ inside its residue class is to reach $|B| \ge n - 1$, and condition 3 gives every such state energy at least $m$.

*Channels.* An allowed channel out of $p$ ends at $B = 1 + nk$ for an integer $k$ by condition 1, so $B \equiv 1 \pmod n$.

*Energies.* Let a state have $B \equiv 1 \pmod n$ and energy $E$. If $B = 1$, condition 2 gives $E \ge m$. Otherwise $B - 1$ is a nonzero multiple of $n$, so $n \le |B - 1| \le |B| + 1$ and $|B| \ge n - 1$. Since $m \ge 0$, condition 3 gives
$$
  (n - 1)\,m \;\le\; |B|\,m \;\le\; (n - 1)\,E .
$$
The integer $n - 1$ is positive, and a positive factor can be cancelled in an inequality over a linearly ordered ring, so $m \le E$. $\square$
