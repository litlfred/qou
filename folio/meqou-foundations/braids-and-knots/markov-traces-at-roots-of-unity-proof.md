*The parameter must be in the list.* Let $\mathrm{tr}$ factor over a star representation $\rho$. For $g$ in the symmetric group $\mathfrak{S}_n$ let $T_g$ be the product of the $\sigma_i$ along a reduced word, and $\ell(g)$ its length. Let $S_n = \sum_{g \in \mathfrak{S}_n} u^{\ell(g)}\,T_g \in H_n$, and $s_m = 1 + u^2 + \dots + u^{2(m-1)} = u^{m-1} [m]$. Then
$$
  S_n\,\sigma_i = u\,S_n = \sigma_i\,S_n , \qquad S_n = S_{n-1} \bigl( 1 + u\,\sigma_{n-1} + u^2 \sigma_{n-1} \sigma_{n-2} + \dots + u^{n-1} \sigma_{n-1} \cdots \sigma_1 \bigr) . \tag{1}
$$
If we apply $*$ to the first equation, we get $\sigma_i^{-1} S_n^* = u^{-1} S_n^*$, and so $\sigma_i\,S_n^* = u\,S_n^*$. Hence
$$
  S_n S_n^* = \Bigl( \sum_g u^{2 \ell(g)} \Bigr) S_n^* = s_1 s_2 \cdots s_n\;S_n^* .
$$
For $n = e$ this is zero, as $[e] = 0$. So $\rho(S_e)\,\rho(S_e)^* = 0$. Therefore $\rho(S_e) = 0$, and $\mathrm{tr}(S_e) = 0$.

On the other hand we can compute $\mathrm{tr}(S_n)$. Let $h = \sigma_{n-2} \cdots \sigma_{n-l}$ with $l - 1$ factors. Then
$$
  \mathrm{tr}(S_{n-1}\,\sigma_{n-1}\,h) = \mathrm{tr}(h\,S_{n-1}\,\sigma_{n-1}) = z\,\mathrm{tr}(h\,S_{n-1}) = z\,u^{l-1}\,\mathrm{tr}(S_{n-1}) .
$$
With (1) this gives $\mathrm{tr}(S_n) = \bigl( 1 + \sum_{l=1}^{n-1} u^{2l-1} z \bigr) \mathrm{tr}(S_{n-1}) = (1 + u\,z\,s_{n-1})\,\mathrm{tr}(S_{n-1})$. Hence
$$
  0 = \mathrm{tr}(S_e) = \prod_{m=1}^{e-1} (1 + u\,z\,s_m) = \prod_{m=1}^{e-1} (1 + u^m [m]\,z) .
$$
So $z = -u^{-m}/[m]$ for some $m$ with $1 \le m \le e - 1$. Put $k = e - m$. Then $-u^{-m} = u^{k}$ and $[m] = [k]$, so $z = u^k/[k]$. Since $u\,[k] - u^k = [k-1]$, we get $\eta = (u - z)/[2] = [k-1]/([2]\,[k])$.

*The representation.* For a path and two steps as in the statement, with $r \ne t$, we have $d = y_t - y_r$, and $0 < |d| < e$ because $y \in \mathcal{A}$. For $r = t$ we have $d = 1$. For the exchanged path the number is $-d$. From $[d+1] + [d-1] = [2]\,[d]$ we get $a_d + a_{-d} = 1$. So on the span of $w$ and $w'$ the operator $\pi(p_i)$ is the matrix
$$
  \begin{pmatrix} a_{-d} & s_d \\ s_d & a_d \end{pmatrix} ,
$$
which is symmetric with trace $1$ and determinant $0$, a projection. Let $\epsilon_r$ be the unit vectors. If the exchanged path leaves $\mathcal{A}$, then $y + \epsilon_t \notin \mathcal{A}$, so $y_t + 1$ is equal to $y_j$ or to $y_j + e$ for some $j$. Since $y + \epsilon_r + \epsilon_t \in \mathcal{A}$, this $j$ is $r$. So $d = -1$ or $d = e - 1$. In these cases, and for $r = t$, we have $s_d = 0$, and $a_{-d}$ is $1$ in the first two cases and $0$ for $r = t$. So $\pi(p_i)$ is a projection also there. The $s_d$ are real since $[|d| \pm 1] \ge 0$.

