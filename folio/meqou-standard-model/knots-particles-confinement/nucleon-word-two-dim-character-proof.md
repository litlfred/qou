A character is linear, so it is enough to write each word in the basis $1, \sigma_0, \sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1, \sigma_0\sigma_1\sigma_0$ and use the value of $\chi_{(2,1)}$ on each basis element.

*Values on the basis.* In the two-dimensional representation each $\sigma_i$ has eigenvalues $q$ and $-q^{-1}$, so its trace is $h$, and the unit has trace $2$. The product $\sigma_0\sigma_1$ satisfies $(\sigma_0\sigma_1)^3 = 1$ there and has determinant $1$ and trace $-1$, and so does $\sigma_1\sigma_0$. The element $\sigma_0\sigma_1\sigma_0$ has trace $0$. Hence, for coordinates $x_0, \dots, x_5$,

$$
  \chi_{(2,1)}(x) = 2x_0 + h\,(x_1 + x_2) - (x_3 + x_4).
$$

*The words.* Multiply out with $\sigma_i^2 = h\sigma_i + 1$, $\sigma_i^{-1} = \sigma_i - h$ and the braid relation. Every coordinate is a polynomial in $h$ with integer coefficients. Inserting them gives

$$
  4\chi_{(2,1)}(\mathfrak{p}) = h\,(h^2 + 2)\,g,
  \qquad
  4\chi_{(2,1)}(\mathfrak{n}) = h\,(h^2 + 4)\,g.
$$

*In terms of $q$.* From $q q^{-1} = 1$, $h^2 + 2 = q^2 + q^{-2}$ and $h^2 + 4 = (q + q^{-1})^2$. The last relation follows by multiplying the first value by $(q + q^{-1})^2$ and the second by $q^2 + q^{-2}$. $\square$
