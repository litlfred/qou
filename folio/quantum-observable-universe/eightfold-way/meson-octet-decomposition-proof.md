A meson state is an element of $V \otimes V^*$, which is the same as
a linear map $V \to V$. Every such map is a multiple of the identity plus a
traceless part. The identity is the only invariant direction, so the question is whether the
traceless part breaks up further. It does not, because the raising operators, applied often
enough, kill everything in a map except one matrix entry; from one nonzero entry the raising and
lowering operators then rebuild the whole traceless part.

*Action.* Write $e_{ab} = e_a \otimes f_b$, and let $K_i$ act on $e_b$ by $\kappa_i(b) = q$, $q^{-1}$, $1$ for
$b = i$, $b = i+1$ and the other $b$. With $\Delta(E_i) = E_i \otimes K_i + 1 \otimes E_i$,
$\Delta(F_i) = F_i \otimes 1 + K_i^{-1} \otimes F_i$ and the dual action through the antipode,
$$
\begin{aligned}
  E_i\, e_{ab} &= \delta_{a,i+1}\, \kappa_i(b)^{-1}\, e_{i,b} - \delta_{b,i}\; q\, e_{a,i+1}, \\
  F_i\, e_{ab} &= \delta_{a,i}\, e_{i+1,b} - \delta_{b,i+1}\, \kappa_i(a)^{-1} q^{-1}\, e_{a,i}.
\end{aligned}
$$

*Item 1.* The weights $m_a = q^{N+1-2a}$ of $e$ satisfy $m_i = q^2 m_{i+1}$. So
$e(E_i\, e_{i+1,i}) = q^{-1} m_i - q\, m_{i+1} = 0$ and
$e(F_i\, e_{i,i+1}) = m_{i+1} - q^{-2} m_i = 0$; on the other basis vectors both values are $0$ because no
diagonal vector occurs. In the same way $E_i c = (q - q)\, e_{i,i+1} = 0$ and
$F_i c = (1 - q\, q^{-1})\, e_{i+1,i} = 0$. Also $e(c) = \sum_a m_a = [N]_q$. As this is a unit, every $x$ is the
sum of $x - [N]_q^{-1} e(x)\, c \in \ker e$ and a multiple of $c$, and $r c \in \ker e$ only for $r = 0$. Since
$m_1$ is a unit, an element of $\ker e$ is given by its coordinates other than the one at $e_{11}$, and these are
arbitrary. So $\ker e$ is free of rank $N^2 - 1$.

*Item 2.* Every $I \cdot \ker e \oplus J c$ is stable, because $e$ and $c$ are invariant. Conversely let $M$ be
stable, and write $x_{ab}$ for the coordinates of $x \in M$.

First, one coordinate can be isolated. For $N \geq 3$ take $i$, $j = i+1$. From the formulas,
$E_i E_j$ sends $e_{i+2,b}$ to a combination of $e_{i,b}$ and, for $b = i$, of
$e_{jj}$; it sends $e_{jj}$ to $-q\, e_{i,i+2}$, it kills every $e_{i,b}$, and it kills every other $e_{ab}$. So
$$
  E_i E_j E_i E_j\, x = q^2\, x_{i+2,i}\; e_{i,i+2}.
$$
For $N = 2$, $E_1^2\, x = -(1 + q^2)\, x_{21}\, e_{12}$, and $1 + q^2 = q\,[2]_q$ is a unit. In both cases there are
$a_0 < b_0$ with $x_{b_0 a_0}\, e_{a_0 b_0} \in M$ for every $x \in M$.

Second, a stable submodule $T$ that contains $e_{a_0 b_0}$ contains $\ker e$. The operators move an off-diagonal
$e_{ab}$ to $e_{a \pm 1, b}$ and $e_{a, b \pm 1}$, up to units, as long as the target is off the diagonal. This
connects all $e_{ab}$ with $a < b$, and it connects all $e_{ab}$ with $a > b$. Next,
$F_i\, e_{i,i+1} = e_{i+1,i+1} - q^{-2} e_{ii} =: h_i \in T$. For $N \geq 3$, $F_2 h_1 = e_{32}$, and for $N = 2$,
$F_1 h_1 = -(1 + q^{-2})\, e_{21}$, so $T$ contains a vector below the diagonal, hence all of them. The off-diagonal
$e_{ab}$ and the $h_i$ span $\ker e$: modulo the $h_i$, $e_{aa} \equiv m_a m_1^{-1} e_{11}$, so a diagonal
$\sum_a x_{aa} e_{aa}$ is congruent to $e(x)\, m_1^{-1} e_{11}$.

Third, the same holds for coordinates. Let $S$ be a set of functionals closed under linear combinations and under
composition with the $E_i$ and $F_i$, and let $S$ contain $x \mapsto x_{b_0 a_0}$. By the transposed formulas $S$
contains every $x_{ab}$ with $a \neq b$ and every $x_{ii} - x_{i+1,i+1}$. Hence it contains
$[N]_q\, x_{aa} - e(x) = \sum_b m_b (x_{aa} - x_{bb})$. So $S$ contains every coordinate of
$p'(x) = x - [N]_q^{-1} e(x)\, c$.

Now let $I$ be the ideal of the $r$ with $r \cdot \ker e \subseteq M$, and $J$ the ideal of the $r$ with
$r c \in M$. For $x \in M$ the submodule $\{y : x_{b_0 a_0}\, y \in M\}$ is stable and contains
$e_{a_0 b_0}$, so it contains $\ker e$; that is, $x_{b_0 a_0} \in I$. The functionals that map $M$ into
$I$ form a set $S$ as above, so all coordinates of $p'(x)$ lie in $I$. As $p'$ is the identity on
$\ker e$, $p'(x) = \sum_{a,b} p'(x)_{ab}\; p'(e_{ab}) \in I \cdot \ker e \subseteq M$. Then
$x - p'(x) = [N]_q^{-1} e(x)\, c$ is in $M$ too, so it is in $J c$. This proves
$M = I \cdot \ker e \oplus J c$.

*Item 3.* A field has only the ideals $0$ and $R$, which gives the four submodules listed. Those inside
$\ker e$ are $0$ and $\ker e$.

*Item 4.* In an ordered field $q^2 + 1 + q^{-2} \geq 1$, so $[3]_q$ is a unit, and items 1 to 3 apply with
$N^2 - 1 = 8$.

*Weights.* The weights of $V$ in the coordinates of
[the $A_2$ proposition](#prop:a2-from-three-strands) are $w_u = (1,0)$,
$w_d = (0,1)$, $w_s = (-1,-1)$, and those of $V^*$ are their negatives. The
weight of $x\bar y$ is $w_x - w_y$. The six ordered pairs with $x \neq y$ give
the six table rows $(1,-1), (-1,1), (2,1), (1,2), (-2,-1), (-1,-2)$; applying
$I_3 = \tfrac12(\lambda_1 - \lambda_2)$ and $Y = \tfrac13(\lambda_1 + \lambda_2)$
gives the stated $(I_3, Y)$ entries. The three diagonal pairs $u\bar u, d\bar d,
s\bar s$ all have weight $(0,0)$. At $q = 1$ the trace vector
$u\bar u + d\bar d + s\bar s$ spans $R\,c$, and the weight-zero part of $\ker e$ is spanned by
$u\bar u - d\bar d$ and $u\bar u + d\bar d - 2 s\bar s$, which are the two
weight-zero states of the octet.

The particle names in the table are a dictionary, not part of the
proof, and the proposition says nothing about why the fundamental has rank three. $\square$
