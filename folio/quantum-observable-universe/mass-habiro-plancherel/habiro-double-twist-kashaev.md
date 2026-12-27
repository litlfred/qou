Let $R$ be a commutative ring, with Habiro ring $\widehat{R[q]}$, unit $q$, evaluation maps $\mathrm{ev}_\zeta$ and Pochhammer products $(z;z)_n = \prod_{k=1}^{n}(1 - z^k)$ as in Propositions \ref{prop:habiro-cyclotomic-series} and \ref{prop:habiro-coloured-jones-root-value}. In any commutative ring let the Gaussian binomials $\binom{n}{j}_{x}$ be given by $\binom{0}{0}_x = 1$, $\binom{0}{j+1}_x = 0$, $\binom{n+1}{0}_x = 1$ and $\binom{n+1}{j+1}_x = \binom{n}{j}_x + x^{j+1}\binom{n}{j+1}_x$. For $m, p \ge 1$ define elements of $\widehat{R[q]}$ by
$$
  C_1(n) = 1, \qquad C_{m+1}(n) = \sum_{j=0}^{n} q^{j^2+j} \binom{n}{j}_{q} C_m(j),
$$
$$
  D_1(n) = 1, \qquad D_{p+1}(n) = \sum_{j=0}^{n} q^{-j-nj} \binom{n}{j}_{q} D_p(j),
$$
$$
  H^{+}_{m,p}(n) = q^{n}\, C_m(n)\, C_p(n), \qquad
  H^{-}_{m,p}(n) = (-1)^n q^{-n(n+1)/2}\, C_m(n)\, D_p(n),
$$
and the cyclotomic series $K^{\pm}_{m,p} = \sum_{n \ge 0} H^{\pm}_{m,p}(n)\,(q;q)_n^2 \in \widehat{R[q]}$.

1. Let $N \ge 1$, let $S$ be a commutative $R$-algebra and $\zeta \in S$ with $\Phi_N(\zeta) = 0$. Then
$$
  \mathrm{ev}_\zeta\bigl(K^{\pm}_{m,p}\bigr) = \sum_{n=0}^{N-1} \mathrm{ev}_\zeta\bigl(H^{\pm}_{m,p}(n)\bigr)\,(\zeta;\zeta)_n^2 ,
  \qquad
  \mathrm{ev}_\zeta\Bigl(\tbinom{n}{j}_{q}\Bigr) = \binom{n}{j}_{\zeta} .
$$
Here $\mathrm{ev}_\zeta(q^{-1}) = \zeta^{N-1}$ (Proposition \ref{prop:habiro-cyclotomic-series}, part 4).
2. $(q^{-1};q^{-1})_n = (-1)^n q^{-n(n+1)/2}\,(q;q)_n$ in $\widehat{R[q]}$, and therefore $K^{-}_{1,1} = \sum_{n \ge 0} (q;q)_n\,(q^{-1};q^{-1})_n$, Habiro's element for the figure-eight knot \cite{habiro2000}.

For $m, p \ge 1$ the double twist knot $K_{(m,p)}$ has, by Lauridsen's expansion from the work of Habiro and Masbaum \cite{habiro2008, masbaum2003}, as quoted in \cite{lovejoy-osburn}, eqs. (1.1)–(1.2), the coloured Jones polynomials $J_N = J_N(H^{+}_{m,p})$, and $K_{(m,-p)}$ has $J_N = J_N(H^{-}_{m,p})$, in the notation of Proposition \ref{prop:habiro-coloured-jones-root-value}; here $K_{(1,1)}$ is a trefoil and $K_{(1,-1)}$ the figure-eight knot. That expansion is cited, not proved here. Since $K^{\pm}_{m,p} = K(H^{\pm}_{m,p})$, Proposition \ref{prop:habiro-coloured-jones-root-value} gives $\mathrm{ev}_\zeta(J_N(H^{\pm}_{m,p})) = \mathrm{ev}_\zeta(K^{\pm}_{m,p})$, which part 1 computes as a finite sum.
