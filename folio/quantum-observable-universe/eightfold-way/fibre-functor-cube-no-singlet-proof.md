The idea is that every map $V^{\otimes 3} \to V^{\otimes 3}$ is a multiple of the identity plus a map that factors through copies of $V$. So the image of an idempotent, or its complement, is built from copies of $\tau'(V)$.

**The maps on three strands.** There are five planar diagrams with three points at the bottom and three at the top: the identity, and four diagrams with a cup and a cap. Each of the four has one strand left over, so it factors through $V$. There are two ways to place the cap, $a_0, a_1 \colon V^{\otimes 3} \to V$, and two ways to place the cup, $b_0, b_1 \colon V \to V^{\otimes 3}$, and the four diagrams are the composites $b_i a_j$. The other composites are $a_i b_j = G_{ij}\,\mathrm{id}_V$ with $G = \begin{pmatrix} \delta & 1 \\ 1 & \delta \end{pmatrix}$: a loop if $i = j$, and a zigzag otherwise. So an idempotent has the form
$$
  e = c \cdot \mathrm{id} + \sum_{i,j} m_{ij}\, b_i a_j , \qquad c, m_{ij} \in R .
$$
The maps $\sum m_{ij} b_i a_j$ are closed under composition. The coefficient of the identity diagram in $e^2 = e$ therefore gives $c^2 = c$.

**Item 1.** Apply $\tau'$ and pass to $L$. Taking the image of an idempotent commutes with this step. Write $W = L \otimes \tau'(V)$, of dimension $n$, and $P = L \otimes \tau'(V^{\otimes 3})$, of dimension $n^3$, since $\tau'$ is monoidal. In the field $L$ the element $c$ is $0$ or $1$.

Let $c = 0$. Then $e$ factors as $P \to L^2 \otimes W \to P$, and in the other order the two maps give an endomorphism $M \otimes \mathrm{id}_W$ of $L^2 \otimes W$ with $M = m G$ a $2 \times 2$ matrix over $L$. This is where the shape of $a_i b_j$ enters: these composites are scalars. If $A \colon P \to Q$ and $B \colon Q \to P$ are linear maps with $e = BA$ idempotent, then $\dim \operatorname{im} e = \dim \operatorname{im} (AB)^2$, because $A$ maps $\operatorname{im} e$ isomorphically onto $\operatorname{im} (AB)^2$. So the dimension of $\operatorname{im} e$ is the rank of $M^2 \otimes \mathrm{id}_W$, which is $r n$ with $r = \operatorname{rank} M^2 \le 2$.

Let $c = 1$. Then the first case applies to $1 - e$, and $\dim \operatorname{im} e = n^3 - \dim \operatorname{im}(1 - e) = n^3 - r n$.

**Item 2.** Let the image of $\tau'(e)$ be free of rank one. Choose a maximal ideal of $R$ and let $L$ be the residue field. Item 1 gives $1 = r n$ or $1 + r n = n^3$. In both cases $n$ divides $1$, against $n \ge 2$. The decomposition $\mathbf{10} \oplus \mathbf 8 \oplus \mathbf 8 \oplus \mathbf 1$ has a summand of rank one.
