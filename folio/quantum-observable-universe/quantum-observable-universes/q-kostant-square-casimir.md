*Let $R$ be a commutative ring, $q_2 \in R$ a unit, and $A$ an $R$-algebra. Let $\partial, e, f \in A$ satisfy the two laws of [the three-dimensional calculus](#thm:woronowicz-3d-kostant-quillen-bismut-spinor),*

$$
  \partial e = q_2^{-1} e + q_2^{-2} e \partial, \qquad f \partial = q_2^{-1} f + q_2^{-2} \partial f ,
$$

*and let $E, F, H \in A$ be a spin strand, as in [super time](#def:super-time), that commutes with $\partial, e, f$. Then $P = EF$, $\partial_0 = \partial$, $D_+ = eE$ and $D_- = fF$ satisfy the hypotheses of that theorem. Let $D$ be their $q$-Kostant operator, and put*

$$
  k = 1 - (q_2 - q_2^{-1})\,\partial, \qquad U = (1 - 2 q_2 \partial)^2 + ef, \qquad V = (1 + 2 q_2^{-1} \partial)^2 + fe, \qquad W = q_2^{-1}(U - 1) .
$$

1. ***(One relation is needed.)*** *$q_2^{-1}(U - 1) = q_2 (V - 1)$ if and only if*

$$
  q_2^{-1} ef - q_2\, fe = 4\,\partial\,(1 + k) .
$$

*Assume this relation from now on.*

2. ***(The square.)***

$$
  D^2 = 1 + W \cdot (q_2\, EF + q_2^{-1} FE) .
$$

3. ***(The Casimir.)*** *If $k$ is invertible, then $W k^{-1}$ commutes with $\partial$, $e$ and $f$.*

4. ***(Its value.)*** *Let $a \ge 0$ be an integer and $v \in A$ with $ev = 0$ and $kv = q_2^{-a} v$. Then*

$$
  (q_2 - q_2^{-1})^2\, W v = 4\, q_2^{-a} \bigl( q_2^{a+1} + q_2^{-(a+1)} - q_2 - q_2^{-1} \bigr)\, v .
$$

The relation in item 1 is a hypothesis: the calculus as stated in the theorem relates $\partial$ to $e$ and $f$, but not $e$ to $f$. Under it, $D^2 - 1$ is a Casimir times a weight. The weight is $k\,(q_2 EF + q_2^{-1} FE)$, the weight of the particle and the spin strand together, and what is left, $W k^{-1}$, sees only the particle and depends only on its label. So the clock can be read from the $q$-deformed operator once the total weight is removed.

*Example.* On the label $a = 2$, with weights $2, 0, -2$, let $\partial$ act by $q_2^{-1}, 0, -q_2$ and $ef$ by $4(1 + q_2^{-2}), 4(1 + q_2^2), 0$, so that $fe$ acts by $0, 4(1 + q_2^{-2}), 4(1 + q_2^2)$. The two laws and the third relation hold on each weight. At $q_2 = 1$ the operator $k$ is $1$, and $D^2 = 1 + W$ commutes with the spin strand, as for [super time](#prop:super-time-square).
