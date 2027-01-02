*Proof.* Let $n \neq 0$, let $a$ be the last kind with $n_a > 0$, and let $n - e_a$ be $n$ with one quantum $a$ less. By the conditions 1 and 2, $D_a$ kills every product of the kinds before $a$. So
$$
  D_a(x^n) = x_1^{n_1} \cdots x_{a-1}^{n_{a-1}}\, D_a(x_a^{n_a}) = (1 + p_a + \cdots + p_a^{n_a - 1})\; x^{n - e_a} ,
$$
where the last step is the Leibniz rule and induction on $n_a$. On the other side $f^{n - e_a} f_a = f^n$, because $a$ is the last kind. Now compare the coefficients of $x^{n-e_a} \otimes f^n$ in the hexagon. On the right only $k = n - e_a$ contributes, and on the left only $n$. This gives
$$
  (1 + p_a + \cdots + p_a^{n_a - 1})\; c_n = c_{n - e_a}\, c_a .
$$
The bracket is a unit, because $p_a$ has a tile. So induction on the number of quanta shows that $c_n$ is the product over $a$ of the weights of $n_a$ quanta of the single kind $a$. For a single kind the equation is the step rule [of one kind](#prop:one-quantum-gives-five-tiles), and its solution is $((1-p_a)c_a)^{n_a} f_{(a)}(n_a)$.

In the algebra of the pairs, $x^n \otimes f^n = \prod_a (x_a \otimes f_a)^{n_a}$ in the order of the kinds. So the sum of the products is the ordered product of the sums.

**Composite quanta.** Let $a < b$, and compare the coefficients of $x_b \otimes f^n$ in the equation of the kind $a$. On the right they are $c_b c_a$ times the coefficient of $f^n$ in $f_b f_a$. On the left they are $c_n$ times the coefficient of $x_b$ in $D_a(x^n)$. If $D_a$ only takes one $x_a$ away, this is zero unless $x^n = x_a x_b$. $\square$
