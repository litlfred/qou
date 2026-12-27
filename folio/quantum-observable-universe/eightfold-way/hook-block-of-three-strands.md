*Let $R$ be a commutative ring, $q \in R$ a unit and $h = q - q^{-1}$. Let $H_3$ be the Hecke algebra on three strands in the normal form of [the remark on its central element](#rem:hecke-hook-idempotent-photon-pair), with $\sigma_i^2 = h\sigma_i + 1$, and let $e = 2 + h(\sigma_0 + \sigma_1) - (\sigma_0\sigma_1 + \sigma_1\sigma_0)$. Write $[2]_q = q + q^{-1}$ and $[3]_q = q^2 + 1 + q^{-2} = h^2 + 3$.*

1. *The matrices*
$$
\rho(\sigma_0) = \begin{pmatrix} -q^{-1} & -1 \\ 0 & q \end{pmatrix}, \qquad
\rho(\sigma_1) = \begin{pmatrix} q & 0 \\ -1 & -q^{-1} \end{pmatrix}
$$
*define a representation $\rho$ of $H_3$ on $R^2$.*
2. *There is an $R$-linear map $\beta$ from the $2 \times 2$ matrices to $H_3$ with $e\,x = \beta(\rho(x))$ for every $x \in H_3$ and $\rho(\beta(M)) = [3]_q M$ for every matrix $M$. In particular $\rho(e) = [3]_q$.*
3. *Suppose that $[3]_q$ is a unit. Then every $2 \times 2$ matrix over $R$ is $\rho(x)$ for exactly one $x$ in the block $eH_3 = \{x : e\,x = [3]_q\,x\}$. So $\rho$ identifies the block of $e$ with the algebra of all $2 \times 2$ matrices, and the block is free of rank four.*
4. *Suppose that $[2]_q$ is a unit. The model of [the proof of the octet proposition](#prf:baryon-octet-decomposition), in which the first generator is $\operatorname{diag}(-q^{-1}, q)$, is equivalent to $\rho$ over $R$ if and only if $[3]_q$ is a unit.*

Item 3 says that $e/[3]_q$ is the idempotent of the block whose module is the two-dimensional $S^{(2,1)}$. Over a field, items 3 and 4 both apply exactly when $q^2 \neq -1$ and $q^4 + q^2 + 1 \neq 0$.
