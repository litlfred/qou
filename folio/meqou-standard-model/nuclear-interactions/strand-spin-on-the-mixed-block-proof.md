*(a)* On neighbouring places with equal letters $\check R$ is multiplication by $q$. On the span of two vectors $b_k, b_{k+1}$ that differ by an exchange of these places it is a symmetric matrix with the entries $0, 1, 1, q - q^{-1}$. Write it on $x\,b_k + y\,b_{k+1}$. The entry $q - q^{-1}$ belongs to $b_{k+1}$ in our numbering, so the image is $y\,b_k + (x + (q - q^{-1})y)\,b_{k+1}$. For $y = qx$ this is $q$ times the vector. The coefficients of $w$ have this ratio, so both generators act on $w$ as $q$. They are symmetric operators, so they also keep the orthogonal complement of $w$, which is the image of $P$: because $w^{\mathsf T}w = [3]$, $P^2 = P$ and $Pw = 0$. The trace of a generator on $W$ is $q + (q - q^{-1})$, so on the complement it is $q - q^{-1}$. The product $\check R_1\check R_2$ sends $b_1$ to $b_3$, $b_2$ to $q\,b_1 + (q - q^{-1})b_3$ and $b_3$ to $q\,b_2 + (q^2 - 1)b_3$. So its trace on $W$ is $q^2 - 1$, and on the complement it is $-1$. The values $2$, $q - q^{-1}$ and $-1$ at $1$, a generator and the product of the two generators are the character of the type $(2,1)$.

*(b)* We have $s_k = 1 - 2b_kb_k^{\mathsf T}$. Put $v = Pb_k$. Then $Ps_kP = P - 2vv^{\mathsf T}$ and $v^{\mathsf T}v = b_k^{\mathsf T}Pb_k = 1 - w_k^2/[3]$. So on the image of $P$
$$
  (Ps_kP - 1)(Ps_kP - \mu_k) = 0, \qquad \mu_k = 1 - 2v^{\mathsf T}v = \frac{2w_k^2}{[3]} - 1,
$$
because $(vv^{\mathsf T})^2 = (v^{\mathsf T}v)\,vv^{\mathsf T}$, and $\operatorname{tr}(Ps_kP) = 2 - 2v^{\mathsf T}v = 1 + \mu_k$. The sum of the $\mu_k$ is $2 - 3 = -1$, because $\sum w_k^2 = [3]$.

*(c)* From (b), $\operatorname{tr}\bigl((Ps_kP)^2\bigr) = \operatorname{tr}P - 4v^{\mathsf T}v + 4(v^{\mathsf T}v)^2 = 1 + \mu_k^2$. Further
$$
  \sum_k\mu_k^2 = \frac{4}{[3]^2}\sum_kw_k^4 - \frac4{[3]}\sum_kw_k^2 + 3, \qquad \sum_kw_k^4 = q^4 + 1 + q^{-4} = [3]^2 - 2[3] .
$$
So $\sum_k\mu_k^2 = 4 - \frac8{[3]} - 4 + 3 = 3 - \frac8{[3]}$. The sum of the traces is $6 - \frac8{[3]}$, and half of it is $3 - \frac4{[3]}$. At $q = 1$, $[3] = 3$. $\square$
