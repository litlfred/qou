The two legs are independent, and each reduces to one fact. The value leg holds because the graded object attached to $\lambda$ has a single non-zero piece, so its alternating sum has a single term. The chirality leg holds because $n(\lambda)$ and $\sum_i \binom{\lambda'_i}{2}$ count the same set of cell pairs in the Young diagram, once by rows and once by columns. Neither leg uses the size of $\lambda$, so both hold for every $n$.

Throughout, $\lambda = (\lambda_1 \ge \lambda_2 \ge \cdots)$, $\lambda'$ is its conjugate, and
$$
n(\lambda) = \sum_{i \ge 1} (i-1)\,\lambda_i .
$$

**Value leg.** The graded object in question is the Springer shadow $G_\lambda$ of $\lambda$: the Wedderburn module $V_\lambda$ placed in cohomological degree $n(\lambda)$, with every other graded piece zero. This placement is where the grade $n(\lambda)$ comes from. For a unipotent element of Jordan type $\lambda$, the Springer fibre has dimension $n(\lambda)$, and $V_\lambda$ is the representation of the symmetric group carried by its top cohomology, up to the usual twist by the sign character, which does not change the dimension. This geometric input is cited from \cite{springer1976}; its Lean statement is pending. Given it,
$$
\dim \mathrm{gr}_k = \begin{cases} \dim V_\lambda, & k = n(\lambda),\\ 0, & 0 \le k < n(\lambda),\end{cases}
$$
and the alternating sum over $0 \le k \le n(\lambda)$ has exactly one non-zero term:
$$
\sum_{k=0}^{n(\lambda)} (-1)^k \dim \mathrm{gr}_k = (-1)^{n(\lambda)} \dim V_\lambda = \Delta_\lambda .
$$
This is the sense in which the magnitude is forced rather than chosen: $\dim V_\lambda$ enters as the count of the only graded piece, and the sign $(-1)^{n(\lambda)}$ enters as the parity of the degree in which it sits. This is the Behrend sign of a moduli space of dimension $n(\lambda)$. The collapse uses nothing about $\lambda$ except the two numbers $n(\lambda)$ and $\dim V_\lambda$, so it holds for every partition.

**Chirality leg.** It suffices to prove
$$
n(\lambda) = \sum_{j \ge 1} \binom{\lambda'_j}{2}, \tag{$\dagger$}
$$
because the right-hand exponent is the length of the longest element of the Young subgroup $S_{\lambda'} = S_{\lambda'_1} \times S_{\lambda'_2} \times \cdots$. The longest element of $S_m$ reverses $m$ letters and has $\binom m2$ inversions, and lengths add across a direct product. Its sign is therefore $(-1)^{\sum_j \binom{\lambda'_j}{2}}$, and $(\dagger)$ makes this equal to $(-1)^{n(\lambda)}$.

To prove $(\dagger)$, count the unordered pairs of cells of the Young diagram that lie in the same column, called *vertical pairs*. Counted column by column, column $j$ has $\lambda'_j$ cells and so contributes $\binom{\lambda'_j}{2}$ pairs, which gives the right-hand side. Counted instead by the lower cell of each pair, a cell in row $i$ has exactly $i-1$ cells above it in its column. All of them are present because the rows are weakly decreasing, so every row above is at least as long. Row $i$ has $\lambda_i$ cells, so it contributes $(i-1)\lambda_i$ pairs, which gives $n(\lambda)$. The two counts agree \cite{macdonald1995}.

The same count can also be run as an induction on the number of rows. Removing the first row from $\lambda = (a, \mu)$ lowers $n$ by $|\mu|$, because every remaining row moves up by one index. On the conjugate side, the first row meets every column of $\mu$, since $\mu_1 \le a$. Removing it shortens each column of $\mu$ by one, and the overhanging columns of length one disappear. By Pascal's rule $\binom{c+1}{2} = \binom c2 + c$, the column-pair count drops by $\sum_j \mu'_j = |\mu|$. Both sides drop by $|\mu|$ and agree on the empty partition, so $(\dagger)$ holds for every partition.

Together the two legs identify both factors of $\Delta_\lambda = (-1)^{n(\lambda)}\dim V_\lambda$: the product is the Euler characteristic of $G_\lambda$, and its sign is the geometric longest-element sign of the conjugate Young subgroup. ∎
