*Let $R$ be a commutative ring and $q \in R$ a unit. Put $\delta = q + q^{-1}$ and $p = q^2$, and write $(u;p)_k = (1-u)(1-up)\cdots(1-up^{k-1})$. Let $a_0,\dots,a_3$ and $b_0,b_1,b_2$ be natural numbers with $\sum a_i = \sum b_j$ and $a_i \le a_0 \le b_j$ for all $i$ and $j$, and let $S(a;b)$ be the Racah sum of [the quantum $6j$ symbol](#prop:quantum-six-j-identities).*

1. *Suppose that $1 - p^m$ is a unit for $1 \le m \le b_0$. Then*

$$
S(a;b)\,\prod_{i=1}^{3}[a_0-a_i]!\,\prod_{j=0}^{2}[b_j-a_0]! \;=\; (-1)^{a_0}\,[a_0+1]!\;\sum_{k=0}^{n} \frac{(p^{-n};p)_k\,(p^{a_0+2};p)_k\,(p^{-x};p)_k\,(p^{-y};p)_k}{(p;p)_k\,\prod_{i=1}^{3}(p^{a_0-a_i+1};p)_k}\;p^k ,
$$

*where $n = b_0 - a_0$, $x = b_1 - a_0$ and $y = b_2 - a_0$. The sum on the right is the $q$-Racah polynomial $R_n(\mu(x);\alpha,\beta,\gamma,\kappa \mid p)$ with*

$$
\alpha = p^{a_0-a_1}, \qquad \beta = p^{a_0+a_1+1-b_0}, \qquad \gamma = p^{a_0-a_3}, \qquad \kappa = p^{a_0+a_3-b_1-b_2-1}.
$$

2. *Multiplied by $(p;p)_n \prod_{i=1}^{3} (p^{a_0-a_i+1};p)_n$, the first identity holds with no assumption on $q$ except that it is a unit.*

3. *Let $\delta$ be any element of $R$, and let $F, A, B, C$ and $P, Q, T$ be natural numbers with $F+A+B+C = P+Q+T$, $A, B, P, Q \ge 1$ and $B \le P$. Put $E = A + B - T$. Then*

$$
\begin{aligned}
K\,S(F,A,B,C;P,Q,T) ={}& [E]\,[P-F+1][P-C+1][Q-F+1][Q-C+1]\;S(F,A+1,B+1,C;P+1,Q+1,T)\\
&{}+ [E+2]\,[T-A+1][T-B+1][A+1][B+1]\;S(F,A-1,B-1,C;P-1,Q-1,T),
\end{aligned}
$$

$$
\begin{aligned}
K ={}& [E][E+1][E+2]\,[Q-A][P-B+1] - [E]\,[T-A][A+2][P-F+1][P-C+1]\\
&{}- [E+2]\,[T-B+1][B+1][Q-F][Q-C],
\end{aligned}
$$

*where $[-n] = -[n]$, and $S$ is zero when its range of summation is empty.*

The name and the parameters in item 1 are those of Koekoek, Lesky and Swarttouw \cite{koekoek-lesky-swarttouw2010}, with their $\delta$ written $\kappa$; the base is $q^2$, not $q$. The condition that $a_0$ is the largest of the $a_i$ costs nothing, because $S$ does not change when the $a_i$ are permuted or the $b_j$ are permuted. The identification is due to Kirillov and Reshetikhin \cite{kirillov-reshetikhin1989}. In item 3, $E$ is the colour of the edge shared by the faces with half perimeters $A$ and $B$. The three terms have the colours $E+2$, $E$, $E-2$ on this edge and the same colours on the other five. So item 3 is the recurrence of the recoupling matrix in its channel label, which is the entry for a crossing across channels in [the table of braid operations](#tbl:braid-operation-dispersion-table-data).
