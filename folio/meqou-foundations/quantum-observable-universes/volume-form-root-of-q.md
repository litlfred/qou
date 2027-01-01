Let $R$ be a commutative ring and let $\tau$ be a monoidal functor from a braided category to the $R$-modules. Let $Y$ be an object, let $\tau(Y)$ have a basis $(e_i)$, and let $q, r \in R$. Let $k \ge 2$ and let $i_1, \dots, i_k$ be indices with
$$
  \tau(\beta_{Y,Y})(e_{i_a} \otimes e_{i_k}) = r\, e_{i_k} \otimes e_{i_a} \quad (a < k), \qquad \tau(\beta_{Y,Y})(e_{i_k} \otimes e_{i_k}) = r q\, e_{i_k} \otimes e_{i_k} .
$$

1. If there is a morphism $\nu \colon Y^{\otimes k} \to \emptystrand$ whose transcription takes a unit value on $e_{i_1} \otimes \cdots \otimes e_{i_k}$, then
$$
  r^k q = 1 .
$$
So $r^{-1}$ is a $k$-th root of $q$ in $R$.
2. Let $u, w \in R^\times$ with $u^2 = w^3$. Then $t = u w^{-1}$ satisfies $t^6 = u^2$, $t^3 = u$ and $t^2 = w$, and it is the only unit with $t^3 = u$ and $t^2 = w$.
3. If $r^2 q = 1$ and $r^3 q = 1$, then $r = q = 1$.
4. For $d \in R$, the ring $R[x]/(x^2 - d x + 1)$ contains a cube root of $x$ if and only if there are $\varepsilon, t \in R$ with $\varepsilon^3 = 1$, with $t^2 - \varepsilon$ a unit, and with
$$
  d = t^3 - 3 \varepsilon t .
$$

The remarks below are not part of the theorem or of its Lean proof.

**Which strands.** The standard braiding $r\,c_q$ on letters $e_0, \dots, e_{n-1}$ sends $e_i \otimes e_j$ to $r\, e_j \otimes e_i$ for $i < j$ and $e_i \otimes e_i$ to $r q\, e_i \otimes e_i$. So the two conditions hold for every increasing word. For the [fundamental object](#def:fundamental-object) $V$, of degree two, item 1 is the relation $r^2 q = 1$ of the [square-root theorem](#thm:vacuum-ring-sqrt-q), and $u = r^{-1}$. For an object $W$ with a volume form of degree three that takes a unit value on $e_0 \otimes e_1 \otimes e_2$, such as the colour fundamental of the [flavoured universe](#meqou-standard-model:def:flavoured-quantum-observable-universe), it is $r^3 q = 1$, and $w = r^{-1}$ is a cube root of $q$. As for $V$, the form $r\,c_q$ of the braiding is a hypothesis. The model of the flavoured universe has a diagonal braiding. With $p$ for the parameter of that model, it is not of this form unless $p^6 = 1$: $e_i \otimes e_i$ crosses with $p^2$ and two different letters cross with $p^{-1}$. The two conditions of the theorem hold there for $r = p^{-1}$ and $q = p^3$, and the root $w$ is $p$.

**What the choice of root is.** Two cube roots of $q$ differ by a factor $\zeta$ with $\zeta^3 = 1$. Replacing $w$ by $\zeta w$ multiplies the crossing of $W^{\otimes i}$ with $W^{\otimes i'}$ by $\zeta^{-i i'}$, so only the numbers of strands modulo three matter. The dual $W^*$ has the same $q$ and the same root. The mirror image replaces $q$, $u$ and $w$ by their inverses. When $q^2 \neq 1$ it changes $q$, while the choice of a cube root is made at a fixed $q$. So for $q^2 \neq 1$ this choice is not a chirality.

**Two strands.** If $V$ and $W$ have the same parameter $q$, which the theorem does not assume and [the Standard Model](#meqou-standard-model:def:standard-model) asks for in its axiom **S0**, then $u^2 = q = w^3$, and by item 2 both roots come from one sixth root $t$ of $q$. By item 3 they cannot then have the same scalar $r$, unless $q = 1$: the two braidings are not restrictions of one braiding $r\,c_q$ on $W \oplus V$.
