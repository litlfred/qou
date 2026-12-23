A further strand that crosses all the others gives operators on $V^{\otimes m}$, one for each pair of states in which it can enter and leave. They are the torus, the raising and the lowering operator of quantum $\mathrm{SL}_2$, and naturality of the braiding says that $\tau(f)$ commutes with them. Bending strands turns such a map into an invariant vector. The heart of the proof is that a highest-weight vector is always drawn by a planar diagram, which is seen by looking at its last tensor factor.

**Notation.** Put $V^{\otimes 0} = R$ and $V^{\otimes (m+1)} = V^{\otimes m} \otimes V$. Every element of $V^{\otimes (m+1)}$ is $x \otimes e_0 + y \otimes e_1$ for exactly one pair $x, y \in V^{\otimes m}$. Define operators by $K = 1$ and $\mathcal{E} = \mathcal{F} = 0$ on $R$, and
$$
\begin{aligned}
  K(x \otimes e_0 + y \otimes e_1) &= q\,Kx \otimes e_0 + q^{-1} Ky \otimes e_1, \\
  \mathcal{E}(x \otimes e_0 + y \otimes e_1) &= (q\,\mathcal{E}x + y) \otimes e_0 + q^{-1}\,\mathcal{E}y \otimes e_1, \\
  \mathcal{F}(x \otimes e_0 + y \otimes e_1) &= \mathcal{F}x \otimes e_0 + (\mathcal{F}y + K^{-1}x) \otimes e_1 .
\end{aligned}
$$
A product of basis vectors has *weight* $k$ if it has $k$ more factors $e_0$ than $e_1$. On weight $k$ the operator $K$ is $q^k$, and $\mathcal{E}$ and $\mathcal{F}$ change the weight by $2$ and $-2$. Induction on the number of factors gives, for $x$ of weight $k$,
$$
  (q - q^{-1})(\mathcal{E}\mathcal{F} - \mathcal{F}\mathcal{E})\,x = (q^k - q^{-k})\,x . \tag{1}
$$

**Step 1: $\tau(f)$ commutes with $K$, $\mathcal{E}$ and $\mathcal{F}$.** Let a further strand start on the right in the state $e_j$, cross the $m$ strands with $r\,c_q$, and leave on the left in the state $e_i$. This gives an operator $L_{ij}$ on $V^{\otimes m}$. By the hexagon axiom the strand passes the $m$ strands one after the other, so the $L_{ij}$ for $m + 1$ strands follow from those for $m$ strands and the matrix of $c_q$. Induction gives
$$
  L_{00} = D_0, \qquad L_{01} = 0, \qquad L_{11} = D_1, \qquad L_{10} = (q - q^{-1})\,D_1\,\mathcal{E},
$$
where $D_i$ multiplies a product of basis vectors by $r^m q^{a_i}$, with $a_i$ the number of its factors $e_i$. In particular $K = D_0 D_1^{-1}$. The inverse crossing $r^{-1}c_q^{-1}$ gives in the same way
$$
  L'_{01} = -(q^2 - 1)\,D_1^{-1}\,\mathcal{F}, \qquad L'_{11} = D_1^{-1} .
$$
The braiding and its inverse are natural, so $\tau(f)$ commutes with every $L_{ij}$ and every $L'_{ij}$. It commutes with $D_0$ and $D_1$, hence with $K$. Since $q^2 - 1$ is not a zero divisor and $V^{\otimes n}$ is free, it also commutes with $\mathcal{E}$ and $\mathcal{F}$.

The cup and the cap commute with $K$, $\mathcal{E}$ and $\mathcal{F}$ by a computation with two factors, and with them all planar maps do. Planar maps also keep the weight.

**Step 2: no highest-weight vector has weight $-1$.** Let $x \in V^{\otimes m}$ have weight $-1$ with $\mathcal{E}x = 0$, and let $q^{2j} - 1$ not be a zero divisor for $2 \le 2j \le m + 1$. Then $x = 0$. Indeed (1) and induction on $j$ give
$$
  (q - q^{-1})^2\,\mathcal{E}\mathcal{F}^{j} x = -(q^{j} - q^{-j})^2\,\mathcal{F}^{j-1} x \qquad (j \ge 1).
$$
The weight of $\mathcal{F}^j x$ is $-1 - 2j$, and there is no weight below $-m$. So $\mathcal{F}^j x = 0$ when $2j \ge m$. If $\mathcal{F}^j x = 0$ and $2j - 2 < m$, the formula gives $(q^j - q^{-j})^2\,\mathcal{F}^{j-1}x = 0$, so $\mathcal{F}^{j-1}x = 0$. Going down to $j = 1$ we reach $x = 0$.

**Step 3: highest-weight vectors are planar.** Let $k \ge 0$, let $v \in V^{\otimes m}$ have weight $k$ with $\mathcal{E}v = 0$, and let $q^{2j} - 1$ not be a zero divisor for $2 \le 2j \le m$. We show by induction on $m$ that
$$
  v = s(e_0^{\otimes k}) \quad \text{for a planar map } s \colon V^{\otimes k} \to V^{\otimes m} . \tag{2}
