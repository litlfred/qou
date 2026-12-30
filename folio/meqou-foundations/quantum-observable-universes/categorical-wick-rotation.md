Let $R$ be a commutative ring with an endomorphism $\sigma$, and let $S$ be a commutative ring of spectral parameters with an endomorphism $\tau$ and an element $i$ with $i^2 = -1$ and $\tau(i) = -i$. Let $G$ be a commutative monoid with, for each $s \in S$, a grouplike $e_s \colon G \to R$ of the group algebra $R[G]$, such that
$$
  e_0 = 1, \qquad e_{s+t} = e_s\, e_t, \qquad \sigma(e_s(g)) = e_{\tau(s)}(g).
$$
Put $\mathcal{L}[f](s) = \sum_g f(g)\, e_s(g)$ and $\mathcal{F}[f](\xi) = \mathcal{L}[f](i\xi)$, and write $\bar f$ for $f$ with $\sigma$ applied to its coefficients. For $g \in G$ let $c^{s}_{X,Y} \colon X \otimes Y \to Y \otimes X$ be the braiding of the :refterm[Temperley–Lieb]{#meqou-annexes:temperley-lieb-algebra} category with Kauffman variable $A = e_s(g)$, and let $\sigma$ act on morphisms through the coefficients of diagrams. Let $\xi \in S$ be real, that is, $\tau(\xi) = \xi$. Then for all $f$ and all objects $X$, $Y$:

1. On the Laplace axis, $\sigma(\mathcal{L}[f](\xi)) = \mathcal{L}[\bar f](\xi)$ and $\sigma(c^{\xi}_{X,Y}) = c^{\xi}_{X,Y}$.
2. On the Fourier axis, $\sigma(\mathcal{F}[f](\xi)) = \mathcal{F}[\bar f](-\xi)$ and $\sigma(c^{i\xi}_{X,Y}) = \bigl(c^{i\xi}_{Y,X}\bigr)^{-1}$.
3. Rotating twice reverses every crossing: $c^{i(i\xi)}_{X,Y} = \bigl(c^{\xi}_{Y,X}\bigr)^{-1}$.
