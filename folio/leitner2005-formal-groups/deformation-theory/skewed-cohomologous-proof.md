We leave it to the reader to check, whenever $2$ is invertible, the difference of $\pi_<$ and $\frac12\{\ ,\ \}$ is given by the co-boundary $\delta_\cdot\varphi$ for $\varphi \colon A \to A$ given as follows:

```tex
\[
\varphi(x^I) := \begin{cases} 0 & I = \epsilon_i,\\[2pt]
-\tfrac12\displaystyle\sum_{1\le i_1<i_2\le n} I_{i_1}I_{i_2}\, x^{I-\epsilon_{i_1}-\epsilon_{i_2}}\cdot[x_{i_1}, x_{i_2}] & \text{otherwise.}\end{cases}
\]
```

> **Erratum E2.8.** Gap: the check is left to the reader. The editor's check: $D := \pi_< - \frac12\{\ ,\ \}$ is a bi-derivation with $D(x_i, x_j) = -\frac12[x_{\min(i,j)}, x_{\max(i,j)}]$ for $i\ne j$ and $D(x_i,x_i) = 0$, so $D$ is symmetric, $D(a,b) = \sum_{i,j} d_{ij}\,\partial_i a\,\partial_j b$ with $d_{ij} = D(x_i,x_j)$. For $\varphi = \frac12\sum_{i,j} d_{ij}\partial_i\partial_j$ one has $\varphi(ab) = a\varphi(b) + \varphi(a)b + D(a,b)$, hence $\delta_\cdot\varphi = -D = \frac12\{\ ,\ \} - \pi_<$ with the sign convention of [Remark 2.1.3](#rem:hochschild), and $\varphi$ is exactly the map displayed above. So the claim holds, with "the difference" read as $\frac12\{\ ,\ \} - \pi_<$. Also, $\varphi$ is a map $S\mathfrak{g} \to S\mathfrak{g}$ (the thesis writes $A \to A$), and "$\mathbb{Q}$-algebra" in the statement can be weakened to "$2$ invertible", as the proof says.

**Proof (this edition, erratum E2.8).** Only two facts are used: $2$ is invertible in $k$, and the bracket is alternating, $[x_\alpha,x_\alpha]=0$ and $[x_\beta,x_\alpha]=-[x_\alpha,x_\beta]$. Write $\partial_\alpha$ for $\partial/\partial x_\alpha$ on $S\mathfrak{g}=k[x_1,\dots,x_n]$, and regard each $[x_\alpha,x_\beta]\in\mathfrak{g}$ as a linear element of $S\mathfrak{g}$. In this notation $\pi_<(a,b)=\sum_{\beta<\alpha}\partial_\alpha a\,\partial_\beta b\,[x_\alpha,x_\beta]$ and $\{a,b\}=\sum_{\alpha,\beta}\partial_\alpha a\,\partial_\beta b\,[x_\alpha,x_\beta]$.

*Step 1: the difference is a symmetric second-order form.* Put
$$
d_{\alpha\beta}:=\begin{cases}\tfrac12[x_\alpha,x_\beta] & \beta<\alpha,\\ \tfrac12[x_\beta,x_\alpha] & \alpha<\beta,\\ 0 & \alpha=\beta.\end{cases}
$$
Then $d_{\alpha\beta}=d_{\beta\alpha}$. Compare the $(\alpha,\beta)$ terms of $\pi_<-\frac12\{\ ,\ \}$. For $\beta<\alpha$ the coefficient of $\partial_\alpha a\,\partial_\beta b$ is $[x_\alpha,x_\beta]-\frac12[x_\alpha,x_\beta]=d_{\alpha\beta}$. For $\alpha<\beta$ it is $-\frac12[x_\alpha,x_\beta]=\frac12[x_\beta,x_\alpha]=d_{\alpha\beta}$. For $\alpha=\beta$ it is $-\frac12[x_\alpha,x_\alpha]=0$. So
$$
D(a,b):=\pi_<(a,b)-\tfrac12\{a,b\}=\sum_{\alpha,\beta}d_{\alpha\beta}\,\partial_\alpha a\,\partial_\beta b .
$$

*Step 2: the cochain.* Define the $k$-linear map $\varphi\colon S\mathfrak{g}\to S\mathfrak{g}$, $\varphi(a):=\frac12\sum_{\alpha,\beta}d_{\alpha\beta}\,\partial_\alpha\partial_\beta a$. By the Leibniz rule applied twice,
$$
\partial_\alpha\partial_\beta(ab)=a\,\partial_\alpha\partial_\beta b+\partial_\alpha a\,\partial_\beta b+\partial_\beta a\,\partial_\alpha b+b\,\partial_\alpha\partial_\beta a .
$$
Multiply by $\frac12 d_{\alpha\beta}$ and sum. The two middle terms give $\frac12\sum d_{\alpha\beta}(\partial_\alpha a\,\partial_\beta b+\partial_\beta a\,\partial_\alpha b)$, and after exchanging the names $\alpha,\beta$ in the second sum and using $d_{\beta\alpha}=d_{\alpha\beta}$ this is $\sum d_{\alpha\beta}\,\partial_\alpha a\,\partial_\beta b=D(a,b)$. Hence
$$
\varphi(ab)=a\,\varphi(b)+\varphi(a)\,b+D(a,b).
$$

*Step 3: the coboundary.* With the convention of [Remark 2.1.3](#rem:hochschild), $(\delta_\cdot\varphi)(a,b)=a\varphi(b)-\varphi(ab)+\varphi(a)b$. Step 2 gives $\delta_\cdot\varphi=-D$, that is,
$$
\pi_<-\tfrac12\{\ ,\ \}=-\delta_\cdot\varphi ,
$$
so $\pi_<$ and $\frac12\{\ ,\ \}$ are cohomologous.

*Step 4: the thesis's formula.* On a monomial, $\partial_\alpha\partial_\beta x^I=I_\alpha I_\beta\,x^{I-\epsilon_\alpha-\epsilon_\beta}$ for $\alpha\ne\beta$, and the diagonal terms carry $d_{\alpha\alpha}=0$. The terms $(\alpha,\beta)$ and $(\beta,\alpha)$ are equal, so
$$
\varphi(x^I)=\sum_{i_1<i_2}d_{i_1i_2}\,I_{i_1}I_{i_2}\,x^{I-\epsilon_{i_1}-\epsilon_{i_2}}=-\tfrac12\sum_{i_1<i_2}I_{i_1}I_{i_2}\,x^{I-\epsilon_{i_1}-\epsilon_{i_2}}\,[x_{i_1},x_{i_2}],
$$
which is the map displayed above (it vanishes when $|I|\le1$, in particular at $I=\epsilon_i$). This is the argument of the Lean proof `PoissonAlgebra.skewedBracket_cohomologous`: `skewedDefect` is $d$, `skewedCochain` is $\varphi$, and `skewedBracket_sub_half_kksBracket` is Step 1. $\square$
