**Part 1.** There are $5 \cdot 4 = 20$ ordered pairs. The arrow $a \to b$ meets $b \to c$ and $c \to a$ for the three letters $c$ other than $a$ and $b$. These six arrows are different, and by definition there are no others.

**Part 2, no chain of nine.** The reason is a quadratic form modulo $2$ that is $1$ on every arrow. Write the arrow $a \to b$ as the pair $(e_a, f_b)$ of basis vectors of $\mathbb{F}_2^5 \oplus \mathbb{F}_2^5$, and put
$$
  B\bigl((x, y), (x', y')\bigr) = x \cdot y' + y \cdot x',
  \qquad
  Q(x, y) = x \cdot y + \textstyle\sum_i x_i .
$$
For two arrows, $B$ counts modulo $2$ the places where one ends and the other starts. For an arrow and its reverse there are two such places, so $B = 0$. Hence two arrows meet exactly when $B = 1$. Further $Q(u + v) = Q(u) + Q(v) + B(u, v)$, and $Q = 1$ on every arrow, because its two letters differ.

Let $U$ be the span of the arrows. It lies in the space of pairs $(x, y)$ with $\sum x_i = \sum y_i$, of dimension $9$. The vector $r = (1 \ldots 1,\, 1 \ldots 1)$ satisfies $B(r, u) = 0$ for every $u$ in that space, and $Q(r) = 5 + 5 = 0$.

Suppose $c_1, \ldots, c_9$ is a chain. The matrix of $B$ on $c_1, \ldots, c_8$ is the one of a path with $8$ vertices. Its determinant is $1$, since a path with an even number of vertices has exactly one perfect matching. So these eight vectors span a space $P$ of dimension $8$ on which $B$ is non-degenerate. It does not contain $r$, and therefore every vector of $U$ is the sum of one in $P$ and a multiple of $r$. Now put $v = c_1 + c_3 + c_5 + c_7 + c_9$. Each $c_i$ with $i$ even meets exactly two of these five arrows, and each $c_i$ with $i$ odd meets none of them. So $B(v, c_i) = 0$ for all $i$, and $v$ is $0$ or $r$. In both cases $Q(v) = 0$. But the five arrows do not meet each other, so $Q(v) = 1 + 1 + 1 + 1 + 1 = 1$. This is a contradiction. A longer chain contains a chain of nine, so none exists.

**Part 3.** The eight arrows in the statement form a chain, as one checks from the meeting rule, and this also completes part 2. For the uniqueness, give an arrow between the parts the *cell* $(v, w)$, where $v \in \{1, 2\}$ and $w \in \{3, 4, 5\}$ are its two letters, and its direction. Two such arrows meet exactly when their directions are opposite and their cells differ in exactly one of the two letters. So along a chain the directions alternate, and each step changes either the letter $v$ (a step $S$) or the letter $w$ (a step $T$).

Two steps $S$ in a row come back to the same arrow. The steps $S\,T\,S$ lead to an arrow that meets the first one. So between two steps $S$ there are at least two steps $T$. Five steps $T$ in a row also lead to an arrow that meets the first one. A chain of eight arrows has seven steps. Going through the sequences of seven steps that these three rules leave, and comparing each new arrow with all earlier ones, one finds that only
$$
  S\;T\;T\;S\;T\;T\;S
$$
gives a chain, and that the second pair of steps $T$ is then fixed by the first. This check is finite, and the formal proof runs through all cases.

The chain is therefore fixed by its first arrow and by the first step $T$. There are $12$ arrows and $2$ such steps, which gives $24$ lists. Reading a list backwards exchanges the two directions of the first arrow, because a chain of even length starts and ends with opposite directions. So each chain can be read such that it starts with an arrow from $\{1, 2\}$ to $\{3, 4, 5\}$, and $12$ lists remain. The $2! \cdot 3! = 12$ permutations inside the parts send the chain in the statement to such lists. Different permutations give different lists, because the chain uses all five letters. So all $12$ lists are images of the one in the statement. $\square$
