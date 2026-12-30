The braiding is natural: a map on a strand can be slid through every crossing. In a closed braid it can then be slid all the way round. An idempotent $e = f g$ becomes $g f = \mathrm{id}_W$ after such a slide, and this removes the embedding.

**Naturality.** Let $h_a \colon X_a \to Y_a$ be a map for each colour, and let $h$ also denote its tensor product over a list of colours. We show $h\,\beta_X = \beta_Y\,h$ by induction on the way $\beta$ is built. For the trivial braid there is nothing to prove. For one crossing this is the naturality of the braiding $c$, and for the inverse crossing that of $c^{-1}$ \cite{kassel1995}. A strand added on the left does not meet $\beta$, so the claim passes from $\beta$ to $\beta$ with this strand. If the claim holds for $\beta$ and $\gamma$, applying it twice gives it for the composite. The colour travels with its strand, which is why the same $h_a$ appears before and after a crossing.

**Item 1.** Write $f$ and $g$ for the tensor products of the $f_a$ and $g_a$, so $e = f g$. By naturality and the trace property,

$$
  \mathrm{tr}(\beta_X\, f\, g) = \mathrm{tr}(f\, \beta_W\, g) = \mathrm{tr}(\beta_W\, g\, f) = \mathrm{tr}(\beta_W).
$$

The last step uses $g_a f_a = \mathrm{id}$ on every strand. This is where one embedding for each component is needed: the slide brings $f_a$ back to a strand of the same colour, and there it has to meet its own $g_a$.

**Item 2.** The Hecke algebras form a braided category: the objects are the numbers $n$, the endomorphisms of $n$ are $H_n(q)$, and there are no nonzero maps between different numbers. The braiding of $m$ and $n$ crosses $m$ strands over $n$ strands. The linear functions $\mathrm{tr}_n$ have the trace property on this category, since $\mathrm{tr}_n(xy) = \mathrm{tr}_n(yx)$ and every trace of the zero map is $0$. The computation of item 1 before its last step, with $u_a$ and $v_a$ in place of $f_a$ and $g_a$, reads $\mathrm{tr}(\beta\,u\,v) = \mathrm{tr}(\beta\,v\,u)$. No Markov property is used, and $R$ need not contain a square root of any element.

**Item 3.** The same slide through one crossing exchanges the two strands:

$$
  c_{X,X}\,(f_1 \otimes f_2)(g_1 \otimes g_2) = (f_2 \otimes f_1)\, c_{W,W}\,(g_1 \otimes g_2).
$$

Under the trace, $f_2 \otimes f_1$ moves to the right of $g_1 \otimes g_2$, which gives $g_1 f_2 \otimes g_2 f_1$. So the map $f_2$ meets $g_1$ and not its own $g_2$.

For the example, let $X = R^2$ and $W = R$. If both strands carry the first coordinate embedding, then $g_1 f_2$ and $g_2 f_1$ are the identity of $R$. What remains is the trace of the flip of $R \otimes R$. This flip is the identity of a free module of rank one, so the trace is $1$. If the strands carry the two coordinate embeddings, then $g_1 f_2$ is the first coordinate of a vector in the second summand, which is $0$. So the trace is $0$.

**Item 4.** Since $f = f g f$ and $z$ commutes with $f g$, we get $z f = z\, f g\, f = f g\, z f = f\,(g z f)$. $\square$
