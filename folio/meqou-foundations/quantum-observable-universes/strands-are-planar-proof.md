A further strand that crosses all the others gives operators on $V^{\otimes m}$, one for each pair of states in which it can enter and leave. They are the torus, the raising and the lowering operator of quantum $\mathrm{SL}_2$, and naturality of the braiding says that $\tau(f)$ commutes with them. Bending strands turns such a map into an invariant vector. The heart of the proof is that a highest-weight vector, one that all divided powers of the raising operator kill, is always drawn by a planar diagram. This needs no condition on $q$, and it is seen by looking at the last tensor factor. The conditions on $q$ enter only when one shows that an invariant vector is a highest-weight vector of weight $0$.

**Notation.** Put $V^{\otimes 0} = R$ and $V^{\otimes (m+1)} = V^{\otimes m} \otimes V$. Every element of $V^{\otimes (m+1)}$ is $x \otimes e_0 + y \otimes e_1$ for exactly one pair $x, y \in V^{\otimes m}$. Define operators by $K = 1$ and $\mathcal{E} = \mathcal{F} = 0$ on $R$, and
$$
\begin{aligned}
  K(x \otimes e_0 + y \otimes e_1) &= q\,Kx \otimes e_0 + q^{-1} Ky \otimes e_1, \\
  \mathcal{E}(x \otimes e_0 + y \otimes e_1) &= (q\,\mathcal{E}x + y) \otimes e_0 + q^{-1}\,\mathcal{E}y \otimes e_1, \\
  \mathcal{F}(x \otimes e_0 + y \otimes e_1) &= \mathcal{F}x \otimes e_0 + (\mathcal{F}y + K^{-1}x) \otimes e_1 .
\end{aligned}
$$
A product of basis vectors has *weight* $k$ if it has $k$ more factors $e_0$ than $e_1$. On weight $k$ the operator $K$ is $q^k$, and $\mathcal{E}$ and $\mathcal{F}$ change the weight by $2$ and $-2$.

The *divided powers* of $\mathcal{E}$ are the operators with $\mathcal{E}^{(0)} = 1$, with $\mathcal{E}^{(j)} = 0$ on $R$ for $j \ge 1$, and
$$
  \mathcal{E}^{(j)}(x \otimes e_0 + y \otimes e_1) = \bigl(q^j\,\mathcal{E}^{(j)}x + \mathcal{E}^{(j-1)}y\bigr) \otimes e_0 + q^{-j}\,\mathcal{E}^{(j)}y \otimes e_1 \qquad (j \ge 1).
$$
So $\mathcal{E}^{(1)} = \mathcal{E}$, and $\mathcal{E}^{(j)}$ changes the weight by $2j$. No division takes place, so they exist over every ring. Induction on the number of factors gives
$$
  (q - q^{-1})\,\mathcal{E}\,\mathcal{E}^{(j)} = (q^{j+1} - q^{-j-1})\,\mathcal{E}^{(j+1)}, \tag{1}
$$
$$
  (q - q^{-1})\bigl(\mathcal{E}^{(j)}\mathcal{F} - \mathcal{F}\mathcal{E}^{(j)}\bigr)\,x = (q^{k+j-1} - q^{-(k+j-1)})\,\mathcal{E}^{(j-1)}x \tag{2}
$$
for $j \ge 1$ and $x$ of weight $k$.

**Step 1: $\tau(f)$ commutes with $K$, $\mathcal{E}$ and $\mathcal{F}$.** Let a further strand start on the right in the state $e_j$, cross the $m$ strands with $r\,c_q$, and leave on the left in the state $e_i$. This gives an operator $L_{ij}$ on $V^{\otimes m}$. By the hexagon axiom the strand passes the $m$ strands one after the other, so the $L_{ij}$ for $m + 1$ strands follow from those for $m$ strands and the matrix of $c_q$. Induction gives
$$
  L_{00} = D_0, \qquad L_{01} = 0, \qquad L_{11} = D_1, \qquad L_{10} = (q - q^{-1})\,D_1\,\mathcal{E},
