*Proof.* The regions and their values are as follows. A crossing is written $(b, r, t, l)^{s}$, in the order of the braid word, and the regions are numbered from $0$.

| Link | Crossings | Values $w_0, w_1, \dots$ |
|---|---|---|
| $4_1$ | $(1,3,2,0)^+ (3,5,4,2)^- (2,4,1,0)^+ (4,5,3,1)^-$ | $1,\ 2\omega,\ 1-2\omega,\ -2\omega,\ 1+\omega,\ 1-\omega$ |
| $5_2$ | $(1,5,2,0)^+ (2,5,3,0)^+ (3,5,4,0)^+ (5,7,6,4)^+ (4,6,1,0)^- (6,7,5,1)^+$ | $\varepsilon^2-\varepsilon-1,\ 2-\varepsilon-\varepsilon^2,\ -1,\ \varepsilon+2\varepsilon^2,\ -\varepsilon^2,\ 1+\varepsilon,\ 1,\ 1+\varepsilon+\varepsilon^2$ |
| Whitehead link | $(1,3,2,0)^+ (3,6,4,2)^- (2,4,1,0)^+ (4,6,5,1)^- (5,6,3,1)^-$ | $-4,\ 1,\ -3-i,\ -1,\ 1+2i,\ 2,\ 2i$ |

*Item 1.* At each region the two sides are polynomials in $\omega$, $\varepsilon$ or $i$, and their difference is a multiple of the polynomial of the link. For $4_1$ the computation is done by hand [below](#prose:figure-eight-by-hand).

*Item 2.* The five-term relation at the pair $(x, y)$ is $[x] + \bigl[\tfrac{y}{x}\bigr] + \bigl[\tfrac{1-x}{1-y}\bigr] = [y] + \bigl[\tfrac{y(1-x)}{x(1-y)}\bigr]$, for $x$, $y$, $1-x$, $1-y$ and $x - y$ units. With enough units it implies that $2([z] + [1/z]) = 0$, that $[z] + [1-z]$ does not depend on $z$, and that $6([z] + [1-z]) = 0$. Call these the small relations. Modulo them, the class of the diagram minus the class in the table is a combination of five-term relations, at the following pairs. All denominators divide powers of the unit in the table.

- $4_1$: one pair, $(\tfrac12, \tfrac{\omega}{2})$, with the coefficient $4$ for two times the class.
- Whitehead link: seven pairs,
$$
  \bigl(\tfrac45, \tfrac{14+2i}{25}\bigr),\ \bigl(\tfrac45, \tfrac{3+i}{5}\bigr),\ \bigl(\tfrac{2-4i}{5}, \tfrac{2+i}{5}\bigr),\ \bigl(\tfrac{2-4i}{5}, \tfrac{3-i}{10}\bigr),\ \bigl(\tfrac{2+i}{5}, \tfrac{-3-4i}{5}\bigr),\ \bigl(\tfrac{-3-4i}{5}, -i\bigr),\ \bigl(3-i, \tfrac{1+3i}{2}\bigr),
$$
with the coefficients $-4, -4, 2, -2, 2, 2, 4$ for four times the class.
- $5_2$: ten pairs,
$$
\begin{aligned}
  &(2\varepsilon+\varepsilon^2,\ 2+\varepsilon),\quad \bigl(2\varepsilon+\varepsilon^2,\ \tfrac{8+5\varepsilon+3\varepsilon^2}{7}\bigr),\quad (2+2\varepsilon+\varepsilon^2,\ 1+2\varepsilon+\varepsilon^2),\quad (2+2\varepsilon+\varepsilon^2,\ -\varepsilon),\\
  &\bigl(-1-\varepsilon-\varepsilon^2,\ \tfrac{2+3\varepsilon-\varepsilon^2}{7}\bigr),\quad (-1-\varepsilon-\varepsilon^2,\ -\varepsilon-\varepsilon^2),\quad (-1-\varepsilon-\varepsilon^2,\ 1+2\varepsilon+\varepsilon^2),\\
  &\bigl(\tfrac{2+3\varepsilon+6\varepsilon^2}{7},\ 1+\varepsilon+\varepsilon^2\bigr),\quad (1-\varepsilon+\varepsilon^2,\ -\varepsilon+\varepsilon^2),\quad (2+\varepsilon+\varepsilon^2,\ 1+2\varepsilon+\varepsilon^2),
\end{aligned}
$$
with the coefficients $2, 2, -4, -2, 2, 4, -8, -6, 2, 2$ for six times the class.

Each of these statements is a finite computation in the ring, and all of them are checked in Lean. $\square$