Operators for pairs of steps without a common step commute. The braid relation is the same as
$$
  p_i\,p_{i+1}\,p_i - [2]^{-2} p_i = p_{i+1}\,p_i\,p_{i+1} - [2]^{-2} p_{i+1} .
$$
It concerns three steps $i$, $i+1$, $i+2$. Let $c_1, c_2, c_3$ be the values of the coordinate that is raised, before each of the three steps. The number $d$ for two neighbouring steps is the difference of two of them. All differences are non-zero and smaller than $e$ in absolute value. For neighbouring steps we have seen this. For $c_3 - c_1$ it is clear if the three coordinates are different. If the first and the third coordinate are equal, the difference is $1$ or $2$, and $e \ge 3$. If the middle coordinate is equal to the first, $c_3 - c_1$ is a difference of two coordinates of $y$. If it is equal to the third, it is a difference of two coordinates of the point after step $i+2$. So on the formal span of the six orders of $(c_1, c_2, c_3)$ the formula for $\pi(p_i)$ and $\pi(p_{i+1})$ makes sense, with the second term for every exchange. There the relation is the identity of rational functions which gives the seminormal representations of the Hecke algebra \cite[Theorem 2.2]{wenzl1988}. An exchange that leads from a path to an order that is not a path has $s_d = 0$, as we have seen. So the span of the paths is invariant, and the relation holds on it.

So $\pi$ is a representation, and $\pi(\sigma_i) = u - [2]\,\pi(p_i)$ is unitary, with $\pi(\sigma_i)^* = u^{-1} - [2]\,\pi(p_i) = \pi(\sigma_i^{-1})$. So $\pi$ is a star representation. Let $A_n = \pi(H_n)$; that $A_n \subseteq A_{n+1}$ is shown below.

*An identity.* Let $y \in \mathbb{Z}^k$ with $[y_r - y_t] \ne 0$ for $r \ne t$. Then
$$
  \sum_{r=1}^{k} \prod_{t \ne r} \frac{[y_r - y_t + 1]}{[y_r - y_t]} = [k] . \tag{2}
$$
To prove it, let $\xi_r = u^{2 y_r}$. The product is $\prod_{t \ne r} (u\,\xi_r - u^{-1} \xi_t)/(\xi_r - \xi_t)$. This is the residue at $\zeta = \xi_r$ of
$$
  \frac{1}{(u - u^{-1})\,\zeta} \prod_{t=1}^{k} \frac{u\,\zeta - u^{-1} \xi_t}{\zeta - \xi_t} .
$$
The residue at $0$ is $u^{-k}/(u - u^{-1})$, and the one at infinity is $-u^k/(u - u^{-1})$. The sum of all residues is zero.

*The trace.* Define $\mathrm{tr}$ by the formula in part 2, and let $D(y) = \prod_{r < t} [y_r - y_t]$. Then $D(y) > 0$ for $y \in \mathcal{A}$, and $W(w) = [k]^{-n} D(y)/D(o) > 0$ for a path $w$ with the end $y$. The operators $\pi(p_i)$ do not change the end of a path, and $W(w)$ depends only on the end. So $\mathrm{tr}$ is a combination of the traces on the spaces of paths with a fixed end, and $\mathrm{tr}(x y) = \mathrm{tr}(y x)$. Also $\mathrm{tr}(1) = 1$ for $n = 0$.

