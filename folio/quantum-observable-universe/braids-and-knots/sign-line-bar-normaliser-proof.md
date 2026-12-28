Invariance is checked on the two factors $a_0, a_1$ from which $x'$ is built. The square constant is read off from the character by which the algebra acts on the line.

**Invariance.** The sign twist sends $a_i = \sigma_i + q^{-1}$ to $c_i = q^{-1} - \sigma_i^{-1}$. The quadratic relation gives $\sigma_i^{-1} = \sigma_i - (q - q^{-1})$, so $c_i = q - \sigma_i$. The bar involution sends $q - \sigma_i$ to $q^{-1} - \sigma_i^{-1}$, which is $c_i$ again. Hence $c_0$ and $c_1$ are bar-invariant, and so is $x' = c_0 c_1 c_0 - c_0$, because the bar involution is multiplicative.

**The square constant.** Each $\sigma_i$ acts on $x'$ by $-q^{-1}$, so $c_i$ acts by $q + q^{-1} = [2]_q$. Therefore
$$
  x'^2 = \bigl([2]_q^3 - [2]_q\bigr)\,x' = [2]_q\bigl([2]_q^2 - 1\bigr)\,x' = [2]_q[3]_q\,x' = [3]_q!\;x' .
$$
The constant is a polynomial in $q + q^{-1}$, so it is fixed by $q \mapsto q^{-1}$.

**The normaliser $c_{\mathrm{sign}}$.** By definition $c_{\mathrm{sign}} = q^{-3}[3]_q!$. Scaling a generator scales its square constant by the same factor, so $(q^{-3}x')^2 = c_{\mathrm{sign}}\,(q^{-3}x')$. The bar involution sends $q^{-3}x'$ to $q^{3}x'$ and $c_{\mathrm{sign}}$ to $q^{3}[3]_q! = q^6 c_{\mathrm{sign}}$. Since $q$ is not a root of unity, $q^6 \neq 1$, and $[3]_q! \neq 0$, which also shows $x' \neq 0$. So neither is fixed.

**The generator $x_-$.** The element $x_-$ also spans the sign line, with square constant $c_{\mathrm{sign}}$. Writing $x_- = \lambda x'$ gives $\lambda\,[3]_q! = c_{\mathrm{sign}}$, so $\lambda = q^{-3}$. $\square$