$$
where $D_i$ multiplies a product of basis vectors by $r^m q^{a_i}$, with $a_i$ the number of its factors $e_i$. In particular $K = D_0 D_1^{-1}$. The inverse crossing $r^{-1}c_q^{-1}$ gives in the same way
$$
  L'_{01} = -(q^2 - 1)\,D_1^{-1}\,\mathcal{F}, \qquad L'_{11} = D_1^{-1} .
$$
The braiding and its inverse are natural, so $\tau(f)$ commutes with every $L_{ij}$ and every $L'_{ij}$. It commutes with $D_0$ and $D_1$, hence with $K$. Since $q^2 - 1$ is not a zero divisor and $V^{\otimes n}$ is free, it also commutes with $\mathcal{E}$ and $\mathcal{F}$.

The cup and the cap commute with $K$, $\mathcal{F}$ and all $\mathcal{E}^{(j)}$ by a computation with two factors, and with them all planar maps do. Planar maps also keep the weight.

**Step 2: highest-weight vectors are planar.** Let $k \ge 0$, and let $v \in V^{\otimes m}$ have weight $k$ with $\mathcal{E}^{(j)}v = 0$ for all $j \ge 1$. One shows that
$$
  v = s(e_0^{\otimes k}) \quad \text{for a planar map } s \colon V^{\otimes k} \to V^{\otimes m} . \tag{3}
$$
This holds for every ring $R$ and every unit $q$.

One first needs a fact about negative weights. *Let $w \ge 1$, and let $x \in V^{\otimes m}$ have weight $-w$ with $\mathcal{E}^{(j)}x = 0$ for all $j \ge w$. Then $x = 0$.* One uses induction on $m$. For $m = 0$ there is no weight $-w$. Let $x = x_0 \otimes e_0 + x_1 \otimes e_1$ have $m + 1$ factors. Then for all $j \ge w$
$$
  \mathcal{E}^{(j)}x_1 = 0, \qquad q^j\,\mathcal{E}^{(j)}x_0 + \mathcal{E}^{(j-1)}x_1 = 0 .
$$
For $j \ge w + 1$ the second term in the second equation is zero, so $\mathcal{E}^{(j)}x_0 = 0$. The weight of $x_0$ is $-(w + 1)$, so $x_0 = 0$ by induction. Now the second equation says that $\mathcal{E}^{(j)}x_1 = 0$ for all $j \ge w - 1$. If $w = 1$, then $j = 0$ gives $x_1 = 0$. If $w \ge 2$, then $x_1$ has weight $-(w-1)$, and $x_1 = 0$ by induction.

Now one proves (3) by induction on $m$. For $m = 0$ it is clear. Let $v = x \otimes e_0 + y \otimes e_1$ have $m + 1$ factors. Then $y$ has weight $k + 1$, and $\mathcal{E}^{(j)}y = 0$ for all $j \ge 1$. By induction $y = s(e_0^{\otimes (k+1)})$. Join the last strand of $s$ to a new strand: the planar map $s' = (s \otimes \mathrm{id}) \circ (\mathrm{id}^{\otimes k} \otimes \mathrm{cup})$ satisfies
$$
  s'(e_0^{\otimes k}) = y \otimes e_1 - q^{-1}\, s(e_0^{\otimes k} \otimes e_1) \otimes e_0 .
$$
This vector has weight $k$. It is killed by every $\mathcal{E}^{(j)}$ with $j \ge 1$, because $s'$ commutes with $\mathcal{E}^{(j)}$ and $\mathcal{E}^{(j)}e_0^{\otimes k} = 0$. So $v - s'(e_0^{\otimes k})$ is again a highest-weight vector, and it has the form $x' \otimes e_0$. Hence $\mathcal{E}^{(j)}x' = 0$ for all $j \ge 1$, and $x'$ has weight $k - 1$. If $k \ge 1$, then by induction $x' = s''(e_0^{\otimes (k-1)})$, and $x' \otimes e_0$ is the image of $e_0^{\otimes k}$ under $s'' \otimes \mathrm{id}$. If $k = 0$, then $x'$ has weight $-1$, and $x' = 0$ by the fact above. This proves (3).

