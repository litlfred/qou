One writes $\epsilon$ for $\tau(\epsilon)$ and $w$ for $\tau(\eta)(1)$. The idea is that a nondegenerate form looks like a trace: in a suitable basis it is the sum of the diagonal coordinates. The kernel of such a functional has an obvious basis, and the ranks can be read off.

**Item 1.** Let $b_1, \dots, b_n$ be a basis of $V$, put $\epsilon_{ij} = \epsilon(b_i \otimes b_j)$, and let $w = \sum w_{ij}\, b_i \otimes b_j$. The snake identity, applied to $b_i$, says that $\sum_l w_{ml}\,\epsilon_{li}$ is $1$ for $m = i$ and $0$ otherwise. So the matrices $(w_{ij})$ and $(\epsilon_{ij})$ are inverse to each other. Hence the vectors $b'_j = \sum_k w_{kj}\, b_k$ form a basis of $V$, and
$$
  \epsilon(b_i \otimes b'_j) = \begin{cases} 1 & i = j, \\ 0 & i \neq j . \end{cases}
$$
The $n^2$ vectors $b_i \otimes b'_j$ form a basis of $V \otimes V$. One subtracts from each of them its value under $\epsilon$ times $b_1 \otimes b'_1$. The vectors
$$
  b_i \otimes b'_j \ (i \neq j), \qquad b_i \otimes b'_i - b_1 \otimes b'_1 \ (i \neq 1)
$$
lie in $P_+$. They are linearly independent, because the vector $b_i \otimes b'_j$ occurs only in the member that belongs to $(i,j)$. They span $P_+$: if one subtracts the matching combination from an element of $P_+$, a multiple $c\, b_1 \otimes b'_1$ remains, it lies in $P_+$, and $c = \epsilon(c\, b_1 \otimes b'_1) = 0$. So $P_+$ is free of rank $n^2 - 1$.

For $P_-$ let $u$ be the functional on $V \otimes V$ that sends $\sum x_{ij}\, b_i \otimes b_j$ to $\sum_l x_{1l}\,\epsilon_{l1}$. Then $u(w) = 1$. So $rw = 0$ implies $r = u(rw) = 0$, and $w$ is a basis of $P_- = Rw$.

**Item 2.** Write $B$ for the transcribed crossing. Since $\tau(\eta \circ \epsilon)(x) = \epsilon(x)\,w$, one has
$$
  B x = a x + a^{-1} \epsilon(x)\, w , \qquad \epsilon(w) = \delta .
$$
First, $Bx = ax$ means $a^{-1}\epsilon(x)\,w = 0$. As $w$ is a basis of $P_-$, this holds exactly if $\epsilon(x) = 0$.

Next, $Bw = (a + a^{-1}\delta)\,w$. Conversely, let $Bx = (a + a^{-1}\delta)\,x$. Then $\epsilon(x)\,w = \delta x$. Apply $u$: one gets $\epsilon(x) = \delta\, u(x)$. So $\delta\,(u(x)\,w - x) = 0$. If $\delta$ is not a zero divisor in $R$, then it is not one on the free module $V \otimes V$, and $x = u(x)\,w$ lies in $P_-$.

If $rw \in P_+$, then $r\delta = \epsilon(rw) = 0$. So $P_+ \cap P_- = 0$ if $\delta$ is not a zero divisor. If $\delta$ is a unit, then every $x$ is the sum of $x - \delta^{-1}\epsilon(x)\,w \in P_+$ and $\delta^{-1}\epsilon(x)\,w \in P_-$. Conversely, let $P_+ + P_- = V \otimes V$. Then $b_1 \otimes b'_1 = y + rw$ with $y \in P_+$, and $\epsilon$ gives $1 = r\delta$. So $\delta$ is a unit.

**Item 3.** The rank is $n = 2$: the Noetherian condition bounds it [by two](#prop:transcription-fibre-rank-two), rank zero is impossible because the exterior square is isomorphic to $\mathbf{1}$, and two-strand chirality excludes rank one. The volume form and the coform satisfy the snake identity, so item 1 gives the ranks $2^2 - 1 = 3$ and $1$. If $\delta^2 - 4$ is not a zero divisor, then the [loop value forces the crossing](#thm:crossing-from-loop-value): it is $a \cdot \mathrm{id} + a^{-1} \cdot \tau(\eta \circ \epsilon)$ for a unit $a$, and $\delta = -(a^2 + a^{-2})$. This is the hypothesis of item 2, and the second eigenvalue is $a + a^{-1}\delta = a - a - a^{-3} = -a^{-3}$.

**Condition (N).** For $s = n^2 - 1$ and $r = 1$ the first equation holds. The second one says $n^2 - 2 = n$, that is $(n - 2)(n + 1) = 0$, so $n = 2$.

**The example.** The crossing fixes $e_0 \otimes e_0$, exchanges $e_0 \otimes e_1$ and $e_1 \otimes e_0$, and sends $e_1 \otimes e_1$ to $-e_1 \otimes e_1$. So its square is the identity, and the four vectors in the statement are eigenvectors for $1$ and $-1$. They form a basis of $V \otimes V$, because $2$ is a unit. An element of $V \otimes V$ is an eigenvector for $1$ exactly if its coordinates $c$ along the eigenvectors for $-1$ satisfy $2c = 0$, that is, if they are zero. The same argument applies to the eigenvalue $-1$. So each eigenspace is free of rank two.
