Each block is a small matrix, so each character is a polynomial in $q$ and $q^{-1}$, and the claim is about its sign on an interval. The block $(2,2)$ is the one that limits $q$, and its polynomial factors. The matrices satisfy the crossing and braid relations, by direct multiplication, so the traces belong to the braid and not only to the word.

*Item 1.* Multiply out the $2 \times 2$ matrices and use $q\,q^{-1} = 1$. The trace is the product displayed.

*Item 2.* The factor $h^2 + 2$ is positive. So the sign is that of $1 - 3h^4 - h^6$.

*Item 3.* On $(4)$ the exponents of the core cancel and $\chi_{(4)}(w) = q^2$. On $(2,2)$ the bound $q \le \tfrac75$ gives $h \le \tfrac{24}{35}$, so $h^4 \le \tfrac14$ and $h^6 \le \tfrac18$. Then $3h^4 + h^6 < 1$, and item 1 applies. For the other two blocks the traces are
$$
  \chi_{(3,1)}(w) = -q^8 + 4q^6 - 7q^4 + 10q^2 - 7 + 5q^{-2} - q^{-4},
$$
$$
  \chi_{(2,1,1)}(w) = -q^{-8} + 4q^{-6} - 7q^{-4} + 10q^{-2} - 7 + 5q^2 - q^4 .
$$
Multiply by a power of $q$ to clear the denominators, and write the result as a form in $a = 7 - 5q$ and $b = q - 1$, using $2 = a + 5b$ and $2q = a + 7b$. Every coefficient of the form comes out positive. On the interval $a, b \ge 0$ and they are not both zero, so the form is positive. $\square$
