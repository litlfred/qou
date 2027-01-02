Write $x^{a,b} = x^a \otimes x^b$ and $M = S^{\mu_1} \otimes S^{\mu_2}$.

**The form.** Let $\langle\,,\rangle$ be the bilinear form on $M$ for which the $x^{a,b}$ are orthogonal, with
$$
  \langle x^{a,b}, x^{a,b} \rangle = \prod_l n(a_l)\,n(b_l) , \qquad n(m) = q^{m(m-1)/2}\,[m]! .
$$
These numbers are units. We use three properties.

- *Vectors of different weights are orthogonal.*
- *The form is perfect modulo every ideal $I$.* A linear map $M \to R/I$ is $\langle \,\cdot\,, y \rangle$ modulo $I$ for some $y \in M$. If $\langle x, y \rangle \in I$ for all $x \in M$, then $y \in I M$.
- *The adjoint of each generator of $A$ is in $A$.* The $K_l$ and $D_l$ are their own adjoints, and
$$
  \langle E_p\,x, y \rangle = q^{-1}\,\langle x,\ F_p K_p K_{p+1}^{-1}\,y \rangle , \qquad \langle F_p\,x, y \rangle = q\,\langle x,\ K_p^{-1} K_{p+1} E_p\,y \rangle . \tag{1}
$$

The first equation of (1) is a comparison of coefficients. Let $x = x^{a,b}$. If $y = x^{a',b}$ with $a' = a + \epsilon_p - \epsilon_{p+1}$, then the left side is $q^{b_p - b_{p+1}}\,[a_{p+1}]\,\langle y, y \rangle$, and the right side is $q^{-1}\,q^{a'_p + b_p - a'_{p+1} - b_{p+1}}\,[a'_p]\,\langle x, x \rangle$. We have $\langle y, y \rangle / \langle x, x \rangle = q^{a_p}\,[a_p + 1]\,/\,(q^{a_{p+1} - 1}\,[a_{p+1}])$, so both sides are equal. If $y = x^{a,b'}$ with $b' = b + \epsilon_p - \epsilon_{p+1}$, then the left side is $[b_{p+1}]\,\langle y, y \rangle$. The right side is $q^{-1}\,q^{a_p + b'_p - a_{p+1} - b'_{p+1}}\,q^{a_{p+1} - a_p}\,[b'_p]\,\langle x, x \rangle$, and they are equal in the same way. For all other $y$ both sides are zero. The second equation follows from the first, because the form is symmetric and the $K_l$ are invertible and their own adjoints.

**Part 1.** The weight is clear. For $p \ge 2$ we have $E_p\,v_i = 0$, because $x_{p+1}$ does not occur. Let $c_a$ be the coefficient of $x_1^{\mu_1 - i + a} x_2^{\,i - a} \otimes x_1^{\mu_2 - a} x_2^{\,a}$ in $v_i$. The coefficient of $x_1^{\mu_1 - i + a + 1} x_2^{\,i - a - 1} \otimes x_1^{\mu_2 - a} x_2^{\,a}$ in $E_1 v_i$ is
$$
  c_a\,q^{\mu_2 - 2a}\,[i - a] + c_{a+1}\,[a + 1] . \tag{2}
$$
It is zero, because $[i - a] \binom{i}{a}_{\!q} = [a + 1] \binom{i}{a+1}_{\!q}$ and $a (\mu_2 - a + 1) + \mu_2 - 2a = (a + 1)(\mu_2 - a)$.

**The norm of $v_i$ is a unit.** Let $r = \mu_1 - i$ and $s = \mu_2 - i$. Since $\binom{i}{a}_{\!q}^{\,2}\,[r + a]!\,[i - a]!\,[s + i - a]!\,[a]! = ([i]!)^2\,[r]!\,[s]!\,\binom{r + a}{a}_{\!q}\,\binom{s + i - a}{i - a}_{\!q}$, we get
$$
  \langle v_i, v_i \rangle = q^{e_0}\,([i]!)^2\,[r]!\,[s]!\, \sum_{a=0}^{i} q^{\,a (r + s + 2)}\, \binom{r + a}{a}_{\!q}\,\binom{s + i - a}{i - a}_{\!q}
$$
for an integer $e_0$. All powers of $q$ which are quadratic in $a$ cancel. By the quantum Vandermonde identity the sum is $q^{\,i (r + 1)}\,\binom{r + s + i + 1}{i}_{\!q}$. This is a unit.

