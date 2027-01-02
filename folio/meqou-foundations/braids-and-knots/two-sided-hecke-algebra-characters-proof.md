*Part 1.* It is enough to show that a linear map $\chi$ with $\chi(xy) = \chi(yx)$ that is zero on all $T_{a,b}$ is zero. We use induction on $\min(m, n)$.

Let $H_0$ be the image of $H_m(t) \otimes H_n(t)$ in $H$, that is the span of the products of a word in the $g_i$ and one in the $g^*_j$. We claim that
$$
  H = H_0 + H e H , \tag{1}
$$
where $HeH$ is the span of the $x e y$. Indeed, a word in the generators contains $e$ or is in $H_0$.

On $H_0$ the map $\chi$ gives a trace function in each of the two arguments. By the theorem of Geck and Pfeiffer \cite{geckpfeiffer2000}, a trace function on $H_m(t)$, over any commutative ring, is determined by its values on the products of the $g_i$ inside consecutive blocks. The same is true with the $g_i^{-1}$ in place of the $g_i$, because the elements $-t\,g_i^{-1}$ satisfy the relations of the $g_i$. So $\chi = 0$ on $H_0$, since $\chi$ is zero on the $T_{a,b}$ with $h = 0$.

Let $m, n \ge 1$. We need a homomorphism $\iota : H^d_{m-1,n-1}(t) \to H$ with $g_i \mapsto g_i$, $g^*_j \mapsto g^*_{j+1}$, and with $e \mapsto e_2$ if $m, n \ge 2$, whose image commutes with $e$.

*The homomorphism $\iota$.* Only the relations with $e_2$ have to be checked. Write $p = g_{m-1}$, $p' = g_{m-2}$, $s = g^*_1$, $s' = g^*_2$, so $e_2 = p s^{-1} e\,s p^{-1}$ and $y = e\,p^{-1} s\,e$. The quadratic relations and $e p e = e s e = t^d e$, $e^2 = [d]_t e$ show that also $e\,p s^{-1} e = y$; the multiples of $e$ cancel. Since $y p = y s$ and $p y = s y$, we get
$$
  e\,e_2 = y\,s p^{-1} = y = p s^{-1} y = e_2\,e .
$$
So $e_2$ commutes with $e$. Clearly $e_2^2 = [d]_t\,e_2$, and $e_2$ commutes with $g_i$ for $i \le m-3$ and with $g^*_j$ for $j \ge 3$. By the braid relation $p^{-1} p' p = p' p\,p'^{-1}$, and $p'$ commutes with $e$ and $s$, so
$$
  e_2\,p'\,e_2 = p s^{-1} p'\,(e p e)\,p'^{-1} s p^{-1} = t^d e_2 ,
$$
and $e_2\,s'\,e_2 = t^d e_2$ in the same way. For the last relation let $x = p'^{-1} s' s\,p^{-1}$. In the same way
$$
  e_2\,p'^{-1} s'\,e_2 = (p s^{-1} p' s'^{-1})\;y\,x .
$$
The braid relations give $x p' = p x$ and $x s' = s x$. Hence $y x p' = y p x = y s x = y x s'$, which is one half of the relation. The other half is the mirror image.
 We claim that every element $e x e$ with $x \in H$ is $e\,\iota(z)$ for some $z$. If $x$ contains a factor $e$, this follows from the same for the parts between the $e$. So let $x \in H_0$. Each element of $H_m(t)$ is a sum of elements $a$ and $a\,g_{m-1}\,a'$ with $a, a'$ in the algebra of $g_1, \dots, g_{m-2}$, and each element of $H_n(t)$ is a sum of elements $b$ and $b\,g^*_1\,b'$ with $b, b'$ in the algebra of the $g^*_j$ with $j \ge 2$. The elements $a, a', b, b'$ are in the image of $\iota$ and commute with $e$. So we only need $e^2$, $e g_{m-1} e$ and $e g^*_1 e$, which are multiples of $e$, and $e\,g_{m-1}\,g^*_1\,e$. By the quadratic relations the last one is a combination of $e$ and of $e\,g_{m-1}\,(g^*_1)^{-1}\,e$, which is $y = e\,e_2 = e\,\iota(e)$ by the calculation above. This proves the claim, and hence
$$
  \chi(x e y) = [d]_t^{-1} \chi(x e^2 y) = [d]_t^{-1} \chi(e\,y x\,e) = [d]_t^{-1} \chi(e\,\iota(z)) .
$$
The linear map $z \mapsto \chi(e\,\iota(z))$ satisfies the trace condition on $H^d_{m-1,n-1}(t)$, because $e$ commutes with the image of $\iota$. Also $e\,\iota(T_{a,b}) = T_{a,b}$, where on the right $T_{a,b}$ is the element of $H$ with $h + 1$ in place of $h$, because $\iota(e_k) = e_{k+1}$ and $e$ commutes with $g_i$ for $i \le m-2$. So by induction this map is zero, and $\chi = 0$ on $HeH$. With (1) we get $\chi = 0$.

