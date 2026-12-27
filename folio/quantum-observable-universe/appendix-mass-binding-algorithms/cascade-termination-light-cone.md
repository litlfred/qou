Let $S$ be a set and let $\to$ be a binary relation on $S$, read as "an improving move". Call $s \in S$ *stable* if there is no $t$ with $s \to t$. Let $E : S \to \mathbb{N}$ be a *potential*: $s \to t$ implies $E(t) < E(s)$.

1. *(Termination.)* Every $s \in S$ reaches a stable state: there are $s = s_0 \to s_1 \to \cdots \to s_k$ with $k \ge 0$ and $s_k$ stable.
2. *(Stable starts do not move.)* If $s$ is stable and $s = s_0 \to \cdots \to s_k$ ends in a stable state, then $s_k = s$; indeed $k = 0$, since a stable state admits no first move.
3. *(No infinite cascade.)* If $(s_k)_{k \in \mathbb{N}}$ satisfies $s_k \to s_{k+1}$ for every $k$, then $E(s_k) + k \le E(s_0)$ for every $k$. Consequently no such sequence exists.
4. *(Light cone.)* Let $I$ and $A$ be sets, let $\sim$ be a binary relation on $I$, and let $F : A^I \to A^I$ be *local*: whenever $x, y \in A^I$ agree at every $j$ with $i \sim j$, then $F(x)_i = F(y)_i$. For $D \subseteq I$ put $R_0(D) = D$ and $R_{t+1}(D) = \{ i : i \sim j \text{ for some } j \in R_t(D) \}$. If $x, y \in A^I$ agree outside $D$, then for every $t \in \mathbb{N}$ and every $i \notin R_t(D)$,
$$
  F^{t}(x)_i = F^{t}(y)_i .
$$

Nothing is assumed about $S$, $I$ or $A$: no finiteness, order or ring structure. If $\to$ is contained in a strict order on a finite set $S$, ranking the elements of $S$ gives a potential (standard; not formalised here). In part 4, $R_t(D)$ is the set of indices joined to $D$ by a walk of exactly $t$ steps of $\sim$; when $\sim$ is reflexive it is the set of indices within $t$ steps of $D$. The argument of part 3 applied to a finite cascade $s_0 \to \cdots \to s_k$ gives $E(s_k) + k \le E(s_0)$, so every cascade from $s$ has at most $E(s)$ moves; this remark is an immediate consequence of the same induction and is not a separate formal statement.
