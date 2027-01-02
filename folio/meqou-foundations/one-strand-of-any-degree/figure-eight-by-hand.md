**The figure-eight knot by hand.** The braid $(\sigma_0\sigma_1^{-1})^2$ has four crossings, and its closure has six regions. Let $\omega^2 - \omega + 1 = 0$, so $\omega - 1 = \omega^2$ and $\omega^3 = -1$. The outer region $0$ lies to the left of the first and of the third crossing. Its equation is
$$
  \frac{(w_1 - w_0)(w_0 - w_2)}{w_0 w_3 - w_2 w_1}\cdot\frac{(w_2 - w_0)(w_0 - w_1)}{w_0 w_4 - w_1 w_2} = 1 .
$$

1. The differences are $w_1 - w_0 = 2\omega - 1$ and $w_0 - w_2 = 2\omega$.
2. The first denominator is $-2\omega - 2\omega(1-2\omega) = 4\omega(\omega-1) = 4\omega^3 = -4$.
3. The second denominator is $1 + \omega - 2\omega(1-2\omega) = 1 - \omega + 4\omega^2 = 3(\omega - 1) = 3\omega^2$.
4. The numerators multiply to $4\omega^2(2\omega-1)^2$. Since $(2\omega-1)^2 = 4(\omega^2-\omega) + 1 = -3$, this is $-12\,\omega^2$.
5. The left side is $-12\,\omega^2/(-4\cdot 3\,\omega^2) = 1$.

The other regions are as short. These are the factors of the crossings at each region:

| Region | Value $w$ | Factors |
|---|---|---|
| 0 | $1$ | $\frac{2-\omega}{2},\ \ \frac{2(1+\omega)}{3}$ |
| 1 | $2\omega$ | $\frac{1+\omega}{3},\ \ 1-2\omega,\ \ \omega$ |
| 2 | $1-2\omega$ | $2(1-\omega),\ \ \omega,\ \ \frac12$ |
| 3 | $-2\omega$ | $\omega,\ \ \frac{1-2\omega}{3},\ \ 1+\omega$ |
| 4 | $1+\omega$ | $2,\ \ \omega,\ \ \frac{1-\omega}{2}$ |
| 5 | $1-\omega$ | $\frac{1+\omega}{2},\ \ \frac{2(2-\omega)}{3}$ |

In every row the product is $1$. The twenty tiles of the four crossings have shapes such as $-1$, $2\omega - 1$ and $(1+\omega)/2$, and none of them is $\omega$. Most shapes occur twice, and some occur with their inverses. The relations for $1/z$ and $1 - z$ and one five-term relation reduce them to the class $[1-\omega] - [\omega]$. The shape $1-\omega = 1/\omega$ is the mirror image of $\omega$, and $\omega$ has a minus sign. So both terms have the same orientation, and up to a term of order at most $2$ the class is $-2[\omega]$: two tetrahedra of one shape. Over the complex numbers these are the two regular ideal tetrahedra.
