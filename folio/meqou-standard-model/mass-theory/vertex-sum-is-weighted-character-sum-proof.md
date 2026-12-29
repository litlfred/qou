The six words $1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0$ [form a basis of $H_3(q)$](#meqou-foundations:prop:hecke-standard-basis), so their values determine a linear functional $\mathrm{tr}_z$. All expressions are linear in $x$, so it is enough to compare the two sides on these words. By symmetry only four of these are different.

*Item 1.* The characters take the following values.

| $x$ | $\chi^{(3)}$ | $\chi^{(2,1)}$ | $\chi^{(1,1,1)}$ | $\mathrm{tr}_z$ |
|---|---|---|---|---|
| $1$ | $1$ | $2$ | $1$ | $1$ |
| $\sigma_i$ | $q$ | $h$ | $-q^{-1}$ | $z$ |
| $\sigma_0\sigma_1,\ \sigma_1\sigma_0$ | $q^2$ | $-1$ | $q^{-2}$ | $z^2$ |
| $\sigma_0\sigma_1\sigma_0$ | $q^3$ | $0$ | $-q^{-3}$ | $hz^2 + z$ |

Substituting each row gives a polynomial identity in $z$ that holds modulo $qq^{-1} = 1$. In the first row, for example, the terms linear and quadratic in $z$ cancel and the constant term is $q^{-3} + 2[2]_q + q^3 = [2]_q[3]_q$.

*Item 2.* The braiding satisfies $\sigma_i^2 = h\sigma_i + 1$ and the braid relation, so it defines a representation of $H_3(q)$ on $(R^N)^{\otimes 3}$. Its trace on a word is a sum over the triples $(a, b, c)$ of colours, of $k_ak_bk_c$ times the diagonal entry of the word. Let $D(a, b)$ be the diagonal entry of the braiding: it is $q$ for $a = b$, $h$ for $a < b$ and $0$ for $a > b$. The other entry of the braiding exchanges two different colours. A word gives back the same triple through exchanges only if it exchanges the same two positions twice, and among the six words only $\sigma_0\sigma_1\sigma_0$ can do this. So the diagonal entries are

| $x$ | diagonal entry at $(a, b, c)$ |
|---|---|
| $1$ | $1$ |
| $\sigma_0$ | $D(a, b)$ |
| $\sigma_1$ | $D(b, c)$ |
| $\sigma_0\sigma_1,\ \sigma_1\sigma_0$ | $D(a, b)\,D(b, c)$ |
| $\sigma_0\sigma_1\sigma_0$ | $D(a, b)^2 D(b, c) + [a \ne b]\,D(a, c)$ |

The weight $k_ak_bk_c$ does not change when the triple is reordered. So every such sum is a combination of four sums, over the triples of each shape:
$$
  S_0:\ a = b = c, \qquad S_1:\ a = b < c, \qquad S_2:\ a < b = c, \qquad S_3:\ a < b < c .
$$
The same holds for the Schur polynomials. A tableau of shape $(2,1)$ with three different entries has $a < b < c$ or $a < c < b$, so
$$
  s_{(3)} = S_0 + S_1 + S_2 + S_3, \qquad s_{(2,1)} = S_1 + S_2 + 2S_3, \qquad s_{(1,1,1)} = S_3 .
$$
Each word now gives an identity between the coefficients of $S_0, \dots, S_3$, and it holds because $qq^{-1} = 1$. For $\sigma_0\sigma_1$, for example, the left side is $q^2S_0 + qh(S_1 + S_2) + h^2S_3$. The right side is
$$
  q^2 s_{(3)} - s_{(2,1)} + q^{-2} s_{(1,1,1)} = q^2S_0 + (q^2 - 1)(S_1 + S_2) + (q^2 - 2 + q^{-2})S_3 .
$$
These are equal since $qh = q^2 - 1$ and $h^2 = q^2 - 2 + q^{-2}$. The word $\sigma_1$ gives the same sums as $\sigma_0$, and $\sigma_1\sigma_0$ the same as $\sigma_0\sigma_1$.

*Item 3.* For $k = (q^{-1}, q)$ the three Schur polynomials are $q^3 + q + q^{-1} + q^{-3} = [2]_q([2]_q^2 - 2)$, $[2]_q$ and $0$, since there is no column of length three in two letters. For $k = (q^{-2}, 1, q^2)$ they are $(h^2 + 2)(h^4 + 5h^2 + 5)$, $[2]_q^2(h^2 + 2)$ and $1$. This proves the first equality in each line. For the second, compare the two sides on the six words by the table of characters. For $N = 2$ this is item 1 with $[2]_qz = q^2$, where the coefficient of $\chi^{(1,1,1)}$ vanishes. $\square$