**Step 3: the lowering operator is injective on positive weights.** *Let $c \in R$ and $a, s \ge 0$ with $2a + s \le m$. Suppose that for each $i$ with $1 \le i \le a + s$ the only $z \in R$ with $cz = 0$ and $(q^{2i} - 1)z = 0$ is $z = 0$. Let $v \in V^{\otimes m}$ be a combination of products of basis vectors with exactly $a$ factors $e_1$, and let $cv = 0$ and $\mathcal{F}^s v = 0$. Then $v = 0$.*

One uses induction on $m$. For $s = 0$ there is nothing to prove, and this includes $m = 0$. Let $s \ge 1$ and $v = x \otimes e_0 + y \otimes e_1$. On $x$ the operator $K^{-1}$ is a power $u$ of $q$, and each $\mathcal{F}$ multiplies it by $q^2$. So
$$
  \mathcal{F}^s v = \mathcal{F}^s x \otimes e_0 + \bigl(\mathcal{F}^s y + u\,(1 + q^2 + \dots + q^{2s-2})\,\mathcal{F}^{s-1}x\bigr) \otimes e_1 .
$$
Hence $\mathcal{F}^s x = 0$, and applying $\mathcal{F}$ to the second coordinate gives $\mathcal{F}^{s+1}y = 0$. The terms of $y$ have $a - 1$ factors $e_1$, so $y = 0$, trivially for $a = 0$ and by induction with $(a - 1, s + 1)$ for $a \ge 1$. The sum $a + s$ has not changed. Now the second coordinate says that $(1 + q^2 + \dots + q^{2s-2})\,\mathcal{F}^{s-1}x = 0$. Multiplying by $q^2 - 1$ one gets $(q^{2s} - 1)\,\mathcal{F}^{s-1}x = 0$. Also $c\,\mathcal{F}^{s-1}x = 0$, so the hypothesis for $i = s$ gives $\mathcal{F}^{s-1}x = 0$. By induction with $(a, s - 1)$ one gets $x = 0$.

**Step 4: invariant vectors are highest-weight vectors of weight $0$.** Let $v \in V^{\otimes N}$ satisfy $Kv = v$ and $\mathcal{E}v = \mathcal{F}v = 0$. Suppose that
$$
  \text{the only } z \in R \text{ with } (q^k - 1)z = (q^{2i} - 1)z = 0 \text{ is } z = 0 \tag{4}
$$
for all $k, i \ge 1$ with $k + 2i \le N + 2$ and $k \equiv N$ modulo $2$. Then $v$ has weight $0$, and $\mathcal{E}^{(j)}v = 0$ for all $j \ge 1$.

The case $s = 1$ of Step 3 says: a vector of weight $k \ge 1$ that is killed by $q^k - 1$ and by $\mathcal{F}$ is zero. Indeed its terms have $a = (N - k)/2$ factors $e_1$, and $i \le a + 1$ means $k + 2i \le N + 2$. Exchange $e_0$ with $e_1$ and $q$ with $q^{-1}$. This turns $q^{-1}\mathcal{E}K^{-1}$ into $\mathcal{F}$ and changes the sign of the weights. So a vector of weight $-k \le -1$ that is killed by $q^k - 1$ and by $\mathcal{E}$ is zero as well.

Let $v_k$ be the part of $v$ of weight $k$. It is killed by $\mathcal{E}$ and $\mathcal{F}$, and $Kv = v$ gives $(q^k - 1)v_k = 0$. So $v_k = 0$ for $k \ne 0$, and $v$ has weight $0$.

