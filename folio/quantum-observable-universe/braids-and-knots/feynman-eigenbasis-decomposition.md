*Let $V$ be the fundamental (two-dimensional) representation of $\mathrm{SU}_q(2)$, with basis $e_0, e_1$, and let $\check R$ be the $R$-operator on $V \otimes V$: $\check R(e_a \otimes e_a) = q\, e_a \otimes e_a$, $\check R(e_0 \otimes e_1) = e_1 \otimes e_0$, $\check R(e_1 \otimes e_0) = e_0 \otimes e_1 + (q - q^{-1})\, e_1 \otimes e_0$. Let $\beta \in B_n$ act on $V^{\otimes n}$ via the :refterm[braid group]{#braid-group} representation $\rho_n \colon B_n \to \mathrm{Aut}(V^{\otimes n})$ that sends $\sigma_i$ to $\check R$ on the factors $i, i{+}1$. Then:*

1. *$\rho_n$ factors through the Hecke algebra $H_n(R, q)$: the operators $\rho_n(\sigma_i)$ satisfy $\rho_n(\sigma_i)^2 = (q - q^{-1})\,\rho_n(\sigma_i) + 1$, the braid relations and far commutativity. Every element of the image commutes with the action of $U_q(\mathfrak{sl}_2)$ on $V^{\otimes n}$, and each $\rho_n(\sigma_i)$ preserves every weight space $W_k$ (spanned by the $\binom{n}{k}$ basis tensors with exactly $k$ factors $e_1$).*
2. *For $q$ not a root of unity \cite{jimbo1986},*

$$
  V^{\otimes n}
  \cong
  \bigoplus_{\substack{\lambda \vdash n \\ \ell(\lambda) \leq 2}}
  V_\lambda \otimes S_\lambda,
$$

*where $V_\lambda$ is the irreducible $\mathrm{SU}_q(2)$-module of spin $j = (\lambda_1 - \lambda_2)/2$ and $S_\lambda$ is the irreducible $H_n(R, q)$-module. The braid $\beta$ acts on each $S_\lambda$ via the quotient map $B_n \to H_n(R, q)$.*
3. *The number of summands is $\lfloor n/2 \rfloor + 1$, one for each spin $j = n/2, n/2 - 1, \ldots, (n \bmod 2)/2$, which is finite for every $n$.*

*Parts 1 and 3 are proved; part 2 is cited.*
