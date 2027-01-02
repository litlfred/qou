Write $\operatorname{cl}(f)$ for the map $Y \to Y$ that we get from $f \colon Y \otimes Y \to Y \otimes Y$ when we close the second strand with the time operator. It is linear in $f$.

**Item 1.** Since $T_{Y^\vee} = (T_Y)^\vee$, [the two curls are the time and its inverse](#thm:curl-is-twist): $\operatorname{cl}(\beta) = T_Y = a \cdot \mathrm{id}_Y$ and $\operatorname{cl}(\beta^{-1}) = T_Y^{-1} = a^{-1} \cdot \mathrm{id}_Y$. The identity closes to the loop next to the strand, so $\operatorname{cl}(\mathrm{id}) = d \cdot \mathrm{id}_Y$. We multiply $\beta^2 = (x + y)\,\beta - x y$ by $\beta^{-1}$ and get
$$
  \beta + x y\, \beta^{-1} = (x + y) \cdot \mathrm{id} .
$$
Now we apply $\operatorname{cl}$ to both sides.

**Item 2.** By item 1 and the assumption, $(x + y)\,d = a + x y\, a^{-1}$ in $R$. So $a - b + x y\,(a^{-1} - b^{-1}) = 0$. We multiply by $a b$ and get $(a - b)(a b - x y) = 0$.

**Item 3.** Let $\mathrm{coev} \colon \emptystrand \to Y \otimes Y^\vee$ and $\mathrm{ev} \colon Y^\vee \otimes Y \to \emptystrand$ be the two maps of the dual. The dimension formula closes the first strand, with $\mathrm{ev}$ and with the map $\emptystrand \to Y^\vee \otimes Y$ for which the loop with one crossing is $\mathrm{id}_Y$. This map is $\kappa = \beta_{Y,Y^\vee} \circ \mathrm{coev}$. Indeed, by the hexagon axiom and naturality the loop with one crossing becomes $(\mathrm{id} \otimes \mathrm{ev}) \circ (\mathrm{coev} \otimes \mathrm{id}) = \mathrm{id}_Y$. Any other map has the form $(\mathrm{id} \otimes f) \circ \kappa$ with $f \colon Y \to Y$, and it gives $f$. So the dimension formula says that $\mathrm{ev} \circ \beta_{Y,Y^\vee} \circ \mathrm{coev}$ is $r^{-1} q^{-k}\, [k]$. Our loop is $\mathrm{ev} \circ \beta_{Y,Y^\vee} \circ (T_Y \otimes \mathrm{id}) \circ \mathrm{coev}$. Hence $d = a\, r^{-1} q^{-k}\, [k]$. Here $x + y = r\,(q - q^{-1})$ and $x y = -r^2$. We put this in item 1. Since $(q - q^{-1})\,[k] = q^k - q^{-k}$, it becomes
$$
  a\,(1 - q^{-2k}) = a - r^2 a^{-1} , \qquad \text{so} \qquad a^2 = r^2 q^{2k} .
$$
Put $\varepsilon = a\, r^{-1} q^{-k}$. Then $\varepsilon^2 = 1$, and $d = \varepsilon\, [k]$.

**Item 4.** We have $T_{\emptystrand} = \mathrm{id}$, and $T$ is natural. So $T$ on $Y^{\otimes k}$, followed by the volume form $\omega \colon Y^{\otimes k} \to \emptystrand$, is $\omega$. The time of $k$ strands is $a^k$ times the full twist, which has $k(k-1)$ crossings. Each crossing multiplies $\omega$ by $-r q^{-1}$. So $a^k\, (r q^{-1})^{k(k-1)} = 1$, because $k(k-1)$ is even. With $a = \varepsilon\, r\, q^k$ this is $\varepsilon^k\, r^{k^2} q^k = (\varepsilon\, r^k q)^k = 1$. By [item 4 of the dimension formula](#prop:strand-dimension-duality) $(r^k q)^2 = 1$, so $(\varepsilon\, r^k q)^2 = 1$. For odd $k$ both together give $\varepsilon\, r^k q = 1$, and $\varepsilon = (r^k q)^{-1} = r^k q$. If $(r q^{-1})^{k-1}\, a = 1$, then $\varepsilon\, r^k q = 1$ directly. $\square$
