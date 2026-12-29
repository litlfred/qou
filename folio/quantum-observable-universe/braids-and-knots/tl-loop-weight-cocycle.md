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

2. Let $K$ be a field in which $n! \neq 0$, and let $\delta \neq 0$ and $\delta^2 \neq 4$. Let $B = \beta\,TL_n(\delta)$ be a block, where $\beta$ is a primitive idempotent of the centre, and suppose that $B$ is not a semisimple ring. Then the class of $\Phi_\delta$ in $HH^2(B)$ is not zero: there is no linear map $\psi \colon B \to B$ with
$$
\beta\,\Phi_\delta(f, g) = f\,\psi(g) - \psi(fg) + \psi(f)\,g \qquad \text{for all } f, g \in B.
$$

For $K = \mathbb{C}$ and $\delta = q + q^{-1}$ the conditions of item 2 say that $q^2 \neq \pm 1$. If $q$ is not a root of unity, $TL_n(\delta)$ is semisimple, and every Hochschild 2-cocycle is a coboundary. So item 2 is about the roots of unity with $q^2$ of order at least $3$. The smallest example is $TL_3(1)$, which is one block and not semisimple.

A preprint that has not been refereed reports more for $K = \mathbb{C}$: the class of $\Phi_\delta$ generates $HH^2(B)$ as a module over the centre of $B$ \cite{lopatkin2026}. This is not proved here.
