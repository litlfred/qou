Both maps are built by splitting one strand off a row. Splitting off two strands in a row produces a crossing of those two strands, and this crossing is then the wrong one for the side they arrive on. That gives item 1. Splitting a strand off and putting it back gives a number, and the numbers of the two sides add up to $\langle N \rangle$. Everything else follows from that.

*The maps are well defined.* Write $d_j$ for the operator of $d$ on $j$ exterior strands. It satisfies the recursion $d_{j+1} = a^{j} - \beta_{p+1}\, d'_{j}$, where $d'_j$ is the same operator on the exterior strands after the first. The relation $(\beta - a)(\beta + b) = 0$ for the first crossing, and the braid relation for the later ones, show that $d_{j+1}$ carries the relations $\beta_i = -b$ on $j + 1$ strands into the same relations on the last $j$ strands. It involves no crossing of two symmetric strands, so it commutes with those. The argument for $\partial$ is the same one in reverse order with $a$ and $-b$ exchanged, and a single lemma with a sign covers both.

*Item 1.* Applying the splitting twice gives $d\,d = (\beta_{p+1} - a) X$ for some operator $X$. The crossing $\beta_{p+1}$ now joins the two strands that have just become symmetric, where $\beta_{p+1} = a$. So $d\,d$ is zero on the quotient. In the same way $\partial\,\partial = (\beta + b) X'$, and the crossing joins two strands that have just become exterior.

*Item 2.* On the quotient the relations turn a splitting into a number. On $j$ exterior strands each crossing is $-b$, so $d_j$ becomes $a^{j-1} + a^{j-2} b + \dots + b^{j-1} = \langle j \rangle$, and on $p$ symmetric strands the operator of $\partial$ becomes $\langle p \rangle$. Now let $p, j \ge 1$, let $\beta = \beta_p$ be the crossing between the two sides, and let $d_j$ and $\partial_p$ be the operators on $K^{p,j}$ itself. The recursions are
$$
  d_{j+1} = a^{j} - \beta\, d_j, \qquad \partial_{p+1} = b^{p} + \beta\, \partial_p .
$$
In $d\,\partial$ the strand that $\partial$ has moved is the first exterior strand, so the operator is $d_{j+1} \partial_p$. In $\partial\, d$ it is $\partial_{p+1} d_j$. The operators $d_j$ and $\partial_p$ act on different strands and commute, so the two terms with $\beta$ cancel:
$$
  d_{j+1}\partial_p + \partial_{p+1} d_j = a^{j}\, \partial_p + b^{p}\, d_j = a^{j} \langle p \rangle + b^{p} \langle j \rangle = \langle p + j \rangle .
$$
If $p = 0$ or $j = 0$, only one of the two terms is there, and it is $\langle N \rangle$ by the first remark. The square of $d + \partial$ is $d\,\partial + \partial\, d$, because the other two terms vanish by item 1.

*Item 3.* Let $z \in K_N$ with $d z = 0$. By item 2, $d(\partial z) = \langle N \rangle z$, so $z = d\bigl(\langle N \rangle^{-1} \partial z\bigr)$. The same argument with $d$ and $\partial$ exchanged gives the other complex.

*Item 4.* Both maps are polynomials in the crossings, and $g$ commutes with each crossing. It also preserves the relations, so it acts on the quotients.

*Item 5.* By item 2, $\langle N \rangle \operatorname{tr}(g \mid K^{N-j,j})$ is $\operatorname{tr}(g\, d\,\partial) + \operatorname{tr}(g\,\partial\, d)$ on that space. By item 4 and the symmetry of the trace, $\operatorname{tr}(g\, d\, \partial)$ on $K^{p+1,j}$ equals $\operatorname{tr}(g\,\partial\, d)$ on $K^{p,j+1}$. So each such trace occurs twice in the alternating sum, in neighbouring places and with opposite signs. No exactness is used, and no number is inverted. $\square$
