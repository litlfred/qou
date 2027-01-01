The list of monomials is built one variable at a time, and each step removes one cell from the diagram. The number of fixed flags satisfies the same recursion, which gives item 2 and the rank in the top degree. For item 3 a monomial is read as a tabloid, which makes the top degree act on the Specht module.

**The monomials.** For $n = 0$ the list consists of $1$. For $n \ge 1$ choose a column $j$ and an exponent $i$ with $\mu'_{j+1} \le i < \mu'_j$. This is possible only if column $j$ ends in a removable cell. Let $\mu \setminus j$ be the partition without that cell. The list for $\mu$ consists of the monomials $x_1^i\, m$, where $m$ runs over the list for $\mu \setminus j$ in the variables $x_2, \dots, x_n$. Every exponent $i < \mu'_1$ belongs to exactly one column $j$.

**They span.** Two facts hold in $C[x_1, \dots, x_n]$, for any commutative ring $C$. First, $x_1^{i} \in I_\mu$ for $i \ge \mu'_1$. Second, let $\mu'_{j+1} \le i < \mu'_j$, and let $e_r(S)$ be a generator of the ideal of $\mu \setminus j$, with $S \subseteq \{x_2, \dots, x_n\}$. Then
$$
  x_1^i\, e_r(S) \in I_\mu + x_1^{i+1}\, C[x_1, \dots, x_n] .
$$
Both come from the identity $e_{r+1}(S \cup \{x_1\}) = e_{r+1}(S) + x_1 e_r(S)$, used repeatedly, and from comparing the bounds for $\mu$ and for $\mu \setminus j$. Now go down from $i = \mu'_1$. By induction on $n$, a polynomial $x_1^i f$ with $f$ in $x_2, \dots, x_n$ is, modulo $I_\mu$ and multiples of $x_1^{i+1}$, a combination of the listed monomials with first exponent $i$. Hence the listed monomials span $R_\mu(C)$.

**They are independent.** The idea of De Concini and Procesi is to compare the ring with functions on a finite set. Let $W$ be the set of words $f$ of length $n$ in which the letter $i$ occurs $\mu_i$ times. Splitting words by their first letter gives the same recursion as the list, so there are exactly $|W|$ listed monomials.

Work over $\mathbb{Q}$ and evaluate $x_s$ at the $s$-th letter of $f$, read as a number. Every function on $W$ is then the value of a polynomial. On $W$ each generator $e_r(S)$ of $I_\mu$ agrees with a combination of the $e_s(S)$ with $s < r$. To see this, consider the polynomial $P_f(T) = \prod_{s \in S}(T + f(s))$, whose coefficients are the values $e_s(S)(f)$. Among the places in $S$ the letter $i$ occurs at least $\mu_i - m$ times. So $P_f$ is divisible by
$$
  G(T) = \prod_i (T + i)^{\max(\mu_i - m,\, 0)} ,
$$
which has degree $n - (\mu'_1 + \dots + \mu'_m)$ and does not depend on $f$. The leading coefficients of $P_f$ determine the quotient $P_f/G$, and hence all other coefficients, by linear formulas with coefficients independent of $f$. The coefficients determined in this way are the $e_r(S)(f)$ with $r > |S| - \deg G = \mu'_1 + \dots + \mu'_m - m$, which is Tanisaki's condition.

So on $W$ an element of $I_\mu$ that is homogeneous of degree $d$ agrees with a polynomial of lower degree. By induction on the degree, every polynomial agrees on $W$ with a combination of listed monomials of at most the same degree. Hence the $|W|$ listed monomials span the functions on $W$, a space of dimension $|W|$, and they are linearly independent as functions. Now let $b \in I_\mu$ be a combination of listed monomials. Since $I_\mu$ is homogeneous, we may take $b$ of one degree $d$. On $W$ it agrees with a combination of listed monomials of degree less than $d$. By independence $b = 0$.

This proves $\mathbb{Q}[x] = I_\mu \oplus B$, where $B$ is spanned by the list. Over $\mathbb{Z}$ the list spans the quotient, and it is independent because it is independent over $\mathbb{Q}$. So $\mathbb{Z}[x] = I_\mu \oplus B$ over $\mathbb{Z}$ as well. The generators of $I_\mu$ have integer coefficients, so the decomposition passes to every commutative ring $C$ by base change. This is item 1.

**Item 2.** Put $h_\mu(q) = \sum_d b_d(\mu) q^d$. The recursion for the list gives
$$
  h_\mu(q) = \sum_j \bigl(q^{\mu'_{j+1}} + \dots + q^{\mu'_j - 1}\bigr)\, h_{\mu \setminus j}(q) .
