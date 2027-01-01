The bar involution inverts each generator, so it exchanges the action of a braid with the action of its mirror. The two agree at $x$ only if $T_i^2$ acts on $\bar x$ trivially, and the quadratic relation turns a condition on $T_i^2$ into the same condition on $T_i$.

**Parts 1 and 2.** Bar is a ring homomorphism with $\overline{T_i} = T_i^{-1}$. So it sends the image of a braid word to the image of the mirror word, and the image of $\beta^{-1}$ to the inverse of the image of $\bar\beta$. Apply it to the products $\beta x$ and $\beta x \beta^{-1}$.

**Part 6.** The map of coefficients is a ring homomorphism that sends $T_i$ to $T_i$, so it sends the image of $\beta$ to the image of the same word. Apply it to the same two products.

**Part 7.** Conjugation by an invertible element fixes every central element. So both sides are $g(x)$.

**Part 3.** Put $y = \bar x$. The equality says $T_i^{-1} y = T_i y$, that is $y = T_i^2 y = (q - q^{-1})T_i y + y$. So $(q - q^{-1})T_i y = 0$. The algebra $H$ is a free $R$-module, and $q - q^{-1}$ is not a zero divisor in $R$, so $T_i y = 0$. Since $T_i$ is invertible, $y = 0$. Bar is injective, so $x = 0$.

**Part 4.** Put $y = \bar x$ again. By part 2 the equality for $i$ says $T_i^{-1} y T_i = T_i y T_i^{-1}$, that is $y T_i^2 = T_i^2 y$. By the quadratic relation this is $(q - q^{-1})(y T_i - T_i y) = 0$. As in part 3 the scalar can be cancelled, so $y$ commutes with $T_i$. Apply bar: $x$ commutes with $T_i^{-1}$, hence with $T_i$. Every step can be reversed. So the equalities hold for all $i$ exactly when $x$ commutes with all the generators, that is when $x$ is in the center of $H$.

It remains to find the central elements of $e_\lambda H$. Since the sums $1 + q^2 + \cdots + q^{2(k-1)}$ are units, $H$ is [the product of the algebras $\mathrm{End}_R(V_\lambda)$](#meqou-foundations:prop:hecke-semisimple-criterion), where $V_\lambda$ is the free module on the standard Young tableaux of shape $\lambda$. So $e_\lambda H$ is the algebra of matrices over $R$ whose rows and columns are indexed by these tableaux. An element of $e_\lambda H$ is central in $H$ exactly when its matrix commutes with all matrices, that is when the matrix is scalar. The identity matrix is $e_\lambda$, so these are the elements $c\,e_\lambda$.

**Part 5.** By part 4 the equalities hold on the whole cell exactly when every matrix of the cell is central. If $\lambda$ has only one standard tableau, the matrices have size one and commute. If it has two different tableaux $S$ and $T$, the matrix with the single entry $1$ in position $(S, T)$ is not scalar, because $1 \neq 0$ in $R$. So the condition is that $\lambda$ has exactly one standard tableau.

A single row has one standard tableau, because the entries increase along it, and so has a single column. If $\lambda$ is neither, it contains both the second cell of the first row and the second cell of the first column. The tableau filled row by row has $2$ in the first of these cells, and the tableau filled column by column has $2$ in the second, so the two are different. $\square$
