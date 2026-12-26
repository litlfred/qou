The proof combines the general Pimsner–Popa theorem for a finite-dimensional inclusion with a trace \cite[Theorem 6.1]{pimsner-popa-1986} with one Laurent-polynomial inequality per block of $\mathrm{TL}_9$. Throughout, multiply all trace weights by $\delta^9$, which changes no inequality: then $t_\lambda = [\lambda_1 - \lambda_2 + 1]_q$ and $s_\mu = \delta^3 [\mu_1 - \mu_2 + 1]_q$. Both are positive, because every $[n]_q$ with $n \ge 1$ is a sum of positive powers of $q > 0$, and the weights of $E$ are $w_{\mu\lambda} = t_\lambda / s_\mu$, so $s_\mu w_{\mu\lambda} = t_\lambda$.

*The general theorem.* For an inclusion with embedding matrix $a$, block dimensions $n_\mu$ and positive weights as above, the inequality $E(Z) \succeq \lambda_0 Z$ for all $Z \succeq 0$ holds whenever $\lambda_0 \ge 0$ and
$$
  \lambda_0 \sum_\mu \min(a_{\mu\lambda}, n_\mu)\, s_\mu \;\le\; t_\lambda \qquad \text{for every block } \lambda,
$$
and conversely the inequality forces these bounds. The reason for the forward direction is that a positive semidefinite $Z$ is a sum of rank-one squares $\xi\xi^{\mathsf T}$, each inside one block $\lambda$, so it suffices to show $\lambda_0 \langle \xi, y\rangle^2 \le \langle y, E(\xi\xi^{\mathsf T})\, y\rangle$ for every test vector $y$. Cut $\xi$ and $y$ into their parts on the blocks $\mu$; each part is an array $X_\mu$ or $Y_\mu$ with $a_{\mu\lambda}$ rows (the copies) and $n_\mu$ columns. Then $\langle \xi, y\rangle = \sum_\mu \operatorname{tr}(X_\mu Y_\mu^{\mathsf T})$, while $E$ averages the copies, so $\langle y, E(\xi\xi^{\mathsf T}) y\rangle \ge \sum_\mu w_{\mu\lambda} \lVert X_\mu Y_\mu^{\mathsf T} \rVert^2$. The bound $\operatorname{tr}(X_\mu Y_\mu^{\mathsf T})^2 \le \min(a_{\mu\lambda}, n_\mu)\, \lVert X_\mu Y_\mu^{\mathsf T}\rVert^2$ holds for two reasons, one for each entry of the minimum. The trace is a sum of $a_{\mu\lambda}$ diagonal entries, and Cauchy–Schwarz gives the factor $a_{\mu\lambda}$. It is also a sum of $n_\mu$ terms, one per column; after an orthogonal change of the columns that makes the columns of $X_\mu$ orthogonal, the squares of these $n_\mu$ terms add up to at most $\lVert X_\mu Y_\mu^{\mathsf T}\rVert^2$, and Cauchy–Schwarz gives the factor $n_\mu$. This is where the minimum enters. Cauchy–Schwarz over $\mu$ with the weights $\min(a_{\mu\lambda}, n_\mu)\, s_\mu$ then gives the claim when the displayed column bound holds. For the converse, take in the block $\lambda$ the vector $\xi$ with ones on the diagonal of every array $X_\mu$ and test against $Y_\mu = s_\mu X_\mu$. Both sides become multiples of $S_\lambda = \sum_\mu \min(a_{\mu\lambda}, n_\mu)\, s_\mu$: the inequality reads $\lambda_0 S_\lambda^2 \le t_\lambda S_\lambda$, and $S_\lambda > 0$ gives $\lambda_0 S_\lambda \le t_\lambda$. Both directions use only the ring operations and the order, so they hold over $\mathbb{R}$.

*The column inequality for $\mathrm{TL}_6 \subset \mathrm{TL}_9$.* With the scaled weights, $\delta^{-6} S_\lambda \le t_\lambda$ is the statement
$$
  \sum_\mu \min(a_{\mu\lambda}, n_\mu)\, [\mu_1 - \mu_2 + 1]_q \;\le\; \delta^3\, [\lambda_1 - \lambda_2 + 1]_q .
$$
Reading off the columns of $a$ against $n_\mu = (1, 5, 9, 5)$ gives, block by block:

| $\lambda$ | left side | $\delta^3 [\lambda_1-\lambda_2+1]_q$ | difference |
|:---:|:---|:---|:---|
| $(9)$ | $[7]$ | $[7] + 3[9] + 3[11] + [13]$ | $3[9] + 3[11] + [13]$ |
| $(8,1)$ | $[7] + [5]$ | $[5] + 3[7] + 3[9] + [11]$ | $2[7] + 3[9] + [11]$ |
| $(7,2)$ | $[7] + 3[5] + [3]$ | $[3] + 3[5] + 3[7] + [9]$ | $2[7] + [9]$ |
| $(6,3)$ | $[7] + 3[5] + 3[3] + [1]$ | $[1] + 3[3] + 3[5] + [7]$ | $0$ |
| $(5,4)$ | $[5] + 3[3] + 2[1]$ | $2[1] + 3[3] + [5]$ | $0$ |

(subscripts $q$ dropped). The right side is computed by applying $\delta[k]_q=[k-1]_q+[k+1]_q$ three times. This counts three-step walks on the index line $k\ge1$, using $[0]_q=0$ at the bottom. Away from the top boundary these are exactly the three-step paths of the two-row Young graph. Near the top, where a walk would reach an index $k>7$ that no two-row partition of $6$ has, they exceed the path count. In the first three columns the difference has two sources. One is the walk terms $[9],[11],[13]$ with no partition of $6$ behind them (all of column $(9)$; $3[9]+[11]$ and $[9]$ in columns $(8,1)$ and $(7,2)$). The other is the term $2[7]$ in columns $(8,1)$ and $(7,2)$, which the minimum removes because $a_{(6)\lambda}=3$ exceeds $n_{(6)}=1$. Both are non-negative combinations of quantum integers, positive for $q>0$. In the last two columns $a_{\mu\lambda} \le n_\mu$, the left side is the full path sum, and the difference is $0$.

*Proof of the equivalence.* Suppose $\lambda_0 \le \delta^{-6}$. The column inequality and the general theorem give $E(Z) - \delta^{-6} Z \succeq 0$ for every $Z \succeq 0$. Then
$$
  E(Z) - \lambda_0 Z \;=\; \bigl(E(Z) - \delta^{-6} Z\bigr) + (\delta^{-6} - \lambda_0)\, Z
$$
is a sum of two positive semidefinite matrices, since $\delta^{-6} - \lambda_0 \ge 0$. Conversely, suppose $E(Z) \succeq \lambda_0 Z$ for all $Z \succeq 0$. In particular it holds for the rank-one test matrices, so the converse half of the general theorem gives $\lambda_0 S_{(6,3)} \le t_{(6,3)}$. At $(6,3)$ the difference in the table is $0$, so $S_{(6,3)} = \delta^3 \cdot \delta^3 [4]_q = \delta^6\, t_{(6,3)}$. Hence $\lambda_0\, \delta^6\, [4]_q \le [4]_q$, and dividing by $[4]_q > 0$ gives $\lambda_0 \delta^6 \le 1$, that is $\lambda_0 \le \delta^{-6}$. $\square$
