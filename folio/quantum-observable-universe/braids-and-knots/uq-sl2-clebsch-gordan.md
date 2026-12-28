Let $R$ be a commutative ring and $q \in R$ a unit such that $q^n - q^{-n}$ is a unit for every $n \ge 1$. A $\mathcal{U}_q(\mathfrak{sl}_2)$-module is an $R$-module with endomorphisms $E, F, K, K^{-1}$ satisfying $KK^{-1} = K^{-1}K = 1$, $KE = q^2 EK$, $KF = q^{-2} FK$ and $(q - q^{-1})(EF - FE) = K - K^{-1}$. Write $[j] = q^{j-1} + q^{j-3} + \cdots + q^{1-j}$. For $n \ge 0$ let $V_n$ be the free module with basis $v_0, \ldots, v_n$ and
$$
  K v_i = q^{n-2i}\, v_i, \qquad F v_i = [i+1]\, v_{i+1}, \qquad E v_i = [n-i+1]\, v_{i-1},
$$
with $v_{-1} = v_{n+1} = 0$. Give $V_m \otimes_R V_n$ the action $\Delta E = E \otimes K + 1 \otimes E$, $\Delta F = F \otimes 1 + K^{-1} \otimes F$, $\Delta K^{\pm 1} = K^{\pm 1} \otimes K^{\pm 1}$. Then there is an $R$-linear isomorphism $\bigoplus_{k=0}^{\min(m,n)} V_{m+n-2k} \cong V_m \otimes_R V_n$ that commutes with $E$, $F$ and $K$.

The summands are those of Proposition \ref{prop:su2-clebsch-gordan}. Over a field, where the hypothesis says that $q$ is not a root of unity, this is \cite[Theorem VII.7.1]{kassel1995}; here no field is needed.
