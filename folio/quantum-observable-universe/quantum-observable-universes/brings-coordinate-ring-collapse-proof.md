The idea is to replace the coordinates by their partial sums. These turn out to square to zero, so the ring is a quotient of a quantum exterior algebra, which is finite. The sum of squares then removes everything of degree three.

*The squares of the coordinates.* Put $y_j = x_0 + \dots + x_{j-1}$, so that $y_0 = 0$, and $y_5 = \sum x_i = 0$. Moving a coordinate past the earlier ones gives $y_j x_j = q\,x_j y_j$, and moving it past the later ones gives the same factor $q$ on the other side. So in the difference $x_j y_5 - q\,y_5 x_j$ the later coordinates cancel, and since $y_5 = 0$ what remains is
$$
(1 - q)\,x_j^2 + (q^{-1} - q)\,y_j x_j = 0 .
$$
Because $q^{-1} - q = (1 - q)(1 + q^{-1})$ and $1 - q$ is invertible, $x_j^2 = -(1 + q^{-1})\,y_j x_j$.

*The partial sums square to zero.* Expand $y_{j+1}^2 = (y_j + x_j)^2$. The two mixed terms are $y_j x_j + x_j y_j = (1 + q^{-1})\,y_j x_j$, which is exactly what $x_j^2$ cancels. So $y_{j+1}^2 = y_j^2$, and starting from $y_0 = 0$ every $y_j^2$ is zero. For $i < j$ the difference $y_j - y_i$ is a sum of coordinates that $y_i$ passes with the factor $q$. With $y_i^2 = 0$ this gives $y_i y_j = q\,y_j y_i$.

*The sum of squares.* Now $x_j = y_{j+1} - y_j$, and squaring and adding gives
$$
0 = \sum_j x_j^2 = -(1 + q)\,(y_2 y_1 + y_3 y_2 + y_4 y_3).
$$
Since $1 + q$ is invertible, $w = y_2 y_1 + y_3 y_2 + y_4 y_3$ vanishes.

*Item 1.* Any product of three of $y_1, \dots, y_4$ is zero if a factor repeats, and otherwise it is a power of $q$ times one of four ordered products. Multiplying $w$ by $y_2$ on the left keeps only the term with $y_4 y_3$, so $y_4 y_3 y_2 = 0$. Multiplying by $y_3$ on the right gives $y_3 y_2 y_1 = 0$ in the same way. Multiplying by $y_1$ on the right leaves $y_3 y_2 y_1 + y_4 y_3 y_1 = 0$, hence $y_4 y_3 y_1 = 0$, and multiplying by $y_4$ on the left leaves $y_4 y_2 y_1 + y_4 y_3 y_2 = 0$, hence $y_4 y_2 y_1 = 0$. The coordinates are combinations of the $y_j$, so every product of three coordinates is zero.

*Items 2 and 3.* The coordinates generate the ring, so by item 1 it is spanned by $1$, the $x_i$ and the $x_i x_j$. In a ring without nonzero nilpotents, the image of $x_i$ has cube zero, so it is zero.
