A cup can be slid under a third strand. On the left of the crossing strand the cup is $\eta \otimes \mathrm{id}$, on the right it is $\mathrm{id} \otimes \eta$, and no scalar can appear, because the braiding with the unit object is trivial. The two crossings together contribute the factor $r^2 q$, so this factor is $1$.

**Step 1: the equation.** The braiding is natural, so $\beta_{V_0 \otimes V_0, V_0} \circ (\eta \otimes \mathrm{id}) = (\mathrm{id} \otimes \eta) \circ \beta_{\emptystrand, V_0}$, and $\beta_{\emptystrand, V_0}$ is the canonical isomorphism. By the hexagon axiom $\beta_{V_0 \otimes V_0, V_0} = (\beta_{V_0, V_0} \otimes \mathrm{id}) \circ (\mathrm{id} \otimes \beta_{V_0, V_0})$. Let $w = \sum w_{ij}\, e_i \otimes e_j$ be the image of $1$ under $\tau(\eta)$. Applying $\tau$ gives, for $k = 0, 1$,
$$
  r^2\,(c_q \otimes \mathrm{id})(\mathrm{id} \otimes c_q)(w \otimes e_k) = e_k \otimes w . \tag{1}
$$

**Step 2: the cup.** Write $h = q - q^{-1}$ and compare coefficients in (1).

- At $e_0 \otimes e_0 \otimes e_0$ for $k = 0$: $r^2 q^2\, w_{00} = w_{00}$. At $e_1 \otimes e_0 \otimes e_0$ for $k = 1$: $r^2\, w_{00} = w_{00}$. So $(q^2 - 1)\, w_{00} = 0$, because $r$ is a unit, and $w_{00} = 0$.
- In the same way $r^2\, w_{11} = w_{11}$ and $r^2 q^2\, w_{11} = w_{11}$, at $e_0 \otimes e_1 \otimes e_1$ for $k = 0$ and at $e_1 \otimes e_1 \otimes e_1$ for $k = 1$. So $w_{11} = 0$.
- At $e_0 \otimes e_0 \otimes e_1$ for $k = 0$: $r^2 q\, w_{01} = w_{01}$.
- At $e_1 \otimes e_0 \otimes e_0$ for $k = 0$: $r^2 h\,(w_{01} + q\, w_{10}) = 0$. Since $h = q^{-1}(q^2 - 1)$ is not a zero divisor, $w_{01} = -q\, w_{10}$.

**Step 3: the snake identity.** Put $\epsilon_{jk} = \tau(\epsilon)(e_j \otimes e_k)$. The snake identity, applied to $e_k$, reads $\sum_j w_{ij}\,\epsilon_{jk} = \delta_{ik}$. With $w_{00} = w_{11} = 0$ it gives
$$
  w_{01}\,\epsilon_{10} = 1, \qquad w_{10}\,\epsilon_{01} = 1 .
$$
So $w_{01}$ is a unit, and $r^2 q\, w_{01} = w_{01}$ gives $r^2 q = 1$. Then $(rq)^2 = r^2 q \cdot q = q$, and $r = u^{-1}$ for $u = rq$, because $r \cdot rq = 1$. This proves item 1.

**Step 4: the loop.** The loop transcribes to
$$
  w_{01}\,\epsilon_{01} + w_{10}\,\epsilon_{10} = -q\, w_{10}\,\epsilon_{01} - q^{-1} w_{01}\,\epsilon_{10} = -(q + q^{-1}) .
$$
This proves item 2.

**Step 5: the condition in $k$.** The image of $u$ in $k[x]/(x^2 - d x + 1)$ is an element whose square is the class of $x$. By item 2 of the [square-root criterion](#prop:vacuum-ring-sqrt-q-criterion) there are $\varepsilon$ and $t$ as claimed: $t$ is the trace of this element over $k$, and $\varepsilon$ is its norm. This proves item 3.
