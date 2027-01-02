*The representation.* The relations on two and three strands are checked on basis vectors, and those on factors that are not neighbours are clear. The loop value is $E^2 = \delta E$ with $\delta = \sum_i d_i d_{i'}^{-1}$. That $T$ commutes with $h_{ab} \otimes h_{ab}$ and with $x^{(2)}$ is a check on basis vectors. On $n$ factors, the terms of $x^{(n)}$ in which $x$ stands on the factors $j$, $j+1$ add up to $x^{(2)}$ there, and in the other terms $h_{ab} \otimes h_{ab}$ or its inverse stands there. So $x^{(n)}$ commutes with $T$ on the factors $j$, $j+1$. For $E$ use $z r E = 1 + z T - T^2$. This gives the claim over $\mathbb{Z}[s, s^{-1}]$ with a variable $s$, where $z$ is not a zero divisor, and so over every $K$.

*A positive form.* Let $K$ be ordered, and take the symmetric form on $W = (K^N)^{\otimes n}$ for which the words in the $v_i$ are orthonormal. It is positive: $(w, w) > 0$ for $w \ne 0$. We have $d_i d_{i'} = \varepsilon$ for all $i$, with $\varepsilon = 1$ for $\mathfrak{so}(N)$ and $\varepsilon = -1$ for $\mathfrak{sp}(N)$. So $E = \varepsilon\,(\Omega, \cdot\,)\,\Omega$ with $\Omega = \sum_i d_i\,v_{i'} \otimes v_i$. This shows that $E$ is self-adjoint. Also $T$ is. The terms with $[a < b]$ and $[a < a']$ are diagonal, and the terms that exchange the factors are symmetric, because $\mu_a = \mu_{a'}$. In the sum the coefficient of $v_{i'} \otimes v_i$ in $T(v_a \otimes v_{a'})$ is $-z\,d_i d_a^{-1}$ for $i > a$, and that of $v_a \otimes v_{a'}$ in $T(v_{i'} \otimes v_i)$ is $-z\,d_{a'} d_{i'}^{-1}$, which is the same number, since $d_i d_{i'} = d_a d_{a'}$.

Call an operator *semidefinite* if it is self-adjoint and $(Xw, w)$ has one sign for all $w$. Let $X$ be semidefinite with $(Xu, u) = 0$. Then $Xu = 0$: otherwise let $b = (Xu, Xu) > 0$, and then $(X w, w)$ with $w = \alpha\,Xu + \alpha' u$ is $\alpha^2 f + 2 \alpha \alpha'\,b$ with $f = (X^2 u, Xu)$. For $\alpha = b$ and $\alpha' = \pm(f^2 + 1)$ this is $b^2\,(f \pm 2(f^2 + 1))$, and it has both signs.

*The algebra on one more strand.* We show, as Birman and Wenzl \cite{birmanwenzl1989}, that for $k \ge 2$
$$
  S_k = S_{k-1} + S_{k-1}\,t_{k-1}\,S_{k-1} + S_{k-1}\,e_{k-1}\,S_{k-1} .
$$
For $k = 2$ this holds because $t_1^2$, $t_1 e_1$ and $e_1^2$ are combinations of $1$, $t_1$, $e_1$. Let $k \ge 3$. We have to show that $u\,y\,v$ is in the right side for $u, v \in \{t_{k-1}, e_{k-1}\}$ and $y \in S_{k-1}$. By induction $y$ is in $S_{k-2}$, which commutes with $u$, or it is a sum of products $a\,w\,b$ with $a, b \in S_{k-2}$ and $w \in \{t_{k-2}, e_{k-2}\}$. Then $u\,a w b\,v = a\,(u w v)\,b$. Write $t, e$ for $t_{k-1}, e_{k-1}$ and $\bar t, \bar e$ for $t_{k-2}, e_{k-2}$. Then
$$
  t \bar t t = \bar t t \bar t , \quad t \bar e t = \bar t^{-1} e\, \bar t^{-1} , \quad t \bar t e = \bar e e , \quad t \bar e e = \bar t^{-1} e , \quad e \bar t e = r^{-1} e , \quad e \bar e e = e ,
$$
and the same with the factors in the opposite order. All of them are in the right side, as $\bar t^{-1}$ is a combination of $1$, $\bar t$, $\bar e$.

*Closing the strands.* We may assume $N \ge 1$. Let $x \in S_k$ with $2 \le k \le p$. Then $e_k\,x\,e_k = y\,e_k$ for some $y \in S_{k-1}$. This follows from the last step, because $e_k$ commutes with $S_{k-1}$ and $e_k^2 = \delta e_k$, $e_k t_{k-1} e_k = r^{-1} e_k$, $e_k e_{k-1} e_k = e_k$. The element $y$ closes the last strand of $x$. It commutes with $e_j$ for $j \ge k$. So with the relations $e_{j+1} e_j e_{j+1} = e_{j+1}$ we get
$$
  (e_{2k-1} \cdots e_{k+1} e_k)\;x\;(e_k e_{k+1} \cdots e_{2k-1}) = y\,e_{2k-1} .
