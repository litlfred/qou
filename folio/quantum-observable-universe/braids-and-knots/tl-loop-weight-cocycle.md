Let $K$ be a commutative ring and $\delta \in K$. In the Temperley–Lieb algebra $TL_n(\delta)$, with the planar matchings as a basis, stacking two matchings $d_1, d_2$ gives a matching $d_0$ and some number $L$ of closed loops, and $d_1 d_2 = \delta^L d_0$. The *loop-weight cochain* is the bilinear map with
$$
\Phi_\delta(d_1, d_2) = L\,\delta^{L-1}\, d_0 \qquad (d_1 d_2 = \delta^L d_0),
$$
so $\Phi_\delta(d_1, d_2) = 0$ when no loop closes. It is the derivative of the multiplication in the loop weight.

1. For every $K$, every $\delta$ and every $n$, $\Phi_\delta$ is a Hochschild 2-cocycle: for all $f, g, h$,
$$
\Phi_\delta(f, g)\,h + \Phi_\delta(fg, h) = f\,\Phi_\delta(g, h) + \Phi_\delta(f, gh).
$$
The same identity holds for composable morphisms of the Temperley–Lieb category.

2. (Cited, from an unrefereed preprint.) Let $K = \mathbb{C}$, $\delta = q + q^{-1} \neq 0$, and let $q^2$ have finite order $e \geq 3$. Then on every nonsemisimple block $B$ of $TL_n(\delta)$ the class of $\Phi_\delta$ is not zero, and it spans $HH^2(B)$ \cite{lopatkin2026}.

Item 2 is the root-of-unity counterpart of the generic case, in which every Hochschild 2-cocycle of $TL_n(\delta)$ is a coboundary. Its source is a 2026 arXiv preprint that has not been refereed, and item 2 is not formalised here.
