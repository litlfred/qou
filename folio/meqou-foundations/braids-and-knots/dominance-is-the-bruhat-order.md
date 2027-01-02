Let $\lambda = (\lambda_1, \dots, \lambda_r)$ be a list of positive integers with sum $n$, for example a partition. A *tableau* of shape $\lambda$ puts the numbers $1, \dots, n$ into the cells, each once. It is *row-standard* if the numbers increase along every row. Let $w_{\mathfrak t}$ be the permutation that lists the entries of $\mathfrak t$, read along the rows from the first row to the last.

Let $N_{\mathfrak t}(i, m)$ be the number of entries $\le m$ in the first $i$ rows of $\mathfrak t$. We say that $\mathfrak s$ *dominates* $\mathfrak t$ if $N_{\mathfrak s}(i, m) \ge N_{\mathfrak t}(i, m)$ for all $i$ and $m$.

*Let $\mathfrak s$ and $\mathfrak t$ be row-standard. Then $\mathfrak s$ dominates $\mathfrak t$ if and only if $w_{\mathfrak s} \le w_{\mathfrak t}$ in the [Bruhat order](#prop:bruhat-order-by-ranks).*

So to compare two such permutations in the Bruhat order, it is enough to look at the ends of the rows. The proof does not use that $\mathfrak t$ is row-standard. In this form the theorem is due to Dipper and James \cite{dipper-james1986}; see \cite[Prop. 3.7]{mathas1999}, where the Bruhat order is written the other way round. Comparing ranks at a few places goes back to Ehresmann. The [Murphy basis](#prop:murphy-basis) is indexed by pairs of tableaux through the permutations $w_{\mathfrak t}$, so for tableaux of one shape its two natural orders agree.

*Example.* For $\lambda = (2, 2)$ let $\mathfrak s$ have the rows $1\,4$ and $2\,3$, and $\mathfrak t$ the rows $2\,3$ and $1\,4$. The first rows have $1, 1, 1, 2$ and $0, 1, 2, 2$ entries up to $m = 1, 2, 3, 4$. So neither dominates the other, and the permutations $1423$ and $2314$ cannot be compared.

The condition that $\mathfrak s$ is row-standard is needed. For $\lambda = (2)$ the tableaux $2\,1$ and $1\,2$ dominate each other, and $21 \le 12$ is false.
