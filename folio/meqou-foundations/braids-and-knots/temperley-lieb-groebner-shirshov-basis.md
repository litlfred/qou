Let $K$ be a commutative ring, $\delta \in K$ and $n \ge 1$. The Temperley–Lieb algebra $TL_n(\delta)$ has the generators $e_1, \dots, e_{n-1}$ and the relations $e_i^2 = \delta e_i$, $e_i e_j e_i = e_i$ for $\lvert i - j\rvert = 1$, and $e_i e_j = e_j e_i$ for $\lvert i - j\rvert \ge 2$. For $i \ge j$ write $e_{i,j} = e_i e_{i-1} \cdots e_j$, and let $e_{i,j}$ be the empty word if $i < j$. Order the words by length, and words of the same length lexicographically with $e_1 < e_2 < \cdots$. Consider the rules
$$
\begin{aligned}
  \text{(a)}\quad & e_i e_i \to \delta\,e_i , \\
  \text{(b)}\quad & e_i e_j \to e_j e_i && (j \le i - 2) , \\
  \text{(c)}\quad & e_{i,j}\,e_i \to e_{i-2,j}\,e_i && (j < i) , \\
  \text{(d)}\quad & e_j\,e_{i,j} \to e_j\,e_{i,j+2} && (j < i) .
\end{aligned}
$$

1. *The rules (a) to (d) form a :refterm[Gröbner--Shirshov basis]{#meqou-annexes:groebner-shirshov-basis} of $TL_n(\delta)$. So every word has one normal form, and the words that contain no left-hand side are a $K$-basis of $TL_n(\delta)$.*
2. *These words are the products*
$$
  e_{i_1,j_1}\,e_{i_2,j_2} \cdots e_{i_p,j_p} , \qquad i_1 < \dots < i_p , \quad j_1 < \dots < j_p , \quad i_k \ge j_k ,
$$
*and there are $\frac{1}{n+1}\binom{2n}{n}$ of them.*

The result is due to Kang, Lee, Lee and Oh \cite[Prop. 6.2]{kangleeleeoh2002}; we follow the form in \cite[Prop. 3.1]{kimlee2018}. The words in part 2 are the normal form of Jones \cite{jones1983}. That they are a basis is also shown with [the Markov trace of Jones](#thm:jones-markov-trace). What this page adds is that the rules (a) to (d) are complete. The ring $K$ and the element $\delta$ are arbitrary. In particular the basis is the same at the values of $\delta$ where the algebra [is not separable](#prop:temperley-lieb-separable).

Every rule changes a word to a single word, with a factor $\delta$ in rule (a) only. So the normal form of a word is a power of $\delta$ times one basis word. The exponent is the number of closed loops in the diagram of the word. In the [Hecke algebra](#prop:hecke-groebner-shirshov-basis), by contrast, the rule for $\sigma_i^2$ has two terms.

*Example.* For $n = 3$ the basis words are $1$, $e_1$, $e_2$, $e_1e_2$ and $e_2e_1$.
