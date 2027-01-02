**Idea.** Moving one particle from a higher state to a lower empty one saves energy. Moving it inside a shell costs nothing. So a lowest filling has no gaps below, and it can be changed exactly when its top shell is partly empty.

**(a)** Let $S$ be a lowest filling, $x \in S$ and $y \notin S$. Replacing $x$ by $y$ gives a filling with the same number of particles, so its energy is not less than that of $S$. Hence $E(x) \le E(y)$.

Conversely, suppose that $E(x) \le E(y)$ for all $x \in S$ and $y \notin S$, and let $T$ be a filling with the same number of particles. The states in both $S$ and $T$ contribute equally to both energies. The sets $S \smallsetminus T$ and $T \smallsetminus S$ have the same number of elements. If they are not
empty, let $x$ be a state of highest energy in $S \smallsetminus T$. Every state of $S \smallsetminus T$ has energy at most $E(x)$, and every state of $T \smallsetminus S$ is not in $S$, so it has energy at least $E(x)$. So the energy of $S$ is at most that of $T$.

**(b)** *Full shells give uniqueness.* Let $n = d_1 + \cdots + d_K$. There are finitely many fillings by $n$ particles, and the first $K$ shells are one of them, so a lowest filling exists. Let $T$ be any lowest filling. If $T$ had a state $x$ outside the first $K$ shells, then some state $y$ of these shells would be empty, since the
number of particles is the same. But $y$ lies in a lower shell than $x$, which contradicts (a). So $T$ is the set of states of the first $K$ shells.

*Uniqueness gives full shells.* Let $S$ be the only lowest filling by $n$ particles. If $n = 0$, take $K = 0$. Otherwise let $x \in S$ be a state in the highest occupied shell, and let $K$ be the number of this shell. All states of $S$ lie in the first $K$ shells. Suppose that a state $y$ of these shells is empty. By (a), $E(x) \le E(y)$, so $y$ also lies in
shell $K$ and has the same energy as $x$. Then replacing $x$ by $y$ gives a second lowest filling, which is a contradiction. So $S$ consists of all states of the first $K$ shells.

**(c)** The partial sums of $2, 6, 12, 8, 22, 32, 44$ are $2, 8, 20, 28, 50, 82, 126$. $\blacksquare$
