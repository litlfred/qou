The idea is that each crossing can lower the smallest power of $s$ only by a fixed amount, and this amount is small for a positive crossing.

*Step 1: a sum over states.* Let $s = A^{-2}$, so $t = A^{-4}$. Replace each letter of the word by one of two pictures on its two strands: two parallel strands, or a cup and a cap. A choice for every letter is a state $S$. Closing it up gives $|S|$ circles. By Kauffman's formula \cite{kauffman1987},
$$
  V_L = (-A^3)^{-(b_+ - b_-)} \sum_S A^{\,a(S)}\, (-A^2 - A^{-2})^{|S| - 1} .
$$
Here $a(S)$ is the sum over the letters of $1$ for a positive letter with parallel strands or a negative letter with cup and cap, and of $-1$ in the other two cases.

*Step 2: the largest power of $A$.* For the state with parallel strands everywhere, $a(S) = b_+ - b_-$ and $|S| = n$. The largest power of $A$ in its term is $b_+ - b_- + 2(n - 1)$. Any other state is reached by changing letters one at a time to cup and cap. Each change changes the number of circles by one, so it raises $2(|S| - 1)$ by at most $2$.

- At a positive letter $a(S)$ goes down by $2$. So the largest power does not go up.
- At a negative letter $a(S)$ goes up by $2$. So the largest power goes up by at most $4$.

The largest power of $A$ in the sum is therefore at most $b_+ - b_- + 2(n-1) + 4b_- = b_+ + 3b_- + 2(n - 1)$. With the factor in front, the largest power of $A$ in $V_L$ is at most
$$
  -3b_+ + 3b_- + b_+ + 3b_- + 2(n-1) = -2\bigl(b_+ - 3b_- - (n - 1)\bigr) .
$$
Since $s = A^{-2}$, this is the lower bound for $j$.

*Step 3: the upper bound.* The mirror image has the polynomial $V_L(s^{-1})$, because exchanging $s$ and $s^{-1}$ turns the crossing rule into that of the mirror image. It has $b_-$ positive and $b_+$ negative letters. Step 2 for the mirror image gives $-j \ge b_- - 3b_+ - (n - 1)$.

*Step 4: the test.* Let $b_+ - 3b_- > n - 1$. Then only powers $s^{\,j}$ with $j > 0$ occur in $V_L$, and only powers with $j < 0$ in that of the mirror image. The polynomial $V_L$ is not $0$, because at $s = 1$ it is $(-2)^{p-1}$, with $p$ the number of components. So the two polynomials are different. The unknot has $V = 1 = s^0$, which is different from $V_L$ too. $\square$
