Invariance is checked on the two factors $a_0, a_1$ from which $x'$ is built. The square constant is read off from the character by which the algebra acts on the line. That the line is free on $x'$ follows from the standard basis of $H_3(q)$.

**Invariance.** The sign twist sends $a_i = \sigma_i + q^{-1}$ to $c_i = q^{-1} - \sigma_i^{-1}$. The quadratic relation gives $\sigma_i^{-1} = \sigma_i - (q - q^{-1})$, so $c_i = q - \sigma_i$. The bar involution sends $q - \sigma_i$ to $q^{-1} - \sigma_i^{-1}$, which is $c_i$ again. Hence $c_0$ and $c_1$ are bar-invariant, and so is $x' = c_0 c_1 c_0 - c_0$, because the bar involution is multiplicative.

**The generator $x_-$.** Expanding $c_0c_1c_0 - c_0$ and using $\sigma_0^2 = (q - q^{-1})\sigma_0 + 1$ gives
$$
  x' = q^3 - q^2(\sigma_0 + \sigma_1) + q(\sigma_0\sigma_1 + \sigma_1\sigma_0) - \sigma_0\sigma_1\sigma_0 ,
$$
which is $q^3\sum_{w}(-q)^{-\ell(w)}\sigma_w$. So $q^{-3}x' = x_-$. Multiplying the expansion by $\sigma_0$ and using the quadratic relation again gives $\sigma_0 x' = -q^{-1}x'$. By the braid relation the expansion is symmetric in $\sigma_0$ and $\sigma_1$, so $\sigma_1 x' = -q^{-1}x'$ too.

**The sign line.** The six elements $\sigma_w$, $w \in S_3$, are a basis of $H_3(q)$ over any commutative ring. Let $y = \sum_w y_w \sigma_w$ satisfy $\sigma_i y = -q^{-1}y$ for $i = 0, 1$. If $s_i w$ is longer than $w$, the coefficient of $\sigma_w$ in $\sigma_i y$ comes only from $\sigma_i\sigma_{s_iw} = (q - q^{-1})\sigma_{s_iw} + \sigma_w$, so it is $y_{s_iw}$. Hence $y_{s_i w} = -q^{-1}y_w$. Every $w$ is reached from the identity by such steps, so $y$ is determined by its coefficient $y_1$ on the identity braid. As $x'$ has coefficient $q^3$ there, $y = q^{-3}y_1\,x'$. The factor is unique: $c\,x' = 0$ gives $c\,q^3 = 0$ and $c = 0$.

**The square constant.** Each $\sigma_i$ acts on $x'$ by $-q^{-1}$, so $c_i$ acts by $q + q^{-1} = [2]_q$. Therefore
$$
  x'^2 = \bigl([2]_q^3 - [2]_q\bigr)\,x' = [2]_q\bigl([2]_q^2 - 1\bigr)\,x' = [2]_q[3]_q\,x' = [3]_q!\;x' .
$$
The constant is a polynomial in $q + q^{-1}$, so it is fixed by $q \mapsto q^{-1}$.

**The multiples.** The bar involution sends $c\,x'$ to $\bar c\,x'$, and the sign line is free on $x'$, so $c\,x'$ is bar-invariant exactly when $\bar c = c$. For $c = \pm q^m$ this says $q^{-m} = q^m$, that is $q^{2m} = 1$. For $m = -3$ it is $q^6 = 1$.

**The normaliser $c_{\mathrm{sign}}$.** By definition $c_{\mathrm{sign}} = q^{-3}[3]_q!$. Scaling a generator scales its square constant by the same factor, so $(q^{-3}x')^2 = c_{\mathrm{sign}}\,(q^{-3}x')$. The map $q \mapsto q^{-1}$ sends $c_{\mathrm{sign}}$ to $q^{3}[3]_q!$, and this equals $q^{-3}[3]_q!$ exactly when $(q^6 - 1)[3]_q! = 0$. Over a field in which $q$ is not a root of unity, $q^6 \neq 1$ and $[3]_q! = (q + q^{-1})(q^2 + 1 + q^{-2}) \neq 0$: a zero of the first factor has $q^4 = 1$, and one of the second has $q^6 = 1$. $\square$
