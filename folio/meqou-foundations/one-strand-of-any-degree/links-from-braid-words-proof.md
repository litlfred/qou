*Proof.* The regions and their values are as follows. A crossing is written $(b, r, t, l)^{s}$, in the order of the braid word, and the regions are numbered from $0$.

| Link | Crossings | Values $w_0, w_1, \dots$ |
|---|---|---|
| $4_1$ | $(1,3,2,0)^+ (3,5,4,2)^- (2,4,1,0)^+ (4,5,3,1)^-$ | $1,\ 2\omega,\ 1-2\omega,\ -2\omega,\ 1+\omega,\ 1-\omega$ |
| $5_2$ | $(1,5,2,0)^+ (2,5,3,0)^+ (3,5,4,0)^+ (5,7,6,4)^+ (4,6,1,0)^- (6,7,5,1)^+$ | $\varepsilon^2-\varepsilon-1,\ 2-\varepsilon-\varepsilon^2,\ -1,\ \varepsilon+2\varepsilon^2,\ -\varepsilon^2,\ 1+\varepsilon,\ 1,\ 1+\varepsilon+\varepsilon^2$ |
| Whitehead link | $(1,3,2,0)^+ (3,6,4,2)^- (2,4,1,0)^+ (4,6,5,1)^- (5,6,3,1)^-$ | $-4,\ 1,\ -3-i,\ -1,\ 1+2i,\ 2,\ 2i$ |

*Item 1.* At each region the two sides are polynomials in $\omega$, $\varepsilon$ or $i$, and their difference is a multiple of the polynomial of the link. For $4_1$ the computation is done by hand [below](#prose:figure-eight-by-hand).

*Item 2.* The five-term relation at the pair $(x, y)$ is $[x] + \bigl[\tfrac{y}{x}\bigr] + \bigl[\tfrac{1-x}{1-y}\bigr] = [y] + \bigl[\tfrac{y(1-x)}{x(1-y)}\bigr]$, for $x$, $y$, $1-x$, $1-y$ and $x - y$ units. With enough units it implies three small relations:

- $2([z] + [1/z]) = 0$,
- $[z] + [1/z] + [z'] + [1/z'] = [zz'] + [1/(zz')]$,
- $[z] + [1-z]$ does not depend on $z$.

Modulo them, with integer coefficients, the class of the diagram minus the class in the table is a sum of five-term relations, left side minus right side, at the following pairs. All denominators divide powers of the unit in the table.

- $4_1$: one pair, $(-\omega, \omega)$, with the coefficient $-2$.
- Whitehead link: seven pairs,
$$
  (-i,\ i),\quad \bigl(-i,\ \tfrac12\bigr),\quad (-i,\ -1+2i),\quad (i,\ 1-2i),\quad \bigl(-\tfrac{1+i}{2},\ 2+2i\bigr),\quad \bigl(-1-i,\ \tfrac12+i\bigr),\quad \bigl(-2i,\ \tfrac i2\bigr),
$$
with the coefficients $1, -1, 1, 1, 1, 1, -1$.
- $5_2$: seven pairs,
$$
\begin{aligned}
  &(\varepsilon,\ \varepsilon^2),\quad (-\varepsilon^2,\ -\varepsilon),\quad (\varepsilon,\ 1-\varepsilon+\varepsilon^2),\quad (-1-\varepsilon,\ 1-\varepsilon-\varepsilon^2),\\
  &(1+\varepsilon,\ \varepsilon^2),\quad (-\varepsilon+2\varepsilon^2,\ 1-\varepsilon-2\varepsilon^2),\quad (\varepsilon^2,\ -1+2\varepsilon+\varepsilon^2),
\end{aligned}
$$
with the coefficients $-1, -1, -1, 1, -1, -1, 1$.

Each of these statements is a finite computation in the ring, and all of them are checked in Lean. $\square$
