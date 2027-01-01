The Jucys--Murphy elements are built by conjugation, $L_1 = 1$ and $L_{k+1} = \sigma_k L_k \sigma_k$, so the claim is an induction on $k$: if $L_k$ is diagonal on the seminormal basis with entries $q^{2\,c_T(k)}$, where $c_T(k)$ is the content of the box of $T$ holding $k$, then conjugating by the matrix of $\sigma_k$ must again give a diagonal matrix, now with entries $q^{2\,c_T(k+1)}$. Whether that happens depends on one rational identity in the seminormal parameters, and the proof below shows the identity holds. The seminormal form is Hoefsmit's, as stated in Ram's Theorem 3.22 \cite{ram1997}; the diagonal action of the Jucys--Murphy elements with content eigenvalues is standard \cite[Ch.~3, §3]{mathas1999}, and it is proved here for the seminormal form used in this chapter. Throughout, $q \neq 0$ is not a root of unity and the Hecke generators satisfy $\sigma^2 = (q - q^{-1})\sigma + 1$ ([Hecke algebra from braiding](#meqou-foundations:rem:hecke-algebra-from-braiding)).

**The seminormal form.** For a standard tableau $T$ let $d = c_T(k+1) - c_T(k)$ be the *axial distance* from $k$ to $k+1$, and put
$$
a(d) = \frac{q - q^{-1}}{1 - q^{-2d}} .
$$
The generator $\sigma_k$ sends $v_T$ to $a(d)\,v_T$ plus a multiple of $v_{s_kT}$, where $s_kT$ is $T$ with $k$ and $k+1$ exchanged. That second term appears only when $s_kT$ is again standard, that is, when $k$ and $k+1$ are in different rows and different columns. Its coefficient $b(d)$ is $1 + a(d)a(-d)$ when $d<0$ and $1$ when $d>0$, so in either case $b(d)\,b(-d) = 1 + a(d)a(-d)$. Two facts make $a(d)$ well defined. First, $d \neq 0$: if $k$ and $k+1$ were on one diagonal, at $(i,j)$ and $(i+m,j+m)$ with $m \ge 1$ (or the other way round), the box $(i+1,j)$ would lie in the diagram, and in a standard tableau its entry would sit strictly between $k$ and $k+1$. Second, because $q$ is not a root of unity, $q^{2d} \neq 1$.

**Base case.** In every standard tableau the value $1$ sits in the corner $(1,1)$, whose content is $0$. So the claimed matrix for $L_1$ is the identity, which is the matrix of $L_1 = 1$.

**Inductive step, two-tableau case.** Write $c = c_T(k)$. Then $c_T(k+1) = c + d$. Exchanging $k$ and $k+1$ swaps their boxes, so $s_kT$ has axial distance $-d$ and $c_{s_kT}(k) = c + d$. Each column of $\sigma_k$'s matrix is supported on $\{T, s_kT\}$, so $\sigma_k L_k \sigma_k$ restricted to this pair is a product of $2\times 2$ matrices. Its off-diagonal entry is $b(d)$ times
$$
a(d)\,q^{2c} + a(-d)\,q^{2(c+d)} = (q-q^{-1})\,q^{2c}\Big(\frac{1}{1-x^{-1}} + \frac{x}{1-x}\Big), \qquad x = q^{2d}.
$$
Since $\frac{1}{1-x^{-1}} = \frac{x}{x-1}$, the bracket is zero. This cancellation is the reason the induction works. Its diagonal entry at $T$ is
$$
a(d)^2 q^{2c} + b(-d)b(d)\,q^{2(c+d)} = a(d)\big(a(d)q^{2c} + a(-d)q^{2(c+d)}\big) + q^{2(c+d)} = q^{2(c+d)},
$$
which uses $b(d)b(-d) = 1 + a(d)a(-d)$ and then the same cancellation. So the diagonal entry is $q^{2c_T(k+1)}$, as claimed. The entry at $s_kT$ follows by the same computation with the roles of the two tableaux exchanged.

**Inductive step, one-tableau case.** If $k$ and $k+1$ share a row, then $d = 1$; if they share a column, then $d = -1$. In either case $\sigma_k$ acts on $v_T$ by the scalar $a(1) = q$ or $a(-1) = -q^{-1}$. Then $\sigma_k L_k \sigma_k$ acts by $a(d)^2 q^{2c} = q^{2d}q^{2c} = q^{2(c+d)}$. Again this is $q^{2c_T(k+1)}$.

All entries of $\sigma_k L_k \sigma_k$ outside these pairs vanish, because both factors vanish there. So $L_{k+1}$ is diagonal with entries $q^{2c_T(k+1)}$, which completes the induction. Read at the basis vector $v_T$, this says $L_k v_T = q^{2c}v_T$ with $c$ the content of the box holding $k$.

The eigenvalue is computed from the order in which $T$ fills the diagram, that is, from the chain of shapes holding $1,\dots,k$. It is a property of the restriction to $V^{\otimes k}$ along the growth of $T$. It is not a weight of $V_\lambda$. ∎
