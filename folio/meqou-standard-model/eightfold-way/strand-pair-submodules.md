Two strands with $n$ colours carry the space $V \otimes V$. The braiding splits it into a $q$-symmetric and a $q$-antisymmetric part ([colour framing](#prop:sl-n-color-framing)). We show that the quantum group splits it no further, and we find all submodules over every base ring.

Let $R$ be a commutative ring and $q \in R$ a unit such that $q^2 + 1$ is a unit. Let $n \ge 2$ and let $V = R^n$ have the basis $e_0, \dots, e_{n-1}$. For neighbouring colours $b$ and $a = b + 1$ let $E e_b = e_a$ and $F e_a = e_b$, let $E$ and $F$ be zero on the other basis vectors, and let $K$ multiply $e_a$ by $q$, $e_b$ by $q^{-1}$ and fix the other basis vectors. These operators act on $V \otimes V$ by
$$
  \Delta E = E \otimes K + 1 \otimes E, \qquad \Delta F = F \otimes 1 + K^{-1} \otimes F,
$$
[as for any number of strands](#meqou-foundations:prop:jimbo-braiding-commutes-with-coproducts). Put
$$
  s_{xx} = e_x \otimes e_x, \qquad
  s_{xy} = q\, e_x \otimes e_y + e_y \otimes e_x, \qquad
  a_{xy} = e_x \otimes e_y - q\, e_y \otimes e_x \qquad (x < y).
$$
The vectors $s_{xy}$ with $x \le y$ are a basis of $\mathrm{Sym}^2_q V$, the vectors $a_{xy}$ with $x < y$ are a basis of $\Lambda^2_q V$, and $V \otimes V$ is the direct sum of the two. This uses that $q^2 + 1$ is a unit: since $s_{xy} - q\,a_{xy} = (q^2 + 1)\, e_y \otimes e_x$, the vectors $s_{xy}$ and $q\, a_{xy}$ coincide when $q^2 = -1$.

*Let $M \subset V \otimes V$ be an $R$-submodule. It is preserved by $\Delta E$ and $\Delta F$, for all pairs of neighbouring colours, if and only if there are ideals $I$ and $J$ of $R$ with*
$$
  M = I \cdot \mathrm{Sym}^2_q V \,\oplus\, J \cdot \Lambda^2_q V .
$$
*The ideals are determined by $M$, and $M \subset M'$ if and only if $I \subset I'$ and $J \subset J'$.*

Whenever $0$ and $R$ are the only ideals of $R$, $\mathrm{Sym}^2_q V$ and $\Lambda^2_q V$ are simple, and $V \otimes V$ has exactly four stable submodules: $0$, these two, and the whole space. For three colours the two simple parts have ranks $6$ and $3$. If moreover $q$ is not a root of unity, this is the case of two strands of [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality). Here roots of unity are allowed, except those with $q^2 = -1$. The operators $\Delta K$ are not needed: a submodule that $\Delta E$ and $\Delta F$ preserve is preserved by them as well.
