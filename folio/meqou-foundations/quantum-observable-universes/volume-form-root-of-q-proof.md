A strand can be slid past the volume form. After the slide the form has ended on the unit object, which crosses everything trivially, so the crossings on the way must multiply to $1$.

**Item 1.** Write $P = Y^{\otimes k}$, $j = i_k$ and $x = e_{i_1} \otimes \cdots \otimes e_{i_k}$. The braiding is natural, so $(\mathrm{id}_Y \otimes \nu) \circ \beta_{P,Y} = \beta_{\emptystrand,Y} \circ (\nu \otimes \mathrm{id}_Y)$, and $\beta_{\emptystrand,Y}$ is the canonical isomorphism. By the hexagon axiom $\beta_{P,Y}$ carries the last strand past the factors of $P$ one at a time, starting with the last factor. Apply this to $x \otimes e_j$. The first crossing is $e_j \otimes e_j \mapsto r q\, e_j \otimes e_j$. Each of the other $k - 1$ crossings is $e_{i_a} \otimes e_j \mapsto r\, e_j \otimes e_{i_a}$. So
$$
  \tau(\beta_{P,Y})(x \otimes e_j) = r^k q\; e_j \otimes x .
$$
Let $a$ be the value of $\tau(\nu)$ on $x$. Naturality gives $r^k q\, a\, e_j = a\, e_j$. Since $e_j$ is a basis element and $a$ is a unit, $r^k q = 1$.

**Item 2.** From $w^3 = u^2$ we get $t^3 = u^3 w^{-3} = u^3 u^{-2} = u$ and $t^2 = u^2 w^{-2} = w^3 w^{-2} = w$, so $t^6 = u^2$. If $t'^3 = u$ and $t'^2 = w$, then $t' = t'^3 t'^{-2} = u w^{-1}$.

**Item 3.** Multiply $r^2 q = 1$ by $r$ and compare with $r^3 q = 1$: this gives $r = 1$, and then $q = 1$.

**Item 4.** The polynomial $x^2 - d x + 1$ is monic, so $1, x$ is a basis of $R[x]/(x^2 - d x + 1)$ over $R$, and coefficients can be compared. The Lean statement is written in these coordinates. Write $N$ and $\mathrm{tr}$ for the norm and the trace of $R[x]/(x^2 - d x + 1)$ over $R$, so that $N(x) = 1$ and $\mathrm{tr}(x) = d$. Let $(a + b x)^3 = x$, and put $\varepsilon = N(a + b x)$ and $t = \mathrm{tr}(a + b x)$. Then $\varepsilon^3 = N(x) = 1$ and $d = \mathrm{tr}((a + b x)^3) = t^3 - 3 \varepsilon t$. An element with trace $t$ and norm $\varepsilon$ satisfies $y^2 = t y - \varepsilon$, so $y^3 = (t^2 - \varepsilon) y - \varepsilon t$. The coefficient of $x$ in $(a + b x)^3 = x$ therefore reads $(t^2 - \varepsilon)\, b = 1$, and $t^2 - \varepsilon$ is a unit. Conversely, given $\varepsilon$ and $t$, let $s$ be the inverse of $t^2 - \varepsilon$. Expanding with $x^2 = d x - 1$, $d = t^3 - 3 \varepsilon t$, $\varepsilon^3 = 1$ and $s\,(t^2 - \varepsilon) = 1$ shows that $y = s\,(x + \varepsilon t)$ satisfies $y^2 = t y - \varepsilon$. So $y^3 = s^{-1} y - \varepsilon t = x$.
