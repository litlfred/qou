For braids in space there is one Markov trace for each value of a single crossing \cite{jones1987}, and [it is unique](#thm:markov-trace-ring-level-unique). If the braids also wind around a fixed line, their closures are links in a solid torus, and there are more traces. Here we list all of them. A trace is given by the value of one crossing and one free number for each $k \ge 1$, the value of $k$ strands that each wind once around the line and are not linked with each other.

*The algebra.* Let $R$ be a commutative ring, $a, c, d \in R$ and $b \in R^\times$. For $n \ge 0$ let $H_n$ be the $R$-algebra with the generators $t, g_1, \dots, g_{n-1}$ (for $n = 0$ there are none, and $H_0 = R$) and the relations
$$
\begin{gathered}
  t^2 = c\,t + d , \qquad g_i^2 = a\,g_i + b , \qquad t g_1 t g_1 = g_1 t g_1 t , \\
  g_i g_{i+1} g_i = g_{i+1} g_i g_{i+1} , \qquad g_i g_j = g_j g_i \ \ (|i - j| \ge 2) , \qquad t g_i = g_i t \ \ (i \ge 2) .
\end{gathered}
$$
This is the Hecke algebra of type $B_n$. The $g_i$ are the crossings, and $t$ is the turn of the first strand around the fixed line. The maps $H_n \to H_{n+1}$ are injective. Let $H$ be the union of all $H_n$. Put
$$
  t_0 = t , \qquad t_i = g_i \cdots g_1\; t\; g_1^{-1} \cdots g_i^{-1} \quad (i \ge 1) .
$$
In $t_i$ the strand number $i + 1$ makes the turn. A *Markov trace* with the parameter $z \in R$ is an $R$-linear map $\tau : H \to R$ with
$$
  \tau(x y) = \tau(y x) , \qquad \tau(1) = 1 , \qquad \tau(h\,g_n) = z\,\tau(h) \quad \text{for } n \ge 1 ,\ h \in H_n .
$$

*For every $z \in R$ and every sequence $y_1, y_2, \dots$ in $R$ there is exactly one Markov trace $\tau$ with the parameter $z$ and*
$$
  \tau(t_0 t_1 \cdots t_{k-1}) = y_k \qquad \text{for all } k \ge 1 .
$$

So the Markov traces with the parameter $z$ correspond to the sequences $(y_k)$. Each of them restricts to the Markov trace with the parameter $z$ on the algebra of $g_1, g_2, \dots$, so the $y_k$ are not seen by braids that do not wind.

*Example.* We have $\tau(t) = y_1$, and $g_1 t g_1 = b\,t_1 + a\,g_1 t$ gives
$$
  \tau(g_1 t g_1) = b\,y_1 + a z\,y_1 , \qquad
  \tau(t g_1 t g_1) = b\,y_2 + a z\,(c\,y_1 + d) .
$$
In the second formula the two strands also wind around each other. The number $y_2$ is free. It need not be $y_1^2$.

**Earlier work.** This is Theorem 4.3 of Geck and Lambropoulou \cite{geck-lambropoulou-2004}, for $a = q - 1$, $b = q$, $c = Q - 1$, $d = Q$ with units $q$, $Q$. Before that Lambropoulou had constructed the traces with $y_k = y^k$ \cite{lambropoulou1994}. They obtain link invariants in the solid torus from these traces. Their proof uses a theorem on trace functions and elements of minimal length in conjugacy classes, which is not needed here. They remark (4.6) that they do not see how the inductive construction of Jones \cite{jones1987}, which gives the case $y_k = y^k$, can be changed to give all sequences. The proof on the next page does this: it uses a variant of that construction, over the ring $R[X]$. We do not know if this has been noted before.
