The trace of $\rho$ does not change under conjugation, so it can be compared with the traces that products of blocks can have. These traces are at least $3$ and grow quickly with the number of blocks, so a small trace leaves few possibilities.

*Traces of products of blocks.* One block is
$$
  R^aL^b = \begin{pmatrix} 1 + ab & a \\ b & 1 \end{pmatrix}, \qquad \operatorname{tr} = 2 + ab ,
$$
and two blocks have $\operatorname{tr}(R^aL^bR^cL^d) = 2 + (a+c)(b+d) + abcd$. All entries are non-negative, and multiplying by one more block $R^aL^b$ with $a, b \ge 1$ cannot make any entry smaller than multiplying by $RL$ would. So a product of $n \ge 1$ blocks has trace at least that of $(RL)^n$, which is $3$ for one block and $18$ for three, and is at least $18$ for more than three.

*Items 1 and 2.* The image of $\sigma_0^k$ is $R^k$ and that of $\sigma_0^{-k}$ is $R^{-k}$, both of trace $2$. The image of $\sigma_0\sigma_1\sigma_0$ is $\begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix}$, of trace $0$. The mirror word is its inverse, which has trace $0$ too. A product of one or more blocks has trace at least $3$, so none of these braids has a conjugate with such an image.

*Item 3.* The image of the :refterm[muon]{#muon} is the single block $R^4L$, of trace $6$, and that of the tau is $R^6L$, of trace $8$. So each holds one letter provided no other number of blocks is possible. Three or more blocks have trace at least $18$. For two blocks put $s = a + c \ge 2$ and $t = b + d \ge 2$. If $s = t = 2$ the four exponents are $1$ and the trace is $2 + 4 + 1 = 7$. Otherwise $st \ge 6$ and $abcd \ge 1$, so the trace is at least $9$. Neither $6$ nor $8$ occurs.

The number of letters depends only on the conjugacy class, and the [antimuon and the antitau are conjugate to the muon and the tau](#prop:particle-word-duals), so they hold one letter each. The mirror words are not conjugate to them, but they too have a conjugate whose image is a block. Conjugation by $\Delta = \sigma_0\sigma_1\sigma_0$ exchanges $\sigma_0$ and $\sigma_1$, so $\sigma_0^{-n}\sigma_1$ is conjugate to $\sigma_1^{-n}\sigma_0$, and moving the last letter to the front, which is conjugation by $\sigma_0$, gives $\sigma_0\sigma_1^{-n}$. Its image is the block $RL^n$, of trace $2 + n$. For $n = 4$ and $n = 6$ the traces are again $6$ and $8$, and the count above applies.

*Item 4.* The image of $\sigma_0\sigma_1$ is $\begin{pmatrix} 0 & 1 \\ -1 & 1 \end{pmatrix}$, whose cube is $-1$. So $\rho(\Delta^2) = -1$, and $k$ full twists multiply the trace by $(-1)^k$. $\square$

The closing sentence of the statement is items 1 and 3 for $k = 4$ and $k = 6$.
