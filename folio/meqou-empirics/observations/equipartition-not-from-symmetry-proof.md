The space $R^3$ of three generations has two parts that the permutations never mix, the multiples of $(1,1,1)$ and the vectors of sum zero. A linear map may therefore stretch each of them by its own factor and still commute with all permutations. Equipartition compares the sizes of the two parts, so it changes when the factors differ.

*Item 1.* The sum $S$ is linear and is not changed by a permutation. So $T_{a,b}$ adds the same multiple of $S(u)$ to every entry of $3b\,u$, and permuting the entries before or after makes no difference.

*Item 2.* Adding the three entries gives $3(a - b)\,S(u) + 3b\,S(u) = 3a\,S(u)$. For $D$, note that $D(u)$ is the sum of the squared differences $(u_i - u_j)^2$ over the three pairs. In a difference of two entries of $T_{a,b}u$ the common term drops out, and $3b\,(u_i - u_j)$ is left.

*Item 3.* If $D(u) = S(u)^2$, item 2 gives $D(T_{a,b}u) = 9b^2\,S(u)^2$ and $S(T_{a,b}u)^2 = 9a^2\,S(u)^2$, which is the first claim. These two are equal exactly when $9\,(b^2 - a^2)\,S(u)^2 = 0$. In an integral domain of characteristic $0$ with $S(u) \ne 0$ this means $b^2 = a^2$, that is $b = a$ or $b = -a$. $\square$
