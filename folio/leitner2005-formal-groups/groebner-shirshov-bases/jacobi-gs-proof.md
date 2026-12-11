We note that by [Remark 3.1.4](#rem:free-algebras) if $k$ is not a field then $g_{\alpha,\beta}$ is unital Gröbner–Shirshov as $\mathrm{LC}(g_{\alpha,\beta}) = 1$. By [Buchberger's Theorem](#thm:buchberger-criterion), $G$ is a Gröbner–Shirshov basis if and only if the S-polynomials vanish. We see that we only need to ensure the vanishing of the following S polynomial, for $k > j > i$:

```tex
\[
\begin{aligned}
S &= x_k g_{j,i} - g_{k,j} x_i\\
&= -x_kx_ix_j - x_k[x_j,x_i] + x_jx_kx_i + [x_k,x_j]x_i\\
&= -(x_ix_k + [x_k,x_i])x_k - x_k[x_j,x_i] + x_j(x_ix_k + [x_k,x_i]) + [x_k,x_j]x_i\\
&= -x_i(x_jx_k + [x_k,x_j]) - [x_k,x_i]x_j - x_k[x_j,x_i] + (x_ix_j + [x_j,x_i])x_k + x_j[x_k,x_i] + [x_k,x_j]x_i\\
&= [[x_k,x_j],x_i] + [x_j,[x_k,x_i]] + [[x_j,x_i],x_k]\\
&= [[x_k,x_j],x_i] + [[x_i,x_k],x_j] + [[x_j,x_i],x_k] \overset{\mathrm{REQ}}{=} 0
\end{aligned}
\]
```

which is the Jacobi identity. $\square$

> **Erratum E3.6.** In the third line the first term is printed $-(x_ix_k + [x_k,x_i])x_k$; it is $-(x_ix_k + [x_k,x_i])x_j$, from $-x_kx_ix_j$ by one reduction. "the S-polynomials vanish" means "have zero remainder" (Theorem 3.1.3); the equalities are modulo reductions by $G$, the last step using that for $y\in\mathfrak{g}$, $yx_i - x_iy$ reduces to $[y, x_i]\in\mathfrak{g}$. The editor checked the remaining lines.

> **Erratum E3.7.** Gap: the "only if" direction is left implicit. It holds because the remainder is the Jacobiator, an element of $\mathfrak{g}$, and elements of degree $\le 1$ are already in normal form, so a nonzero Jacobiator is a nonzero remainder.