$$
The factor $e_{2k-1}$ commutes with $S_{2k-2}$. So we can go on with $y$ on the first $2k - 2$ strands, and after $k - 1$ steps we are in $S_1 = K$. This gives fixed products $a_k$, $b_k$ of the $e_i$, with $i \le 2k - 1$, and for $k = 1$ we take $a_1 = e_1$ and $b_1 = 1$, such that
$$
  a_k\,x\,b_k = \gamma\; e_1 e_3 \cdots e_{2k-1} , \qquad \gamma \in K . \tag{2}
$$
We call $\gamma$ a closure of $x$. Equation (2) holds in the algebra, so the same $\gamma$ serves in every representation.

*A semidefinite operator with closure zero is zero.* Let $x \in S_k$, let $X = \rho(x)$ be semidefinite, and let $\rho(a_k x b_k) = 0$. We show $X = 0$ by induction on $k$. First, if $X \rho(e_k) = 0$, then
$$
  X \rho(e_{k+1}) = X \rho(e_{k+1} e_k e_{k+1}) = \rho(e_{k+1})\,X\,\rho(e_k e_{k+1}) = 0 ,
$$
because $e_{k+1}$ commutes with $S_k$. Here we use $k + 1 \le n - 1$. Since $e_{k+1}$ acts on two factors on which $X$ does not act, and $\Omega \ne 0$ has a coefficient that is a unit, $X = 0$.

For $k = 1$ the operator $X$ is a scalar and $X \rho(e_1) = 0$, so $X = 0$. Let $k \ge 2$. The operator $\rho(e_k) X \rho(e_k) = Y \rho(e_k)$ is semidefinite, because $\rho(e_k)$ is self-adjoint. Now $Y = \rho(y)$ and $\rho(e_k)$ act on different factors, and $E = \varepsilon\,(\Omega, \cdot\,)\,\Omega$ with $(\Omega, \Omega) > 0$. So $Y$ is semidefinite. We have $a_k x b_k = a_{k-1} y b_{k-1}\,e_{2k-1}$, and the first factor is in $S_{2k-2}$. So $\rho(a_{k-1} y b_{k-1}) = 0$, and by induction $Y = 0$. Hence $(X \rho(e_k) w, \rho(e_k) w) = 0$ for all $w$, so $X \rho(e_k) w = 0$. Therefore $X \rho(e_k) = 0$, and $X = 0$ by the first step.

*Part 1.* There is an anti-automorphism $x \mapsto x^*$ of $\mathrm{BMW}_n$ that fixes all $t_i$ and $e_i$, because the relations are symmetric. It preserves $S_p$, and $\rho(x^*)$ is the adjoint of $\rho(x)$. Let $x \in S_p$ with $\theta(x) = 0$. Then $\theta(x x^*) = 0$. By (2) for $x x^*$ and (1) the closure $\gamma$ of $x x^*$ is zero. The operator $\rho(x x^*)$ is semidefinite, since $(\rho(x x^*) w, w) = (\rho(x^*) w, \rho(x^*) w) \ge 0$. By the last step $\rho(x x^*) = 0$. So $\rho(x^*) w = 0$ for all $w$, and its adjoint $\rho(x)$ is zero.

*Part 2.* Let $\sum_i l_i\,\theta(x_i) = 0$ with $l_i \in L$, and let $f_1, \dots, f_h$ be a basis of $L$ over $K$. Write $l_i = \sum_j l_{ij} f_j$ with $l_{ij} \in K$, and $y_j = \sum_i l_{ij} x_i \in S_p$. Then $\sum_j f_j\,\theta(y_j) = 0$. Multiply by $\theta(y_m^*)$ on the right for a fixed $m$, and close all strands. By (1) this gives $\sum_j f_j\,\gamma_{jm} = 0$ in $L$, where $\gamma_{jm} \in K$ is a closure of $y_j y_m^*$. As the $f_j$ are a basis, all $\gamma_{jm}$ are zero, and in particular $\gamma_{mm}$. As in part 1, $\rho(y_m) = 0$, and this holds for every $m$. The $\rho(x_i)$ are linearly independent, so all $l_{ij} = 0$.

*Part 3.* The algebra over $L$ is spanned over $L$ by the elements of the algebra over $K$, and the same holds for $S_p$. So each $x$ is $\sum_j f_j\,y_j$ with $y_j$ in $S_p$ over $K$. Restrict $\theta$ to the algebra over $K$. As in part 2, $\theta(x) = 0$ gives $\rho(y_j) = 0$ for all $j$, and so $\rho(x) = 0$. $\blacksquare$