Let $x \in H_n$ and let $w \in P_n$ have the end $y$. Write $w r$ for the path $w$ followed by a step in the coordinate $r$. We have $D(y + \epsilon_r)/D(y) = \prod_{t \ne r} [y_r - y_t + 1]/[y_r - y_t]$. If $y + \epsilon_r \notin \mathcal{A}$, then one difference is $0$ or $e$ and this is zero. So (2) gives $\sum_r W(w r) = W(w)$, the sum over the $r$ for which $w r$ is a path. Since $x$ acts on $w r$ by its action on $w$, the traces on $H_n$ and $H_{n+1}$ are compatible. If $\pi(x) = 0$ on $V_n$, then also on $V_{n+1}$, so there is a homomorphism $A_n \to A_{n+1}$. Every path in $P_n$ has a continuation, since $W(w) > 0$. So the converse holds too, and the homomorphism is injective.

For the Markov property let $n \ge 1$, and let $c$ be the coordinate of the last step of $w$. The operator $\pi(p_n)$ exchanges the steps $n$ and $n+1$, and $\pi(x)$ does not change step $n+1$. So only the diagonal part of $\pi(p_n)$ contributes, and
$$
  \mathrm{tr}(x\,p_n) = \sum_{w \in P_n} \langle w, \pi(x)\,w \rangle \sum_r W(w r)\,a_{-d(r)} , \qquad d(r) = y_r - y_c + 1 .
$$
For $r = c$ we have $d = 1$ and $a_{-1} = 0$. For $r \ne c$ we have $a_{-d} = [y_r - y_c]/([2]\,[y_r - y_c + 1])$. This cancels the factor with $t = c$ in $D(y + \epsilon_r)/D(y)$. So the inner sum is
$$
  \frac{W(w)}{[2]\,[k]} \sum_{r \ne c} \prod_{t \ne r, c} \frac{[y_r - y_t + 1]}{[y_r - y_t]} = \frac{[k-1]}{[2]\,[k]}\,W(w) ,
$$
by (2) for the $k - 1$ numbers $y_r$, $r \ne c$. (For $k = 1$ both sides are $0$.) Here we can include the $r$ for which $w r$ is not a path. Then $[y_r - y_t + 1] = 0$ for some $t$, and $t \ne c$: the point $y - \epsilon_c$ is in $\mathcal{A}$, so $y_r - y_c + 1$ is neither $0$ nor $e$. Hence $\mathrm{tr}(x\,p_n) = \eta\,\mathrm{tr}(x)$.

*Positivity.* As $\pi$ is a star representation,
$$
  \mathrm{tr}(x x^*) = \sum_{w, v \in P_n} W(w)\,\bigl| \langle w, \pi(x)\,v \rangle \bigr|^2 .
$$
All $W(w)$ are positive. So this is $\ge 0$, and it is zero only if $\pi(x) = 0$. If $\pi(x) = 0$ then $\mathrm{tr}(x) = 0$ by the definition, so the trace factors over $\pi$. This proves parts 2 and 3, and the other half of part 1.

*Part 4.* If $\eta$ is in the list, then the trace is the one in part 2, because there is only one for each $\eta$, and part 3 applies. For the other half let $\mathrm{tr}$ be a positive Markov trace. The form $(x, y) = \mathrm{tr}(x y^*)$ on $H_n$ is then positive semidefinite, and $|(x, y)|^2 \le (x, x)(y, y)$. Let $N_n$ be the set of the $x \in H_n$ with $(x, x) = 0$, which is the set of the $x$ with $(x, y) = 0$ for all $y$. Since $(b x, y) = \mathrm{tr}(x y^* b) = (x, b^* y)$ and $(x b, y) = (x, y b^*)$ for $b \in H_n$, it is a two-sided ideal. It is closed under $*$, because $\mathrm{tr}(x^* x) = \mathrm{tr}(x x^*)$, and $N_{n+1} \cap H_n = N_n$. Let $A_n = H_n / N_n$. If $x x^* \in N_n$, then $(x, x) = (x x^*, 1) = 0$, so $x \in N_n$. So the maps $H_n \to A_n$ are a star representation. For $x \in N_n$ we have $\mathrm{tr}(x) = (x, 1) = 0$, and $\mathrm{tr}$ factors over it. Now part 1 applies. $\blacksquare$