$$
A complete flag fixed by $N$ begins with a hyperplane $U$ that contains the image of $N$. By the [count of fixed flags](#meqou-foundations:prf:nilpotent-fixed-flag-point-count), the hyperplanes $U$ for which $N|_U$ has type $\mu \setminus j$ number $(q^{\mu'_j} - q^{\mu'_{j+1}})/(q - 1)$, which is the bracket above. So the number of fixed flags satisfies the same recursion and has the same value $1$ for $n = 0$. By induction on the size, a listed monomial has degree at most $n(\mu)$, since removing the last cell of column $j$ lowers $n(\mu)$ by $\mu'_j - 1$ and $i \le \mu'_j - 1$. So the sum ends at $d = n(\mu)$, and $R^d_\mu(C) = 0$ for larger $d$.

**The rank in the top degree.** The two sides of item 2 agree for every $q$, and the number of fixed flags is $f^\mu q^{n(\mu)} + O(q^{n(\mu) - 1})$ by the same proposition, where $f^\mu$ is the number of standard tableaux. Letting $q$ grow gives $b_{n(\mu)}(\mu) = f^\mu$. This is also the rank of $S^\mu$.

**Item 3.** Number the rows of $\mu$ from $0$. A tabloid of shape $\mu$ puts each $l \in \{1, \dots, n\}$ in a row, and we attach to it the monomial $\prod_l x_l^{\text{row of } l}$. Its degree is $\sum_i (i-1)\mu_i = n(\mu)$, and it determines the tabloid. Let a monomial $x^a$ act as a linear form on the module spanned by the tabloids: it takes the coefficient of the tabloid with monomial $x^a$, or $0$ if there is none. Restrict this form to $S^\mu$, which is spanned by the polytabloids $e_t$. This gives a linear map from $C[x_1, \dots, x_n]$ to the dual of $S^\mu$, and it commutes with $S_n$.

*It vanishes on $I_\mu$.* We have to show, for a monomial $x^a$, a generator $e_r(S)$ and a tableau $t$, that
$$
  \sum_{A \subseteq S,\ |A| = r} \bigl(\text{coefficient of } e_t \text{ at } x^a \textstyle\prod_{l \in A} x_l\bigr) = 0 .
$$
Suppose first that two elements $s \neq s'$ of $S$ lie in the same column of $t$ and have $a_s = a_{s'}$. Exchanging $s$ and $s'$ changes the sign of $e_t$, so the terms of $A$ and of its image under the exchange cancel. If $A$ is its own image, the monomial puts $s$ and $s'$ in the same row. No tabloid of $e_t$ does that, since they are in one column of $t$, and the term is $0$.

Suppose now that $a$ takes different values on the elements of $S$ in each column of $t$. We show that every term is $0$. If the term of $A$ is not, then $a + 1_A$ maps each column of $t$, of length $c$, bijectively to the rows $0, \dots, c - 1$. On a column that lies entirely in $S$, the values of $a$ are distinct numbers between $0$ and $c - 1$, so they are all of $0, \dots, c-1$. Comparing sums, $A$ does not meet this column. At most $m = n - |S|$ columns do not lie entirely in $S$, and they have at most $\mu'_1 + \dots + \mu'_m$ cells together. So the columns inside $S$ have at least $n - (\mu'_1 + \dots + \mu'_m)$ cells, all outside $A$. Hence $r = |A| \le |S| - n + \mu'_1 + \dots + \mu'_m = \mu'_1 + \dots + \mu'_m - m$, against Tanisaki's condition.

*It is an isomorphism in the top degree.* The polytabloids of the standard tableaux are a basis of $S^\mu$, and they are unitriangular with respect to their leading tabloids. So the coefficients at suitable tabloids give a linear form with any prescribed values on this basis. Every linear form on $S^\mu$ therefore comes from a polynomial of degree $n(\mu)$, and the map from $R^{\,n(\mu)}_\mu(C)$ to the dual is onto. Both sides are free of the same finite rank $f^\mu$, and a surjection between free modules of the same finite rank over a commutative ring is an isomorphism.

**Item 4.** If $n!$ is invertible in $C$, then the dual of $S^\mu$ satisfies the three conditions of the [recognition theorem](#thm:specht-module-recognition). The form $\langle e_t, \cdot\rangle$ is a sign vector for the columns of $t$, and its value at $e_t$ is the order of the column group, which is invertible. A sign vector of the dual for the columns of a tableau of shape $\nu \neq \mu$ with $\mu \trianglerighteq \nu$ vanishes, because $S^\mu$ has no such sign vector and the sum over the column group, with signs, can be moved from one side of the pairing to the other. Finally, the dual is free of the same rank as $S^\mu$. So the dual is isomorphic to $S^\mu$, and $H_x \cong S^\mu$ by item 3.

Two unipotent elements are conjugate exactly when they have the same Jordan type, and Specht modules of different shapes are not isomorphic when $n!$ is invertible. Every partition is the type of some unipotent element. This proves item 4. $\square$
