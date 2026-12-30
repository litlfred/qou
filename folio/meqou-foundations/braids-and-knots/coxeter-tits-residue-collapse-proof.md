The forward direction is a one-line collapse. The converse needs a lower bound on length, and the inversion parity of the [strong exchange proof](#prop:coxeter-strong-exchange) supplies one: every reflection a group element "must" cross is crossed by every reduced word for it, so the number of such reflections bounds the length. For the cell word it then suffices to show its three inversion entries are distinct, and distinctness reduces to $s_i \neq s_j$.

*Lower bound.* Use the parity $\eta(w, t)$ from the [strong exchange proof](#prop:coxeter-strong-exchange). If $\eta(w, t) = 1$, then $t$ occurs an odd number of times, so at least once, in the inversion sequence of every word for $w$, including every reduced word. Hence, whenever $t_1, \dots, t_r$ are pairwise distinct reflections with $\eta(w, t_a) = 1$, it follows that $\ell(w) \ge r$.

*Case $m_{ij} = 3$.* If $s_i = s_j$, then $s_i s_j s_i = s_i$ has length at most $1 < 3$, so $[s_i, s_j, s_i]$ is not reduced. Conversely, suppose $s_i \neq s_j$. The inversion sequence of $[s_i, s_j, s_i]$ is

$$
\bigl(s_i s_j s_i s_j s_i,\;\; s_i s_j s_i,\;\; s_i\bigr) = \bigl(s_j,\;\; s_i s_j s_i,\;\; s_i\bigr),
$$

where the first entry was reduced with the braid relation $s_i s_j s_i = s_j s_i s_j$. The three entries are pairwise distinct. Indeed, $s_j \neq s_i$ by hypothesis. If $s_i s_j s_i = s_i$, then $s_j = s_i$. If $s_i s_j s_i = s_j$, then $(s_i s_j)^2 = 1$, and with $(s_i s_j)^3 = 1$ this gives $s_i s_j = 1$, so $s_i = s_j$. Each entry therefore occurs once, has odd count, and has $\eta = 1$. The lower bound gives $\ell(s_i s_j s_i) \ge 3$, so the word is reduced.

*Case $m_{ij} = 2$.* If $s_i = s_j$, the product $s_i s_j = 1$ has length $0$. If $s_i \neq s_j$, the inversion sequence of $[s_i, s_j]$ is $(s_j s_i s_j, s_j) = (s_i, s_j)$, by commutation. Its two entries are distinct, so $\ell(s_i s_j) \ge 2$ and the word is reduced. $\square$
