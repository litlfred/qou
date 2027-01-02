Huygens builds a later wavefront from an earlier one by letting every point of it send out its own small wave \cite{huygens1690}. The [clock](#def:categorical-time) of a balanced braided category does the same with the parts of an object. Here $T_X^{n}$ is $n$ turns of $X$, and $M_{X,Y}$ is the meeting time.

*Let $\mathbf{C}$ be a balanced braided monoidal category in which morphisms can be added and composition is additive. Cut an object $X$ into finitely many parts $X_i$: morphisms $\pi_i \colon X \to X_i$ and $\iota_i \colon X_i \to X$ with $\sum_i \iota_i \pi_i = \mathrm{id}_X$.*

1. ***(Parts are sources.)*** *For every integer $n$,*

$$
  T_X^{n} \;=\; \sum_i \iota_i \circ T_{X_i}^{n} \circ \pi_i .
$$

2. ***(Every intermediate state is a new set of sources.)*** *Let $\pi'_j \colon X \to X'_j$ and $\iota'_j \colon X'_j \to X$ be a second cut of $X$. For all integers $m$ and $n$,*

$$
  T_X^{m+n} \;=\; \sum_{i,j} \iota'_j \circ T_{X'_j}^{n} \circ (\pi'_j \iota_i) \circ T_{X_i}^{m} \circ \pi_i .
$$

3. ***(Scalar parts.)*** *If $\mathbf{C}$ is linear over a commutative ring $R$ and one turn of each $X_i$ is a unit $\theta_i \in R$, then $T_X^{n} = \sum_i \theta_i^{n}\, \iota_i \pi_i$.*

*Now let $u$ be a unit of a commutative ring and $q = u^2$. Write $\theta_a = u^{a(a+2)}$ for one turn on the label $a$, as for the [Dirac clock generator](#def:super-time) $\mathcal{D}$, which is $a + 1$ on the summand $a + 1$ of the label $a$ with one more spin strand.*

4. ***(One more strand.)*** *For every integer $a$, $\theta_{a+1} = \theta_a\, \theta_1\, q^{a}$, and $q^{a} = q^{\mathcal{D} - 1}$.*

5. ***(The $q$-spiral.)*** *The factor from one label to the next grows by exactly $q$:*

$$
  \theta_{a+2}\, \theta_a \;=\; q\, \theta_{a+1}^{2} .
$$

  *Conversely, a sequence of units $t_0, t_1, t_2, \dots$ with $t_0 = 1$, $t_1 = u^3$ and $t_{a+2}\, t_a = q\, t_{a+1}^2$ is $t_a = \theta_a$.*

6. ***(Two small waves.)*** *For all integers $a$ and $n$, $\theta_{a+1}^{n} = q^{2(a+1)n}\, \theta_{a-1}^{n}$.*

The pieces of a wave therefore keep their own time, and the whole is only their sum. On a strand added to the label $a$, the two parts $a + 1$ and $a - 1$ start together and separate by $q^{2(a+1)}$ in each turn. The :defterm[q-spiral]{#clock-q-spiral} of the clock is the sequence $\theta_0, \theta_1, \theta_2, \dots$ of item 5. Its winding is fixed by two numbers: the turn $u^3$ of one spin strand, and the meeting time $q$ of two spin strands on the label $2$.