*Part 2.* Let $x$ act on $V$ by $v_i \mapsto x_i v_i$ and on $W$ by $w_i \mapsto \prod_{j \ne i} x_j\,w_i$. We compute the trace of $x\,T_{a,b}$ on $T^{m,n}$ in two ways.

First, $T^{m,n}$ is the direct sum over $\gamma$ of $L_\gamma \otimes M_\gamma$, where $L_\gamma$ is the simple module of the quantum group with the highest weight $\gamma + n$. The trace of $x$ on $L_\gamma$ is the Schur polynomial of the partition $\gamma + n$. This is a statement on the simple modules in a tensor power $V^{\otimes N}$, and it follows from Ram's formula $\prod_i p_{a_i}(x; t) = \sum_\lambda \chi^\lambda(T_a)\,s_\lambda(x)$ for the Hecke algebra \cite{ram1991}: the left side is the trace of $x\,T_a$ on $V^{\otimes N}$, and the characters $\chi^\lambda$ are linearly independent on the $T_a$ by part 1. So the trace is
$$
  (x_1 \cdots x_d)^n \sum_\gamma \chi_\gamma(T_{a,b})\, s_\gamma(x) .
$$

Second, we compute it directly. For a block of $k$ strands of the first kind the trace of $x\,g_1 \cdots g_{k-1}$ on $V^{\otimes k}$ is $p_k(x; t)$. In fact $g_1 \cdots g_{k-1} = q^{k-1} \sigma_1 \cdots \sigma_{k-1}$. The diagonal coefficient of a word is non-zero only if its letters are $y_1 \le y_2 \le \dots \le y_k$, and then it is a product of one factor for each neighbouring pair: $q$ for $y_i = y_{i+1}$, and $q - q^{-1}$ for $y_i < y_{i+1}$. With the powers of $q$ these factors are $t$ and $t - 1$, which gives $p_k$. For a block of the second kind, $(g^*_j)^{-1}$ acts as $q^{-1} \check R_{q^{-1}}$. So we have the same with $t^{-1}$ in place of $t$ and with the weights $(x_1 \cdots x_d)\,x_i^{-1}$, that is $(x_1 \cdots x_d)^k\,p_{-k}(x; t)$. Finally, let $h \ge 1$. The factor $e = \mathrm{coev} \circ \mathrm{ev}$ can be taken out of the trace: $T_{a,b} = e\,\iota(T')$ with $T'$ the standard element for $m-1$, $n-1$ and $h-1$, and $\iota(T')$ commutes with $e$ and satisfies $\mathrm{ev} \circ \iota(T') = T' \circ \mathrm{ev}$. This is clear for the $g_i$ and $g^*_j$ in $T'$. For $e$ it holds because $\mathrm{coev} \circ \mathrm{ev} \circ \iota(e) = e\,e_2 = e\,g_{m-1}^{-1} g^*_1\,e$, where $\mathrm{ev} \circ g_{m-1}^{-1} g^*_1 \circ \mathrm{coev} = e$ by a direct computation, and $\mathrm{coev}$ is injective. Then
$$
  \mathrm{tr}(x\,\mathrm{coev}\,\mathrm{ev}\,\iota(T')) = \mathrm{tr}(x\,\mathrm{coev}\;T'\,\mathrm{ev}) = (x_1 \cdots x_d)\,\mathrm{tr}(x\,T'\,\mathrm{ev}\,\mathrm{coev}) = (x_1 \cdots x_d)\,[d]_t\,\mathrm{tr}(x\,T') .
$$
So each turn-back gives a factor $(x_1 \cdots x_d)\,[d]_t$. The powers of $x_1 \cdots x_d$ add up to $n$, and we divide by them.

*Part 3.* By the theorem of Ram \cite{ram1991}, in the form of \cite[Thm. 3.3]{halverson1995}, for a partition $\delta$ with at most $d$ parts
$$
  p_k(x; t)\; s_\delta(x) = \sum_{\gamma} \mathrm{wt}_t(\gamma/\delta)\; s_\gamma(x) , \tag{2}
$$
where $\gamma/\delta$ runs over the broken rim hooks with $k$ boxes. If we multiply by a power of $x_1 \cdots x_d$, all rows are shifted by the same number, and (2) holds for staircases. If we replace $x$ by $x^{-1}$ and $t$ by $t^{-1}$, then $s_\delta(x^{-1}) = s_{-\delta}(x)$, where $-\delta$ is the staircase $(-\delta_d, \dots, -\delta_1)$. This is a half turn of the picture, which does not change the numbers of rows and columns of a strip. So
$$
  p_{-k}(x; t)\; s_\delta(x) = \sum_{\gamma} \mathrm{wt}_{t^{-1}}(\delta/\gamma)\; s_\gamma(x) , \tag{3}
$$
where $\delta/\gamma$ runs over the broken rim hooks with $k$ boxes. We begin with $s_0 = 1$ and multiply by all factors of the left side of part 2, the $p_{-b_j}$ first. The result is the sum over $\gamma$ of $s_\gamma$ times the sum in part 3, read from $0$ to $\gamma$. The field $K$ is infinite, so part 2 is an identity of Laurent polynomials, in which the $s_\gamma$ are linearly independent. Comparing the coefficients gives part 3. $\blacksquare$
