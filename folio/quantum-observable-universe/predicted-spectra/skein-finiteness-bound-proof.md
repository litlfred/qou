The proposition contains two different claims, and only one of them is a theorem. The first is the boxed inequality $[A-1]_q! > [2]_q^{A-1}$, a statement about quantum integers proved exactly below: it holds precisely when $A \geq 5$, for every $q > 1$. The second is the reading of that inequality as the point where the Markov trace of the nuclear normal form changes sign. That link is a heuristic comparison, supported by the sequential build, and the argument below marks where it stops being a proof. Throughout, $q > 1$ and $[k]_q = (q^k - q^{-k})/(q - q^{-1})$.

**Positivity of the product**

The Skein polynomial is the product of the traced volumes, $P = \prod_{i=0}^{A-2}\hat{V}_i$ ([transfer matrix](#prop:skein-polynomial-transfer-matrix)). A product of positive reals is positive, so if every $\hat{V}_i > 0$ then $P > 0$. The converse fails: two negative factors also give a positive product. So positivity of all generator volumes is sufficient for $P > 0$, not equivalent to it.

For a chain of one crossing type, the product $M^{(i)}$ is the power $T^{k_i}$ of one crossing matrix, so $\hat{V}_i$ is a sum of two eigenvalue powers, $\hat{V}_i = c_+\lambda_+^{k_i} + c_-\lambda_-^{k_i}$ with $k_i = A - 1 - i$. A chain that mixes crossing types is a product of different crossing matrices and has no such form. The crossing matrices have negative determinant, so $\lambda_+ > 0 > \lambda_-$; the ratio $|\lambda_+/\lambda_-|$ is $q^2$ for $\mathfrak{p}\mathfrak{p}$, $q^{-2}$ for $\mathfrak{n}\mathfrak{n}$ and $1$ for the mixed pair ([Table 1](#tbl:skein-finiteness-bound-table1-data)). So, for a chain of one type and large $k_i$, the positive eigenvalue dominates only in the $\mathfrak{p}\mathfrak{p}$ case, the alternating one dominates in the $\mathfrak{n}\mathfrak{n}$ case, and neither does in the mixed case; positivity of every $\hat{V}_i$ is a condition on the coefficients and is not automatic. For the alternating filling with a proton first ($\mathfrak{p}, \mathfrak{n}, \mathfrak{p}, \mathfrak{n}, \dots$), whose chains mix crossing types, up to $A = 6$, every $\hat{V}_i$ is positive for all $q > 1$ ([Table 2](#tbl:skein-finiteness-bound-table2-data)): each is a rational function of $q$ whose numerator and denominator have non-negative coefficients in $q - 1$ (for example $\hat{V}_0 = (q^4+1)/\bigl(2q(q^2+1)\bigr)$ at $A = 2$).

**The boxed inequality**

The comparison of $[A-1]_q!$ with $[2]_q^{A-1}$ goes one value of $A$ at a time, using the Clebsch--Gordan rule $[m]_q[n]_q = \sum_{j=0}^{\min(m,n)-1}[m+n-1-2j]_q$. Its first case, $[2]_q^2 = [3]_q + 1$, is what makes the small cases fail.

- $A = 2$: the inequality reads $1 > [2]_q$, false since $[2]_q = q + q^{-1} > 2$.
- $A = 3$: it reads $[2]_q > [2]_q^2$, false.
- $A = 4$: dividing by $[2]_q$, it reads $[3]_q > [2]_q^2 = [3]_q + 1$, false.
- $A = 5$: dividing by $[2]_q$, it reads $[3]_q[4]_q > [2]_q^3$. The rule gives $[3]_q[4]_q = [6]_q + [4]_q + [2]_q$ and $[2]_q^3 = [2]_q([3]_q + 1) = [4]_q + 2[2]_q$, so the inequality is $[6]_q > [2]_q$, true for $q > 1$ because $[k]_q$ increases with $k$.

For the step from $A$ to $A + 1$ the left side gains the factor $[A]_q$ and the right side the factor $[2]_q$. Since $[A]_q > [2]_q$ for $A \geq 3$, the inequality, once true, stays true. Hence

$$
  [A-1]_q! > [2]_q^{A-1} \iff A \geq 5 \qquad (q > 1).
$$

The threshold does not move with $q$. At $q = 1$ the comparison becomes $(A-1)! > 2^{A-1}$, which also first holds at $A = 5$; the deformation changes the sizes of both sides but not where they cross. This is the content of [Table 4](#tbl:skein-finiteness-bound-table4-data).

**Why the inequality is compared with the sign flip**

The heuristic is a count of terms against a weight. The Hecke normal form of the nucleus has up to $A!$ terms ([shell closure](#prop:shell-closure-normal-form)), and as nucleons are added the Yang--Baxter reductions spread the coefficient of the dominant word over many reduced words of mixed sign. [Table 3](#tbl:skein-finiteness-bound-table3-data) records this as the fraction of $\sum_w |c_w|$ lost to cancellation in the trace. When the number of competing words grows factorially and the weight of the dominant word grows only geometrically, cancellation eventually overturns the dominant term and the trace changes sign.

Made literal, this count compares $(A-1)!$ with the inverse Markov weight $z^{-(A-1)}$, and at $z = q^3/(q^2+1)$ that is $\bigl([2]_q\,q^{-2}\bigr)^{A-1}$. The boxed inequality is a different comparison: it is the $q$-deformation of $(A-1)! > 2^{A-1}$, obtained by replacing each integer by its quantum integer. The boxed form is not derived from the trace estimate. That replacement is the gap, and it is why the proposition presents the inequality as a heuristic comparison.

Two further points keep the claims apart. First, the sign change in Table 2 at $A = 6$ is a sign change of the trace of the full nuclear normal form, a sum over reduced words, and not of the product $\prod_i\hat{V}_i$, which is positive whenever its factors are. Second, the sign change one step after the threshold $A = 5$, and the re-stabilisation at shell closures, are results of the sequential build with the alternating filling, proton first. They are numerical observations and are not consequences of the inequality proved above. $\square$
