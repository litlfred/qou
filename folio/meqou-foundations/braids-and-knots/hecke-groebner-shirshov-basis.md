*Let $R$ be a commutative ring, $s, t \in R$ and $n \geq 2$. Order the words in $\sigma_1, \dots, \sigma_{n-1}$ by length, and words of the same length lexicographically with $\sigma_1 < \sigma_2 < \cdots$. Consider the rules*

$$
\begin{aligned}
  \text{(a)}\quad & \sigma_i\sigma_i \to s\,\sigma_i + t, \\
  \text{(b)}\quad & \sigma_i\sigma_j \to \sigma_j\sigma_i && (j \leq i - 2), \\
  \text{(c)}\quad & \sigma_i\sigma_{i-1}\cdots\sigma_j\,\sigma_i \to \sigma_{i-1}\,\sigma_i\sigma_{i-1}\cdots\sigma_j && (j \leq i - 1).
\end{aligned}
$$

1. *The rules (a), (b), (c) form a :refterm[Gröbner--Shirshov basis]{#meqou-annexes:groebner-shirshov-basis}. So normal forms are unique, and the words that contain no left-hand side are an $R$-basis of the algebra that the rules present.*
2. *Keep of (c) only the rules with $j = i - 1$, which are the Yang--Baxter relations. If $R \neq 0$, the remaining rules form a Gröbner--Shirshov basis exactly when $n \leq 3$. For $n \geq 4$ the words that contain none of their left-hand sides are linearly dependent in the algebra that these rules present.*

Both systems present the Hecke algebra on $n$ strands with $\sigma_i^2 = s\,\sigma_i + t$: the rules (c) with $j < i - 1$ follow from the others, by moving the last $\sigma_i$ to the left past $\sigma_{i-2}, \dots, \sigma_j$ and applying the Yang--Baxter relation. The usual normalisations are $(s, t) = (q - q^{-1}, 1)$, $(q - 1, q)$ and $(q^2 - 1, q^2)$, and $(0, 1)$ gives the group algebra of $S_n$. The rules (c) are due to Bokut and Shiao \cite{bokut2001} for Coxeter groups, and to Kang, Lee, Lee and Oh \cite{kangleeleeoh2002} for Hecke algebras.
