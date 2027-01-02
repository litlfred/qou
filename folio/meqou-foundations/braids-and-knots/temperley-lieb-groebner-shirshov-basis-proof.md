*The rules hold in the algebra and lower the order.* Rules (a) and (b) are relations. For (c) with $i = j + 1$ we have $e_i e_j e_i = e_i$. For $i > j + 1$ the last $e_i$ commutes with $e_{i-2}, \dots, e_j$, so
$$
  e_{i,j}\,e_i = e_i e_{i-1} e_i\,e_{i-2,j} = e_i\,e_{i-2,j} = e_{i-2,j}\,e_i .
$$
Rule (d) is the same from the other side: $e_j\,e_{i,j} = e_{i,j+2}\,e_j e_{j+1} e_j = e_{i,j+2}\,e_j = e_j\,e_{i,j+2}$. Rule (b) gives a word of the same length that is earlier in the order, and the other rules shorten the word. So a word can be rewritten only finitely many times, and the words without a left-hand side span $TL_n(\delta)$. All relations of the algebra are among the rules: $e_i e_{i-1} e_i = e_i$ is (c) and $e_{i-1} e_i e_{i-1} = e_{i-1}$ is (d), each for $j = i - 1$.

*Every word without a left-hand side is of the form in part 2.* By (a) and (b) a letter $e_i$ is followed by $e_{i-1}$ or by a letter with a larger index. So the word is a product of descending runs $e_{i_1,j_1} \cdots e_{i_p,j_p}$ with $i_{k+1} > j_k$.

- If $i_{k+1} \le i_k$, then the run $e_{i_k,j_k}$ contains the letter with index $i = i_{k+1}$, and the word contains $e_{i,j_k}\,e_i$ with $j_k < i$. This is a left-hand side of (c). So $i_{k+1} > i_k$.
- If $j_{k+1} \le j_k$, then the next run contains the letter with index $j = j_k$, because $j_k \le i_k < i_{k+1}$, and the word contains $e_j\,e_{i_{k+1},j}$. This is a left-hand side of (d). So $j_{k+1} > j_k$.

*The words in part 2 are a basis.* The pairs of sequences in part 2 correspond to the lattice paths from $(0, 0)$ to $(n, n)$ that stay on one side of the diagonal, where the $i_k$ and $j_k$ give the positions of the corners. So the number of these words is the Catalan number $C_n = \frac{1}{n+1}\binom{2n}{n}$. They span $TL_n(\delta)$ by the first two steps. They are linearly independent for every $K$ and $\delta$, because $TL_n(\delta)$ maps onto the free module on the $C_n$ planar diagrams, and a spanning set of $C_n$ elements in a free module of rank $C_n$ over a commutative ring is a basis. This step is done in detail in the proof for [the Markov trace of Jones](#thm:jones-markov-trace), under the heading on the rank of $TL_n$.

*Every word in part 2 is without a left-hand side.* Otherwise one rule would write it as $1$ or $\delta$ times a word that is smaller. Further rules end at $c\,v$, with $c \in K$ and $v$ a smaller word without a left-hand side. This $v$ is again a word in part 2, so there would be a linear relation between two different basis words. (If $K = 0$ there is nothing to prove in part 1, and part 2 does not depend on $K$.)

So the words without a left-hand side are linearly independent, and this is the statement that the rules form a Gröbner–Shirshov basis, by the diamond lemma \cite{bergman1978}.
