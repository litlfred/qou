The identity rests on one observation: each balanced quantum dimension is,
up to an explicit power of $q$, Stanley's fake degree evaluated at $q^2$.
The fake degree is the major-index generating function of standard Young
tableaux, and RSK matches tableaux with involutions while preserving
descents. Summing over shapes turns the dimension sum into the involution
statistic. Two facts carry this: the $q$-hook-length
formula, and the symmetry of the Robinson–Schensted correspondence. Both are
proved below, together with the rewriting of the balanced convention into the
unbalanced one.

Write $b(\lambda) = \sum_{i \geq 1} (i-1)\lambda_i$, so that
$\mathrm{content}(\lambda) = b(\lambda') - b(\lambda)$ with $\lambda'$ the
conjugate partition, and let
$[k]_q = 1 + q + \cdots + q^{k-1}$ denote the unbalanced quantum integer and
$\tilde f^{\lambda}(q) = q^{b(\lambda)} [n]_q! / \prod_{c \in \lambda} [h(c)]_q$
the fake degree of $\lambda \vdash n$ \cite{stanley1999}.

**Step 1 (balanced twist).** Each balanced integer is an unbalanced one in
$q^2$ shifted to be symmetric about zero:
$[k] = (q^k - q^{-k})/(q - q^{-1}) = q^{-(k-1)}[k]_{q^2}$. Applying this to
every factor of $\dim_q^{\mathrm{bal}}(\lambda)$, the numerator contributes
$q^{-\sum_k (k-1)} = q^{-n(n-1)/2}$ and the denominator
$q^{+\sum_c (h(c)-1)}$. By the hook-length identity
$\sum_{c \in \lambda} h(c) = b(\lambda) + b(\lambda') + n$ the latter is
$q^{b(\lambda) + b(\lambda')}$; splitting it as
$q^{2b(\lambda)} \cdot q^{b(\lambda') - b(\lambda)}$, the first factor is exactly
the prefactor of the fake degree at $q^2$ and the second is
$q^{\mathrm{content}(\lambda)}$:

$$
\dim_q^{\mathrm{bal}}(\lambda)
= q^{\sum_{c}(h(c)-1) \, - \, \sum_{k=1}^{n}(k-1)}
  \cdot \frac{\prod_{k=1}^{n}[k]_{q^2}}{\prod_{c \in \lambda}[h(c)]_{q^2}}
= q^{\,\mathrm{content}(\lambda) - n(n-1)/2}\; \tilde f^{\lambda}(q^2).
$$

**Step 2 (q-hook-maj).** The fake degree has a combinatorial meaning:

$$
\sum_{T \in \mathrm{SYT}(\lambda)} q^{\mathrm{maj}(T)} = \tilde f^{\lambda}(q),
$$

where $k$ is a descent of $T$ if $k+1$ lies in a strictly lower row than $k$, and
$\mathrm{maj}(T)$ is the sum of the descents \cite[Cor.~7.21.5]{stanley1999}. To see it,
count the fillings of $\lambda$ by $0, 1, 2, \ldots$ that decrease weakly along rows and
strictly down columns, each weighted by $q$ to the sum of its entries, in two ways.

- Reversing the order of the letters does not change a Schur function, so the count is
  $s_\lambda(1, q, q^2, \ldots) = q^{b(\lambda)} / \prod_{c \in \lambda} (1 - q^{h(c)})$, by the
  hook-content formula.
- Number the cells from the largest entry down, equal entries from left to right. This gives a
  standard tableau $T$. The entries in this order form a sequence $a_1 \geq a_2 \geq \cdots \geq a_n \geq 0$
  with $a_k > a_{k+1}$ at every descent $k$ of $T$, and with no other condition. The strict step
  at $k$ costs one unit in each of $a_1, \ldots, a_k$, so these sequences count
  $q^{\mathrm{maj}(T)} / \prod_{k=1}^{n} (1 - q^k)$.

Comparing the two counts and multiplying by $\prod_k (1 - q^k)$ gives the formula.

**Step 3 (involutions and tableaux).** The Robinson–Schensted correspondence sends a
permutation $w$ bijectively to a pair $(P(w), Q(w))$ of standard tableaux of the same shape
$\lambda(w)$. The tableau $P(w)$ is built by inserting $w(1), w(2), \ldots$ in turn, and
$Q(w)$ records in which order the cells appeared.

*Inverting $w$ exchanges the two tableaux: $P(w^{-1}) = Q(w)$.* Draw $w$ as the set of points
$(t, x)$ with $x = w(t)$, so that inverting $w$ swaps the coordinates. Follow one cell of the
first row. The cell keeps the smallest letter that has reached it. A larger letter moves on to
the next cell, and a smaller one replaces the old letter, which is bumped to the second row. So
the first cell is visited by the points that have no other point below and to the left of them.
Among these points,

- the last letter is the smallest $x$, and the first time is the smallest $t$;
- if $(t, x)$ and $(t', x')$ are consecutive, then $x$ is bumped at time $t'$, which gives the
  point $(t', x)$ for the second row;
- all remaining points of the set go on to the second cell.

Each description is unchanged when the two coordinates are swapped, with "letter" and "time"
exchanged. Going along the row, and then from row to row, the swap exchanges the rows of $P$ with
the rows of $Q$ (this is Viennot's argument, \cite[§3.6]{sagan2001}).

Hence $w$ is an involution exactly when $P(w) = Q(w)$, and $w \mapsto Q(w)$ is a bijection from
the involutions of shape $\lambda$ onto $\mathrm{SYT}(\lambda)$.

*The descents of $w$ are the descents of $Q(w)$.* Insert $x = w(k)$ and then $y = w(k+1)$. If
$y < x$, then $y$ bumps a letter in the first row, because $x$ is there. If $x$ bumped nothing,
its new cell is in this row and that of $y$ is further down. If $x$ bumped a letter too, the letter
bumped by $y$ is the smaller of the two, so the same comparison holds in the next row. Either way
the new cell made by $y$ lies strictly below the new cell made by $x$. If $x < y$
and $y$ bumps a letter, then $x$ bumped a smaller one, so in this case the new cell made by $y$ is
never below the one made by $x$. The two new cells are the cells of $k$ and $k+1$ in $Q(w)$.

Together, $\mathrm{maj}(w) = \mathrm{maj}(Q(w))$, and

$$
\sum_{w \in \mathrm{Inv}(S_n),\; \lambda(w) = \lambda} q^{\,2\,\mathrm{maj}(w)}
= \sum_{T \in \mathrm{SYT}(\lambda)} q^{\,2\,\mathrm{maj}(T)}
= \tilde f^{\lambda}(q^2).
$$

Multiplying by $q^{\mathrm{content}(\lambda)}$, summing over $\lambda \vdash n$,
and applying Step 1 termwise yields
$\sum_{w} q^{2\,\mathrm{maj}(w) + \mathrm{content}(\lambda(w))}
= \sum_{\lambda \vdash n} q^{\mathrm{content}(\lambda)} \tilde f^{\lambda}(q^2)
= q^{n(n-1)/2} S^{\mathrm{bal}}(n; q)$. The $q = 1$ specialisation counts the
standard Young tableaux, $\sum_{\lambda \vdash n} f^{\lambda} = I(n)$ with
$f^{\lambda} = \tilde f^{\lambda}(1)$ their number per shape. $\blacksquare$
