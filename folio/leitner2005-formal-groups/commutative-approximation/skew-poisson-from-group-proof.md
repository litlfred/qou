With the exception of the bi-derivation property (6.2.4.1.1) the assertions are immediate from the definitions. We show that (6.2.4.1.1) holds by an inductive argument on $\mathrm{len}(I) + \mathrm{len}(J)$. If $\mathrm{len}(I) + \mathrm{len}(J) = 1$, then it is trivially true. So let us assume that we have proved it for $\mathrm{len}(I) + \mathrm{len}(J)\le m$. Suppose that $\mathrm{len}(R) + \mathrm{len}(S)\le m+1$. If $\mathrm{len}(S) = 0$, then the statement is trivially true. Thus, we only need to consider the case when $\mathrm{len}(S)\ge 1$, in which case we may write $S = S' + \epsilon_k p^t$ where if $S'^{s'}_{j'}\ne 0$ then $(j', s')\le(k, t)$. We now have

```tex
\[
\begin{aligned}
\pi_<(\delta^R_<, \delta^S_<) &= \sum_{(i,r)>(j,s)} R_i^r S_j^s\,\delta_<^{R-p^r\epsilon_i}\cdot\delta_<^{S-p^s\epsilon_j}\cdot\pi_<(\delta_{x_i^{p^r}}, \delta_{x_j^{p^s}})\\
&= \sum_{\substack{(i,r)>(j,s)\\ (j,s)\ne(k,t)}} R_i^r S_j^s\,\delta_<^{R-p^r\epsilon_i}\cdot\delta_<^{S-p^s\epsilon_j}\cdot\pi_<(\delta_{x_i^{p^r}}, \delta_{x_j^{p^s}})
+ \sum_{(i,r)>(k,t)} R_i^r S_k^t\,\delta_<^{R-p^r\epsilon_i}\cdot\delta_<^{S-p^t\epsilon_k}\cdot\pi_<(\delta_{x_i^{p^r}}, \delta_{x_k^{p^t}})\\
&= \sum_{\substack{(i,r)>(j,s)\\ (j,s)\ne(k,t)}} R_i^r S_j^s\,\delta_<^{R-p^r\epsilon_i}\cdot\delta_<^{S-p^s\epsilon_j-p^t\epsilon_k}\cdot\delta_{x_k^{p^t}}\cdot\pi_<(\delta_{x_i^{p^r}}, \delta_{x_j^{p^s}})\\
&\quad + \sum_{(i,r)>(k,t)} R_i^r (S_k^t - 1)\,\delta_<^{R-p^r\epsilon_i}\cdot\delta_<^{S-p^t\epsilon_k}\cdot\pi_<(\delta_{x_i^{p^r}}, \delta_{x_k^{p^t}})
+ \sum_{(i,r)>(k,t)} R_i^r\,1\,\delta_<^{R-p^r\epsilon_i}\cdot\delta_<^{S-p^t\epsilon_k}\cdot\pi_<(\delta_{x_i^{p^r}}, \delta_{x_k^{p^t}})\\
&= \pi_<(\delta^R_<, \delta^{S'}_<)\,\delta_{x_k^{p^t}} + \delta^{S'}_<\,\pi_<(\delta^R_<, \delta_{x_k^{p^t}}).
\end{aligned}
\]
```

The assertion follows as each term is assumed to be a bi-derivation by our inductive hypothesis. $\square$

> **Erratum E6.13 (settled).** (6.2.4.1.1) is a law in the *left* slot, $\star_1(\delta^I\cdot\delta^J, \delta^K)$, but the computation splits the *right* argument, $S = S' + \epsilon_kp^t$, and proves $\pi_<(\delta^R, \delta^{S'}\cdot\delta_{x_k^{p^t}}) = \pi_<(\delta^R,\delta^{S'})\,\delta_{x_k^{p^t}} + \delta^{S'}\,\pi_<(\delta^R,\delta_{x_k^{p^t}})$, the right-slot law. The left-slot law follows by the same computation with the roles of the two arguments exchanged, but that is not written. Also: the induction hypothesis is on $\mathrm{len}(I)+\mathrm{len}(J)$ while the step is about $\mathrm{len}(R)+\mathrm{len}(S)$; the step proves the law only for products $\delta^{S'}\cdot\delta_{x_k^{p^t}}$ with $x_k^{p^t}$ at least every letter of $S'$, and the general case with $\binom{I+J}{I}\ne 0$ needs a further induction over such factorizations (no carries occur, so $\delta^I\cdot\delta^J = \delta^{I+J}$ factors this way). The editor believes the statement is true. **Settled 2026-11-29 (delegated by the author):** The proposition is kept. The left-slot law is taken to follow by the same computation with the arguments exchanged, together with the induction over factorizations described above. **Closed 2026-12-22:** a proof of both laws without induction is written after the proof and checked in Lean.

**Proof (this edition).** *The bi-derivation law.* The formula that defines $\pi_<$ is the formula for a bi-derivation in the letters, and this gives both laws at once. Let $P = k[X]$ be the polynomial ring on the letters and $q\colon P\to C_x$ the quotient map. There is exactly one $k$-bilinear map $B\colon P\times P\to C_x$ that is a derivation along $q$ in each argument and has $B(\eta,\zeta) = \pi_<(\eta,\zeta)$ on letters. For monomials $M_I = \prod\eta_{i,r}^{I_i^r}$ and $M_J$, written with $\eta_{i,r} = \delta_{x_i^{p^r}}$, the Leibniz rules give

$$
B(M_I, M_J) = \sum_{(i,r),(j,s)} I_i^r J_j^s\,q(M_I/\eta_{i,r})\,q(M_J/\eta_{j,s})\,\pi_<(\eta_{i,r},\eta_{j,s}).
$$

If all exponents are below $p$, then $q(M_I) = \delta^I_<$, and this is the definition of $\pi_<(\delta^I_<,\delta^J_<)$. Now suppose $\binom{I+J}{I}\ne 0$ in $k$. By Lucas' theorem no carry occurs when $I$ and $J$ are added in base $p$. So the exponents of $M_IM_J = M_{I+J}$ are the digits of $I+J$, all below $p$, and

$$
\pi_<(\delta^I_<\cdot\delta^J_<,\delta^K_<) = B(M_IM_J, M_K) = \delta^I_<\,B(M_J, M_K) + B(M_I, M_K)\,\delta^J_<,
$$

which is (6.2.4.1.1). The right-slot law is the same computation in the other argument.

*The other assertions.* The relations $F_\eta$, $G_{\eta,\zeta}$ form a Gröbner–Shirshov basis by [Proposition 5.2.2](#prop:dist-presentation); this is condition (a) of [Definition 6.2.4](#def:skew-poisson). Two letters $\eta,\zeta\in X_i$ commute in $\mathrm{Dist}(G)$ because $H_i$ is commutative, so $\pi_<$ vanishes on $X_i\times X_i$. By the formula it then vanishes on $C_{x_i}\times C_{x_i}$, which is internal symmetry. It is skewed by definition. It is strictly non-commutative because for $\eta\ne\zeta$ one of $\pi_<(\eta,\zeta)$ and $\pi_<(\zeta,\eta)$ is zero, so if they are equal both are. Finally, the products $\eta\zeta$ and $\zeta\eta$ in $\mathrm{Dist}(G)$ have the same leading term, so on letters $\pi_<$ lowers the degree by at least one. In each term of the formula two letters are removed and one such value is put in, so $\pi_<$ is filtered. $\square$