**The submodules are orthogonal.** One checks on the basis that $E_p$ and $F_{p'}$ commute for $p \ne p'$, and that $E_p F_p - F_p E_p$ multiplies a vector of the weight $\nu$ by $[\nu_p - \nu_{p+1}]$, where $[-m] = -[m]$. Consider the span of the vectors $F_{p_1} \cdots F_{p_k}\,v_i$, $k \ge 0$. Each of them has a weight, so $K_l$ and $D_l$ multiply it by a number. As all $E_p$ map $v_i$ to zero, the commutation relations show that the $E_p$ map the span to itself. So it is $A\,v_i$. Let $i \ne j$. For $k \ge 1$ we have $\langle v_i, F_{p_1} \cdots F_{p_k}\,v_j \rangle = 0$ by (1), because $E_{p_1}$ and a product of $K$'s map $v_i$ to zero. For $k = 0$ it is zero because the weights are different. So $\langle v_i, A\,v_j \rangle = 0$. By (1) we can move every element of $A$ to the other side, so $\langle A\,v_i, A\,v_j \rangle = 0$.

**Highest weight vectors modulo $I$.** Let $I$ be a maximal ideal and let $L \subseteq M$ be an $A$-submodule with $L \not\subseteq I M$. *Then $v_i \in L + I M$ for some $i$.* We calculate in $M / I M$, a vector space over the field $R / I$, with the image $\bar{L} \ne 0$ of $L$. All $[m]$, $m \ge 1$, are non-zero in $R/I$, and the values of $\chi$ are different in $R/I$. So the joint eigenspaces of the $D_l$ are the weight spaces, and $\bar{L}$ contains a non-zero vector of one weight. The operator $E_p$ maps the weight $\nu$ to $\nu + \epsilon_p - \epsilon_{p+1}$, and $\sum_l l\,\nu_l$ goes down by one. So after finitely many steps we find a non-zero vector $y \in \bar{L}$ of a weight $\nu$ with $E_p\,y = 0$ for all $p$.

Let $c(a, b)$ be the coefficients of $y$. Let $c(a, b) \ne 0$ and $a_{p+1} > 0$. The coefficient of $x^{a + \epsilon_p - \epsilon_{p+1}} \otimes x^b$ in $E_p\,y = 0$ is $q^{b_p - b_{p+1}}\,[a_{p+1}]\,c(a, b)$, plus, if $b_p > 0$, $[b_{p+1} + 1]\,c(a + \epsilon_p - \epsilon_{p+1},\, b - \epsilon_p + \epsilon_{p+1})$. So
$$
  b_p > 0 \quad \text{and} \quad c(a + \epsilon_p - \epsilon_{p+1},\ b - \epsilon_p + \epsilon_{p+1}) \ne 0 . \tag{3}
$$
In the same way, $c(a, b) \ne 0$ and $b_{p+1} > 0$ give $a_p > 0$ and $c(a - \epsilon_p + \epsilon_{p+1},\, b + \epsilon_p - \epsilon_{p+1}) \ne 0$. By repeating (3) we can change $(a, b)$ in the coordinates $p$ and $p + 1$ only, so that $c(a, b) \ne 0$ still holds and $a_{p+1} = 0$. Call this *draining $p + 1$*. In the same way we can get $b_{p+1} = 0$.

Suppose that $\nu_{p+1} > 0$ for some $p \ge 2$. Drain $p + 1$. Then $a_{p+1} = 0$ and $b_{p+1} = \nu_{p+1} > 0$. Now drain $p$; this changes only the coordinates $p - 1$ and $p$. Then $a_p = 0$ and $b_{p+1} > 0$, a contradiction to the second form of (3). So $\nu = (\nu_1, i, 0, \dots, 0)$ with $\nu_1 + i = \mu_1 + \mu_2$. If we drain $2$, we get a pair with $b_2 = i$, so $i \le \mu_2$. In the same way $i \le \mu_1$. So $y = \sum_a c_a\,x_1^{\mu_1 - i + a} x_2^{\,i - a} \otimes x_1^{\mu_2 - a} x_2^{\,a}$, and $E_1 y = 0$ says that (2) is zero for $0 \le a < i$. This determines all $c_a$ from $c_0$. So $y = c_0\,v_i$ in $M / I M$, with $c_0 \ne 0$.

**Part 2.** Let $C = \sum_i A\,v_i$. Suppose $C \ne M$. As $M$ is finitely generated, there is a maximal ideal $I$ with $C + I M \ne M$. So there is a non-zero linear map $M \to R / I$ that vanishes on $C$. It is $\langle \,\cdot\,, y \rangle$ with $y \in M$, $y \notin I M$. Let $L$ be the set of all $y' \in M$ with $\langle C, y' \rangle \subseteq I$. By (1) it is an $A$-submodule, and it contains $y$. So $v_i \in L + I M$ for some $i$, and $\langle v_i, v_i \rangle \in I$. But this is a unit, a contradiction. So $C = M$.

The sum is direct: let $\sum_i u_i = 0$ with $u_i \in A\,v_i$. Each $m \in M$ is $\sum_j m_j$ with $m_j \in A\,v_j$. By the orthogonality $\langle u_i, m \rangle = \langle u_i, m_i \rangle = \langle \sum_j u_j, m_i \rangle = 0$. As the form is perfect, $u_i = 0$.

**Part 3.** Let $L \subseteq A\,v_i$ be an $A$-submodule with $L \not\subseteq I A\,v_i$. By part 2, $I M \cap A\,v_i = I A\,v_i$. So $L \not\subseteq I M$, and $v_j \in L + I M$ for some $j$. If $j \ne i$, then $\langle v_j, v_j \rangle \in \langle L, v_j \rangle + I = I$, a contradiction. So $j = i$, and the projection to $A\,v_i$ gives $v_i \in L + I A\,v_i$. Hence $L + I A\,v_i = A\,v_i$. The quotient is not zero, because $\langle v_i, v_i \rangle \notin I$. So it is simple. $\blacksquare$
