The idea is that a braiding is natural, so every endomorphism of $V_0$ already commutes with it; the transcription keeps that, and on a rank-two doublet with a chiral braiding only scalars commute.

*Item 1.* The two maps $c_q$ and $c_q^{-1}$ differ by $(q - q^{-1})$ times the identity. If $q = q^{-1}$ they agree. If not, they differ on $e_0 \otimes e_0$, where one gives $q$ and the other $q^{-1}$.

*Item 2.* In a braided category, $\beta_{V_0, V_0} \circ (x \otimes \mathrm{id}) = (\mathrm{id} \otimes x) \circ \beta_{V_0, V_0}$ for every endomorphism $x$ of $V_0$: this is naturality of the braiding in its first argument. A monoidal functor carries $x \otimes \mathrm{id}$ to $\tau(x) \otimes \mathrm{id}$ and $\mathrm{id} \otimes x$ to $\mathrm{id} \otimes \tau(x)$, up to its structure isomorphisms, so $\tau(x)$ commutes with the transcribed braiding $c_q$ in the same way. This is condition (iv). The braiding-naturality theorem turns it into three entry equations on $\tau(x) = \bigl(\begin{smallmatrix} a & b \\ c & d \end{smallmatrix}\bigr)$:
$$
  (q - 1)\,b = 0, \qquad (q - 1)\,c = 0, \qquad (q - q^{-1})(a - d) = 0 .
$$
Since $q - q^{-1} = q^{-1}(q + 1)(q - 1)$, multiplying the first two by $q^{-1}(q + 1)$ gives $(q - q^{-1})\,b = 0$ and $(q - q^{-1})\,c = 0$. A model is chiral, $c_q \neq c_q^{-1}$, so $q - q^{-1} \neq 0$ by item 1; since $R$ has no zero divisors it can be cancelled, so $b = c = 0$ and $a = d$. Put $\chi(x) = a$. By conditions (i) to (iii), $\chi$ is additive, multiplicative and sends $r \cdot \mathrm{id}$ to $r$, and $\chi(r \cdot \mathrm{id}) = r$ makes it surjective.

*Item 3.* By item 2, $\rho(\tau(wx)) = \chi(w)\chi(x)\,d$. If $\chi(x) = \chi(y)$ the two readouts agree for every $w$. Conversely take $w = \mathrm{id}$: then $(\chi(x) - \chi(y))\,d = 0$, and $d \neq 0$ gives $\chi(x) = \chi(y)$. For the observable quotient: by item 2, $\tau(x) = \tau(y)$ exactly when $\chi(x) = \chi(y)$, and $\chi$ is surjective, so the endomorphisms of $V_0$ modulo the kernel of $\tau$ are $R$.

*Item 4.* If every $x$ is a scalar $r \cdot \mathrm{id}$, then $\tau(x) = \tau(y)$ gives equal scalars, so $x = y$. If $\tau$ is injective, then $x$ and $\chi(x) \cdot \mathrm{id}$ have the same image by item 2, so they are equal.

*Item 5.* Send an endomorphism $h$ of $V_0 \otimes V_0$ to the endomorphism of $V_0$ obtained by creating a pair with $\eta$ next to the strand, applying $h$ to the new pair, and closing the first two strands with $\epsilon$:
$$
  h \;\longmapsto\; (\epsilon \otimes \mathrm{id}) \circ (\mathrm{id} \otimes h) \circ (\mathrm{id} \otimes \eta).
$$
For $h = \mathrm{id} \otimes f$ the map $f$ sits on the last strand and slides past $\epsilon$, which acts on the first two. What is left is the zig-zag, which the snake identity straightens to the identity, so the result is $f$. Hence $f \mapsto \mathrm{id} \otimes f$ is injective. If $\tau(f) = \tau(g)$, then $\tau(\mathrm{id} \otimes f) = \tau(\mathrm{id} \otimes g)$ because $\tau$ is monoidal, so $\mathrm{id} \otimes f = \mathrm{id} \otimes g$ by injectivity on $\operatorname{End}(V_0 \otimes V_0)$, and then $f = g$.

*Item 6.* The map $r + s\varepsilon \mapsto r$ is a ring homomorphism fixing $R$, which gives (i) to (iii), and scalar matrices commute with $c_q$ for every $q$, which gives (iv). It kills $\varepsilon$, which is not zero because $R$ is not the zero ring.
