Let $R \neq 0$ be a commutative ring, let $V$ be free of rank $2$ with generators $e_0, e_1$, and let $q \in R^\times$. On $V^{\otimes 0} = R$ put $K = 1$ and $\mathcal{E} = \mathcal{F} = 0$, and on $V^{\otimes (m+1)} = V^{\otimes m} \otimes V$ put
$$
\begin{aligned}
  K(x \otimes e_0 + y \otimes e_1) &= q\,Kx \otimes e_0 + q^{-1} Ky \otimes e_1, \\
  \mathcal{E}(x \otimes e_0 + y \otimes e_1) &= (q\,\mathcal{E}x + y) \otimes e_0 + q^{-1}\,\mathcal{E}y \otimes e_1, \\
  \mathcal{F}(x \otimes e_0 + y \otimes e_1) &= \mathcal{F}x \otimes e_0 + (\mathcal{F}y + K^{-1}x) \otimes e_1 .
\end{aligned}
$$
Let $N \ge 1$, let $1 + q^2 + q^4 + \dots + q^{2N} = 0$, and suppose that $q^{2i} - 1$ is not a zero divisor for $1 \le i \le N$. When $R$ is a field, this says that $q^2$ has order $N + 1$.

1. There is a linear map $V^{\otimes (2N+1)} \to V^{\otimes (2N+1)}$ that commutes with $K$, $\mathcal{E}$ and $\mathcal{F}$ and is not [planar](#thm:strands-are-planar).
2. If $q^{N+1} = 1$, there is a nonzero linear map $V^{\otimes N} \to V^{\otimes (2N+1)}$ that commutes with $K$, $\mathcal{E}$ and $\mathcal{F}$.

The [theorem on planar strands](#thm:strands-are-planar) uses only one property of the maps $\tau(f)$: they commute with $K$, $\mathcal{E}$ and $\mathcal{F}$. For such maps its conditions on $q$ are optimal. In item 1 there are $m + n = 2l$ strands with $l + 1 = 2(N+1)$, and the only condition of the theorem that fails is the last one, for $j = N + 1$. In item 2 there are $m + n = 3N + 1$ strands. Here $N$ is even, since for odd $N$ the element $q^{N+1} - 1 = 0$ would be one of the $q^{2i} - 1$ with $i \le N$. So the number of strands is odd, and the condition for $j = N + 1$ is again the last one and the only one that fails, because $3(N+1) = m + n + 2$. The first example is $q^2 = -1$, with three strands on each side.
