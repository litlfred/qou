The idea is that $\Delta E$ and $\Delta F$ join all the vectors $s_{xy}$ with each other, and all the vectors $a_{xy}$ with each other, and that a suitable product of them picks out one single coefficient of a given tensor.

**The operators on the basis.** Let $a = b + 1$. From the definition,
$$
  \Delta E\, s_{bb} = q^{-1} s_{ba}, \qquad
  \Delta E\, s_{ba} = (q^2 + 1)\, s_{aa}, \qquad
  \Delta E\, a_{ba} = 0 .
$$
If the pair contains $b$ and its other colour is neither $b$ nor $a$, then $\Delta E$ replaces $b$ by $a$ in $s$ and in $a$, with coefficient $1$. If the pair does not contain $b$, the result is zero. The operator $\Delta F$ does the same in the other direction:
$$
  \Delta F\, s_{aa} = q^{-1} s_{ba}, \qquad
  \Delta F\, s_{ba} = (q^2 + 1)\, s_{bb}, \qquad
  \Delta F\, a_{ba} = 0,
$$
and otherwise it replaces $a$ by $b$ with coefficient $1$. All coefficients that occur are zero or units. In particular every submodule $I \cdot \mathrm{Sym}^2_q V \oplus J \cdot \Lambda^2_q V$ is preserved.

**Paths.** If $x \le y$, we can lower one of the two colours step by step until both are $0$, and every step can be undone by $\Delta E$. All coefficients on the way are units. So for any two pairs there is a product of operators $\Delta E$ and $\Delta F$ that sends $s_{xy}$ to a unit times $s_{x'y'}$. In the same way every $a_{xy}$ with $x < y$ is joined to $a_{01}$ and so to every $a_{x'y'}$.

**Weights.** Give $e_x \otimes e_y$ the weight $\varepsilon_x + \varepsilon_y$ in $\mathbb{Z}^n$. Each operator shifts the weight by a fixed vector. So a product of operators that leads from the pair $x, y$ to the pair $x', y'$ shifts all weights by $\varepsilon_{x'} + \varepsilon_{y'} - \varepsilon_x - \varepsilon_y$. We also use the height $x + y$ of $e_x \otimes e_y$. It lies between $0$ and $2t$, where $t = n - 1$ is the last colour.

**One coefficient of the symmetric part.** Let $x \le y$. Choose a product $X$ that leads from $x, y$ to $t, t$, and a product $Z$ that leads from $t, t$ to $0, 0$. We claim that $ZX$ kills every $e_i \otimes e_j$ whose weight is not $\varepsilon_x + \varepsilon_y$. The operator $Z$ lowers the height by $2t$. So it is zero on all basis tensors except $e_t \otimes e_t$. If $e_t \otimes e_t$ occurs in $X(e_i \otimes e_j)$, then comparison of weights gives $\varepsilon_i + \varepsilon_j = \varepsilon_x + \varepsilon_y$. This proves the claim, and it shows that all values of $ZX$ are multiples of $e_0 \otimes e_0$.

If $x < y$, then $ZX a_{xy}$ is $q$-antisymmetric, because $\Lambda^2_q V$ is preserved, and it is a multiple of $e_0 \otimes e_0$. So it is zero. Let now $v \in V \otimes V$ have the coefficient $\sigma_{xy}$ at $s_{xy}$. Then $ZX v$ is a unit times $\sigma_{xy}\, s_{00}$. If $v$ lies in a preserved submodule $M$, it follows that $\sigma_{xy}\, s_{00} \in M$, and by the paths $\sigma_{xy}\, s_{x'y'} \in M$ for all $x' \le y'$.

**One coefficient of the antisymmetric part.** Let $v \in M$. By the last step the whole symmetric part of $v$ lies in $M$. We subtract it and may assume that $v$ is $q$-antisymmetric. Let $x < y$. Choose a product $X$ that leads from $x, y$ to $t - 1, t$, and a product $Z$ that leads from $t - 1, t$ to $0, 1$. All tensors that occur are $q$-antisymmetric, so they have no terms $e_i \otimes e_i$, and their heights lie between $1$ and $2t - 1$. The operator $Z$ lowers the height by $2t - 2$, so only the terms of height $2t - 1$ contribute, and these are $e_{t-1} \otimes e_t$ and $e_t \otimes e_{t-1}$. As before, comparison of weights shows that $ZX a_{ij} = 0$ for every pair $i < j$ other than $x, y$. So $ZX v$ is a unit times $\alpha_{xy}\, a_{01}$, where $\alpha_{xy}$ is the coefficient of $v$ at $a_{xy}$. Hence $\alpha_{xy}\, a_{x'y'} \in M$ for all $x' < y'$.

**Conclusion.** Let $I$ be the set of all $c \in R$ with $c\, s_{00} \in M$, and $J$ the set of all $c$ with $c\, a_{01} \in M$. These are ideals. By the last two steps the coefficients of every $v \in M$ lie in $I$ and in $J$. Conversely, by the paths, $c\, s_{xy} \in M$ for $c \in I$ and $c\, a_{xy} \in M$ for $c \in J$. So $M = I \cdot \mathrm{Sym}^2_q V \oplus J \cdot \Lambda^2_q V$. The ideals are the sets of coefficients at $s_{00}$ and $a_{01}$ of the elements of $M$, so they are determined by $M$, and an inclusion of submodules is the same as two inclusions of ideals.
