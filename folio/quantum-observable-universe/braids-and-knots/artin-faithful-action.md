*Let $B_{n+1}$ be the braid group on $n+1$ strands, with generators $\sigma_0, \dots, \sigma_{n-1}$ and relations $\sigma_i\sigma_j = \sigma_j\sigma_i$ for $|i-j| \ge 2$ and $\sigma_i\sigma_{i+1}\sigma_i = \sigma_{i+1}\sigma_i\sigma_{i+1}$; for $n = 2$ it is the [braid group on three strands](#def:braid-group). Let $F$ be the free group on $x_0, \dots, x_n$. The generator $\sigma_i$ acts on $F$ by*

$$
x_i \mapsto x_i\,x_{i+1}\,x_i^{-1}, \qquad x_{i+1} \mapsto x_i, \qquad x_j \mapsto x_j \quad (j \ne i, i+1) .
$$

1. *This defines an action of $B_{n+1}$ on $F$ by automorphisms, and the action is faithful: two braids are equal exactly when they send each $x_j$ to the same element of $F$.*
2. *Two braid words are therefore equal in $B_{n+1}$ exactly when, for each $j$, the freely reduced images of $x_j$ under them are the same word. This decides equality of braids.*

The theorem is due to Artin \cite{artin1925}.
