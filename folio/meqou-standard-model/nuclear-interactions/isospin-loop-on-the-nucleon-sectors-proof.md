*(a)* Write $n_k$ for the state with $u$ on strand $k$ and $d$ elsewhere, and $p_k$ for the state with $d$ on strand $k$ and $u$ elsewhere.

On three strands $\mathcal E\mathcal F - \mathcal F\mathcal E$ acts by $1$ on the first sector and by $-1$ on the second. To see this, let $H = EF - FE$ on one strand, so $Hd = d$ and $Hu = -u$. The mixed terms cancel, because $EK^{-1} = q^2K^{-1}E$ and $KF = q^{-2}FK$ give $EK^{-1}\otimes KF = K^{-1}E\otimes FK$. What is left is
$$
  \mathcal E\mathcal F - \mathcal F\mathcal E = H\otimes K\otimes K + K^{-1}\otimes H\otimes K + K^{-1}\otimes K^{-1}\otimes H .
$$
On one strand $(q - q^{-1})H = K - K^{-1}$, so $q - q^{-1}$ times this sum is $K^{\otimes3} - (K^{-1})^{\otimes3}$, because the other terms cancel in pairs. On the first sector this is $q - q^{-1}$, and on the second $q^{-1} - q$. The entries of the sum are polynomials in $q$ and $q^{-1}$ with integer coefficients, where $q - q^{-1}$ can be cancelled.

*First sector.* $\mathcal E n_k = q^{3-k}\,ddd$, because $E$ must act on strand $k$ and each of the $3 - k$ strands behind it gives $q$. And $\mathcal F\,ddd = \sum_jq^{-(j-1)}n_j$. So $\mathcal F\mathcal E n_k = \sum_jq^{4-j-k}n_j$, and $\mathcal E\mathcal F = 1 + \mathcal F\mathcal E$ has the matrix $1 + ww^{\mathsf T}$ with $w_k = q^{2-k}$.

*Second sector.* $\mathcal F p_k = q^{k-1}\,uuu$, and $\mathcal E\,uuu = \sum_jq^{-(3-j)}p_j$. So $\mathcal E\mathcal F p_k = \sum_jq^{j+k-4}p_j$, and $\mathcal F\mathcal E = 1 + \mathcal E\mathcal F$ has the matrix $1 + ww^{\mathsf T}$ with $w_k = q^{k-2}$.

*(b)* In both cases $w^{\mathsf T}w = q^2 + 1 + q^{-2} = [3]_q$, and $1 + [3]_q = [2]_q^2$.

*(c)* The braid action commutes with $\mathcal E$ and $\mathcal F$. For complex $q$ that is not a root of unity this is [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality), and the matrix entries are polynomials in $q$ and $q^{-1}$ with integer coefficients, so it holds over every commutative ring. Hence $J$ commutes with all braids. The matrix $\beta$ on the states $ddd$ and $uuu$ is $q^{e(\beta)}$, because each $\sigma_i$ acts by $q$. The vector $w$ is $q\,\mathcal F\,ddd$ on the first sector and $q\,\mathcal E\,uuu$ on the second, so $\beta w = q^{e(\beta)}w$. Therefore
$$
  \operatorname{tr}(J\beta) = \operatorname{tr}(\beta) + \operatorname{tr}(ww^{\mathsf T}\beta) = \operatorname{tr}(\beta) + \operatorname{tr}(\beta ww^{\mathsf T}) = \operatorname{tr}(\beta) + q^{e(\beta)}\,w^{\mathsf T}w . \qquad\square
$$
