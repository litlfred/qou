Call a pair of adjacent letters $x_\alpha x_\beta$ with $\alpha > \beta$ in a word a *descent*. It is the leading word of $g_{\alpha,\beta}$, whose leading coefficient is $1$. The elements $xy - yx - [x,y]$ are bilinear in $x, y$ and vanish for $x = y$, so $G$ generates $J$. Hence $G$ is a Gröbner–Shirshov basis for $J$ exactly when the leading word of every nonzero element of $J$ contains a descent. The argument below treats finite and infinite bases together.

**A Gröbner–Shirshov basis forces the Jacobi identity.** In any associative algebra the commutator satisfies the Jacobi identity. Modulo $J$ the bracket of $\mathfrak{g}$ is the commutator, so the Jacobi sum

$$
j = [[x_\alpha,x_\beta],x_\gamma] + [[x_\beta,x_\gamma],x_\alpha] + [[x_\gamma,x_\alpha],x_\beta]
$$

lies in $J$. It also lies in $\mathfrak{g}$, so its words have one letter and none contains a descent. Hence $j = 0$. The Jacobi sum is trilinear, so it vanishes on all of $\mathfrak{g}$.

**The Jacobi identity gives a normal form.** Rewrite a word at a descent by

$$
u\,x_\alpha x_\beta\,v \;\longrightarrow\; u\,x_\beta x_\alpha\,v + u\,[x_\alpha,x_\beta]\,v .
$$

The words of the last term are shorter, and the first word has the same length and one inversion fewer. So rewriting stops, at a combination of non-decreasing words. Let $\mathrm{nf}(w)$ be the result of always rewriting the first descent, extended linearly to $T\mathfrak{g}$.

*Claim: any descent may be used*, that is $\mathrm{nf}(u\,g_{\alpha,\beta}\,v) = 0$ for all words $u, v$ and all $\alpha > \beta$. We use induction on the length of $u x_\alpha x_\beta v$, and for a given length on the number of inversions. For shorter words the claim also holds with $\alpha\le\beta$, because $g_{\beta,\alpha} = -g_{\alpha,\beta}$ and $g_{\alpha,\alpha} = 0$ by skew-symmetry. Compare the given descent with the first one.

- *They do not overlap.* Rewriting one leaves the other in place. The words produced are shorter or have fewer inversions, so by induction the other descent may be rewritten in them. Both orders then give the same sum of four terms.
- *They overlap*, in $u\,x_kx_jx_i\,v$ with $k > j > i$. Rewriting $x_kx_j$ first leads through $x_jx_kx_i$ and $x_jx_ix_k$ to $x_ix_jx_k$; rewriting $x_jx_i$ first leads through $x_kx_ix_j$ and $x_ix_kx_j$ to the same word. By induction every step is allowed. The bracket terms collected on the way differ by commutators of the form $yx - xy$ with $y\in\mathfrak{g}$, which by induction may be replaced by $[y,x]$. The difference is the Jacobi sum of $x_k, x_j, x_i$ placed between $u$ and $v$, which is zero. The computation is displayed below.

**The normal form gives a Gröbner–Shirshov basis.** By the claim $\mathrm{nf}$ vanishes on $J$. Let $f\in J$ be nonzero with leading word $w$, and suppose $w$ contains no descent. Then $\mathrm{nf}(w) = w$. Every other word $w'$ of $f$ is smaller than $w$, and $\mathrm{nf}(w')$ involves only words at most $w'$, because each rewriting step lowers the word in the graded lexicographic order. So the coefficient of $w$ in $\mathrm{nf}(f)$ is its coefficient in $f$, which is not zero, contradicting $\mathrm{nf}(f) = 0$. Hence $w$ contains a descent. $\square$

**The thesis's computation.** We note that by [Remark 3.1.4](#rem:free-algebras) if $k$ is not a field then $g_{\alpha,\beta}$ is unital Gröbner–Shirshov as $\mathrm{LC}(g_{\alpha,\beta}) = 1$. By [Buchberger's Theorem](#thm:buchberger-criterion), $G$ is a Gröbner–Shirshov basis if and only if the S-polynomials vanish. We see that we only need to ensure the vanishing of the following S polynomial, for $k > j > i$:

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

which is the Jacobi identity.

> **Erratum E3.6.** In the third line the first term is printed $-(x_ix_k + [x_k,x_i])x_k$; it is $-(x_ix_k + [x_k,x_i])x_j$, from $-x_kx_ix_j$ by one reduction. "the S-polynomials vanish" means "have zero remainder" (Theorem 3.1.3); the equalities are modulo reductions by $G$, the last step using that for $y\in\mathfrak{g}$, $yx_i - x_iy$ reduces to $[y, x_i]\in\mathfrak{g}$. The editor checked the remaining lines.

> **Erratum E3.7.** Gap: the "only if" direction is left implicit. It is proved above; in terms of S-polynomials, it holds because the remainder is the Jacobiator, an element of $\mathfrak{g}$, and elements of degree $\le 1$ are already in normal form, so a nonzero Jacobiator is a nonzero remainder.
