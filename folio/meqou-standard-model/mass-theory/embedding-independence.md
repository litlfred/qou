A constituent of a hadron is an object $W$ that sits inside a tensor power $V^{\otimes n}$ of the [fundamental object](#meqou-foundations:def:fundamental-object). An *embedding* of $W$ into an object $X$ is a map $f \colon W \to X$ together with a map $g \colon X \to W$ such that $g f = \mathrm{id}_W$. Then $e = f g$ is an idempotent of $X$, and the constituent is recorded on its strands by $e$.

Let $\mathbf{C}$ be a braided monoidal category. Let $\mathrm{tr}$ assign to every endomorphism of an object of $\mathbf{C}$ an element of a set, with $\mathrm{tr}(ab) = \mathrm{tr}(ba)$ for all $b \colon X \to Y$ and $a \colon Y \to X$. A coloured braid $\beta$ has a colour $a$ on each strand. For a family of objects $(X_a)$ it acts as a map $\beta_X$ between tensor products of the $X_a$. If its lists of colours at the bottom and at the top are equal, it can be closed, and each component of the closed braid has one colour.

1. *(One embedding for each component.) Let $(f_a, g_a)$ be an embedding of $W_a$ into $X_a$ for each colour $a$, and let $e$ be the tensor product of the idempotents $f_a g_a$ over the strands of $\beta$. Then*

   $$
     \mathrm{tr}(\beta_X\, e) = \mathrm{tr}(\beta_W).
   $$

   *The right side does not contain the embeddings. So two choices of embeddings, even into different powers $V^{\otimes n}$, give the same trace.*

2. *(Hecke algebras.) Let $R$ be a commutative ring, $q \in R$ a unit, and let $\mathrm{tr}_n \colon H_n(q) \to R$ be linear with $\mathrm{tr}_n(xy) = \mathrm{tr}_n(yx)$ for each $n$, for example a [Markov trace](#meqou-geometry-and-mass:prop:markov-trace-hecke-functional) with any parameter. Let $u_a, v_a \in H_{n_a}(q)$, and replace each strand of colour $a$ by $n_a$ parallel strands. Then the elements $v_a u_a$ on the cables give the same trace of the closed braid as the elements $u_a v_a$.*

3. *(Two embeddings on one component.) Let $(f_1, g_1)$ and $(f_2, g_2)$ be embeddings of $W$ into $X$, and let $c$ be the braiding. Then*

   $$
     \mathrm{tr}\bigl(c_{X,X}\,(f_1 g_1 \otimes f_2 g_2)\bigr) = \mathrm{tr}\bigl(c_{W,W}\,(g_1 f_2 \otimes g_2 f_1)\bigr).
   $$

   *For $X = R^2$, $W = R$ and the flip, the first coordinate embedding on both strands gives $1$, and the two coordinate embeddings, one on each strand, give $0$.*

4. *(Central differences.) If $z \colon X \to X$ commutes with $f g$, then $z f = f\,(g z f)$, so $z f$ has its image inside the image of $f$.*

The transfer matrix of a hadron is therefore independent of the embeddings of its constituents, provided that every component of its closed braid uses a single embedding. By item 3 this condition cannot be dropped. For two embeddings $f, f'$ of $W$ into $X$ one always has $f' = (f' g)\,f$ with an endomorphism $f' g$ of $X$. By item 4, no endomorphism that commutes with $f g$ takes $f$ to $f'$ when the image of $f'$ is not inside that of $f$. The writhe normalisation of the trace, with its ground ring, is in the [level independence of the Markov trace](#prop:transfer-matrix-level-independence).
