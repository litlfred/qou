We use the relations of the Hecke algebra, which [acts by the crossings](#prop:quantum-schur-weyl-duality): $\sigma_k \sigma_l = \sigma_l \sigma_k$ for $|k - l| \ge 2$, $\sigma_k \sigma_{k+1} \sigma_k = \sigma_{k+1} \sigma_k \sigma_{k+1}$, and $(\sigma_k - q)(\sigma_k + q^{-1}) = 0$. So $\sigma_k$ has the inverse $\sigma_k^{-1} = \sigma_k - (q - q^{-1})$, and the $\sigma_k^{-1}$ satisfy the first two relations too. If $b_k < b_{k+1}$, then $e_{s_k b} = \sigma_k^{-1} e_b$.

**Step 1: eigenvectors.** *Let $v = \sum_c f(c)\,e_c$. Then $\sigma_k v = q v$ if and only if $f(c) = q\,f(s_k c)$ for every word $c$ with $c_k < c_{k+1}$.* The words $c$ with $c_k = c_{k+1}$ give no condition. For $c_k < c_{k+1}$ the coefficients of $e_c$ and $e_{s_k c}$ in $\sigma_k v$ are $(q - q^{-1}) f(c) + f(s_k c)$ and $f(c)$. They are $q f(c)$ and $q f(s_k c)$ if and only if $f(c) = q f(s_k c)$.

**Step 2: uniqueness.** *Let $X \in S_q(N, n)$, and suppose that the coefficient of $e_c$ in $X e_u$ is zero for all $(u, c) \in \mathcal{P}$. Then $X = 0$.* Let $u$ be weakly increasing. If $u_k = u_{k+1}$, then $\sigma_k X e_u = X \sigma_k e_u = q X e_u$. By step 1 the coefficient of $e_c$ in $X e_u$, for $c_k < c_{k+1}$, is $q$ times the one of $e_{s_k c}$. If $c$ does not decrease weakly on the blocks of $u$, there is a $k$ with $u_k = u_{k+1}$ and $c_k < c_{k+1}$. Then $s_k c$ has one ascending pair less inside the blocks, because the exchange of two neighbours changes the order of no other pair. By induction on their number, all coefficients of $X e_u$ are zero. Every word $b$ comes from a weakly increasing word by exchanges $b' \mapsto s_k b'$ with $b'_k < b'_{k+1}$, and $X e_{s_k b'} = \sigma_k^{-1} X e_{b'}$. So $X = 0$.

**Step 3: the vectors.** Let $(u, c) \in \mathcal{P}$ and $v_{u, c} = \sum_{c' \in [u, c]} q^{\,\mathrm{asc}(c')}\,e_{c'}$. *If $u_k = u_{k+1}$, then $\sigma_k v_{u, c} = q\,v_{u, c}$.* The set $[u, c]$ is closed under $s_k$. If $c'_k < c'_{k+1}$, then $\mathrm{asc}(c') = \mathrm{asc}(s_k c') + 1$: the exchange of two neighbours changes the order of no other pair. So step 1 applies. *The only word in $[u, c]$ that decreases weakly on the blocks of $u$ is $c$, and $\mathrm{asc}(c) = 0$.*

**Step 4: extension.** *For each weakly increasing $u$ let $v_u \in V^{\otimes n}$ be a vector with $\sigma_k v_u = q v_u$ for all $k$ with $u_k = u_{k+1}$. Then there is an $X \in S_q(N, n)$ with $X e_u = v_u$ for all these $u$.*

Let $\tau_k = \sigma_k^{-1}$. We choose vectors $x_b$ by induction on the number of inversions of $b$, that is the number of pairs $k < l$ with $b_k > b_l$. If $b$ has none, let $x_b = v_b$. If not, we choose a $k$ with $b_k > b_{k+1}$, and $x_b = \tau_k\,x_{s_k b}$. The word $s_k b$ has one inversion less. We claim, for all $b$ and $l$:
$$
  \text{(i) if } b_l > b_{l+1} , \text{ then } x_b = \tau_l\,x_{s_l b} ; \qquad
  \text{(ii) if } b_l = b_{l+1} , \text{ then } \tau_l\,x_b = q^{-1} x_b .
$$
We use induction on the number of inversions. If $b$ has none, (i) is empty, and (ii) is the assumption on $v_b$. Let $k$ be the chosen place. For $l = k$ there is nothing to show.

*Let $|k - l| \ge 2$.* For (i), by induction $x_b = \tau_k\,x_{s_k b} = \tau_k \tau_l\,x_{s_l s_k b}$ and $\tau_l\,x_{s_l b} = \tau_l \tau_k\,x_{s_k s_l b}$. These are equal. For (ii), $\tau_l\,x_b = \tau_k \tau_l\,x_{s_k b} = q^{-1} \tau_k\,x_{s_k b} = q^{-1} x_b$.

*Let $l = k - 1$ or $l = k + 1$.* For (i) the three letters of $b$ at the places of $k$ and $l$ are strictly decreasing. By induction, used twice on each side,
$$
  x_b = \tau_k\,x_{s_k b} = \tau_k \tau_l \tau_k\,x_{s_k s_l s_k b} , \qquad \tau_l\,x_{s_l b} = \tau_l \tau_k \tau_l\,x_{s_l s_k s_l b} ,
$$
and these are equal by the braid relation. For (ii), $b_l = b_{l+1}$ and $b_k > b_{k+1}$. So the three letters are $y, y, z$ with $y > z$ if $l = k - 1$, and $z, y, y$ with $z > y$ if $l = k + 1$. In both cases $(s_k b)_l > (s_k b)_{l+1}$, so $x_b = \tau_k \tau_l\,x_{b'}$ with $b' = s_l s_k b$. The word $b'$ has equal letters at the places $k$ and $k + 1$. So by induction
$$
  \tau_l\,x_b = \tau_l \tau_k \tau_l\,x_{b'} = \tau_k \tau_l \tau_k\,x_{b'} = q^{-1} \tau_k \tau_l\,x_{b'} = q^{-1} x_b .
$$

Now let $X e_b = x_b$. If $b_k < b_{k+1}$, then (i) for $s_k b$ gives $x_{s_k b} = \tau_k x_b$, and $X \sigma_k e_b = \tau_k x_b + (q - q^{-1})\,x_b = \sigma_k x_b$. If $b_k = b_{k+1}$, then $X \sigma_k e_b = q x_b = \sigma_k x_b$ by (ii). If $b_k > b_{k+1}$, then $X \sigma_k e_b = x_{s_k b} = \sigma_k x_b$ by (i). So $X$ commutes with all $\sigma_k$.

**Step 5: the basis.** Let $(u, c) \in \mathcal{P}$. By steps 3 and 4, with $v_u = v_{u, c}$ and $v_{u'} = 0$ for $u' \ne u$, there is an operator $X_{u, c}$ with the coefficients in the statement. By step 2 it is the only one. Let $X \in S_q(N, n)$, and let $g(u, c)$ be the coefficient of $e_c$ in $X e_u$. By step 2, $X = \sum_{(u, c) \in \mathcal{P}} g(u, c)\,X_{u, c}$. If such a sum is zero, then all its coefficients $g(u, c)$ are zero. So the $X_{u, c}$ are a basis. The rule for $X_{u, c}\,e_{s_k b}$ holds because $X_{u, c}$ commutes with $\sigma_k^{-1}$.

*The number of pairs.* A pair $(u, c)$ gives the $n$ cells $(u_k, c_k)$ of a square of $N \times N$ cells. In the order where $(i, j)$ comes before $(i', j')$ if $i < i'$, or if $i = i'$ and $j > j'$, they form a weakly increasing sequence. So $\mathcal{P}$ is in bijection with the multisets of $n$ cells out of $N^2$, and there are $\binom{N^2 + n - 1}{n}$ of these.

*Change of the ring.* Let $\varphi : R \to R'$ be a homomorphism. It maps the coefficients of the crossings over $R$ to those of the crossings over $R'$ for the unit $\varphi(q)$. Apply $\varphi$ to all coefficients of $X_{u, c}$. The new operator commutes with the crossings over $R'$, and it has the coefficients $1$ and $0$ of the statement. By step 2 it is the operator $X_{u, c}$ for $(R', \varphi(q))$. For $\mathbb{Z}[t, t^{-1}] \to R$, $t \mapsto q$, this is the last sentence of the statement. $\blacksquare$