$$
For $m = 0$ this is clear. Let $v = x \otimes e_0 + y \otimes e_1$ have $m + 1$ factors. Then $\mathcal{E}y = 0$, and $y$ has weight $k + 1$. By induction $y = s(e_0^{\otimes (k+1)})$. Join the last strand of $s$ to a new strand: the planar map $s' = (s \otimes \mathrm{id}) \circ (\mathrm{id}^{\otimes k} \otimes \mathrm{cup})$ satisfies
$$
  s'(e_0^{\otimes k}) = y \otimes e_1 - q^{-1}\, s(e_0^{\otimes k} \otimes e_1) \otimes e_0 .
$$
This vector has weight $k$ and is killed by $\mathcal{E}$, because $s'$ commutes with $\mathcal{E}$ and $\mathcal{E}e_0^{\otimes k} = 0$. So $v - s'(e_0^{\otimes k})$ is again a highest-weight vector, and it has the form $x' \otimes e_0$. Hence $\mathcal{E}x' = 0$, and $x'$ has weight $k - 1$. If $k \ge 1$, then by induction $x' = s''(e_0^{\otimes (k-1)})$, and $x' \otimes e_0$ is the image of $e_0^{\otimes k}$ under $s'' \otimes \mathrm{id}$. If $k = 0$, then $x' = 0$ by Step 2. This proves (2).

**Step 4: invariant vectors are planar.** Let $v \in V^{\otimes 2l}$ satisfy $Kv = v$ and $\mathcal{E}v = \mathcal{F}v = 0$, and let $q^{2j} - 1$ not be a zero divisor for $1 \le j < l$. Then $v = s(1)$ for a planar map $s \colon R \to V^{\otimes 2l}$.

For $l = 0$ take $s = v \cdot \mathrm{id}_R$. Let $l \ge 1$. First, $v$ has weight $0$. Let $v_k$ be its part of weight $k$; only even $k$ with $|k| \le 2l$ occur. From $Kv = v$ we get $(q^k - 1)v_k = 0$, so $v_k = 0$ for $0 < |k| < 2l$. The part $v_{2l}$ is a multiple of $e_0^{\otimes 2l}$ and $\mathcal{F}v_{2l} = 0$. The coefficient of $e_0^{\otimes (2l - 1)} \otimes e_1$ in $\mathcal{F}e_0^{\otimes 2l}$ is a power of $q$, so $v_{2l} = 0$. In the same way $\mathcal{E}$ shows that $v_{-2l} = 0$.

Now write $v = x \otimes e_0 + y \otimes e_1$. Then $y \in V^{\otimes (2l-1)}$ has weight $1$ and $\mathcal{E}y = 0$. By Step 3, which uses $q^{2j} - 1$ only for $2j \le 2l - 1$, we have $y = s(e_0)$. As before, $s' = (s \otimes \mathrm{id}) \circ \mathrm{cup}$ gives $v - s'(1) = x' \otimes e_0$. Both $v$ and $s'(1)$ are killed by $\mathcal{F}$, and the part of $\mathcal{F}(x' \otimes e_0)$ in $V^{\otimes (2l-1)} \otimes e_1$ is $K^{-1}x' \otimes e_1$. So $x' = 0$ and $v = s'(1)$.

**Step 5: bending.** Let $\Phi \colon V^{\otimes m} \to V^{\otimes n}$ commute with $K$, $\mathcal{E}$ and $\mathcal{F}$, with $m + n = 2l$. We show by induction on $m$ that $\Phi$ is planar. If $m = 0$, then $\Phi(1)$ is an invariant vector, and Step 4 applies. If $m \ge 1$, bend the last strand up: the map
$$
  \Phi' = (\Phi \otimes \mathrm{id}) \circ (\mathrm{id}^{\otimes (m-1)} \otimes \mathrm{cup}) \colon V^{\otimes (m-1)} \to V^{\otimes (n+1)}
$$
also commutes with the three operators, so it is planar by induction. Bending the strand back gives $(\mathrm{id}^{\otimes n} \otimes \mathrm{cap}) \circ (\Phi' \otimes \mathrm{id}) = -q^{-1}\,\Phi$, because the cup and the cap satisfy the snake identity up to the unit $-q^{-1}$. So $\Phi$ is planar. With Step 1 this proves item 1.

**Item 2.** By naturality the coordinates of $\tau(\eta)(1)$ satisfy the equations in the proof for the [standard braiding](#thm:vacuum-ring-sqrt-q), so $\tau(\eta) = w\,\mathrm{cup}$ with $w \in R$. The snake identity then gives $\tau(\epsilon) = w'\,\mathrm{cap}$, and $w$ and $w'$ are units. So every planar map between tensor powers of $V$ is $\tau(g)$ for a linear combination $g$ of composites of the maps $\mathrm{id} \otimes \eta \otimes \mathrm{id}$ and $\mathrm{id} \otimes \epsilon \otimes \mathrm{id}$. By item 1 there is such a $g$ with $\tau(g) = \tau(f)$, and $f = g$ because $\tau$ is injective.

**Item 3.** Bend all strands up. By Step 1 it is enough that an invariant vector $v \in V^{\otimes N}$ is zero for odd $N = m + n$. Only odd weights $k$ with $|k| \le N$ occur. As in Step 4, $(q^k - 1)v_k = 0$ gives $v_k = 0$ for $|k| < N$, and the operators $\mathcal{F}$ and $\mathcal{E}$ give $v_N = v_{-N} = 0$. If the bent map is zero, so is $\Phi$.