One shows $\mathcal{E}^{(j)}v = 0$ by induction on $j \ge 1$. Put $u = \mathcal{E}^{(j)}v$, which has weight $2j$. If $j \ge 2$, then $\mathcal{E}^{(j-1)}v = 0$. If $j = 1$, then $\mathcal{E}\mathcal{E}^{(0)}v = \mathcal{E}v = 0$. In both cases (1) gives $(q^{2j} - 1)u = 0$. In (2) with $k = 0$ the right side is zero, for $j \ge 2$ because $\mathcal{E}^{(j-1)}v = 0$ and for $j = 1$ because the factor $q^{j-1} - q^{1-j}$ is zero. Since $\mathcal{F}v = 0$ and $q - q^{-1}$ is not a zero divisor, $\mathcal{F}u = 0$. So $u = 0$.

**Step 5: bending.** Let $\Phi \colon V^{\otimes m} \to V^{\otimes n}$ commute with $K$, $\mathcal{E}$ and $\mathcal{F}$, with $m + n = 2l$. One shows by induction on $m$ that $\Phi$ is planar. If $m = 0$, then $\Phi(1) \in V^{\otimes 2l}$ is an invariant vector. It satisfies (4) with $N = 2l$: write $k = 2\kappa$, so that $\kappa + i \le l + 1$. If $2\kappa \le l + 1$, then $q^{2\kappa} - 1$ is not a zero divisor. Otherwise $2i \le l$, and $q^{2i} - 1$ is not a zero divisor. So $\Phi(1)$ is a highest-weight vector of weight $0$ by Step 4, and it is the image of $1$ under a planar map by Step 2. If $m \ge 1$, bend the last strand up: the map
$$
  \Phi' = (\Phi \otimes \mathrm{id}) \circ (\mathrm{id}^{\otimes (m-1)} \otimes \mathrm{cup}) \colon V^{\otimes (m-1)} \to V^{\otimes (n+1)}
$$
also commutes with the three operators, so it is planar by induction. Bending the strand back gives $(\mathrm{id}^{\otimes n} \otimes \mathrm{cap}) \circ (\Phi' \otimes \mathrm{id}) = -q^{-1}\,\Phi$, because the cup and the cap satisfy the snake identity up to the unit $-q^{-1}$. So $\Phi$ is planar. With Step 1 this proves item 1.

**Item 2.** By naturality the coordinates of $\tau(\eta)(1)$ satisfy the equations in the proof for the [standard braiding](#thm:vacuum-ring-sqrt-q), so $\tau(\eta) = w\,\mathrm{cup}$ with $w \in R$. The snake identity then gives $\tau(\epsilon) = w'\,\mathrm{cap}$, and $w$ and $w'$ are units. So every planar map between tensor powers of $V$ is $\tau(g)$ for a linear combination $g$ of composites of the maps $\mathrm{id} \otimes \eta \otimes \mathrm{id}$ and $\mathrm{id} \otimes \epsilon \otimes \mathrm{id}$. By item 1 there is such a $g$ with $\tau(g) = \tau(f)$, and $f = g$ because $\tau$ is injective.

**Item 3.** Bend all strands up. By Step 1 it is enough that an invariant vector $v \in V^{\otimes N}$ is zero for odd $N = m + n$. If the bent map is zero, so is $\Phi$. No tensor with an odd number of factors has weight $0$, so by Step 4 one only has to verify (4). Let $k$ be odd, $k + 2i \le N + 2$ and $q^k z = q^{2i} z = z$. Then $q^g z = z$ for the greatest common divisor $g$ of $k$ and $2i$. Since $k$ is odd, $g$ is odd and divides $i$. So $g \le k$ and $g \le i$, and $3g \le k + 2i \le N + 2$. If $g \ge 3$, then $q^g - 1$ is not a zero divisor by hypothesis. If $g = 1$, it is not a zero divisor because it divides $q^2 - 1$. So $z = 0$.
