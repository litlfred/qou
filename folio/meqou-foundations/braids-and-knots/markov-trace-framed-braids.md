In a framed braid each strand is a ribbon, and it can carry full twists. If the twists are counted modulo $d$, the strands carry elements of a cyclic group, and the Hecke algebra becomes the Yokonuma–Hecke algebra. Here we give its Markov traces for which $k$ twists on a new last strand give a factor $x_k$. As for braids without framing \cite{jones1987} the value of a crossing is free, and now also each $x_k$ with $1 \le k \le d - 1$.

*The algebra.* Let $R$ be a commutative ring, $b, c \in R$ and $d \ge 1$. For $n \ge 0$ let $Y_n$ be the $R$-algebra with the generators $t_1, \dots, t_n$ and $g_1, \dots, g_{n-1}$, and the following relations.

- $t_i^d = 1$ and $t_i t_j = t_j t_i$.
- $t_i\,g_i = g_i\,t_{i+1}$, $\ t_{i+1}\,g_i = g_i\,t_i$, and $t_j\,g_i = g_i\,t_j$ for $j \ne i, i+1$.
- $g_i g_{i+1} g_i = g_{i+1} g_i g_{i+1}$, and $g_i g_j = g_j g_i$ for $|i - j| \ge 2$.
- $g_i^2 = b + c\,e_i\,g_i$ with $e_i = \sum_{s=0}^{d-1} t_i^{\,s}\,t_{i+1}^{\,-s}$.

The element $t_i$ is a full twist of the strand $i$. For $d = 1$ this is the Hecke algebra with $g_i^2 = b + c\,g_i$. If $d$ is a unit, then $e_i / d$ is an idempotent. With $b = q$, $c = (q-1)/d$, or with $b = 1$, $c = (q - q^{-1})/d$, these are common forms of the Yokonuma–Hecke algebra. Juyumaya used other generators in place of the $g_i$. Here neither $d$ nor $b$ has to be a unit. The maps $Y_n \to Y_{n+1}$ are injective, and $Y$ is the union of all $Y_n$.

*Let $K$ be a commutative $R$-algebra and let $z, x_1, \dots, x_{d-1} \in K$. Then there is exactly one $R$-linear map $\tau : Y \to K$ with $\tau(1) = 1$ and*
$$
\begin{aligned}
  \tau(u v) &= \tau(v u) && \text{for } u, v \in Y , \\
  \tau(u\,g_n) &= z\,\tau(u) && \text{for } n \ge 1 ,\ u \in Y_n , \\
  \tau(u\,t_{n+1}^{\,k}) &= x_k\,\tau(u) && \text{for } n \ge 0 ,\ u \in Y_n ,\ 1 \le k \le d - 1 .
\end{aligned}
$$

So the values $x_k$ of $k$ twists on one strand can be chosen freely. They need not be powers of $x_1$, and $x_{d-k}$ need not be related to $x_k$.

*Examples.* Put $x_0 = 1$. Then $\tau(e_1) = \sum_{s=0}^{d-1} x_s\,x_{(-s) \bmod d}$. Since $t_1^{\,s}\,t_2^{\,-s} g_1 = t_1^{\,s}\,g_1\,t_1^{\,-s}$, we have $\tau(e_1 g_1) = d\,z$, and so $\tau(g_1^2) = b + c\,d\,z$.

*Without the third condition* there are more traces, as for [braids that wind around a line](#prop:markov-traces-solid-torus). For example, let $d = 2$ and let $2$ be a unit. Half the sum of the traces with $x_1 = 1$ and $x_1 = -1$ satisfies the first two conditions. It has the value $0$ on $t_1$ and on $t_2$, and $1$ on $t_1 t_2$. (On the page just cited $b$, $c$, $d$ and $t_i$ have another meaning.)

**Earlier work.** The trace was found by Juyumaya \cite{juyumaya2004}. The form here is Theorem 6.20 of Chlouveraki \cite{chlouveraki2016-hdr}, where $R = \mathbb{C}[q, q^{-1}]$ and $z, x_1, \dots, x_{d-1}$ are variables. The proof is the usual one by induction on the number of strands, with maps $Y_{n+1} \to Y_n$ as in \cite{jones1987}. We only note that it does not divide by $d$ or $q$.
