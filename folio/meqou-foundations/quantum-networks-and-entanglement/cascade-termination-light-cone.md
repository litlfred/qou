Let $S$ be a set and let $\to$ be a binary relation on $S$, read as "an improving move". Call $s \in S$ *stable* if there is no $t$ with $s \to t$. Let $E : S \to \mathbb{N}$ be a *potential*: $s \to t$ implies $E(t) < E(s)$.

1. *(Termination.)* Every $s \in S$ reaches a stable state: there are $s = s_0 \to s_1 \to \cdots \to s_k$ with $k \ge 0$ and $s_k$ stable.
2. *(Stable starts do not move.)* If $s$ is stable and $s = s_0 \to \cdots \to s_k$ ends in a stable state, then $s_k = s$; indeed $k = 0$, since a stable state admits no first move.
3. *(No infinite cascade.)* If $(s_k)_{k \in \mathbb{N}}$ satisfies $s_k \to s_{k+1}$ for every $k$, then $E(s_k) + k \le E(s_0)$ for every $k$. Consequently no such sequence exists.
4. *(Light cone.)* Let $I$ and $A$ be sets, let $\sim$ be a binary relation on $I$, and let $F : A^I \to A^I$ be *local*: whenever $x, y \in A^I$ agree at every $j$ with $i \sim j$, then $F(x)_i = F(y)_i$. For $D \subseteq I$ put $R_0(D) = D$ and $R_{t+1}(D) = \{ i : i \sim j \text{ for some } j \in R_t(D) \}$. If $x, y \in A^I$ agree outside $D$, then for every $t \in \mathbb{N}$ and every $i \notin R_t(D)$,
$$
  F^{t}(x)_i = F^{t}(y)_i .
$$

5. *(Length.)* Every cascade $s = s_0 \to \cdots \to s_k$ has $E(s_k) + k \le E(s)$, so at most $E(s)$ moves.
6. *(When a potential exists.)* Let $S$ be finite, and forget $E$. There is a potential $S \to \mathbb{N}$ for $\to$ if and only if no cascade with at least one move returns to its start. In particular there is one if every move goes down in some strict order on $S$.

In parts 1 to 5 nothing is assumed about $S$, $I$ or $A$: no finiteness, order or ring structure. In part 4, $R_t(D)$ is the set of indices joined to $D$ by a walk of exactly $t$ steps of $\sim$; when $\sim$ is reflexive it is the set of indices within $t$ steps of $D$. In part 6 finiteness is needed: on $\mathbb{N} \cup \{\infty\}$ with the moves $\infty \to n$ and $n + 1 \to n$ no cascade returns, but $E(\infty)$ would have to be larger than every $E(n) \ge n$.
