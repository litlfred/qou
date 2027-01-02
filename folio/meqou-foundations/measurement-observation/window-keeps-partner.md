Let $\mathbf{C}$ be a monoidal category. A *window* is a finite sequence of processes, each acting on some of the strands; its *value* is their composite, a map from the strands that enter from below to the strands that leave above.

1. **(Parts that do not meet.)** Suppose that the strands form two sides standing next to each other, and every step acts on one side only. Then the value of the window is $f \otimes g$, where $f$ is the composite of the steps on the first side and $g$ that of the steps on the second.
2. **(A pair keeps its partner.)** Let $X$ have a dual $X^*$ with cup $\mathrm{coev}_X \colon \emptystrand \to X \otimes X^*$. Then for every $Y$ the map
   $$
     \mathrm{Hom}(X, Y) \to \mathrm{Hom}(\emptystrand, Y \otimes X^*), \qquad u \mapsto (u \otimes 1) \circ \mathrm{coev}_X
   $$
   is a bijection. So whatever is done to the first strand alone can be read back from the pair.
3. **(Up to a unit.)** Let $\mathbf{C}$ be linear over a ring $R$, let $s \in R$ be a unit, and let $v \colon X^* \to W$ be invertible. Then $(u \otimes v) \circ (s\,\mathrm{coev}_X)$ still determines $u$.

Nothing is claimed about strands that enter from below, neither that they have a partner nor that they are independent of each other. In a braided category, parts whose strands interleave are first sorted by a braiding.
