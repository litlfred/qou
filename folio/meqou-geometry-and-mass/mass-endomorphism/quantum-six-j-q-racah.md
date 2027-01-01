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

3. *Let $\delta$ be any element of $R$, and let $F, A, B, C$ and $P, Q, T$ be natural numbers with $F+A+B+C = P+Q+T$ and $A, B, P, Q \ge 1$. Put $E = A + B - T$. Then*

$$
\begin{aligned}
&[E]\,[P-F+1][Q-F+1][P-C+1][Q-C+1]\;S(F,A+1,B+1,C;P+1,Q+1,T)\\
&{}+ K\;S(F,A,B,C;P,Q,T)\\
&{}+ [E+2]\,[T-A+1][T-B+1][A+1][B+1]\;S(F,A-1,B-1,C;P-1,Q-1,T) \;=\; 0,
\end{aligned}
$$

$$
\begin{aligned}
K ={}& [E][E+1][E+2]\,[C+1][T-F] - [E]\,[T-A][T-B][P-C+1][Q-C+1]\\
&{}- [E+2]\,[A+1][B+1][P-F][Q-F],
\end{aligned}
$$

*where $[-n] = -[n]$, and $S$ is zero when its range of summation is empty.*

The name and the parameters in item 1 are those of Koekoek, Lesky and Swarttouw \cite{koekoek-lesky-swarttouw2010}, with their $\delta$ written $\kappa$; the base is $q^2$, not $q$. The condition that $a_0$ is the largest of the $a_i$ costs nothing, because $S$ does not change when the $a_i$ are permuted or the $b_j$ are permuted. The identification is due to Kirillov and Reshetikhin \cite{kirillov-reshetikhin1989}. In item 3, $E$ is the colour of the edge shared by the faces with half perimeters $A$ and $B$. The three terms have the colours $E+2$, $E$, $E-2$ on this edge and the same colours on the other five. So item 3 is the recurrence of the recoupling operator in its channel label. It is the $q$-analogue of the Schulten–Gordon recursion, stated for the unitary $6j$ symbol by Taylor and Woodward \cite[Prop. 4.1.1]{taylor-woodward2005}, and it is the entry for a crossing across channels in [the table of braid operations](#meqou-foundations:tbl:braid-operation-dispersion-table-data).
